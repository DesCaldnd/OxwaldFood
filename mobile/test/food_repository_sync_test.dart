import 'dart:async';
import 'dart:convert';

import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/data/food_data_scope.dart';
import 'package:oxwaldfood/data/local/local_db.dart';
import 'package:oxwaldfood/data/local/scoped_local_db.dart';
import 'package:oxwaldfood/data/remote/grpc_client.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/gen/oxwaldfood/v1/oxwaldfood.pb.dart' as pb;
import 'package:oxwaldfood/services/notification_service.dart';

import 'support/fake_food_account.dart';

class TestGrpcClient extends OxwaldGrpcClient {
  TestGrpcClient({required super.account});

  final addUnitRequests = <pb.AddUnitsRequest>[];
  Completer<void>? addUnitsBarrier;
  String? addUnitsBarrierScopeId;
  Object? addUnitsError;
  int activeAddCalls = 0;
  int maxActiveAddCalls = 0;

  @override
  Future<pb.AddUnitsResponse> addUnits(pb.AddUnitsRequest req) async {
    addUnitRequests.add(req);
    activeAddCalls++;
    if (activeAddCalls > maxActiveAddCalls) maxActiveAddCalls = activeAddCalls;
    try {
      final barrier = addUnitsBarrier;
      if (barrier != null &&
          (addUnitsBarrierScopeId == null ||
              req.scope.scopeId == addUnitsBarrierScopeId)) {
        await barrier.future;
      }
      final error = addUnitsError;
      if (error != null) throw error;
      return pb.AddUnitsResponse();
    } finally {
      activeAddCalls--;
    }
  }

  final upsertProductRequests = <pb.UpsertCatalogProductRequest>[];
  final renameBarriers = <Completer<void>>[];
  int createdProducts = 0;

  @override
  Future<pb.CatalogProduct> upsertCatalogProduct(
    pb.UpsertCatalogProductRequest req,
  ) async {
    upsertProductRequests.add(req);
    if (req.hasId() && req.id.isNotEmpty) {
      final renameIndex =
          upsertProductRequests
              .where((request) => request.hasId() && request.id.isNotEmpty)
              .length -
          1;
      if (renameIndex < renameBarriers.length) {
        await renameBarriers[renameIndex].future;
      }
    } else {
      createdProducts++;
    }
    return pb.CatalogProduct(
      id: req.hasId() && req.id.isNotEmpty
          ? req.id
          : 'server-product-$createdProducts',
      title: req.title,
      categoryId: req.categoryId,
      source: 'manual',
    );
  }

  final snapshotRequests = <pb.SyncSnapshotRequest>[];
  Completer<pb.SyncSnapshotResponse>? snapshotBarrier;

  @override
  Future<pb.SyncSnapshotResponse> syncSnapshot(
    pb.SyncSnapshotRequest req,
  ) async {
    snapshotRequests.add(req);
    final barrier = snapshotBarrier;
    if (barrier != null) return barrier.future;
    return pb.SyncSnapshotResponse(
      serverTimeUnix: Int64(DateTime.now().millisecondsSinceEpoch),
    );
  }

  Completer<void>? revokeBarrier;
  int revokeCalls = 0;

  @override
  Future<void> revokeShareLink(String listId) async {
    revokeCalls++;
    final barrier = revokeBarrier;
    if (barrier != null) await barrier.future;
  }
}

class TestLocalDb extends ScopedLocalDb {
  TestLocalDb({super.customPath});

  int inventoryReads = 0;
  bool blockNextEmptyPendingRead = false;
  final emptyPendingRead = Completer<void>();
  final releaseEmptyPendingRead = Completer<void>();
  bool pauseCountAfterEmptyRead = false;
  bool _blockNextCount = false;
  final completionCountStarted = Completer<void>();
  final releaseCompletionCount = Completer<void>();

  @override
  Future<int> countPendingOps() async {
    final count = await super.countPendingOps();
    if (_blockNextCount) {
      _blockNextCount = false;
      completionCountStarted.complete();
      await releaseCompletionCount.future;
    }
    return count;
  }

  @override
  Future<List<PendingOpModel>> getPendingOps() async {
    final ops = await super.getPendingOps();
    if (ops.isEmpty && pauseCountAfterEmptyRead) {
      pauseCountAfterEmptyRead = false;
      _blockNextCount = true;
    }
    if (ops.isEmpty && blockNextEmptyPendingRead) {
      blockNextEmptyPendingRead = false;
      emptyPendingRead.complete();
      await releaseEmptyPendingRead.future;
    }
    return ops;
  }

  @override
  Future<List<InventoryUnitModel>> getInventoryUnits({
    bool includeClosed = false,
  }) {
    inventoryReads++;
    return super.getInventoryUnits(includeClosed: includeClosed);
  }
}

Future<void> waitUntil(bool Function() condition) async {
  for (var i = 0; i < 100; i++) {
    if (condition()) return;
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
  fail('Condition was not met within the timeout');
}

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  late FoodRepository repo;
  late TestGrpcClient grpc;
  late TestLocalDb db;
  late FakeFoodAccount account;

  setUp(() async {
    account = FakeFoodAccount();
    grpc = TestGrpcClient(account: account);
    db = TestLocalDb(customPath: inMemoryDatabasePath);
    repo = FoodRepository(
      account: account,
      db: db,
      grpc: grpc,
      notifications: NotificationService(enabled: false),
    );
    await repo.init();
  });

  tearDown(() async {
    repo.dispose();
    await grpc.dispose();
    await repo.db.close();
    account.dispose();
  });

  test(
    'addUnit exposes local state immediately and retains blocked network errors',
    () async {
      grpc.addUnitsError = StateError('network blocked');
      final product = LocalDb.defaultWeightedProducts.first;

      final unit = await repo
          .addUnit(
            product: product,
            storageZone: StorageZoneType.fridge,
            sealedExpiresAt: DateTime.now().add(const Duration(days: 3)),
          )
          .timeout(const Duration(seconds: 1));

      expect(repo.units.map((u) => u.id), contains(unit.id));
      expect(repo.pendingOpsCount, 1);
      await waitUntil(() => repo.lastSyncError != null);
      expect(repo.lastSyncError, contains('network blocked'));
      expect(repo.isOnline, isFalse);
      expect(repo.pendingOpsCount, 1);

      grpc.addUnitsError = null;
      account.setOnline(true);
      await repo.syncNow();
      expect(repo.pendingOpsCount, 0);
      expect(repo.lastSyncError, isNull);
    },
  );

  test(
    'parallel mutations and syncNow share a serialized pending ops flush',
    () async {
      grpc.addUnitsBarrier = Completer<void>();
      final product = LocalDb.defaultWeightedProducts.first;

      final first = await repo
          .addUnit(
            product: product,
            storageZone: StorageZoneType.fridge,
            sealedExpiresAt: DateTime.now().add(const Duration(days: 3)),
          )
          .timeout(const Duration(seconds: 1));
      await waitUntil(() => grpc.addUnitRequests.length == 1);

      final sync = repo.syncNow();
      final second = await repo
          .addUnit(
            product: product,
            storageZone: StorageZoneType.fridge,
            sealedExpiresAt: DateTime.now().add(const Duration(days: 4)),
          )
          .timeout(const Duration(seconds: 1));

      expect(repo.units.map((u) => u.id), containsAll([first.id, second.id]));
      expect(repo.pendingOpsCount, 2);
      expect(grpc.addUnitRequests, hasLength(1));

      grpc.addUnitsBarrier!.complete();
      await sync;
      await waitUntil(() => repo.pendingOpsCount == 0);

      expect(grpc.addUnitRequests, hasLength(2));
      expect(grpc.maxActiveAddCalls, 1);
      expect(
        grpc.addUnitRequests.map((r) => r.units.single.clientUnitId).toSet(),
        {first.id, second.id},
      );
      expect(await repo.db.countPendingOps(), 0);
    },
  );

  test(
    'offline rename validates title and flushes without changing identity',
    () async {
      account.setOnline(false);
      final original = repo.catalogProducts.first;
      final catalogSize = repo.catalogProducts.length;

      await expectLater(
        repo.renameProduct(productId: original.id, title: '123 456'),
        throwsArgumentError,
      );
      expect(await db.countPendingOps(), 0);

      final renamed = await repo.renameProduct(
        productId: original.id,
        title: '  Новое имя 2  ',
      );
      expect(renamed.id, original.id);
      expect(renamed.title, 'Новое имя 2');
      expect(renamed.gtin, original.gtin);
      expect(renamed.categoryId, original.categoryId);
      expect(repo.catalogProducts, hasLength(catalogSize));
      expect(grpc.upsertProductRequests, isEmpty);

      final ops = await db.getPendingOps();
      expect(ops.single.opType, 'upsert_product');
      final payload =
          jsonDecode(ops.single.payloadJson) as Map<String, dynamic>;
      expect(payload['id'], original.id);
      expect(payload['title'], 'Новое имя 2');
      expect(payload['scope'], FoodDataScope.personal('test-user').toPayload());

      account.setOnline(true);
      await repo.syncNow();
      expect(grpc.upsertProductRequests, hasLength(1));
      expect(grpc.upsertProductRequests.single.hasId(), isTrue);
      expect(grpc.upsertProductRequests.single.id, original.id);
      expect(grpc.upsertProductRequests.single.title, 'Новое имя 2');
      expect(repo.catalogProducts, hasLength(catalogSize));
      expect(
        repo.catalogProducts.singleWhere((p) => p.id == original.id).title,
        'Новое имя 2',
      );
      expect(await db.countPendingOps(), 0);
    },
  );

  test(
    'addUnits commits batch with one reload, notification and flush',
    () async {
      account.setOnline(false);
      final product = LocalDb.defaultWeightedProducts.first;
      var notifications = 0;
      repo.addListener(() => notifications++);
      final readsBefore = db.inventoryReads;

      expect(await repo.addUnits(const []), isEmpty);
      expect(db.inventoryReads, readsBefore);
      expect(notifications, 0);

      final units = await repo.addUnits([
        LocalUnitInput(
          product: product,
          storageZone: StorageZoneType.fridge,
          sealedExpiresAt: DateTime.now().add(const Duration(days: 2)),
          quantityLabel: '1 шт',
        ),
        LocalUnitInput(
          product: product,
          storageZone: StorageZoneType.fridge,
          sealedExpiresAt: DateTime.now().add(const Duration(days: 3)),
          weightGrams: 500,
        ),
      ]);

      expect(units, hasLength(2));
      expect(units.map((u) => u.id).toSet(), hasLength(2));
      expect(units.last.quantityLabel, '500 г');
      expect(repo.units.map((u) => u.id), containsAll(units.map((u) => u.id)));
      expect(db.inventoryReads - readsBefore, 1);
      expect(notifications, 1);
      expect(repo.pendingOpsCount, 2);
      expect(
        (await db.getPendingOps()).map((op) => op.opType),
        everyElement('add_unit'),
      );
      expect(grpc.addUnitRequests, isEmpty);

      account.setOnline(true);
      await repo.syncNow();
      expect(grpc.addUnitRequests, hasLength(2));
      expect(grpc.maxActiveAddCalls, 1);
      expect(
        grpc.addUnitRequests.map((r) => r.units.single.clientUnitId).toSet(),
        units.map((u) => u.id).toSet(),
      );
      expect(repo.pendingOpsCount, 0);
    },
  );

  test('create remaps server ID before pending addUnit and rename', () async {
    account.setOnline(false);
    final category = repo.categories.first;
    final local = await repo.createLocalProduct(
      title: 'Исходное имя',
      category: category,
    );
    final unit = await repo.addUnit(
      product: local,
      storageZone: StorageZoneType.fridge,
      sealedExpiresAt: DateTime.now().add(const Duration(days: 2)),
    );
    await repo.renameProduct(productId: local.id, title: 'Имя после reconnect');

    expect(repo.catalogProducts.any((p) => p.id == local.id), isTrue);
    expect(grpc.upsertProductRequests, isEmpty);
    expect(grpc.addUnitRequests, isEmpty);

    account.setOnline(true);
    await repo.syncNow();

    const serverId = 'server-product-1';
    expect(grpc.createdProducts, 1);
    expect(grpc.upsertProductRequests.first.hasId(), isFalse);
    expect(grpc.addUnitRequests.single.units.single.productId, serverId);
    expect(grpc.upsertProductRequests.last.id, serverId);
    expect(grpc.upsertProductRequests.last.title, 'Имя после reconnect');
    expect((await db.getProductById(local.id))?.id, serverId);
    final rawLocal = await (await db.database).query(
      'scoped_catalog_products',
      where: 'id = ?',
      whereArgs: [local.id],
    );
    expect(rawLocal, isEmpty);
    expect(repo.catalogProducts.where((p) => p.id == serverId), hasLength(1));
    expect(
      repo.catalogProducts.singleWhere((p) => p.id == serverId).title,
      'Имя после reconnect',
    );
    expect(repo.units.singleWhere((u) => u.id == unit.id).productId, serverId);
    expect(repo.pendingOpsCount, 0);
  });

  test(
    'enqueue during final empty pending read requests another drain',
    () async {
      final product = LocalDb.defaultWeightedProducts.first;
      db.blockNextEmptyPendingRead = true;

      final first = await repo.addUnit(
        product: product,
        storageZone: StorageZoneType.fridge,
        sealedExpiresAt: DateTime.now().add(const Duration(days: 2)),
      );
      await waitUntil(() => db.emptyPendingRead.isCompleted);

      final second = await repo.addUnit(
        product: product,
        storageZone: StorageZoneType.fridge,
        sealedExpiresAt: DateTime.now().add(const Duration(days: 3)),
      );
      db.releaseEmptyPendingRead.complete();
      await waitUntil(() => repo.pendingOpsCount == 0);

      expect(grpc.addUnitRequests, hasLength(2));
      expect(
        grpc.addUnitRequests.map((r) => r.units.single.clientUnitId).toSet(),
        {first.id, second.id},
      );
      expect(await db.countPendingOps(), 0);
    },
  );

  test(
    'enqueue during completion count and after worker exit is drained',
    () async {
      final product = LocalDb.defaultWeightedProducts.first;
      db.pauseCountAfterEmptyRead = true;

      final first = await repo.addUnit(
        product: product,
        storageZone: StorageZoneType.fridge,
        sealedExpiresAt: DateTime.now().add(const Duration(days: 2)),
      );
      await waitUntil(() => db.completionCountStarted.isCompleted);

      final second = await repo.addUnit(
        product: product,
        storageZone: StorageZoneType.fridge,
        sealedExpiresAt: DateTime.now().add(const Duration(days: 3)),
      );
      db.releaseCompletionCount.complete();
      await waitUntil(
        () => grpc.addUnitRequests.length == 2 && repo.pendingOpsCount == 0,
      );

      final third = await repo.addUnit(
        product: product,
        storageZone: StorageZoneType.fridge,
        sealedExpiresAt: DateTime.now().add(const Duration(days: 4)),
      );
      await waitUntil(
        () => grpc.addUnitRequests.length == 3 && repo.pendingOpsCount == 0,
      );
      expect(
        grpc.addUnitRequests.map((r) => r.units.single.clientUnitId).toSet(),
        {first.id, second.id, third.id},
      );
    },
  );

  test('older rename response cannot overwrite a newer local rename', () async {
    final original = repo.catalogProducts.first;
    grpc.renameBarriers.addAll([Completer<void>(), Completer<void>()]);

    await repo.renameProduct(productId: original.id, title: 'Первое имя');
    await waitUntil(() => grpc.upsertProductRequests.length == 1);
    await repo.renameProduct(productId: original.id, title: 'Новейшее имя');
    expect(
      repo.catalogProducts.singleWhere((p) => p.id == original.id).title,
      'Новейшее имя',
    );

    grpc.renameBarriers[0].complete();
    await waitUntil(() => grpc.upsertProductRequests.length == 2);
    expect((await db.getProductById(original.id))?.title, 'Новейшее имя');

    grpc.renameBarriers[1].complete();
    await waitUntil(() => repo.pendingOpsCount == 0);
    await waitUntil(
      () =>
          repo.catalogProducts.singleWhere((p) => p.id == original.id).title ==
          'Новейшее имя',
    );
    expect(
      repo.catalogProducts.where((p) => p.id == original.id),
      hasLength(1),
    );
  });

  test('offline and family outboxes never drain into another scope', () async {
    await repo.continueOffline();
    await repo.createLocalProduct(
      title: 'Offline only',
      category: repo.categories.first,
    );
    expect(repo.pendingOpsCount, 1);
    await repo.syncNow();
    expect(grpc.upsertProductRequests, isEmpty);

    await repo.signIn();
    expect(repo.selectedScope, FoodDataScope.personal('test-user'));
    expect(repo.pendingOpsCount, 0);
    expect(grpc.upsertProductRequests, isEmpty);

    account.setOnline(false);
    await repo.selectScope(FoodDataScope.family('test-user', 'family-a'));
    await repo.createLocalProduct(
      title: 'Family only',
      category: repo.categories.first,
    );
    expect(repo.pendingOpsCount, 1);
    await repo.selectScope(FoodDataScope.personal('test-user'));
    account.setOnline(true);
    await repo.syncNow();
    expect(grpc.upsertProductRequests, isEmpty);

    await db.activateScope(FoodDataScope.offline);
    expect(await db.getPendingOps(), hasLength(1));
    await db.activateScope(FoodDataScope.family('test-user', 'family-a'));
    expect(await db.getPendingOps(), hasLength(1));
  });

  test(
    'blocked old-account snapshot cannot write into the new account',
    () async {
      grpc.snapshotBarrier = Completer<pb.SyncSnapshotResponse>();
      final syncing = repo.syncNow();
      await waitUntil(() => grpc.snapshotRequests.length == 1);
      expect(grpc.snapshotRequests.single.scope.scopeId, 'test-user');

      account.switchAccount('other-user');
      await waitUntil(
        () => db.currentScope == FoodDataScope.personal('other-user'),
      );
      grpc.snapshotBarrier!.complete(
        pb.SyncSnapshotResponse(
          serverTimeUnix: Int64(1),
          catalogProducts: [
            pb.CatalogProduct(
              id: 'old-account-product',
              title: 'Must not leak',
            ),
          ],
        ),
      );
      await syncing;
      expect(await db.getProductById('old-account-product'), isNull);
      expect(
        repo.catalogProducts.any((p) => p.id == 'old-account-product'),
        isFalse,
      );

      await db.activateScope(FoodDataScope.personal('test-user'));
      expect(await db.getProductById('old-account-product'), isNull);
    },
  );

  test(
    'switch during blocked mutation retains the original pending op',
    () async {
      grpc.addUnitsBarrier = Completer<void>();
      final product = repo.catalogProducts.first;
      await repo.addUnit(
        product: product,
        storageZone: StorageZoneType.fridge,
        sealedExpiresAt: DateTime.now().add(const Duration(days: 2)),
      );
      await waitUntil(() => grpc.addUnitRequests.length == 1);
      account.switchAccount('other-user');
      await waitUntil(
        () => db.currentScope == FoodDataScope.personal('other-user'),
      );
      grpc.addUnitsBarrier!.complete();
      await waitUntil(() => repo.pendingOpsCount == 0);
      expect(await db.countPendingOps(), 0);
      expect(grpc.addUnitRequests.single.scope.scopeId, 'test-user');

      await db.activateScope(FoodDataScope.personal('test-user'));
      expect(await db.countPendingOps(), 1);
    },
  );

  test('blocked revoke cannot write after an account switch', () async {
    final list = ShoppingListModel(
      id: 'shared-list',
      title: 'Shared',
      shareToken: 'secret-token',
      shareUrl: 'https://oxwald.ru/food/s/secret-token',
      updatedAt: DateTime.now(),
    );
    await db.upsertShoppingList(list, syncItems: false);
    grpc.revokeBarrier = Completer<void>();

    final revoking = repo.revokeShareLink(list);
    await waitUntil(() => grpc.revokeCalls == 1);
    account.switchAccount('other-user');
    await waitUntil(
      () => db.currentScope == FoodDataScope.personal('other-user'),
    );
    grpc.revokeBarrier!.complete();
    await revoking;

    expect(
      (await db.getShoppingLists()).any((item) => item.id == list.id),
      isFalse,
    );
    await db.activateScope(FoodDataScope.personal('test-user'));
    expect(
      (await db.getShoppingLists())
          .singleWhere((item) => item.id == list.id)
          .shareToken,
      'secret-token',
    );
  });

  test('failed refresh is retried by foreground and manual sync', () async {
    account.refreshRestoresOnline = true;
    account.setOnline(false);
    account.refreshSucceeds = false;

    await repo.syncNow();
    expect(account.refreshes, 1);
    expect(grpc.snapshotRequests, isEmpty);

    account.refreshSucceeds = true;
    account.refreshBarrier = Completer<void>();
    final foreground = repo.setForeground(true);
    final manual = repo.syncNow();
    await waitUntil(() => account.refreshes == 2);
    account.refreshBarrier!.complete();
    await Future.wait([foreground, manual]);

    expect(account.maxActiveRefreshes, 1);
    expect(account.isOnline, isTrue);
    expect(grpc.snapshotRequests, hasLength(1));

    account.setOnline(false);
    await repo.syncNow();
    expect(account.refreshes, 3);
    expect(grpc.snapshotRequests, hasLength(2));
  });

  test('new context drains while the previous sync flush is blocked', () async {
    await repo.syncNow();
    final oldScope = FoodDataScope.personal('test-user');
    final newScope = FoodDataScope.personal('other-user');
    await db.activateScope(newScope);
    await db.enqueuePendingOp(
      'add_unit',
      jsonEncode({
        'id': 'other-unit',
        'product_id': 'other-product',
        'storage_zone': 'fridge',
        'scope': newScope.toPayload(),
      }),
    );
    await db.activateScope(oldScope);
    await db.enqueuePendingOp(
      'add_unit',
      jsonEncode({
        'id': 'old-unit',
        'product_id': 'old-product',
        'storage_zone': 'fridge',
        'scope': oldScope.toPayload(),
      }),
    );

    grpc.addUnitsBarrier = Completer<void>();
    grpc.addUnitsBarrierScopeId = oldScope.scopeId;
    final oldSync = repo.syncNow();
    await waitUntil(() => grpc.addUnitRequests.length == 1);

    account.switchAccount(newScope.accountId);
    await repo.syncNow();

    expect(
      grpc.addUnitRequests.map((request) => request.scope.scopeId),
      containsAll(<String>[oldScope.scopeId, newScope.scopeId]),
    );
    expect(await db.countPendingOps(), 0);

    grpc.addUnitsBarrier!.complete();
    await oldSync;
    await db.activateScope(oldScope);
    expect(await db.countPendingOps(), 1);
  });
}
