import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/data/food_data_scope.dart';
import 'package:oxwaldfood/data/local/local_db.dart';
import 'package:oxwaldfood/data/local/scoped_local_db.dart';

CatalogProductModel _product(String id, String title) => CatalogProductModel(
  id: id,
  gtin: '',
  isWeighted: false,
  title: title,
  categoryId: 'cat-other',
);

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  late Directory tempDir;
  late String path;
  late ScopedLocalDb db;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('food_scoped_db_');
    path = p.join(tempDir.path, 'food.db');
    db = ScopedLocalDb(customPath: path);
    await db.init();
  });

  tearDown(() async {
    await db.close();
    await tempDir.delete(recursive: true);
  });

  test(
    'same IDs remain independent across accounts and family scope',
    () async {
      final a = FoodDataScope.personal('account-a');
      final b = FoodDataScope.personal('account-b');
      final family = FoodDataScope.family('account-a', 'family-a');

      await db.activateScope(a);
      await db.upsertProduct(_product('shared-id', 'A personal'));
      await db.enqueuePendingOp('upsert_product', '{"id":"shared-id"}');

      await db.activateScope(b);
      expect(await db.getProductById('shared-id'), isNull);
      expect(await db.getPendingOps(), isEmpty);
      expect(await db.getShoppingLists(), hasLength(1));
      await db.upsertProduct(_product('shared-id', 'B personal'));
      expect((await db.getProductById('shared-id'))?.title, 'B personal');

      await db.activateScope(family);
      expect(await db.getProductById('shared-id'), isNull);
      await db.upsertProduct(_product('shared-id', 'A family'));
      await db.enqueuePendingOp('upsert_product', '{"id":"family-op"}');

      await db.activateScope(a);
      expect((await db.getProductById('shared-id'))?.title, 'A personal');
      expect(await db.getPendingOps(), hasLength(1));
      await db.activateScope(family);
      expect((await db.getProductById('shared-id'))?.title, 'A family');
      expect(await db.getPendingOps(), hasLength(1));
      await db.activateScope(b);
      expect(await db.getPendingOps(), isEmpty);
      expect((await db.getProductById('shared-id'))?.title, 'B personal');
    },
  );

  test('legacy v3 rows migrate only to quarantined offline scope', () async {
    await db.close();
    await deleteDatabase(path);
    final legacy = LocalDb(customPath: path);
    await legacy.init();
    await legacy.upsertProduct(_product('legacy-id', 'Legacy product'));
    await legacy.enqueuePendingOp('upsert_product', '{"id":"legacy-id"}');
    await legacy.close();

    db = ScopedLocalDb(customPath: path);
    await db.init();
    await db.activateScope(FoodDataScope.offline);
    expect((await db.getProductById('legacy-id'))?.title, 'Legacy product');
    expect(await (await db.database).getVersion(), 4);
    final ops = await db.getPendingOps();
    expect(ops, hasLength(1));
    final payload = jsonDecode(ops.single.payloadJson) as Map<String, dynamic>;
    expect(payload['scope'], FoodDataScope.offline.toPayload());

    await db.activateScope(FoodDataScope.personal('account-a'));
    expect(await db.getProductById('legacy-id'), isNull);
    expect(await db.getPendingOps(), isEmpty);
    final raw = await (await db.database).query(
      'catalog_products',
      where: 'id = ?',
      whereArgs: ['legacy-id'],
    );
    expect(raw, hasLength(1), reason: 'Legacy source remains recoverable');
  });
}
