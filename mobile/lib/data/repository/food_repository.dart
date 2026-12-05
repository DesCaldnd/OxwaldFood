import 'dart:async';
import 'dart:convert';

import 'package:fixnum/fixnum.dart';
import 'package:flutter/foundation.dart';
import 'package:oxwald_proto/oxwald_proto.dart' as proto;
import 'package:uuid/uuid.dart';

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/core/parsers/barcode_parser.dart';
import 'package:oxwaldfood/data/food_data_scope.dart';
import 'package:oxwaldfood/data/local/scoped_local_db.dart';
import 'package:oxwaldfood/data/remote/grpc_client.dart';
import 'package:oxwaldfood/ecosystem/food_account.dart';
import 'package:oxwaldfood/ecosystem/food_pulse.dart';
import 'package:oxwaldfood/ecosystem/food_quick_actions.dart';
import 'package:oxwaldfood/ecosystem/food_updates.dart';
import 'package:oxwaldfood/gen/oxwaldfood/v1/oxwaldfood.pb.dart' as pb;
import 'package:oxwaldfood/services/notification_service.dart';

class LocalUnitInput {
  final CatalogProductModel product;
  final StorageZoneType storageZone;
  final DateTime sealedExpiresAt;
  final int weightGrams;
  final String quantityLabel;
  final String serialCode;
  final bool hasChestnyZnak;
  final int? afterOpenHours;

  const LocalUnitInput({
    required this.product,
    required this.storageZone,
    required this.sealedExpiresAt,
    this.weightGrams = 0,
    this.quantityLabel = '',
    this.serialCode = '',
    this.hasChestnyZnak = false,
    this.afterOpenHours,
  });
}

final class _PendingOpsFlush {
  _PendingOpsFlush(this.version, this.scope);

  final int version;
  final FoodDataScope scope;
  bool requested = true;
  late final Future<void> future;
}

class FoodRepository extends ChangeNotifier {
  final ScopedLocalDb db;
  final OxwaldGrpcClient grpc;
  final FoodAccount account;
  final NotificationService notifications;
  final FoodUpdates updates;
  final FoodPulseRecorder _pulse;
  final Uuid _uuid = const Uuid();
  final _scanRequests = StreamController<FoodScanRequest>.broadcast();
  FoodScanRequest? _pendingScanRequest;
  late final FoodQuickActions _quickActions;

  bool _initialized = false;
  bool _disposed = false;
  bool _isAuthenticated = false;
  bool _isOfflineMode = false;
  bool _isOnline = false;
  bool _isSyncing = false;
  int? _syncVersion;
  FoodDataScope? _syncScope;
  _PendingOpsFlush? _pendingOpsFlush;
  Future<void> _contextWork = Future<void>.value();
  int _contextVersion = 0;
  int _pendingOpsCount = 0;
  String _dailyReminderTime = '19:00';
  String? _lastSyncError;
  DateTime? _lastSyncAt;

  List<CategoryModel> _categories = [];
  List<CatalogProductModel> _catalogProducts = [];
  List<InventoryUnitModel> _units = [];
  List<ShoppingListModel> _shoppingLists = [];

  FoodRepository({
    required this.db,
    required this.grpc,
    required this.account,
    required this.notifications,
    FoodUpdates? updates,
    FoodPulseRecorder? pulse,
    String actionSigningKey = const String.fromEnvironment(
      'OXWALD_ACTION_SIGNING_KEY',
    ),
  }) : updates = updates ?? FoodUpdates.disabled(),
       _pulse = pulse ?? const NoopFoodPulse() {
    _quickActions = FoodQuickActions(
      isAvailable: () => _isAuthenticated && !_disposed,
      currentScope: () => db.currentScope,
      listExists: (listId) => _shoppingLists.any((list) => list.id == listId),
      addShoppingItem: addShoppingItem,
      openScanner: (request) {
        if (_disposed) return;
        _pendingScanRequest = request;
        _scanRequests.add(request);
      },
      signingKey: actionSigningKey,
    );
    account.addListener(_onAccountChanged);
    this.updates.addListener(notifyListeners);
  }

  Stream<FoodScanRequest> get scanRequests => _scanRequests.stream;
  FoodScanRequest? get pendingScanRequest => _pendingScanRequest;

  FoodScanRequest? takePendingScanRequest() {
    final request = _pendingScanRequest;
    _pendingScanRequest = null;
    return request;
  }

  Future<FoodQuickActionResult> handleActionUri(Uri uri) async {
    await _ensureContext();
    return _quickActions.handle(uri);
  }

  Future<FoodQuickActionResult> handleNotificationAction(
    proto.Notification notification,
    String buttonId,
  ) async {
    await _ensureContext();
    return _quickActions.handleNotification(notification, buttonId);
  }

  bool get initialized => _initialized;
  bool get isAuthenticated => _isAuthenticated;
  bool get isOfflineMode => _isOfflineMode;
  bool get isOnline => _isOnline;
  bool get isSyncing => _isSyncing;
  int get pendingOpsCount => _pendingOpsCount;
  String get dailyReminderTime => _dailyReminderTime;
  String? get lastSyncError => _lastSyncError;
  DateTime? get lastSyncAt => _lastSyncAt;
  FoodDataScope get selectedScope => db.currentScope;

  List<CategoryModel> get categories => List.unmodifiable(_categories);
  List<CatalogProductModel> get catalogProducts =>
      List.unmodifiable(_catalogProducts);
  List<InventoryUnitModel> get units => List.unmodifiable(_units);
  List<ShoppingListModel> get shoppingLists =>
      List.unmodifiable(_shoppingLists);

  List<ProductStack> get allStacks => ProductStack.groupUnits(_units);

  FoodDataScope get _requiredScope => !_isOfflineMode && account.isAuthenticated
      ? account.selectedScope
      : FoodDataScope.offline;

  void _onAccountChanged() {
    _isAuthenticated = account.isAuthenticated || _isOfflineMode;
    _isOnline = account.isOnline && !_isOfflineMode;
    final next = _requiredScope;
    if (next == db.currentScope) {
      notifyListeners();
      return;
    }
    final version = ++_contextVersion;
    _pendingScanRequest = null;
    _catalogProducts = [];
    _units = [];
    _shoppingLists = [];
    _pendingOpsCount = 0;
    _lastSyncError = null;
    notifyListeners();
    _contextWork = db.activateScope(next).then((_) async {
      if (version != _contextVersion) return;
      await _reloadFromLocalDb(version);
      notifyListeners();
    });
  }

  Future<void> _ensureContext() async {
    if (db.currentScope != _requiredScope) _onAccountChanged();
    await _contextWork;
  }

  Future<void> init() async {
    if (_initialized) return;
    await db.init();
    await grpc.init();
    await notifications.init();
    _dailyReminderTime = (await db.getMeta('daily_reminder_time')) ?? '19:00';
    _isOfflineMode = (await db.getMeta('offline_mode')) == 'true';
    await account.restore();
    await _ensureContext();
    await _reloadFromLocalDb();
    _initialized = true;
    notifyListeners();
    if (account.isOnline && !_isOfflineMode) unawaited(syncNow());
  }

  Future<void> _reloadFromLocalDb([int? expectedVersion]) async {
    final version = expectedVersion ?? _contextVersion;
    final categories = await db.getCategories();
    final products = await db.getCatalogProducts(limit: 500);
    final units = await db.getInventoryUnits(includeClosed: false);
    final lists = await db.getShoppingLists();
    final pending = await db.countPendingOps();
    if (version != _contextVersion) return;
    _categories = categories;
    _catalogProducts = products;
    _units = units;
    _shoppingLists = lists;
    _pendingOpsCount = pending;
    await _rescheduleNotifications();
  }

  Future<void> _rescheduleNotifications() async {
    await notifications.scheduleDailyExpirySummary(
      units: _units,
      timeHHMM: _dailyReminderTime,
    );
    await notifications.scheduleShoppingReminders(_shoppingLists);
  }

  // =========================================================================
  // Auth & Server Settings
  // =========================================================================

  Future<void> signIn({bool qrOnly = false}) async {
    await account.signIn(qrOnly: qrOnly);
    await _afterSignIn();
  }

  Future<void> signInWithPassword(
    String identifier,
    String password, {
    String? totp,
  }) async {
    await account.signInWithPassword(identifier, password, totp: totp);
    await _afterSignIn();
  }

  Future<void> signInWithPasskey({String? identifier}) async {
    await account.signInWithPasskey(identifier: identifier);
    await _afterSignIn();
  }

  Future<void> _afterSignIn() async {
    if (!account.isAuthenticated) return;
    _isOfflineMode = false;
    await db.setMeta('offline_mode', 'false');
    _onAccountChanged();
    await _ensureContext();
    if (account.isOnline) await syncNow();
  }

  void cancelSignIn() => account.cancelSignIn();

  Future<void> selectScope(FoodDataScope scope) async {
    await account.selectScope(scope);
    await _ensureContext();
    if (account.isOnline && !_isOfflineMode) await syncNow();
  }

  Future<void> refreshFamilies() => account.refreshFamilies();

  Future<void> continueOffline() async {
    _isOfflineMode = true;
    _isAuthenticated = true;
    _isOnline = false;
    await db.setMeta('offline_mode', 'true');
    _onAccountChanged();
    await _ensureContext();
    notifyListeners();
  }

  Future<void> logout() async {
    _isOfflineMode = false;
    await account.signOut();
    await db.setMeta('offline_mode', 'false');
    _onAccountChanged();
    await _ensureContext();
  }

  Future<void> setDailyReminderTime(String hhmm) async {
    _dailyReminderTime = hhmm;
    await db.setMeta('daily_reminder_time', hhmm);
    await _rescheduleNotifications();
    notifyListeners();
  }

  // =========================================================================
  // Sync & Outbox Flush
  // =========================================================================

  Future<void> setForeground(bool foreground) async {
    account.setForeground(foreground);
    _pulse.setForeground(foreground);
    if (foreground) await syncNow();
    unawaited(_flushPulse());
  }

  Future<void> _flushPulse() async {
    try {
      await _pulse.flush();
    } on Exception {
      // Telemetry transport failures must not affect Food sync or local actions.
    }
  }

  Future<void> syncNow() async {
    await _ensureContext();
    if (_isOfflineMode) return;
    // FoodAccount deduplicates this with foreground, reconnect and RPC retries.
    await account.refresh();
    await _ensureContext();
    if (!account.isOnline || _isOfflineMode) return;
    final version = _contextVersion;
    final scope = db.currentScope;
    if (_isSyncing && _syncVersion == version && _syncScope == scope) return;
    _isSyncing = true;
    _syncVersion = version;
    _syncScope = scope;
    _lastSyncError = null;
    notifyListeners();

    try {
      await _flushPendingOps(expectedVersion: version, expectedScope: scope);
      if (!_contextIsCurrent(version, scope)) return;
      final snap = await grpc.syncSnapshot(
        pb.SyncSnapshotRequest(sinceUnix: Int64.ZERO, scope: scope.toProto()),
      );
      if (!_contextIsCurrent(version, scope)) return;

      if (snap.categories.isNotEmpty) {
        await db.upsertCategories(
          snap.categories.map(CategoryModel.fromProto).toList(),
        );
        if (!_contextIsCurrent(version, scope)) return;
      }
      if (snap.catalogProducts.isNotEmpty) {
        await db.upsertProducts(
          snap.catalogProducts.map(CatalogProductModel.fromProto).toList(),
        );
        if (!_contextIsCurrent(version, scope)) return;
      }
      if (snap.units.isNotEmpty) {
        await db.upsertUnits(
          snap.units.map(InventoryUnitModel.fromProto).toList(),
        );
        if (!_contextIsCurrent(version, scope)) return;
      }
      for (final list in snap.shoppingLists) {
        await db.upsertShoppingList(
          ShoppingListModel.fromProto(list),
          syncItems: true,
        );
        if (!_contextIsCurrent(version, scope)) return;
      }

      _isOnline = true;
      _lastSyncAt = DateTime.now();
      await db.setMeta('last_sync_unix', snap.serverTimeUnix.toString());
      if (!_contextIsCurrent(version, scope)) return;
      await _reloadFromLocalDb(version);
    } catch (e) {
      if (_contextIsCurrent(version, scope)) {
        _isOnline = false;
        _lastSyncError = e.toString();
      }
    } finally {
      if (_syncVersion == version && _syncScope == scope) {
        _isSyncing = false;
        _syncVersion = null;
        _syncScope = null;
        notifyListeners();
      }
    }
  }

  bool _contextIsCurrent(int version, FoodDataScope scope) =>
      !_disposed && version == _contextVersion && scope == db.currentScope;

  void _requireCurrentContext(int version, FoodDataScope scope) {
    if (!_contextIsCurrent(version, scope)) {
      throw const FoodActionException('scope_mismatch');
    }
  }

  Future<void> _flushPendingOps({
    int? expectedVersion,
    FoodDataScope? expectedScope,
  }) {
    final version = expectedVersion ?? _contextVersion;
    final scope = expectedScope ?? db.currentScope;
    final inFlight = _pendingOpsFlush;
    if (inFlight != null &&
        inFlight.version == version &&
        inFlight.scope == scope) {
      inFlight.requested = true;
      return inFlight.future;
    }

    // A blocked RPC belongs to its original context and must not hold the next outbox.
    final worker = _PendingOpsFlush(version, scope);
    _pendingOpsFlush = worker;
    worker.future = _flushPendingOpsWorker(worker);
    return worker.future;
  }

  Future<void> _flushPendingOpsWorker(_PendingOpsFlush worker) async {
    final version = worker.version;
    final scope = worker.scope;
    try {
      while (true) {
        worker.requested = false;
        if (!await _flushPendingOpsInternal(version, scope)) return;
        if (!_contextIsCurrent(version, scope)) return;
        final count = await db.countPendingOps();
        if (!_contextIsCurrent(version, scope)) return;
        _pendingOpsCount = count;
        if (!worker.requested) return;
      }
    } finally {
      if (identical(_pendingOpsFlush, worker)) _pendingOpsFlush = null;
    }
  }

  void _requirePayloadScope(Map<String, dynamic> data, FoodDataScope expected) {
    final scope = data['scope'];
    if (scope is! Map ||
        scope['account_id'] != expected.accountId ||
        scope['type'] != expected.toPayload()['type'] ||
        scope['scope_id'] != expected.scopeId) {
      throw StateError('Pending operation belongs to another Food data scope');
    }
  }

  Future<bool> _flushPendingOpsInternal(
    int version,
    FoodDataScope scope,
  ) async {
    while (_contextIsCurrent(version, scope)) {
      if (!account.isOnline || _isOfflineMode) return false;
      final ops = await db.getPendingOps();
      if (!_contextIsCurrent(version, scope)) return false;
      if (ops.isEmpty) return true;
      for (final op in ops) {
        final data = jsonDecode(op.payloadJson) as Map<String, dynamic>;
        _requirePayloadScope(data, scope);
        if (!_contextIsCurrent(version, scope) ||
            !account.isOnline ||
            _isOfflineMode) {
          return false;
        }
        switch (op.opType) {
          case 'add_unit':
            await grpc.addUnits(
              pb.AddUnitsRequest(
                scope: scope.toProto(),
                units: [
                  pb.AddUnitInput(
                    clientUnitId: data['id'] as String,
                    productId: data['product_id'] as String,
                    storageZone: StorageZoneType.fromDb(
                      data['storage_zone'] as String?,
                    ).toProto(),
                    weightGrams: (data['weight_grams'] as int?) ?? 0,
                    quantityLabel: (data['quantity_label'] as String?) ?? '',
                    serialCode: (data['serial_code'] as String?) ?? '',
                    hasChestnyZnak:
                        (data['has_chestny_znak'] as bool?) ?? false,
                    sealedExpiresAtUnix: Int64(
                      (data['sealed_expires_at_unix'] as int?) ?? 0,
                    ),
                    afterOpenHours: (data['after_open_hours'] as int?) ?? 72,
                  ),
                ],
              ),
            );
          case 'open_unit':
            await grpc.openUnit(
              pb.OpenUnitRequest(
                scope: scope.toProto(),
                unitId: data['unit_id'] as String,
                overrideAfterOpenHours:
                    (data['override_after_open_hours'] as int?) ?? 0,
              ),
            );
          case 'unopen_unit':
            await grpc.unopenUnit(
              pb.UnopenUnitRequest(
                scope: scope.toProto(),
                unitId: data['unit_id'] as String,
              ),
            );
          case 'complete_unit':
            await grpc.completeUnit(
              pb.CompleteUnitRequest(
                scope: scope.toProto(),
                unitId: data['unit_id'] as String,
                targetStatus: UnitStatusType.fromDb(
                  data['target_status'] as String?,
                ).toProto(),
              ),
            );
          case 'restore_unit':
            await grpc.restoreUnit(
              pb.RestoreUnitRequest(
                scope: scope.toProto(),
                unitId: data['unit_id'] as String,
              ),
            );
          case 'move_zone':
            await grpc.moveToZone(
              pb.MoveToZoneRequest(
                scope: scope.toProto(),
                unitId: data['unit_id'] as String,
                targetZone: StorageZoneType.fromDb(
                  data['target_zone'] as String?,
                ).toProto(),
                forceFreeze: (data['force_freeze'] as bool?) ?? false,
              ),
            );
          case 'update_unit':
            await grpc.updateUnit(
              pb.UpdateUnitRequest(
                scope: scope.toProto(),
                unitId: data['unit_id'] as String,
                sealedExpiresAtUnix: Int64(
                  (data['sealed_expires_at_unix'] as int?) ?? 0,
                ),
                quantityLabel: (data['quantity_label'] as String?) ?? '',
              ),
            );
          case 'bind_weighted':
            await grpc.bindWeightedCode(
              pb.BindWeightedCodeRequest(
                pluPrefix: data['plu_prefix'] as String,
                productId: data['product_id'] as String,
                storeHint: (data['store_hint'] as String?) ?? '',
              ),
            );
          case 'create_product':
            final localProductId = data['id'] as String;
            final response = await grpc.upsertCatalogProduct(
              pb.UpsertCatalogProductRequest(
                gtin: data['gtin'] as String? ?? '',
                isWeighted: data['is_weighted'] as bool? ?? false,
                title: data['title'] as String,
                variety: data['variety'] as String? ?? '',
                brand: data['brand'] as String? ?? '',
                categoryId: data['category_id'] as String? ?? '',
                customAfterOpenHours: data['after_open_hours'] as int? ?? 72,
              ),
            );
            if (!_contextIsCurrent(version, scope)) return false;
            await db.remapCreatedProduct(
              localProductId: localProductId,
              serverProduct: CatalogProductModel.fromProto(response),
            );
          case 'upsert_product':
            final productId = data['id'] as String;
            final title = data['title'] as String;
            final response = await grpc.upsertCatalogProduct(
              pb.UpsertCatalogProductRequest(id: productId, title: title),
            );
            if (!_contextIsCurrent(version, scope)) return false;
            if (response.id != productId) {
              throw StateError('Server changed product identity during rename');
            }
            final current = await db.getProductById(productId);
            if (!_contextIsCurrent(version, scope)) return false;
            if (current != null && current.title != title) break;
            await db.upsertProduct(CatalogProductModel.fromProto(response));
          case 'upsert_list':
            await grpc.upsertShoppingList(
              pb.UpsertShoppingListRequest(
                scope: scope.toProto(),
                id: data['id'] as String,
                title: data['title'] as String,
                reminderDaysMask: (data['reminder_days_mask'] as int?) ?? 64,
                reminderTime: (data['reminder_time'] as String?) ?? '11:00',
              ),
            );
          case 'delete_list':
            await grpc.deleteShoppingList(data['id'] as String);
          case 'upsert_item':
            await grpc.upsertShoppingItem(
              pb.UpsertShoppingItemRequest(
                scope: scope.toProto(),
                id: data['id'] as String,
                listId: data['list_id'] as String,
                title: data['title'] as String,
                quantityLabel: (data['quantity_label'] as String?) ?? '',
              ),
            );
          case 'toggle_item':
            await grpc.toggleShoppingItem(
              pb.ToggleShoppingItemRequest(
                scope: scope.toProto(),
                itemId: data['item_id'] as String,
                isChecked: (data['is_checked'] as bool?) ?? false,
              ),
            );
          case 'delete_item':
            await grpc.deleteShoppingItem(data['item_id'] as String);
          case 'uncheck_all':
            await grpc.uncheckAllItems(data['list_id'] as String);
          default:
            throw StateError('Unsupported pending operation: ${op.opType}');
        }
        if (!_contextIsCurrent(version, scope)) return false;
        if (op.id != null) await db.removePendingOp(op.id!);
        if (!_contextIsCurrent(version, scope)) return false;
        if (op.opType == 'create_product') break;
      }
    }
    return false;
  }

  Future<void> _trySyncOrQueue(
    String opType,
    Map<String, dynamic> payload, {
    int? expectedVersion,
    FoodDataScope? expectedScope,
  }) async {
    await _ensureContext();
    if (expectedVersion != null && expectedScope != null) {
      _requireCurrentContext(expectedVersion, expectedScope);
    }
    await db.enqueuePendingOp(
      opType,
      jsonEncode(payload),
      expectedScope: expectedScope,
    );
    if (expectedVersion != null && expectedScope != null) {
      _requireCurrentContext(expectedVersion, expectedScope);
    }
    _pendingOpsCount = await db.countPendingOps();
    notifyListeners();
    _schedulePendingOpsFlush();
  }

  void _schedulePendingOpsFlush() {
    if (account.isOnline && !_isOfflineMode) {
      unawaited(_flushPendingOpsInBackground());
    }
  }

  Future<void> _flushPendingOpsInBackground() async {
    await _ensureContext();
    final version = _contextVersion;
    final scope = db.currentScope;
    try {
      await _flushPendingOps(expectedVersion: version, expectedScope: scope);
      if (!_contextIsCurrent(version, scope)) return;
      await _reloadFromLocalDb(version);
      if (!_contextIsCurrent(version, scope)) return;
      _isOnline = true;
      _lastSyncError = null;
    } catch (e) {
      if (_contextIsCurrent(version, scope)) {
        _isOnline = false;
        _lastSyncError = e.toString();
      }
    }
    if (_contextIsCurrent(version, scope)) notifyListeners();
  }

  // =========================================================================
  // Scanner & Catalog
  // =========================================================================

  Future<ScanResolutionModel> resolveScan(
    String rawCode, {
    String expectedGtin = '',
    String? clientEventId,
  }) async {
    await _ensureContext();
    final scope = db.currentScope;
    final result = await _resolveScan(rawCode, expectedGtin: expectedGtin);
    await _pulse.recordCount(
      FoodPulseMetrics.scansCompleted,
      scope: scope,
      eventId: clientEventId,
    );
    return result;
  }

  Future<ScanResolutionModel> _resolveScan(
    String rawCode, {
    String expectedGtin = '',
  }) async {
    await _ensureContext();
    final version = _contextVersion;
    final scope = db.currentScope;
    final localParsed = BarcodeParser.parse(rawCode);

    // 1. Try server gRPC when authenticated & not strictly offline
    if (account.isOnline && !_isOfflineMode) {
      try {
        final hint = switch (localParsed.type) {
          ParsedBarcodeType.chestnyZnak =>
            pb.ScanCodeType.SCAN_CODE_TYPE_CHESTNY_ZNAK,
          ParsedBarcodeType.weightedStore =>
            pb.ScanCodeType.SCAN_CODE_TYPE_WEIGHTED_STORE,
          ParsedBarcodeType.ean => pb.ScanCodeType.SCAN_CODE_TYPE_EAN,
          ParsedBarcodeType.unknown =>
            pb.ScanCodeType.SCAN_CODE_TYPE_UNSPECIFIED,
        };
        final resp = await grpc.resolveScan(
          pb.ResolveScanRequest(
            rawCode: rawCode,
            codeTypeHint: hint,
            expectedGtin: expectedGtin,
          ),
        );
        if (!_contextIsCurrent(version, scope)) {
          return await _resolveScanLocally(localParsed);
        }
        final resolved = ScanResolutionModel.fromProto(resp);
        if (resolved.product != null) {
          await db.upsertProduct(resolved.product!);
          if (!_contextIsCurrent(version, scope)) {
            return await _resolveScanLocally(localParsed);
          }
          _catalogProducts = await db.getCatalogProducts(limit: 500);
        }
        if (!_contextIsCurrent(version, scope)) {
          return await _resolveScanLocally(localParsed);
        }
        _isOnline = true;
        notifyListeners();
        return resolved;
      } catch (_) {
        if (_contextIsCurrent(version, scope)) {
          _isOnline = false;
          notifyListeners();
        }
      }
    }

    // 2. 100% offline local resolution via BarcodeParser + SQLite
    return await _resolveScanLocally(localParsed);
  }

  Future<ScanResolutionModel> _resolveScanLocally(ParsedBarcode parsed) async {
    final now = DateTime.now();

    if (parsed.isWeightedStore && parsed.weightedPluPrefix != null) {
      final bound = await db.getProductByWeightedPlu(parsed.weightedPluPrefix!);
      if (bound != null) {
        final days = bound.shelfDaysForZone(bound.defaultZone);
        return ScanResolutionModel(
          detectedType: pb.ScanCodeType.SCAN_CODE_TYPE_WEIGHTED_STORE,
          foundInCatalog: true,
          product: bound,
          extractedGtin: parsed.gtin ?? '',
          weightGrams: parsed.weightGrams ?? 0,
          weightedPluPrefix: parsed.weightedPluPrefix!,
          needsManualExpiry: false,
          suggestedExpiresAt: now.add(Duration(days: days)),
          expirySource: 'AUTO_CATEGORY',
          suggestedZone: bound.defaultZone,
        );
      }
      return ScanResolutionModel(
        detectedType: pb.ScanCodeType.SCAN_CODE_TYPE_WEIGHTED_STORE,
        foundInCatalog: false,
        extractedGtin: parsed.gtin ?? '',
        weightGrams: parsed.weightGrams ?? 0,
        weightedPluPrefix: parsed.weightedPluPrefix!,
        needsManualExpiry: false,
        suggestedZone: StorageZoneType.fridge,
        warningMessage:
            'Весовой штрихкод не привязан — выберите продукт один раз',
      );
    }

    final lookupKey = parsed.ean13 ?? parsed.gtin ?? parsed.rawCode;
    final product = await db.getProductByGtin(lookupKey);

    if (parsed.isChestnyZnak) {
      final hasDate = parsed.expiresAt != null;
      return ScanResolutionModel(
        detectedType: pb.ScanCodeType.SCAN_CODE_TYPE_CHESTNY_ZNAK,
        foundInCatalog: product != null,
        product: product,
        needsChestnyZnak: false,
        chestnyZnakVerified: true,
        extractedGtin: parsed.gtin ?? '',
        serialCode: parsed.serialCode ?? '',
        weightGrams: parsed.weightGrams ?? 0,
        needsManualExpiry: !hasDate,
        suggestedExpiresAt:
            parsed.expiresAt ??
            (product != null
                ? now.add(
                    Duration(
                      days: product.shelfDaysForZone(product.defaultZone),
                    ),
                  )
                : null),
        expirySource: hasDate ? 'CHESTNY_ZNAK_GS1' : 'MANUAL_REQUIRED',
        suggestedZone: product?.defaultZone ?? StorageZoneType.fridge,
      );
    }

    if (product != null) {
      final autoExpiry =
          product.expiryPolicy == ExpiryPolicyType.autoByCategory;
      return ScanResolutionModel(
        detectedType: pb.ScanCodeType.SCAN_CODE_TYPE_EAN,
        foundInCatalog: true,
        product: product,
        needsChestnyZnak: product.requiresChestnyZnak,
        extractedGtin: parsed.ean13 ?? parsed.gtin ?? '',
        needsManualExpiry: !autoExpiry,
        suggestedExpiresAt: now.add(
          Duration(days: product.shelfDaysForZone(product.defaultZone)),
        ),
        expirySource: autoExpiry ? 'AUTO_CATEGORY' : 'MANUAL_REQUIRED',
        suggestedZone: product.defaultZone,
      );
    }

    return ScanResolutionModel(
      detectedType: pb.ScanCodeType.SCAN_CODE_TYPE_EAN,
      foundInCatalog: false,
      extractedGtin: parsed.ean13 ?? parsed.gtin ?? parsed.rawCode,
      needsManualExpiry: true,
      suggestedZone: StorageZoneType.fridge,
      warningMessage: 'Продукт не найден локально — можно создать за 5 секунд',
    );
  }

  Future<CatalogProductModel?> bindWeightedCode({
    required String pluPrefix,
    required String productId,
    String storeHint = '',
  }) async {
    await _ensureContext();
    final canonicalId = await db.bindWeightedCode(
      pluPrefix,
      productId,
      storeHint: storeHint,
    );
    await _trySyncOrQueue('bind_weighted', {
      'plu_prefix': pluPrefix,
      'product_id': canonicalId,
      'store_hint': storeHint,
    });
    return db.getProductById(canonicalId);
  }

  Future<CatalogProductModel> createLocalProduct({
    required String title,
    String gtin = '',
    String brand = '',
    String variety = '',
    bool isWeighted = false,
    required CategoryModel category,
  }) async {
    await _ensureContext();
    final prod = CatalogProductModel(
      id: 'prod-${_uuid.v4()}',
      gtin: gtin,
      isWeighted: isWeighted,
      title: title.trim(),
      variety: variety.trim(),
      brand: brand.trim(),
      categoryId: category.id,
      categoryTitleRu: category.titleRu,
      requiresChestnyZnak: category.requiresChestnyZnak,
      expiryPolicy: category.expiryPolicy,
      freezePolicy: category.freezePolicy,
      freezeNoteRu: category.freezeNoteRu,
      shelfDaysFridge: category.shelfDaysFridge,
      shelfDaysPantry: category.shelfDaysPantry,
      shelfDaysFreezer: category.shelfDaysFreezer,
      afterOpenHours: category.afterOpenHours,
      iconKey: category.iconKey,
      defaultZone: category.defaultZone,
      source: 'user',
    );
    await db.upsertProduct(prod);
    _catalogProducts = await db.getCatalogProducts(limit: 500);
    notifyListeners();

    await _trySyncOrQueue('create_product', {
      'id': prod.id,
      'gtin': prod.gtin,
      'is_weighted': prod.isWeighted,
      'title': prod.title,
      'variety': prod.variety,
      'brand': prod.brand,
      'category_id': prod.categoryId,
      'after_open_hours': prod.afterOpenHours,
    });
    return prod;
  }

  Future<CatalogProductModel> renameProduct({
    required String productId,
    required String title,
  }) async {
    await _ensureContext();
    final id = productId.trim();
    final normalizedTitle = title.trim();
    if (id.isEmpty) throw ArgumentError.value(productId, 'productId');
    if (normalizedTitle.isEmpty) {
      throw ArgumentError.value(title, 'title', 'Title is required');
    }
    if (!RegExp(r'\p{L}', unicode: true).hasMatch(normalizedTitle)) {
      throw ArgumentError.value(title, 'title', 'Title must contain letters');
    }

    final updated = await db.renameProductAndEnqueue(
      productId: id,
      title: normalizedTitle,
      payloadJson: jsonEncode({'id': id, 'title': normalizedTitle}),
    );
    if (updated == null) {
      throw StateError('Product not found: $id');
    }

    await _reloadFromLocalDb();
    notifyListeners();
    _schedulePendingOpsFlush();
    return updated;
  }

  Future<List<CatalogProductModel>> searchWeightedCatalog(String query) async {
    await _ensureContext();
    return db.getCatalogProducts(weightedOnly: true, query: query, limit: 100);
  }

  // =========================================================================
  // Inventory Operations (Instant SQLite + Outbox Sync)
  // =========================================================================

  Future<InventoryUnitModel> addUnit({
    required CatalogProductModel product,
    required StorageZoneType storageZone,
    required DateTime sealedExpiresAt,
    int weightGrams = 0,
    String quantityLabel = '',
    String serialCode = '',
    bool hasChestnyZnak = false,
    int? afterOpenHours,
  }) async {
    await _ensureContext();
    final units = await addUnits([
      LocalUnitInput(
        product: product,
        storageZone: storageZone,
        sealedExpiresAt: sealedExpiresAt,
        weightGrams: weightGrams,
        quantityLabel: quantityLabel,
        serialCode: serialCode,
        hasChestnyZnak: hasChestnyZnak,
        afterOpenHours: afterOpenHours,
      ),
    ]);
    return units.single;
  }

  Future<List<InventoryUnitModel>> addUnits(List<LocalUnitInput> inputs) async {
    await _ensureContext();
    if (inputs.isEmpty) return const [];

    final now = DateTime.now();
    final units = inputs.map((input) {
      final product = input.product;
      return InventoryUnitModel(
        id: _uuid.v4(),
        productId: product.id,
        product: product,
        storageZone: input.storageZone,
        weightGrams: input.weightGrams,
        quantityLabel: input.quantityLabel.isNotEmpty
            ? input.quantityLabel
            : (input.weightGrams > 0 ? '${input.weightGrams} г' : '1 шт'),
        serialCode: input.serialCode,
        hasChestnyZnak: input.hasChestnyZnak,
        addedAt: now,
        sealedExpiresAt: input.sealedExpiresAt,
        isOpened: false,
        afterOpenHours: input.afterOpenHours ?? product.afterOpenHours,
        effectiveExpiresAt: input.sealedExpiresAt,
        status: UnitStatusType.inStock,
        updatedAt: now,
      );
    }).toList();
    final payloads = units
        .map((unit) => jsonEncode(_addUnitPayload(unit)))
        .toList();

    final canonicalUnits = await db.addUnitsWithPendingOps(
      units: units,
      payloadJsons: payloads,
    );
    await _reloadFromLocalDb();
    notifyListeners();
    _schedulePendingOpsFlush();
    return canonicalUnits;
  }

  Map<String, dynamic> _addUnitPayload(InventoryUnitModel unit) => {
    'id': unit.id,
    'product_id': unit.productId,
    'storage_zone': unit.storageZone.dbValue,
    'weight_grams': unit.weightGrams,
    'quantity_label': unit.quantityLabel,
    'serial_code': unit.serialCode,
    'has_chestny_znak': unit.hasChestnyZnak,
    'sealed_expires_at_unix':
        unit.sealedExpiresAt.millisecondsSinceEpoch ~/ 1000,
    'after_open_hours': unit.afterOpenHours,
  };

  Future<InventoryUnitModel?> openUnit(
    InventoryUnitModel unit, {
    int? overrideAfterOpenHours,
  }) async {
    await _ensureContext();
    final now = DateTime.now();
    final updated = unit.copyWith(
      isOpened: true,
      openedAt: now,
      afterOpenHours: overrideAfterOpenHours ?? unit.afterOpenHours,
      updatedAt: now,
    );
    await db.upsertUnit(updated);
    await _reloadFromLocalDb();
    notifyListeners();

    await _trySyncOrQueue('open_unit', {
      'unit_id': updated.id,
      'override_after_open_hours': overrideAfterOpenHours ?? 0,
    });
    return updated;
  }

  Future<InventoryUnitModel?> unopenUnit(InventoryUnitModel unit) async {
    await _ensureContext();
    final now = DateTime.now();
    final updated = unit.copyWith(
      isOpened: false,
      clearOpenedAt: true,
      effectiveExpiresAt: unit.sealedExpiresAt,
      updatedAt: now,
    );
    await db.upsertUnit(updated);
    await _reloadFromLocalDb();
    notifyListeners();

    await _trySyncOrQueue('unopen_unit', {'unit_id': updated.id});
    return updated;
  }

  Future<InventoryUnitModel?> completeUnit(
    InventoryUnitModel unit, {
    UnitStatusType targetStatus = UnitStatusType.consumed,
    String? clientEventId,
  }) async {
    await _ensureContext();
    final scope = db.currentScope;
    final isTransition = unit.status != targetStatus;
    final now = DateTime.now();
    final updated = unit.copyWith(
      status: targetStatus,
      closedAt: now,
      updatedAt: now,
    );
    await db.upsertUnit(updated);
    await _reloadFromLocalDb();
    notifyListeners();

    await _trySyncOrQueue('complete_unit', {
      'unit_id': updated.id,
      'target_status': targetStatus.name,
    });
    if (isTransition &&
        (targetStatus == UnitStatusType.consumed ||
            targetStatus == UnitStatusType.discarded)) {
      await _pulse.recordCount(
        targetStatus == UnitStatusType.consumed
            ? FoodPulseMetrics.unitsConsumed
            : FoodPulseMetrics.unitsWasted,
        scope: scope,
        eventId: clientEventId,
      );
    }
    return updated;
  }

  Future<InventoryUnitModel?> restoreUnit(InventoryUnitModel unit) async {
    await _ensureContext();
    final now = DateTime.now();
    final updated = unit.copyWith(
      status: UnitStatusType.inStock,
      clearClosedAt: true,
      updatedAt: now,
    );
    await db.upsertUnit(updated);
    await _reloadFromLocalDb();
    notifyListeners();

    await _trySyncOrQueue('restore_unit', {'unit_id': updated.id});
    return updated;
  }

  Future<FreezeEvaluation> moveUnitToZone(
    InventoryUnitModel unit,
    StorageZoneType targetZone, {
    bool forceFreeze = false,
  }) async {
    await _ensureContext();
    if (targetZone == StorageZoneType.freezer) {
      final eval = FreezeEvaluation.evaluate(
        unit.product.freezePolicy,
        customNote: unit.product.freezeNoteRu,
        forceFreeze: forceFreeze,
      );
      if (!eval.canMoveImmediately) {
        return eval;
      }

      final now = DateTime.now();
      final freezerDays = unit.product.shelfDaysFreezer > 0
          ? unit.product.shelfDaysFreezer
          : 90;
      final extendedExpiry = now.add(Duration(days: freezerDays));
      final updated = unit.copyWith(
        storageZone: StorageZoneType.freezer,
        sealedExpiresAt: extendedExpiry,
        isOpened: false,
        clearOpenedAt: true,
        effectiveExpiresAt: extendedExpiry,
        updatedAt: now,
      );
      await db.upsertUnit(updated);
      await _reloadFromLocalDb();
      notifyListeners();

      await _trySyncOrQueue('move_zone', {
        'unit_id': updated.id,
        'target_zone': StorageZoneType.freezer.dbValue,
        'force_freeze': forceFreeze,
      });
      return eval;
    }

    final now = DateTime.now();
    final updated = unit.copyWith(storageZone: targetZone, updatedAt: now);
    await db.upsertUnit(updated);
    await _reloadFromLocalDb();
    notifyListeners();

    await _trySyncOrQueue('move_zone', {
      'unit_id': updated.id,
      'target_zone': targetZone.dbValue,
      'force_freeze': false,
    });

    return FreezeEvaluation(
      canMoveImmediately: true,
      requiresConfirmation: false,
      isForbidden: false,
      messageRu: 'Перемещено в «${targetZone.titleRu}».',
    );
  }

  Future<void> updateUnitExpiry(
    InventoryUnitModel unit,
    DateTime newSealedExpiry,
  ) async {
    final updated = unit.copyWith(
      sealedExpiresAt: newSealedExpiry,
      updatedAt: DateTime.now(),
    );
    await db.upsertUnit(updated);
    await _reloadFromLocalDb();
    notifyListeners();

    await _trySyncOrQueue('update_unit', {
      'unit_id': updated.id,
      'sealed_expires_at_unix': newSealedExpiry.millisecondsSinceEpoch ~/ 1000,
      'quantity_label': updated.quantityLabel,
    });
  }

  // =========================================================================
  // Shopping Lists & Items
  // =========================================================================

  Future<ShoppingListModel> upsertShoppingList({
    String? id,
    required String title,
    int reminderDaysMask = 64,
    String reminderTime = '11:00',
  }) async {
    await _ensureContext();
    final existing = id != null
        ? _shoppingLists.where((l) => l.id == id).firstOrNull
        : null;
    final list = ShoppingListModel(
      id: existing?.id ?? _uuid.v4(),
      title: title.trim(),
      shareToken: existing?.shareToken ?? '',
      shareUrl: existing?.shareUrl ?? '',
      shareEditable: existing?.shareEditable ?? true,
      reminderDaysMask: reminderDaysMask,
      reminderTime: reminderTime,
      items: existing?.items ?? const [],
      updatedAt: DateTime.now(),
    );

    await db.upsertShoppingList(list, syncItems: false);
    await _reloadFromLocalDb();
    notifyListeners();

    await _trySyncOrQueue('upsert_list', {
      'id': list.id,
      'title': list.title,
      'reminder_days_mask': list.reminderDaysMask,
      'reminder_time': list.reminderTime,
    });

    return list;
  }

  Future<void> deleteShoppingList(String listId) async {
    await _ensureContext();
    await db.deleteShoppingList(listId);
    await _reloadFromLocalDb();
    notifyListeners();
    await _trySyncOrQueue('delete_list', {'id': listId});
  }

  Future<ShoppingItemModel> addShoppingItem({
    required String listId,
    required String title,
    String quantityLabel = '',
  }) async {
    await _ensureContext();
    final expectedVersion = _contextVersion;
    final expectedScope = db.currentScope;
    final list = _shoppingLists.where((l) => l.id == listId).firstOrNull;
    final nextOrder = (list?.items.length ?? 0) + 1;
    final item = ShoppingItemModel(
      id: _uuid.v4(),
      listId: listId,
      title: title.trim(),
      quantityLabel: quantityLabel.trim(),
      isChecked: false,
      sortOrder: nextOrder,
      updatedAt: DateTime.now(),
    );
    _requireCurrentContext(expectedVersion, expectedScope);
    await db.upsertShoppingItem(item, expectedScope: expectedScope);
    _requireCurrentContext(expectedVersion, expectedScope);
    await _reloadFromLocalDb(expectedVersion);
    _requireCurrentContext(expectedVersion, expectedScope);
    notifyListeners();

    await _trySyncOrQueue(
      'upsert_item',
      {
        'id': item.id,
        'list_id': item.listId,
        'title': item.title,
        'quantity_label': item.quantityLabel,
      },
      expectedVersion: expectedVersion,
      expectedScope: expectedScope,
    );
    return item;
  }

  Future<void> toggleShoppingItem(ShoppingItemModel item) async {
    await _ensureContext();
    final updated = item.copyWith(
      isChecked: !item.isChecked,
      updatedAt: DateTime.now(),
    );
    await db.upsertShoppingItem(updated);
    await _reloadFromLocalDb();
    notifyListeners();

    await _trySyncOrQueue('toggle_item', {
      'item_id': updated.id,
      'is_checked': updated.isChecked,
    });
  }

  Future<void> deleteShoppingItem(String itemId) async {
    await _ensureContext();
    await db.deleteShoppingItem(itemId);
    await _reloadFromLocalDb();
    notifyListeners();
    await _trySyncOrQueue('delete_item', {'item_id': itemId});
  }

  Future<void> uncheckAllItems(String listId) async {
    await _ensureContext();
    await db.uncheckAllShoppingItems(listId);
    await _reloadFromLocalDb();
    notifyListeners();
    await _trySyncOrQueue('uncheck_all', {'list_id': listId});
  }

  Future<ShoppingListModel?> enableShareLink(
    ShoppingListModel list, {
    bool editable = true,
    bool regenerate = false,
  }) async {
    await _ensureContext();
    final version = _contextVersion;
    final scope = db.currentScope;
    String token = list.shareToken;
    String url = list.shareUrl;

    if (account.isOnline && !_isOfflineMode) {
      try {
        final res = await grpc.enableShareLink(
          pb.EnableShareLinkRequest(
            listId: list.id,
            editable: editable,
            regenerate: regenerate,
          ),
        );
        if (!_contextIsCurrent(version, scope)) return null;
        token = res.shareToken;
        url = res.shareUrl;
        _isOnline = true;
      } catch (_) {
        if (_contextIsCurrent(version, scope)) _isOnline = false;
      }
    }

    if (token.isEmpty || regenerate) {
      token = _uuid.v4().replaceAll('-', '').substring(0, 12);
      url = 'https://${grpc.host}/food/s/$token';
    }

    final updated = list.copyWith(
      shareToken: token,
      shareUrl: url,
      shareEditable: editable,
      updatedAt: DateTime.now(),
    );
    await db.upsertShoppingList(updated, syncItems: false);
    await _reloadFromLocalDb();
    notifyListeners();
    return updated;
  }

  Future<void> revokeShareLink(ShoppingListModel list) async {
    await _ensureContext();
    final version = _contextVersion;
    final scope = db.currentScope;
    if (account.isOnline && !_isOfflineMode) {
      try {
        await grpc.revokeShareLink(list.id);
      } catch (_) {}
    }
    if (!_contextIsCurrent(version, scope)) return;
    final updated = list.copyWith(
      shareToken: '',
      shareUrl: '',
      updatedAt: DateTime.now(),
    );
    await db.upsertShoppingList(updated, syncItems: false);
    if (!_contextIsCurrent(version, scope)) return;
    await _reloadFromLocalDb(version);
    if (!_contextIsCurrent(version, scope)) return;
    notifyListeners();
  }

  @override
  void notifyListeners() {
    if (!_disposed) super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    account.removeListener(_onAccountChanged);
    updates.removeListener(notifyListeners);
    updates.dispose();
    unawaited(_scanRequests.close());
    unawaited(_closePulse());
    super.dispose();
  }

  Future<void> _closePulse() async {
    try {
      await _pulse.close();
    } on Exception {
      // Disposal must complete even when the telemetry transport is unavailable.
    }
  }
}
