import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oxwald_proto/oxwald_proto.dart' as proto;
import 'package:oxwald_pulse/oxwald_pulse.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/data/food_data_scope.dart';
import 'package:oxwaldfood/data/local/scoped_local_db.dart';
import 'package:oxwaldfood/data/remote/grpc_client.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/ecosystem/food_account.dart';
import 'package:oxwaldfood/ecosystem/food_pulse.dart';
import 'package:oxwaldfood/ecosystem/food_quick_actions.dart';
import 'package:oxwaldfood/services/notification_service.dart';

import 'support/fake_food_account.dart';

final class _PulseTransport implements PulseTransport {
  final batches = <List<PulseEvent>>[];
  int failures = 0;

  @override
  Future<IngestBatchResponse> ingestBatch(List<PulseEvent> events) async {
    batches.add([
      for (final event in events) PulseEvent.fromBuffer(event.writeToBuffer()),
    ]);
    if (failures > 0) {
      failures--;
      throw StateError('Pulse unavailable');
    }
    return IngestBatchResponse(accepted: events.length);
  }
}

final class _AuthPulseTransport implements PulseTransport {
  _AuthPulseTransport(this.tokens, {this.blocked = false}) {
    if (!blocked) release.complete();
  }

  final FoodPulseTokenProvider tokens;
  final bool blocked;
  final started = Completer<void>();
  final release = Completer<void>();
  final optionsAccountIds = <String>[];

  @override
  Future<IngestBatchResponse> ingestBatch(List<PulseEvent> events) async {
    await tokens.authenticatedOptions();
    optionsAccountIds.add(tokens.accountId);
    if (blocked) {
      started.complete();
      await release.future;
      // A completed old RPC must not refresh/retry with the new account token.
      await tokens.authenticatedOptions();
      optionsAccountIds.add(tokens.accountId);
    }
    return IngestBatchResponse(accepted: events.length);
  }
}

final class _BlockingShoppingDb extends ScopedLocalDb {
  _BlockingShoppingDb() : super(customPath: inMemoryDatabasePath);

  final writeFinished = Completer<void>();
  final releaseWrite = Completer<void>();

  @override
  Future<void> upsertShoppingItem(
    ShoppingItemModel item, {
    FoodDataScope? expectedScope,
  }) async {
    await super.upsertShoppingItem(item, expectedScope: expectedScope);
    writeFinished.complete();
    await releaseWrite.future;
  }
}

final class _GrpcClient extends OxwaldGrpcClient {
  _GrpcClient({required super.account});
}

final class _RepoFixture {
  _RepoFixture(this.account, this.db, this.grpc, this.repo);

  final FakeFoodAccount account;
  final ScopedLocalDb db;
  final _GrpcClient grpc;
  final FoodRepository repo;

  Future<void> dispose() async {
    repo.dispose();
    await grpc.dispose();
    await db.close();
    account.dispose();
  }
}

Future<_RepoFixture> _repoFixture({
  String signingKey = '',
  FoodPulseRecorder? pulse,
  ScopedLocalDb? db,
}) async {
  final account = FakeFoodAccount(online: false);
  final database = db ?? ScopedLocalDb(customPath: inMemoryDatabasePath);
  final grpc = _GrpcClient(account: account);
  final repo = FoodRepository(
    account: account,
    db: database,
    grpc: grpc,
    notifications: NotificationService(enabled: false),
    pulse: pulse,
    actionSigningKey: signingKey,
  );
  await repo.init();
  final fixture = _RepoFixture(account, database, grpc, repo);
  addTearDown(fixture.dispose);
  return fixture;
}

String _payload(Map<String, Object?> value) =>
    base64Url.encode(utf8.encode(jsonEncode(value))).replaceAll('=', '');

Uri _action(
  String actionId,
  Map<String, Object?> payload, {
  String? encodedPayload,
  String signingKey = '',
  bool tamperSignature = false,
}) {
  final encoded = encodedPayload ?? _payload(payload);
  final query = <String, String>{'payload': encoded};
  if (signingKey.isNotEmpty) {
    final signature = Hmac(
      sha256,
      utf8.encode(signingKey),
    ).convert(utf8.encode('$actionId\n$encoded')).bytes;
    if (tamperSignature) signature[0] ^= 1;
    query['signature'] = base64Url.encode(signature).replaceAll('=', '');
  }
  return Uri(
    scheme: 'oxwald-food',
    host: 'action',
    path: actionId,
    queryParameters: query,
  );
}

Future<void> _expectActionCode(
  Future<FoodQuickActionResult> future,
  String code,
) async {
  await expectLater(
    future,
    throwsA(
      isA<FoodActionException>().having((error) => error.code, 'code', code),
    ),
  );
}

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  group('durable Food Pulse', () {
    late Directory root;
    late FakeFoodAccount account;
    late _PulseTransport transport;

    setUp(() async {
      root = await Directory.systemTemp.createTemp('food-pulse-test-');
      account = FakeFoodAccount(online: false);
      transport = _PulseTransport();
    });

    tearDown(() async {
      account.dispose();
      if (await root.exists()) await root.delete(recursive: true);
    });

    FoodPulseService service() => FoodPulseService(
      account,
      transport: transport,
      startBackgroundFlush: false,
    );

    test(
      'personal COUNT survives restart and flushes only when online',
      () async {
        final first = service();
        await first.init(rootPath: root.path);
        await first.recordCount(
          FoodPulseMetrics.scansCompleted,
          scope: FoodDataScope.personal('test-user'),
          eventId: 'scan-event-1',
        );
        expect(await first.pendingCount(), 1);
        await first.flush();
        expect(transport.batches, isEmpty);
        await first.close();

        account.setOnline(true);
        final restarted = service();
        await restarted.init(rootPath: root.path);
        await restarted.flush();
        expect(await restarted.pendingCount(), 0);
        final event = transport.batches.single.single;
        expect(event.eventId, 'scan-event-1');
        expect(event.appId, FoodPulseService.appId);
        expect(event.deviceId, account.deviceId);
        expect(event.kind, MetricKind.METRIC_KIND_COUNT);
        expect(event.numValue, 1);
        expect(event.groupId, isEmpty);
        await restarted.close();
      },
    );

    test('family group is selected family, never another scope', () async {
      final pulse = service();
      await pulse.init(rootPath: root.path);
      account.setFamilies(const [FoodFamily(id: 'family-a', name: 'Family A')]);
      await account.selectScope(FoodDataScope.family('test-user', 'family-a'));
      await pulse.recordCount(
        FoodPulseMetrics.unitsConsumed,
        scope: account.selectedScope,
      );
      account.setOnline(true);
      await pulse.flush();
      expect(transport.batches.single.single.groupId, 'family-a');
      await pulse.close();
    });

    test('failed delivery keeps the same event id across retry', () async {
      final first = service();
      await first.init(rootPath: root.path);
      await first.recordCount(
        FoodPulseMetrics.unitsWasted,
        scope: account.selectedScope,
        eventId: 'durable-retry-id',
      );
      await first.close();
      account.setOnline(true);
      transport.failures = 1;

      final failing = service();
      await failing.init(rootPath: root.path);
      await failing.flush();
      expect(transport.batches.single.single.eventId, 'durable-retry-id');
      expect(await failing.pendingCount(), 1);
      await failing.close();

      final retry = service();
      await retry.init(rootPath: root.path);
      await retry.flush();
      expect(transport.batches, hasLength(2));
      expect(transport.batches[1].single.eventId, 'durable-retry-id');
      expect(await retry.pendingCount(), 0);
      await retry.close();
    });

    test('account switch cannot send the previous account queue', () async {
      final pulse = service();
      await pulse.init(rootPath: root.path);
      await pulse.recordCount(
        FoodPulseMetrics.scansCompleted,
        scope: account.selectedScope,
        eventId: 'private-to-test-user',
      );
      account.switchAccount('other-user');
      await pulse.flush();
      expect(transport.batches, isEmpty);

      account.switchAccount('test-user');
      await pulse.flush();
      expect(transport.batches.single.single.eventId, 'private-to-test-user');
      await pulse.close();
    });

    test(
      'blocked in-flight request never acquires new account Bearer',
      () async {
        final transports = <_AuthPulseTransport>[];
        final pulse = FoodPulseService(
          account,
          transportFactory: (tokens) {
            final created = _AuthPulseTransport(
              tokens,
              blocked: transports.isEmpty,
            );
            transports.add(created);
            return created;
          },
          startBackgroundFlush: false,
        );
        await pulse.init(rootPath: root.path);
        account.setOnline(true);
        await pulse.recordCount(
          FoodPulseMetrics.scansCompleted,
          scope: account.selectedScope,
          eventId: 'old-account-inflight',
        );
        final oldFlush = pulse.flush();
        await transports.single.started.future;

        account.switchAccount('other-user');
        expect(transports.single.tokens.isCurrent, isFalse);
        await pulse.recordCount(
          FoodPulseMetrics.scansCompleted,
          scope: account.selectedScope,
          eventId: 'new-account-event',
        );
        await pulse.flush();
        expect(transports, hasLength(2));
        expect(transports[1].optionsAccountIds, ['other-user']);

        transports[0].release.complete();
        await oldFlush;
        expect(transports[0].optionsAccountIds, ['test-user']);
        await pulse.close();
      },
    );

    test('foreground close flushes queued events', () async {
      final pulse = service();
      await pulse.init(rootPath: root.path);
      await pulse.recordCount(
        FoodPulseMetrics.scansCompleted,
        scope: account.selectedScope,
      );
      pulse.setForeground(true);
      pulse.setForeground(false);
      account.setOnline(true);
      await pulse.close();
      expect(
        transport.batches.single.single.metricKey,
        FoodPulseMetrics.scansCompleted,
      );
      expect(await pulse.pendingCount(), 0);
    });
  });

  group('incoming Food quick actions', () {
    test('shopping add is local and durable while offline', () async {
      final fixture = await _repoFixture();
      final result = await fixture.repo.handleActionUri(
        _action('food.shopping.add', {
          'title': '  Молоко  ',
          'quantity_label': ' 2 л ',
          'account_id': 'test-user',
          'scope_id': 'test-user',
        }),
      );
      expect(result.kind, FoodQuickActionKind.shoppingAdded);
      expect(result.item?.title, 'Молоко');
      expect(result.item?.quantityLabel, '2 л');
      expect(result.item?.listId, 'default-weekly-list');
      expect(await fixture.db.countPendingOps(), 1);
      expect((await fixture.db.getPendingOps()).single.opType, 'upsert_item');
    });

    test(
      'scan action emits the active scope without resolving eagerly',
      () async {
        final fixture = await _repoFixture();
        final requests = fixture.repo.scanRequests.listen(
          expectAsync1((request) {
            expect(request.barcode, '4601234567890');
            expect(request.scope, FoodDataScope.personal('test-user'));
          }),
        );
        addTearDown(requests.cancel);
        final result = await fixture.repo.handleActionUri(
          _action('food.scan_barcode', {'barcode': '4601234567890'}),
        );
        expect(result.kind, FoodQuickActionKind.scanRequested);
        expect(await fixture.db.countPendingOps(), 0);
      },
    );

    test(
      'valid HMAC is accepted and a tampered signature is rejected',
      () async {
        final fixture = await _repoFixture(signingKey: 'shared-test-key');
        await fixture.repo.handleActionUri(
          _action('food.shopping.add', {
            'title': 'Хлеб',
          }, signingKey: 'shared-test-key'),
        );
        expect(fixture.repo.shoppingLists.single.items, hasLength(1));

        await _expectActionCode(
          fixture.repo.handleActionUri(
            _action(
              'food.shopping.add',
              {'title': 'Подделка'},
              signingKey: 'shared-test-key',
              tamperSignature: true,
            ),
          ),
          'bad_signature',
        );
        await _expectActionCode(
          fixture.repo.handleActionUri(
            _action('food.shopping.add', {'title': 'Без подписи'}),
          ),
          'bad_signature',
        );
        expect(fixture.repo.shoppingLists.single.items, hasLength(1));
      },
    );

    test(
      'malformed and foreign-context payloads have no side effects',
      () async {
        final fixture = await _repoFixture();
        final invalid = <Uri>[
          _action('food.shopping.add', {}, encodedPayload: 'not*base64'),
          _action(
            'food.shopping.add',
            {},
            encodedPayload: base64Url.encode(utf8.encode('[]')),
          ),
          _action('food.shopping.add', {'title': 'X', 'account_id': 'other'}),
          _action('food.shopping.add', {'title': 'X', 'scope_id': 'other'}),
          _action('food.shopping.add', {'title': 'X', 'family_id': 'other'}),
          _action('food.unknown', {'title': 'X'}),
          Uri.parse('https://action/food.shopping.add?payload=e30'),
        ];
        for (final uri in invalid) {
          await expectLater(
            fixture.repo.handleActionUri(uri),
            throwsA(isA<FoodActionException>()),
          );
        }
        expect(fixture.repo.shoppingLists.single.items, isEmpty);
        expect(await fixture.db.countPendingOps(), 0);
      },
    );

    test(
      'strict offline mode does not trust account or family claims',
      () async {
        final fixture = await _repoFixture();
        await fixture.repo.continueOffline();
        await _expectActionCode(
          fixture.repo.handleActionUri(
            _action('food.shopping.add', {
              'title': 'X',
              'account_id': 'test-user',
            }),
          ),
          'scope_mismatch',
        );
        await _expectActionCode(
          fixture.repo.handleActionUri(
            _action('food.shopping.add', {
              'title': 'X',
              'family_id': 'family-a',
            }),
          ),
          'scope_mismatch',
        );
        await fixture.repo.handleActionUri(
          _action('food.shopping.add', {
            'title': 'Offline item',
            'account_id': 'offline',
            'scope_id': 'legacy',
          }),
        );
        expect(
          fixture.repo.shoppingLists.single.items.single.title,
          'Offline item',
        );
        expect(fixture.repo.selectedScope, FoodDataScope.offline);
      },
    );

    test('cold-start scan keeps only the latest request until taken', () async {
      final fixture = await _repoFixture();
      await fixture.repo.handleActionUri(
        _action('food.scan_barcode', {'barcode': 'first'}),
      );
      await fixture.repo.handleActionUri(
        _action('food.scan_barcode', {'barcode': 'latest'}),
      );
      expect(fixture.repo.pendingScanRequest?.barcode, 'latest');
      expect(fixture.repo.takePendingScanRequest()?.barcode, 'latest');
      expect(fixture.repo.pendingScanRequest, isNull);
      expect(fixture.repo.takePendingScanRequest(), isNull);

      var replayed = false;
      final subscription = fixture.repo.scanRequests.listen(
        (_) => replayed = true,
      );
      addTearDown(subscription.cancel);
      await Future<void>.delayed(Duration.zero);
      expect(
        replayed,
        isFalse,
        reason: 'taken request must not replay on subscribe',
      );
    });

    test('shopping mutation cannot continue in a switched context', () async {
      final db = _BlockingShoppingDb();
      final fixture = await _repoFixture(db: db);
      final action = fixture.repo.handleActionUri(
        _action('food.shopping.add', {'title': 'Старый контекст'}),
      );
      await db.writeFinished.future;
      fixture.account.switchAccount('other-user');
      for (var i = 0; i < 100; i++) {
        if (fixture.repo.selectedScope ==
            FoodDataScope.personal('other-user')) {
          break;
        }
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      expect(fixture.repo.selectedScope, FoodDataScope.personal('other-user'));
      db.releaseWrite.complete();
      await _expectActionCode(action, 'scope_mismatch');

      expect(fixture.repo.shoppingLists.single.items, isEmpty);
      expect(await fixture.db.countPendingOps(), 0);
      await fixture.db.activateScope(FoodDataScope.personal('test-user'));
      expect((await fixture.db.getShoppingLists()).single.items, hasLength(1));
      expect(await fixture.db.countPendingOps(), 0);
    });

    test(
      'server notification fixture uses title and validates nested scope',
      () async {
        final fixture = await _repoFixture();
        proto.Notification notification(
          String type,
          String scopeId, {
          String userId = 'test-user',
        }) {
          return proto.Notification(
            appId: 'oxwald.food',
            userId: userId,
            title: 'Яйца С1',
            actionButtons: [
              proto.NotificationActionButton(
                id: 'add',
                targetAppId: 'oxwald.food',
                actionId: 'food.shopping.add',
                payloadJson: jsonEncode({
                  'unit_id': 'unit-1',
                  'product_id': 'prod-seed-eggs-c1',
                  'quantity_label': '10 шт',
                  'effective_expires_at_unix': 1900000000,
                  'status': 'IN_STOCK',
                  'scope': {'type': type, 'scope_id': scopeId},
                }),
              ),
            ],
          );
        }

        final result = await fixture.repo.handleNotificationAction(
          notification('USER', 'test-user'),
          'add',
        );
        expect(result.item?.title, 'Яйца С1');
        expect(result.item?.quantityLabel, '10 шт');
        final operation = (await fixture.db.getPendingOps()).single;
        expect(operation.opType, 'upsert_item');
        final payload =
            jsonDecode(operation.payloadJson) as Map<String, dynamic>;
        expect(
          payload['scope'],
          FoodDataScope.personal('test-user').toPayload(),
        );

        await _expectActionCode(
          fixture.repo.handleNotificationAction(
            notification('USER', 'test-user', userId: 'other-user'),
            'add',
          ),
          'scope_mismatch',
        );
        await _expectActionCode(
          fixture.repo.handleNotificationAction(
            notification('FAMILY', 'arbitrary-family'),
            'add',
          ),
          'scope_mismatch',
        );
        expect(fixture.repo.shoppingLists.single.items, hasLength(1));

        fixture.account.setFamilies(const [
          FoodFamily(id: 'family-a', name: 'Family A'),
        ]);
        await fixture.repo.selectScope(
          FoodDataScope.family('test-user', 'family-a'),
        );
        await fixture.repo.handleNotificationAction(
          notification('FAMILY', 'family-a'),
          'add',
        );
        expect(fixture.repo.shoppingLists.single.items.single.title, 'Яйца С1');
      },
    );
  });

  test('manifest is strict canonical AppManifest protojson', () {
    final json = jsonDecode(
      File('../ecosystem/app-manifest.json').readAsStringSync(),
    );
    final manifest = proto.AppManifest()..mergeFromProto3Json(json);
    expect(manifest.appId, 'oxwald.food');
    expect(manifest.tier, proto.AppTier.APP_TIER_ECOSYSTEM);
    expect(manifest.platforms, [proto.DevicePlatform.DEVICE_PLATFORM_ANDROID]);
    expect(manifest.androidPackage, 'ru.oxwald.food');
    expect(manifest.uriScheme, 'oxwald-food');
    expect(manifest.emittedEvents.map((event) => event.eventType), [
      'food.item_expiring',
      'food.item_depleted',
    ]);
    expect(manifest.supportedActions.map((action) => action.actionId), [
      'food.shopping.add',
      'food.scan_barcode',
    ]);
    expect(manifest.pulseViewSpec.primaryMetrics, hasLength(4));
    for (final descriptor in [
      ...manifest.emittedEvents.map((event) => event.payloadSchemaJson),
      ...manifest.supportedActions.map((action) => action.payloadSchemaJson),
    ]) {
      expect(jsonDecode(descriptor), isA<Map<String, dynamic>>());
    }
  });

  test(
    'repository records real transitions and scans, without saved RUB',
    () async {
      final account = FakeFoodAccount(online: false);
      final transport = _PulseTransport();
      final pulse = FoodPulseService(
        account,
        transport: transport,
        startBackgroundFlush: false,
      );
      final root = await Directory.systemTemp.createTemp('food-repo-pulse-');
      await pulse.init(rootPath: root.path);
      addTearDown(() async {
        account.dispose();
        if (await root.exists()) await root.delete(recursive: true);
      });
      final fixture = await _repoFixture(pulse: pulse);
      final unit = await fixture.repo.addUnit(
        product: fixture.repo.catalogProducts.first,
        storageZone: StorageZoneType.fridge,
        sealedExpiresAt: DateTime.now().add(const Duration(days: 2)),
      );
      final consumed = await fixture.repo.completeUnit(unit);
      await fixture.repo.completeUnit(consumed!);
      await fixture.repo.completeUnit(
        unit,
        targetStatus: UnitStatusType.discarded,
      );
      await fixture.repo.resolveScan('4601234567890');

      account.setOnline(true);
      await pulse.flush();
      final events = transport.batches.expand((batch) => batch).toList();
      expect(events.map((event) => event.metricKey), [
        FoodPulseMetrics.unitsConsumed,
        FoodPulseMetrics.unitsWasted,
        FoodPulseMetrics.scansCompleted,
      ]);
      expect(
        events.any(
          (event) => event.metricKey == FoodPulseMetrics.estimatedSavedRub,
        ),
        isFalse,
      );
      await pulse.close();
    },
  );
}
