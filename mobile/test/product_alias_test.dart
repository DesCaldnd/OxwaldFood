import 'dart:io';

import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/data/local/scoped_local_db.dart';
import 'package:oxwaldfood/data/remote/grpc_client.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/gen/oxwaldfood/v1/oxwaldfood.pb.dart' as pb;
import 'package:oxwaldfood/services/notification_service.dart';

import 'support/fake_food_account.dart';

class AliasGrpcClient extends OxwaldGrpcClient {
  AliasGrpcClient({required super.account});

  final bindRequests = <pb.BindWeightedCodeRequest>[];
  final upsertRequests = <pb.UpsertCatalogProductRequest>[];
  var createdProducts = 0;

  @override
  Future<pb.AddUnitsResponse> addUnits(pb.AddUnitsRequest req) async {
    return pb.AddUnitsResponse();
  }

  @override
  Future<pb.CatalogProduct> upsertCatalogProduct(
    pb.UpsertCatalogProductRequest req,
  ) async {
    upsertRequests.add(req);
    final id = req.hasId() && req.id.isNotEmpty
        ? req.id
        : 'server-product-${++createdProducts}';
    return pb.CatalogProduct(
      id: id,
      title: req.title,
      categoryId: req.categoryId,
      isWeighted: req.isWeighted,
      source: 'manual',
    );
  }

  @override
  Future<pb.CatalogProduct> bindWeightedCode(
    pb.BindWeightedCodeRequest req,
  ) async {
    bindRequests.add(req);
    return pb.CatalogProduct(id: req.productId);
  }

  @override
  Future<pb.SyncSnapshotResponse> syncSnapshot(
    pb.SyncSnapshotRequest req,
  ) async {
    return pb.SyncSnapshotResponse(serverTimeUnix: Int64(0));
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

  Future<(FoodRepository, AliasGrpcClient, FakeFoodAccount)> createRepo(
    String path,
  ) async {
    final account = FakeFoodAccount();
    final grpc = AliasGrpcClient(account: account);
    final repo = FoodRepository(
      account: account,
      db: ScopedLocalDb(customPath: path),
      grpc: grpc,
      notifications: NotificationService(enabled: false),
    );
    await repo.init();
    return (repo, grpc, account);
  }

  test(
    'stale product after completed remap adds canonical unit only',
    () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'oxwaldfood_alias_',
      );
      final (repo, grpc, account) = await createRepo(
        p.join(tempDir.path, 'food.db'),
      );
      try {
        final local = await repo.createLocalProduct(
          title: 'Локальный продукт',
          category: repo.categories.first,
        );
        await waitUntil(
          () =>
              repo.catalogProducts.any((p) => p.id == 'server-product-1') &&
              repo.pendingOpsCount == 0,
        );

        final unit = await repo.addUnit(
          product: local,
          storageZone: StorageZoneType.fridge,
          sealedExpiresAt: DateTime.now().add(const Duration(days: 2)),
        );
        expect(unit.productId, 'server-product-1');
        expect(unit.product.id, 'server-product-1');
        expect((await dbRawProductRows(repo.db, local.id)), isEmpty);
        await waitUntil(() => repo.pendingOpsCount == 0);
        expect(grpc.upsertRequests, hasLength(1));
      } finally {
        repo.dispose();
        await repo.db.close();
        await grpc.dispose();
        account.dispose();
        await tempDir.delete(recursive: true);
      }
    },
  );

  test('durable alias resolves bind and rename after restart', () async {
    final tempDir = await Directory.systemTemp.createTemp('oxwaldfood_alias_');
    final path = p.join(tempDir.path, 'food.db');
    final first = await createRepo(path);
    final repo = first.$1;
    final grpc = first.$2;
    late CatalogProductModel stale;

    first.$3.setOnline(false);
    stale = await repo.createLocalProduct(
      title: 'Продукт до restart',
      category: repo.categories.first,
      isWeighted: true,
    );
    first.$3.setOnline(true);
    await repo.syncNow();
    expect(await repo.db.resolveProductId(stale.id), 'server-product-1');
    repo.dispose();
    await repo.db.close();
    await grpc.dispose();
    first.$3.dispose();

    final second = await createRepo(path);
    final restarted = second.$1;
    final restartedGrpc = second.$2;
    try {
      expect(restarted.isOfflineMode, isFalse);
      expect(await restarted.db.resolveProductId(stale.id), 'server-product-1');
      second.$3.setOnline(false);

      final bound = await restarted.bindWeightedCode(
        pluPrefix: '2200999',
        productId: stale.id,
      );
      final renamed = await restarted.renameProduct(
        productId: stale.id,
        title: 'После restart',
      );
      expect(bound?.id, 'server-product-1');
      expect(renamed.id, 'server-product-1');
      expect(await dbRawProductRows(restarted.db, stale.id), isEmpty);

      final pending = await restarted.db.getPendingOps();
      expect(pending, hasLength(2));
      expect(pending[0].payloadJson, contains('server-product-1'));
      expect(pending[1].payloadJson, contains('server-product-1'));

      second.$3.setOnline(true);
      await restarted.syncNow();
      expect(restartedGrpc.bindRequests.single.productId, 'server-product-1');
      expect(restartedGrpc.upsertRequests.last.id, 'server-product-1');
      expect(
        (await restarted.db.getProductByWeightedPlu('2200999'))?.id,
        'server-product-1',
      );
      expect(
        (await restarted.db.getProductById(stale.id))?.title,
        'После restart',
      );
    } finally {
      restarted.dispose();
      await restarted.db.close();
      await restartedGrpc.dispose();
      second.$3.dispose();
      await tempDir.delete(recursive: true);
    }
  });
}

Future<List<Map<String, Object?>>> dbRawProductRows(
  ScopedLocalDb db,
  String id,
) async {
  return (await db.database).query(
    'scoped_catalog_products',
    where: 'id = ?',
    whereArgs: [id],
  );
}
