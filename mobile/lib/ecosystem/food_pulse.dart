import 'dart:async';

import 'package:crypto/crypto.dart';
import 'package:grpc/grpc.dart';
import 'package:oxwald_proto/oxwald_proto.dart' as proto;
import 'package:oxwald_pulse/oxwald_pulse.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../data/food_data_scope.dart';
import 'food_account.dart';

abstract final class FoodPulseMetrics {
  static const unitsConsumed = 'food.units_consumed';
  static const unitsWasted = 'food.units_wasted';
  static const scansCompleted = 'food.scans_completed';

  // There is no trusted product-price source in Food. This metric is declared
  // for a future real estimate, but is intentionally never generated today.
  static const estimatedSavedRub = 'food.estimated_saved_rub';
}

abstract interface class FoodPulseRecorder {
  Future<void> recordCount(
    String metricKey, {
    required FoodDataScope scope,
    String? eventId,
    Map<String, String> tags,
  });

  void setForeground(bool foreground);
  Future<void> flush();
  Future<void> close();
}

final class NoopFoodPulse implements FoodPulseRecorder {
  const NoopFoodPulse();

  @override
  Future<void> recordCount(
    String metricKey, {
    required FoodDataScope scope,
    String? eventId,
    Map<String, String> tags = const {},
  }) async {}

  @override
  void setForeground(bool foreground) {}

  @override
  Future<void> flush() async {}

  @override
  Future<void> close() async {}
}

/// Immutable account identity captured by one Pulse client generation.
///
/// Asynchronous auth results are accepted only while that exact generation is
/// active. In particular, an old transport cannot pick up a new account token
/// while awaiting authentication or token refresh.
final class FoodPulseTokenProvider {
  FoodPulseTokenProvider({
    required this.account,
    required this.accountId,
    required this.deviceId,
    required bool Function() isCurrent,
  }) : _isCurrent = isCurrent;

  final FoodAccount account;
  final String accountId;
  final String deviceId;
  final bool Function() _isCurrent;

  bool get isCurrent =>
      _isCurrent() &&
      account.userId == accountId &&
      account.deviceId == deviceId;

  Future<CallOptions> authenticatedOptions() async {
    _requireCurrent();
    final options = await account.authenticatedOptions();
    _requireCurrent();
    return options;
  }

  Future<void> refresh() async {
    _requireCurrent();
    await account.refresh();
    _requireCurrent();
  }

  void _requireCurrent() {
    if (!isCurrent || !account.isOnline) {
      throw StateError('Pulse account generation is no longer active');
    }
  }
}

typedef FoodPulseTransportFactory =
    PulseTransport Function(FoodPulseTokenProvider tokenProvider);

/// Uses only credentials issued for this client's immutable account generation.
final class PassFoodPulseTransport implements PulseTransport {
  PassFoodPulseTransport(this.tokens)
    : _client = proto.PulseIngestServiceClient(tokens.account.channel);

  final FoodPulseTokenProvider tokens;
  final proto.PulseIngestServiceClient _client;

  @override
  Future<proto.IngestBatchResponse> ingestBatch(List<PulseEvent> events) async {
    final request = proto.IngestBatchRequest(events: events);
    try {
      return await _client.ingestBatch(
        request,
        options: await tokens.authenticatedOptions(),
      );
    } on GrpcError catch (error) {
      if (error.code != StatusCode.unauthenticated || !tokens.isCurrent) {
        rethrow;
      }
      await tokens.refresh();
      return _client.ingestBatch(
        request,
        options: await tokens.authenticatedOptions(),
      );
    }
  }
}

/// Durable, account/device-partitioned Pulse queue.
///
/// Account changes synchronously stop and detach the old client and its timer.
/// Closing it is asynchronous, but its generation-bound auth is invalidated
/// immediately. Events remain in the old account's on-disk partition.
final class FoodPulseService implements FoodPulseRecorder {
  FoodPulseService(
    this.account, {
    PulseTransport? transport,
    FoodPulseTransportFactory? transportFactory,
    bool startBackgroundFlush = true,
  }) : _transport = transport,
       _transportFactory = transportFactory,
       _startBackgroundFlush = startBackgroundFlush {
    _observedAccount = account.userId;
    _observedDevice = account.deviceId;
    account.addListener(_onAccountChanged);
  }

  static const appId = 'oxwald.food';

  final FoodAccount account;
  final PulseTransport? _transport;
  final FoodPulseTransportFactory? _transportFactory;
  final bool _startBackgroundFlush;

  String? _rootPath;
  OxwaldPulseClient? _client;
  String? _clientAccount;
  String? _clientDevice;
  int _clientGeneration = -1;
  String? _observedAccount;
  String? _observedDevice;
  int _generation = 0;
  bool _foreground = false;
  bool _closed = false;

  Future<void> init({String? rootPath}) async {
    if (rootPath != null) {
      _rootPath = rootPath;
      return;
    }
    final directory = await getApplicationSupportDirectory();
    _rootPath = p.join(directory.path, 'pulse');
  }

  void _onAccountChanged() {
    if (_observedAccount == account.userId &&
        _observedDevice == account.deviceId) {
      return;
    }
    _observedAccount = account.userId;
    _observedDevice = account.deviceId;
    _generation++;
    _retireClient();
  }

  bool _identityIsCurrent(int generation, String accountId, String deviceId) =>
      !_closed &&
      generation == _generation &&
      account.userId == accountId &&
      account.deviceId == deviceId;

  void _retireClient() {
    final oldClient = _client;
    _client = null;
    _clientAccount = null;
    _clientDevice = null;
    _clientGeneration = -1;
    if (oldClient != null) {
      oldClient.stop();
      unawaited(oldClient.close());
    }
  }

  Future<OxwaldPulseClient?> _clientFor(FoodDataScope scope) async {
    if (_closed || !scope.isNetworkScoped) return null;
    final generation = _generation;
    final accountId = account.userId;
    final deviceId = account.deviceId;
    if (accountId == null || deviceId == null) return null;
    if (!_identityIsCurrent(generation, accountId, deviceId) ||
        scope.accountId != accountId ||
        account.selectedScope != scope) {
      return null;
    }
    if (scope.type == FoodScopeType.family &&
        !account.availableScopes.contains(scope)) {
      return null;
    }
    if (_client != null &&
        _clientGeneration == generation &&
        _clientAccount == accountId &&
        _clientDevice == deviceId) {
      return _client;
    }

    _retireClient();
    final root = _rootPath;
    if (root == null) throw StateError('FoodPulseService.init() is required');
    if (!_identityIsCurrent(generation, accountId, deviceId)) return null;
    final partition = sha256.convert('$accountId\u0000$deviceId'.codeUnits);
    final tokens = FoodPulseTokenProvider(
      account: account,
      accountId: accountId,
      deviceId: deviceId,
      isCurrent: () => _identityIsCurrent(generation, accountId, deviceId),
    );
    final client = OxwaldPulseClient(
      appId: appId,
      deviceId: deviceId,
      queueStore: FilePulseQueueStore.fromPath(
        p.join(root, '$partition.jsonl'),
      ),
      transport:
          _transport ??
          _transportFactory?.call(tokens) ??
          PassFoodPulseTransport(tokens),
      policy: FlushPolicy(
        isNetworkAvailable: () => tokens.isCurrent && account.isOnline,
      ),
      startBackgroundFlush: _startBackgroundFlush && _foreground,
    );
    _client = client;
    _clientAccount = accountId;
    _clientDevice = deviceId;
    _clientGeneration = generation;
    return client;
  }

  @override
  Future<void> recordCount(
    String metricKey, {
    required FoodDataScope scope,
    String? eventId,
    Map<String, String> tags = const {},
  }) async {
    try {
      final client = await _clientFor(scope);
      if (client == null || client.isDisposed) return;
      await client.record(
        metricKey: metricKey,
        kind: proto.MetricKind.METRIC_KIND_COUNT,
        numValue: 1,
        eventId: eventId,
        groupId: scope.type == FoodScopeType.family ? scope.scopeId : null,
        tags: tags,
      );
    } on Exception {
      // Telemetry persistence must never roll back a real local Food action.
    }
  }

  Future<int> pendingCount() async => await _client?.queueStore.length ?? 0;

  @override
  Future<void> flush() async {
    if (_closed || !account.isOnline) return;
    final client = await _clientFor(account.selectedScope);
    if (client == null || client.isDisposed) return;
    await client.flush();
  }

  @override
  void setForeground(bool foreground) {
    if (_closed || _foreground == foreground) return;
    _foreground = foreground;
    if (foreground) {
      _client?.start();
      unawaited(flush());
    } else {
      _client?.stop();
      unawaited(flush());
    }
  }

  @override
  Future<void> close() async {
    if (_closed) return;
    if (account.isOnline) await flush();
    _closed = true;
    account.removeListener(_onAccountChanged);
    _retireClient();
  }
}
