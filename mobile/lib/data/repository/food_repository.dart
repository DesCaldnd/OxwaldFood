import 'dart:convert';

import 'package:fixnum/fixnum.dart';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/core/parsers/barcode_parser.dart';
import 'package:oxwaldfood/data/local/local_db.dart';
import 'package:oxwaldfood/data/remote/grpc_client.dart';
import 'package:oxwaldfood/gen/oxwaldfood/v1/oxwaldfood.pb.dart' as pb;
import 'package:oxwaldfood/services/notification_service.dart';

class FoodRepository extends ChangeNotifier {
  final LocalDb db;
  final OxwaldGrpcClient grpc;
  final NotificationService notifications;
  final Uuid _uuid = const Uuid();

  bool _initialized = false;
  bool _isAuthenticated = false;
  bool _isOfflineMode = false;
  bool _isOnline = false;
  bool _isSyncing = false;
  int _pendingOpsCount = 0;
  String _dailyReminderTime = '19:00';
  String? _lastSyncError;
  DateTime? _lastSyncAt;

  List<CategoryModel> _categories = [];
  List<CatalogProductModel> _catalogProducts = [];
  List<InventoryUnitModel> _units = [];
  List<ShoppingListModel> _shoppingLists = [];
  List<DeviceInfoModel> _devices = [];

  FoodRepository({
    required this.db,
    required this.grpc,
    required this.notifications,
  });

  bool get initialized => _initialized;
  bool get isAuthenticated => _isAuthenticated;
  bool get isOfflineMode => _isOfflineMode;
  bool get isOnline => _isOnline;
  bool get isSyncing => _isSyncing;
  int get pendingOpsCount => _pendingOpsCount;
  String get dailyReminderTime => _dailyReminderTime;
  String? get lastSyncError => _lastSyncError;
  DateTime? get lastSyncAt => _lastSyncAt;

  List<CategoryModel> get categories => List.unmodifiable(_categories);
  List<CatalogProductModel> get catalogProducts => List.unmodifiable(_catalogProducts);
  List<InventoryUnitModel> get units => List.unmodifiable(_units);
  List<ShoppingListModel> get shoppingLists => List.unmodifiable(_shoppingLists);
  List<DeviceInfoModel> get devices => List.unmodifiable(_devices);

  List<ProductStack> get allStacks => ProductStack.groupUnits(_units);

  Future<void> init() async {
    if (_initialized) return;
    await db.init();
    await grpc.init();
    await notifications.init();

    _dailyReminderTime = (await db.getMeta('daily_reminder_time')) ?? '19:00';
    _isOfflineMode = (await db.getMeta('offline_mode')) == 'true';
    _isAuthenticated = grpc.hasTokens || _isOfflineMode;

    await _reloadFromLocalDb();
    _initialized = true;
    notifyListeners();

    if (grpc.hasTokens && !_isOfflineMode) {
      // Trigger non-blocking initial sync
      syncNow();
    }
  }

  Future<void> _reloadFromLocalDb() async {
    _categories = await db.getCategories();
    _catalogProducts = await db.getCatalogProducts(limit: 500);
    _units = await db.getInventoryUnits(includeClosed: false);
    _shoppingLists = await db.getShoppingLists();
    _pendingOpsCount = await db.countPendingOps();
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

  Future<void> loginWithPassword(String password, {String deviceName = 'Android'}) async {
    await grpc.loginWithPassword(password, deviceName);
    _isOfflineMode = false;
    _isAuthenticated = true;
    _isOnline = true;
    await db.setMeta('offline_mode', 'false');
    notifyListeners();
    await syncNow();
  }

  Future<void> pairWithCode(String pairingCode, {String deviceName = 'Android'}) async {
    await grpc.pairDevice(pairingCode.trim(), deviceName);
    _isOfflineMode = false;
    _isAuthenticated = true;
    _isOnline = true;
    await db.setMeta('offline_mode', 'false');
    notifyListeners();
    await syncNow();
  }

  Future<void> continueOffline() async {
    _isOfflineMode = true;
    _isAuthenticated = true;
    _isOnline = false;
    await db.setMeta('offline_mode', 'true');
    await _reloadFromLocalDb();
    notifyListeners();
  }

  Future<void> logout() async {
    await grpc.clearTokens();
    await db.setMeta('offline_mode', 'false');
    _isAuthenticated = false;
    _isOfflineMode = false;
    _isOnline = false;
    _devices = [];
    notifyListeners();
  }

  Future<void> updateServerConfig({
    required String host,
    required int port,
    required bool useTls,
  }) async {
    await grpc.configureServer(host: host, port: port, useTls: useTls);
    notifyListeners();
  }

  Future<void> setDailyReminderTime(String hhmm) async {
    _dailyReminderTime = hhmm;
    await db.setMeta('daily_reminder_time', hhmm);
    await _rescheduleNotifications();
    notifyListeners();
  }

  Future<pb.CreatePairingCodeResponse> createPairingCode() async {
    return grpc.createPairingCode();
  }

  Future<void> refreshDevices() async {
    if (!grpc.hasTokens) return;
    try {
      final res = await grpc.listDevices();
      _devices = res.devices.map(DeviceInfoModel.fromProto).toList();
      _isOnline = true;
      notifyListeners();
    } catch (_) {
      _isOnline = false;
      notifyListeners();
    }
  }

  Future<void> revokeDevice(String deviceId) async {
    await grpc.revokeDevice(deviceId);
    _devices = _devices.where((d) => d.id != deviceId).toList();
    notifyListeners();
  }

  // =========================================================================
  // Sync & Outbox Flush
  // =========================================================================

  Future<void> syncNow() async {
    if (!grpc.hasTokens || _isSyncing) return;
    _isSyncing = true;
    _lastSyncError = null;
    notifyListeners();

    try {
      await _flushPendingOps();
      final snap = await grpc.syncSnapshot(pb.SyncSnapshotRequest(sinceUnix: Int64.ZERO));

      if (snap.categories.isNotEmpty) {
        await db.upsertCategories(snap.categories.map(CategoryModel.fromProto).toList());
      }
      if (snap.catalogProducts.isNotEmpty) {
        await db.upsertProducts(snap.catalogProducts.map(CatalogProductModel.fromProto).toList());
      }
      if (snap.units.isNotEmpty) {
        await db.upsertUnits(snap.units.map(InventoryUnitModel.fromProto).toList());
      }
      for (final list in snap.shoppingLists) {
        await db.upsertShoppingList(ShoppingListModel.fromProto(list), syncItems: true);
      }

      _isOnline = true;
      _lastSyncAt = DateTime.now();
      await db.setMeta('last_sync_unix', snap.serverTimeUnix.toString());
      await _reloadFromLocalDb();
    } catch (e) {
      _isOnline = false;
      _lastSyncError = e.toString();
    } finally {
      _isSyncing = false;
      notifyListeners();
    }
  }

  Future<void> _flushPendingOps() async {
    final ops = await db.getPendingOps();
    for (final op in ops) {
      final data = jsonDecode(op.payloadJson) as Map<String, dynamic>;
      switch (op.opType) {
        case 'add_unit':
          await grpc.addUnits(
            pb.AddUnitsRequest(
              units: [
                pb.AddUnitInput(
                  clientUnitId: data['id'] as String,
                  productId: data['product_id'] as String,
                  storageZone: StorageZoneType.fromDb(data['storage_zone'] as String?).toProto(),
                  weightGrams: (data['weight_grams'] as int?) ?? 0,
                  quantityLabel: (data['quantity_label'] as String?) ?? '',
                  serialCode: (data['serial_code'] as String?) ?? '',
                  hasChestnyZnak: (data['has_chestny_znak'] as bool?) ?? false,
                  sealedExpiresAtUnix: Int64((data['sealed_expires_at_unix'] as int?) ?? 0),
                  afterOpenHours: (data['after_open_hours'] as int?) ?? 72,
                ),
              ],
            ),
          );
          break;
        case 'open_unit':
          await grpc.openUnit(
            pb.OpenUnitRequest(
              unitId: data['unit_id'] as String,
              overrideAfterOpenHours: (data['override_after_open_hours'] as int?) ?? 0,
            ),
          );
          break;
        case 'unopen_unit':
          await grpc.unopenUnit(pb.UnopenUnitRequest(unitId: data['unit_id'] as String));
          break;
        case 'complete_unit':
          await grpc.completeUnit(
            pb.CompleteUnitRequest(
              unitId: data['unit_id'] as String,
              targetStatus: UnitStatusType.fromDb(data['target_status'] as String?).toProto(),
            ),
          );
          break;
        case 'restore_unit':
          await grpc.restoreUnit(pb.RestoreUnitRequest(unitId: data['unit_id'] as String));
          break;
        case 'move_zone':
          await grpc.moveToZone(
            pb.MoveToZoneRequest(
              unitId: data['unit_id'] as String,
              targetZone: StorageZoneType.fromDb(data['target_zone'] as String?).toProto(),
              forceFreeze: (data['force_freeze'] as bool?) ?? false,
            ),
          );
          break;
        case 'update_unit':
          await grpc.updateUnit(
            pb.UpdateUnitRequest(
              unitId: data['unit_id'] as String,
              sealedExpiresAtUnix: Int64((data['sealed_expires_at_unix'] as int?) ?? 0),
              quantityLabel: (data['quantity_label'] as String?) ?? '',
            ),
          );
          break;
        case 'bind_weighted':
          await grpc.bindWeightedCode(
            pb.BindWeightedCodeRequest(
              pluPrefix: data['plu_prefix'] as String,
              productId: data['product_id'] as String,
              storeHint: (data['store_hint'] as String?) ?? '',
            ),
          );
          break;
        case 'upsert_list':
          await grpc.upsertShoppingList(
            pb.UpsertShoppingListRequest(
              id: data['id'] as String,
              title: data['title'] as String,
              reminderDaysMask: (data['reminder_days_mask'] as int?) ?? 64,
              reminderTime: (data['reminder_time'] as String?) ?? '11:00',
            ),
          );
          break;
        case 'delete_list':
          await grpc.deleteShoppingList(data['id'] as String);
          break;
        case 'upsert_item':
          await grpc.upsertShoppingItem(
            pb.UpsertShoppingItemRequest(
              id: data['id'] as String,
              listId: data['list_id'] as String,
              title: data['title'] as String,
              quantityLabel: (data['quantity_label'] as String?) ?? '',
            ),
          );
          break;
        case 'toggle_item':
          await grpc.toggleShoppingItem(
            pb.ToggleShoppingItemRequest(
              itemId: data['item_id'] as String,
              isChecked: (data['is_checked'] as bool?) ?? false,
            ),
          );
          break;
        case 'delete_item':
          await grpc.deleteShoppingItem(data['item_id'] as String);
          break;
        case 'uncheck_all':
          await grpc.uncheckAllItems(data['list_id'] as String);
          break;
      }
      if (op.id != null) {
        await db.removePendingOp(op.id!);
      }
    }
    _pendingOpsCount = await db.countPendingOps();
  }

  Future<void> _trySyncOrQueue(String opType, Map<String, dynamic> payload) async {
    await db.enqueuePendingOp(opType, jsonEncode(payload));
    _pendingOpsCount = await db.countPendingOps();
    notifyListeners();

    if (grpc.hasTokens && !_isOfflineMode) {
      try {
        await _flushPendingOps();
        _isOnline = true;
      } catch (_) {
        _isOnline = false;
      }
      notifyListeners();
    }
  }

  // =========================================================================
  // Scanner & Catalog
  // =========================================================================

  Future<ScanResolutionModel> resolveScan(
    String rawCode, {
    String expectedGtin = '',
  }) async {
    final localParsed = BarcodeParser.parse(rawCode);

    // 1. Try server gRPC when authenticated & not strictly offline
    if (grpc.hasTokens && !_isOfflineMode) {
      try {
        final hint = switch (localParsed.type) {
          ParsedBarcodeType.chestnyZnak => pb.ScanCodeType.SCAN_CODE_TYPE_CHESTNY_ZNAK,
          ParsedBarcodeType.weightedStore => pb.ScanCodeType.SCAN_CODE_TYPE_WEIGHTED_STORE,
          ParsedBarcodeType.ean => pb.ScanCodeType.SCAN_CODE_TYPE_EAN,
          ParsedBarcodeType.unknown => pb.ScanCodeType.SCAN_CODE_TYPE_UNSPECIFIED,
        };
        final resp = await grpc.resolveScan(
          pb.ResolveScanRequest(
            rawCode: rawCode,
            codeTypeHint: hint,
            expectedGtin: expectedGtin,
          ),
        );
        final resolved = ScanResolutionModel.fromProto(resp);
        if (resolved.product != null) {
          await db.upsertProduct(resolved.product!);
          _catalogProducts = await db.getCatalogProducts(limit: 500);
        }
        _isOnline = true;
        notifyListeners();
        return resolved;
      } catch (_) {
        _isOnline = false;
        notifyListeners();
      }
    }

    // 2. 100% offline local resolution via BarcodeParser + SQLite
    return _resolveScanLocally(localParsed);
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
        warningMessage: 'Весовой штрихкод не привязан — выберите продукт один раз',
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
        suggestedExpiresAt: parsed.expiresAt ??
            (product != null
                ? now.add(Duration(days: product.shelfDaysForZone(product.defaultZone)))
                : null),
        expirySource: hasDate ? 'CHESTNY_ZNAK_GS1' : 'MANUAL_REQUIRED',
        suggestedZone: product?.defaultZone ?? StorageZoneType.fridge,
      );
    }

    if (product != null) {
      final autoExpiry = product.expiryPolicy == ExpiryPolicyType.autoByCategory;
      return ScanResolutionModel(
        detectedType: pb.ScanCodeType.SCAN_CODE_TYPE_EAN,
        foundInCatalog: true,
        product: product,
        needsChestnyZnak: product.requiresChestnyZnak,
        extractedGtin: parsed.ean13 ?? parsed.gtin ?? '',
        needsManualExpiry: !autoExpiry,
        suggestedExpiresAt: now.add(Duration(days: product.shelfDaysForZone(product.defaultZone))),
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
    await db.bindWeightedCode(pluPrefix, productId, storeHint: storeHint);
    await _trySyncOrQueue('bind_weighted', {
      'plu_prefix': pluPrefix,
      'product_id': productId,
      'store_hint': storeHint,
    });
    return db.getProductById(productId);
  }

  Future<CatalogProductModel> createLocalProduct({
    required String title,
    String gtin = '',
    String brand = '',
    String variety = '',
    bool isWeighted = false,
    required CategoryModel category,
  }) async {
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

    if (grpc.hasTokens && !_isOfflineMode) {
      try {
        final serverProd = await grpc.upsertCatalogProduct(
          pb.UpsertCatalogProductRequest(
            gtin: gtin,
            isWeighted: isWeighted,
            title: title.trim(),
            variety: variety.trim(),
            brand: brand.trim(),
            categoryId: category.id,
            customAfterOpenHours: category.afterOpenHours,
          ),
        );
        final mapped = CatalogProductModel.fromProto(serverProd);
        await db.upsertProduct(mapped);
        _catalogProducts = await db.getCatalogProducts(limit: 500);
        notifyListeners();
        return mapped;
      } catch (_) {
        // Keep local product offline
      }
    }
    return prod;
  }

  Future<List<CatalogProductModel>> searchWeightedCatalog(String query) async {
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
    final now = DateTime.now();
    final id = _uuid.v4();
    final effectiveAfterOpen = afterOpenHours ?? product.afterOpenHours;

    final unit = InventoryUnitModel(
      id: id,
      productId: product.id,
      product: product,
      storageZone: storageZone,
      weightGrams: weightGrams,
      quantityLabel: quantityLabel.isNotEmpty
          ? quantityLabel
          : (weightGrams > 0 ? '$weightGrams г' : '1 шт'),
      serialCode: serialCode,
      hasChestnyZnak: hasChestnyZnak,
      addedAt: now,
      sealedExpiresAt: sealedExpiresAt,
      isOpened: false,
      afterOpenHours: effectiveAfterOpen,
      effectiveExpiresAt: sealedExpiresAt,
      status: UnitStatusType.inStock,
      updatedAt: now,
    );

    await db.upsertUnit(unit);
    await _reloadFromLocalDb();
    notifyListeners();

    await _trySyncOrQueue('add_unit', {
      'id': unit.id,
      'product_id': unit.productId,
      'storage_zone': unit.storageZone.dbValue,
      'weight_grams': unit.weightGrams,
      'quantity_label': unit.quantityLabel,
      'serial_code': unit.serialCode,
      'has_chestny_znak': unit.hasChestnyZnak,
      'sealed_expires_at_unix': unit.sealedExpiresAt.millisecondsSinceEpoch ~/ 1000,
      'after_open_hours': unit.afterOpenHours,
    });

    return unit;
  }

  Future<InventoryUnitModel?> openUnit(
    InventoryUnitModel unit, {
    int? overrideAfterOpenHours,
  }) async {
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
  }) async {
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
    return updated;
  }

  Future<InventoryUnitModel?> restoreUnit(InventoryUnitModel unit) async {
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
      final freezerDays = unit.product.shelfDaysFreezer > 0 ? unit.product.shelfDaysFreezer : 90;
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

  Future<void> updateUnitExpiry(InventoryUnitModel unit, DateTime newSealedExpiry) async {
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
    await db.upsertShoppingItem(item);
    await _reloadFromLocalDb();
    notifyListeners();

    await _trySyncOrQueue('upsert_item', {
      'id': item.id,
      'list_id': item.listId,
      'title': item.title,
      'quantity_label': item.quantityLabel,
    });
    return item;
  }

  Future<void> toggleShoppingItem(ShoppingItemModel item) async {
    final updated = item.copyWith(isChecked: !item.isChecked, updatedAt: DateTime.now());
    await db.upsertShoppingItem(updated);
    await _reloadFromLocalDb();
    notifyListeners();

    await _trySyncOrQueue('toggle_item', {
      'item_id': updated.id,
      'is_checked': updated.isChecked,
    });
  }

  Future<void> deleteShoppingItem(String itemId) async {
    await db.deleteShoppingItem(itemId);
    await _reloadFromLocalDb();
    notifyListeners();
    await _trySyncOrQueue('delete_item', {'item_id': itemId});
  }

  Future<void> uncheckAllItems(String listId) async {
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
    String token = list.shareToken;
    String url = list.shareUrl;

    if (grpc.hasTokens && !_isOfflineMode) {
      try {
        final res = await grpc.enableShareLink(
          pb.EnableShareLinkRequest(
            listId: list.id,
            editable: editable,
            regenerate: regenerate,
          ),
        );
        token = res.shareToken;
        url = res.shareUrl;
        _isOnline = true;
      } catch (_) {
        _isOnline = false;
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
    if (grpc.hasTokens && !_isOfflineMode) {
      try {
        await grpc.revokeShareLink(list.id);
      } catch (_) {}
    }
    final updated = list.copyWith(
      shareToken: '',
      shareUrl: '',
      updatedAt: DateTime.now(),
    );
    await db.upsertShoppingList(updated, syncItems: false);
    await _reloadFromLocalDb();
    notifyListeners();
  }
}
