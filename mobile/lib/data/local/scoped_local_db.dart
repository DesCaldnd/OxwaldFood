// ignore_for_file: curly_braces_in_flow_control_structures

import 'dart:convert';

import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/data/food_data_scope.dart';
import 'local_db.dart';

/// Durable account/scope-isolated Food storage used by the Pass repository.
/// Legacy v1-v3 rows are copied to the offline scope and retained for recovery.
class ScopedLocalDb extends LocalDb {
  ScopedLocalDb({super.customPath});

  Database? _scopedDb;
  FoodDataScope _scope = FoodDataScope.offline;

  FoodDataScope get currentScope => _scope;

  @override
  bool get isOpen => _scopedDb != null && _scopedDb!.isOpen;

  @override
  Future<Database> get database async {
    if (_scopedDb != null && _scopedDb!.isOpen) return _scopedDb!;
    await init();
    return _scopedDb!;
  }

  Future<void> activateScope(FoodDataScope scope) async {
    final db = await database;
    _scope = scope;
    await _seedScope(db, scope);
  }

  @override
  Future<void> init() async {
    if (isOpen) return;
    final path =
        customPath ?? p.join(await getDatabasesPath(), 'oxwaldfood.db');
    _scopedDb = await openDatabase(
      path,
      version: 4,
      onCreate: (db, version) async {
        await _createGlobalSchema(db);
        await _createScopedSchema(db);
        await _seedGlobal(db);
        await _seedScope(db, FoodDataScope.offline);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        await _createGlobalSchema(db);
        await _createScopedSchema(db);
        await _seedGlobal(db);
        if (oldVersion < 4) await _copyLegacyRows(db);
        await _seedScope(db, FoodDataScope.offline);
      },
    );
  }

  @override
  Future<void> close() async {
    if (_scopedDb != null && _scopedDb!.isOpen) await _scopedDb!.close();
    _scopedDb = null;
    _scope = FoodDataScope.offline;
  }

  static String get _scopeColumns => '''
      account_id TEXT NOT NULL,
      scope_type TEXT NOT NULL,
      scope_id TEXT NOT NULL
  ''';

  String get _scopeWhere =>
      'account_id = ? AND scope_type = ? AND scope_id = ?';
  List<Object?> _args(FoodDataScope scope, [List<Object?> extra = const []]) =>
      [...scope.key, ...extra];
  Map<String, Object?> _scopeValues(FoodDataScope scope) => {
    'account_id': scope.accountId,
    'scope_type': scope.type.name,
    'scope_id': scope.scopeId,
  };

  Future<void> _createGlobalSchema(Database db) async {
    await db.execute(
      '''CREATE TABLE IF NOT EXISTS categories (
      id TEXT PRIMARY KEY, slug TEXT NOT NULL, title_ru TEXT NOT NULL,
      requires_chestny_znak INTEGER NOT NULL DEFAULT 0,
      expiry_policy TEXT NOT NULL DEFAULT 'packageDate',
      freeze_policy TEXT NOT NULL DEFAULT 'allowed', freeze_note_ru TEXT NOT NULL DEFAULT '',
      shelf_days_fridge INTEGER NOT NULL DEFAULT 7, shelf_days_pantry INTEGER NOT NULL DEFAULT 14,
      shelf_days_freezer INTEGER NOT NULL DEFAULT 90, after_open_hours INTEGER NOT NULL DEFAULT 72,
      icon_key TEXT NOT NULL DEFAULT 'food', default_zone TEXT NOT NULL DEFAULT 'fridge')''',
    );
    await db.execute('''CREATE TABLE IF NOT EXISTS app_meta (
      key TEXT PRIMARY KEY, value TEXT NOT NULL)''');
  }

  Future<void> _createScopedSchema(Database db) async {
    await db.execute('''CREATE TABLE IF NOT EXISTS scoped_catalog_products (
      id TEXT NOT NULL, gtin TEXT NOT NULL DEFAULT '', is_weighted INTEGER NOT NULL DEFAULT 0,
      title TEXT NOT NULL, variety TEXT NOT NULL DEFAULT '', brand TEXT NOT NULL DEFAULT '',
      category_id TEXT NOT NULL DEFAULT '', category_title_ru TEXT NOT NULL DEFAULT '',
      image_url TEXT NOT NULL DEFAULT '', kcal_100g REAL NOT NULL DEFAULT 0,
      proteins_100g REAL NOT NULL DEFAULT 0, fats_100g REAL NOT NULL DEFAULT 0,
      carbs_100g REAL NOT NULL DEFAULT 0, nutriscore TEXT NOT NULL DEFAULT '',
      requires_chestny_znak INTEGER NOT NULL DEFAULT 0,
      expiry_policy TEXT NOT NULL DEFAULT 'packageDate', freeze_policy TEXT NOT NULL DEFAULT 'allowed',
      freeze_note_ru TEXT NOT NULL DEFAULT '', shelf_days_fridge INTEGER NOT NULL DEFAULT 7,
      shelf_days_pantry INTEGER NOT NULL DEFAULT 14, shelf_days_freezer INTEGER NOT NULL DEFAULT 90,
      after_open_hours INTEGER NOT NULL DEFAULT 72, icon_key TEXT NOT NULL DEFAULT 'food',
      default_zone TEXT NOT NULL DEFAULT 'fridge', source TEXT NOT NULL DEFAULT 'local',
      $_scopeColumns, PRIMARY KEY(account_id, scope_type, scope_id, id))''');
    await db.execute(
      '''CREATE TABLE IF NOT EXISTS scoped_weighted_codes (
      plu_prefix TEXT NOT NULL, product_id TEXT NOT NULL, store_hint TEXT NOT NULL DEFAULT '',
      $_scopeColumns, PRIMARY KEY(account_id, scope_type, scope_id, plu_prefix))''',
    );
    await db.execute('''CREATE TABLE IF NOT EXISTS scoped_product_aliases (
      alias_id TEXT NOT NULL, canonical_id TEXT NOT NULL, $_scopeColumns,
      PRIMARY KEY(account_id, scope_type, scope_id, alias_id))''');
    await db.execute('''CREATE TABLE IF NOT EXISTS scoped_inventory_units (
      id TEXT NOT NULL, product_id TEXT NOT NULL, storage_zone TEXT NOT NULL DEFAULT 'fridge',
      weight_grams INTEGER NOT NULL DEFAULT 0, quantity_label TEXT NOT NULL DEFAULT '',
      serial_code TEXT NOT NULL DEFAULT '', has_chestny_znak INTEGER NOT NULL DEFAULT 0,
      added_at_unix INTEGER NOT NULL, sealed_expires_at_unix INTEGER NOT NULL,
      is_opened INTEGER NOT NULL DEFAULT 0, opened_at_unix INTEGER NOT NULL DEFAULT 0,
      after_open_hours INTEGER NOT NULL DEFAULT 72, effective_expires_at_unix INTEGER NOT NULL,
      status TEXT NOT NULL DEFAULT 'inStock', closed_at_unix INTEGER NOT NULL DEFAULT 0,
      updated_at_unix INTEGER NOT NULL, $_scopeColumns,
      PRIMARY KEY(account_id, scope_type, scope_id, id))''');
    await db.execute('''CREATE TABLE IF NOT EXISTS scoped_shopping_lists (
      id TEXT NOT NULL, title TEXT NOT NULL, share_token TEXT NOT NULL DEFAULT '',
      share_url TEXT NOT NULL DEFAULT '', share_editable INTEGER NOT NULL DEFAULT 1,
      reminder_days_mask INTEGER NOT NULL DEFAULT 64, reminder_time TEXT NOT NULL DEFAULT '11:00',
      updated_at_unix INTEGER NOT NULL, $_scopeColumns,
      PRIMARY KEY(account_id, scope_type, scope_id, id))''');
    await db.execute('''CREATE TABLE IF NOT EXISTS scoped_shopping_items (
      id TEXT NOT NULL, list_id TEXT NOT NULL, title TEXT NOT NULL,
      quantity_label TEXT NOT NULL DEFAULT '', is_checked INTEGER NOT NULL DEFAULT 0,
      sort_order INTEGER NOT NULL DEFAULT 0, updated_at_unix INTEGER NOT NULL, $_scopeColumns,
      PRIMARY KEY(account_id, scope_type, scope_id, id))''');
    await db.execute('''CREATE TABLE IF NOT EXISTS scoped_pending_ops (
      id INTEGER PRIMARY KEY AUTOINCREMENT, op_type TEXT NOT NULL, payload_json TEXT NOT NULL,
      created_at_unix INTEGER NOT NULL, $_scopeColumns)''');
  }

  Future<void> _seedGlobal(Database db) async {
    final batch = db.batch();
    for (final category in LocalDb.defaultCategories) {
      batch.insert(
        'categories',
        category.toDb(),
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }
    await batch.commit(noResult: true);
  }

  Future<void> _seedScope(Database db, FoodDataScope scope) async {
    final batch = db.batch();
    for (final product in LocalDb.defaultWeightedProducts) {
      batch.insert('scoped_catalog_products', {
        ...product.toDb(),
        ..._scopeValues(scope),
      }, conflictAlgorithm: ConflictAlgorithm.ignore);
    }
    batch.insert('scoped_shopping_lists', {
      'id': 'default-weekly-list',
      'title': 'Покупки на неделю',
      'share_token': '',
      'share_url': '',
      'share_editable': 1,
      'reminder_days_mask': 64,
      'reminder_time': '11:00',
      'updated_at_unix': DateTime.now().millisecondsSinceEpoch ~/ 1000,
      ..._scopeValues(scope),
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
    await batch.commit(noResult: true);
  }

  Future<bool> _tableExists(Database db, String table) async =>
      Sqflite.firstIntValue(
        await db.rawQuery(
          'SELECT COUNT(*) FROM sqlite_master WHERE type = ? AND name = ?',
          ['table', table],
        ),
      ) ==
      1;

  Future<void> _copyLegacyRows(Database db) async {
    const tables = {
      'catalog_products': 'scoped_catalog_products',
      'weighted_codes': 'scoped_weighted_codes',
      'product_aliases': 'scoped_product_aliases',
      'inventory_units': 'scoped_inventory_units',
      'shopping_lists': 'scoped_shopping_lists',
      'shopping_items': 'scoped_shopping_items',
      'pending_ops': 'scoped_pending_ops',
    };
    for (final entry in tables.entries) {
      if (!await _tableExists(db, entry.key)) continue;
      final columns = (await db.rawQuery(
        'PRAGMA table_info(${entry.key})',
      )).map((row) => row['name'] as String).toList();
      final names = columns.join(', ');
      await db.execute('''INSERT OR IGNORE INTO ${entry.value}
        ($names, account_id, scope_type, scope_id)
        SELECT $names, 'offline', 'offline', 'legacy' FROM ${entry.key}''');
      if (entry.key == 'pending_ops') {
        final rows = await db.query(
          'scoped_pending_ops',
          columns: ['id', 'payload_json'],
          where: _scopeWhere,
          whereArgs: _args(FoodDataScope.offline),
        );
        for (final row in rows) {
          final payload = jsonDecode(row['payload_json'] as String);
          if (payload is Map<String, dynamic> && payload['scope'] == null) {
            payload['scope'] = FoodDataScope.offline.toPayload();
            await db.update(
              'scoped_pending_ops',
              {'payload_json': jsonEncode(payload)},
              where: 'id = ?',
              whereArgs: [row['id']],
            );
          }
        }
      }
    }
  }

  Future<String> _resolve(
    DatabaseExecutor db,
    String id,
    FoodDataScope scope,
  ) async {
    var current = id;
    final visited = <String>{};
    while (visited.add(current)) {
      final rows = await db.query(
        'scoped_product_aliases',
        where: '$_scopeWhere AND alias_id = ?',
        whereArgs: _args(scope, [current]),
        limit: 1,
      );
      if (rows.isEmpty) return current;
      current = rows.first['canonical_id'] as String;
    }
    throw StateError('Product alias cycle detected for $id');
  }

  @override
  Future<String> resolveProductId(String productId) async =>
      _resolve(await database, productId, _scope);

  @override
  Future<List<CatalogProductModel>> getCatalogProducts({
    bool weightedOnly = false,
    String query = '',
    int limit = 100,
  }) async {
    final scope = _scope;
    final rows = await (await database).query(
      'scoped_catalog_products',
      where: '$_scopeWhere${weightedOnly ? ' AND is_weighted = 1' : ''}',
      whereArgs: _args(scope),
      orderBy: 'title ASC',
    );
    var products = rows.map(CatalogProductModel.fromDb).toList();
    final normalized = query.trim().toLowerCase();
    if (normalized.isNotEmpty) {
      products = products
          .where(
            (product) =>
                product.title.toLowerCase().contains(normalized) ||
                product.variety.toLowerCase().contains(normalized) ||
                product.brand.toLowerCase().contains(normalized) ||
                product.categoryTitleRu.toLowerCase().contains(normalized) ||
                product.gtin.toLowerCase().contains(normalized),
          )
          .toList();
    }
    return products.length > limit ? products.sublist(0, limit) : products;
  }

  @override
  Future<CatalogProductModel?> getProductById(String id) async {
    final scope = _scope;
    final db = await database;
    final canonical = await _resolve(db, id, scope);
    final rows = await db.query(
      'scoped_catalog_products',
      where: '$_scopeWhere AND id = ?',
      whereArgs: _args(scope, [canonical]),
      limit: 1,
    );
    return rows.isEmpty ? null : CatalogProductModel.fromDb(rows.first);
  }

  @override
  Future<CatalogProductModel?> getProductByGtin(String gtin) async {
    final scope = _scope;
    final clean = gtin.trim();
    final ean13 = clean.length == 14 && clean.startsWith('0')
        ? clean.substring(1)
        : clean;
    final gtin14 = clean.length == 13 ? '0$clean' : clean;
    final rows = await (await database).query(
      'scoped_catalog_products',
      where: '$_scopeWhere AND (gtin = ? OR gtin = ? OR gtin = ?)',
      whereArgs: _args(scope, [clean, ean13, gtin14]),
      limit: 1,
    );
    return rows.isEmpty ? null : CatalogProductModel.fromDb(rows.first);
  }

  @override
  Future<void> upsertProduct(CatalogProductModel product) async {
    final scope = _scope;
    await (await database).insert('scoped_catalog_products', {
      ...product.toDb(),
      ..._scopeValues(scope),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  @override
  Future<void> upsertProducts(List<CatalogProductModel> products) async {
    if (products.isEmpty) return;
    final scope = _scope;
    final batch = (await database).batch();
    for (final product in products) {
      batch.insert('scoped_catalog_products', {
        ...product.toDb(),
        ..._scopeValues(scope),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }
    await batch.commit(noResult: true);
  }

  @override
  Future<CatalogProductModel> remapCreatedProduct({
    required String localProductId,
    required CatalogProductModel serverProduct,
  }) async {
    if (serverProduct.id.isEmpty)
      throw StateError('Server returned an empty product ID');
    final scope = _scope;
    final db = await database;
    await db.transaction((txn) async {
      if (localProductId != serverProduct.id) {
        await txn.insert('scoped_product_aliases', {
          'alias_id': localProductId,
          'canonical_id': serverProduct.id,
          ..._scopeValues(scope),
        }, conflictAlgorithm: ConflictAlgorithm.replace);
      }
      final local = await txn.query(
        'scoped_catalog_products',
        where: '$_scopeWhere AND id = ?',
        whereArgs: _args(scope, [localProductId]),
        limit: 1,
      );
      await txn.insert('scoped_catalog_products', {
        ...serverProduct.toDb(),
        'title': local.isEmpty ? null : local.first['title'] as String,
        ..._scopeValues(scope),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      await txn.update(
        'scoped_inventory_units',
        {'product_id': serverProduct.id},
        where: '$_scopeWhere AND product_id = ?',
        whereArgs: _args(scope, [localProductId]),
      );
      await txn.update(
        'scoped_weighted_codes',
        {'product_id': serverProduct.id},
        where: '$_scopeWhere AND product_id = ?',
        whereArgs: _args(scope, [localProductId]),
      );
      final pending = await txn.query(
        'scoped_pending_ops',
        where: _scopeWhere,
        whereArgs: _args(scope),
      );
      for (final op in pending) {
        final type = op['op_type'] as String;
        final data =
            jsonDecode(op['payload_json'] as String) as Map<String, dynamic>;
        var changed = false;
        if ((type == 'add_unit' || type == 'bind_weighted') &&
            data['product_id'] == localProductId) {
          data['product_id'] = serverProduct.id;
          changed = true;
        } else if ((type == 'upsert_product' || type == 'create_product') &&
            data['id'] == localProductId) {
          data['id'] = serverProduct.id;
          changed = true;
        }
        if (changed)
          await txn.update(
            'scoped_pending_ops',
            {'payload_json': jsonEncode(data)},
            where: 'id = ?',
            whereArgs: [op['id']],
          );
      }
      if (serverProduct.id != localProductId) {
        await txn.delete(
          'scoped_catalog_products',
          where: '$_scopeWhere AND id = ?',
          whereArgs: _args(scope, [localProductId]),
        );
      }
    });
    return serverProduct;
  }

  @override
  Future<CatalogProductModel?> renameProductAndEnqueue({
    required String productId,
    required String title,
    required String payloadJson,
  }) async {
    final scope = _scope;
    final db = await database;
    return db.transaction((txn) async {
      final canonical = await _resolve(txn, productId, scope);
      final rows = await txn.query(
        'scoped_catalog_products',
        where: '$_scopeWhere AND id = ?',
        whereArgs: _args(scope, [canonical]),
        limit: 1,
      );
      if (rows.isEmpty) return null;
      await txn.update(
        'scoped_catalog_products',
        {'title': title},
        where: '$_scopeWhere AND id = ?',
        whereArgs: _args(scope, [canonical]),
      );
      final payload = jsonDecode(payloadJson) as Map<String, dynamic>;
      payload['id'] = canonical;
      payload['scope'] = scope.toPayload();
      await txn.insert('scoped_pending_ops', {
        'op_type': 'upsert_product',
        'payload_json': jsonEncode(payload),
        'created_at_unix': DateTime.now().millisecondsSinceEpoch ~/ 1000,
        ..._scopeValues(scope),
      });
      return CatalogProductModel.fromDb({...rows.first, 'title': title});
    });
  }

  @override
  Future<CatalogProductModel?> getProductByWeightedPlu(String pluPrefix) async {
    final scope = _scope;
    final rows = await (await database).query(
      'scoped_weighted_codes',
      where: '$_scopeWhere AND plu_prefix = ?',
      whereArgs: _args(scope, [pluPrefix]),
      limit: 1,
    );
    return rows.isEmpty
        ? null
        : getProductById(rows.first['product_id'] as String);
  }

  @override
  Future<String> bindWeightedCode(
    String pluPrefix,
    String productId, {
    String storeHint = '',
  }) async {
    final scope = _scope;
    final db = await database;
    return db.transaction((txn) async {
      final canonical = await _resolve(txn, productId, scope);
      await txn.insert('scoped_weighted_codes', {
        'plu_prefix': pluPrefix,
        'product_id': canonical,
        'store_hint': storeHint,
        ..._scopeValues(scope),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      return canonical;
    });
  }

  @override
  Future<List<InventoryUnitModel>> getInventoryUnits({
    bool includeClosed = false,
  }) async {
    final scope = _scope;
    final db = await database;
    final products = await db.query(
      'scoped_catalog_products',
      where: _scopeWhere,
      whereArgs: _args(scope),
    );
    final byId = {
      for (final row in products)
        row['id'] as String: CatalogProductModel.fromDb(row),
    };
    final rows = await db.query(
      'scoped_inventory_units',
      where: '$_scopeWhere${includeClosed ? '' : " AND status = 'inStock'"}',
      whereArgs: _args(scope),
      orderBy: 'effective_expires_at_unix ASC',
    );
    return rows.map((row) {
      final id = row['product_id'] as String;
      final product =
          byId[id] ??
          CatalogProductModel(
            id: id,
            gtin: '',
            isWeighted: false,
            title: 'Продукт',
            categoryId: 'cat-other',
          );
      return InventoryUnitModel.fromDb(row, product);
    }).toList();
  }

  @override
  Future<void> upsertUnit(InventoryUnitModel unit) async {
    final scope = _scope;
    final db = await database;
    final batch = db.batch();
    batch.insert('scoped_catalog_products', {
      ...unit.product.toDb(),
      ..._scopeValues(scope),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
    batch.insert('scoped_inventory_units', {
      ...unit.toDb(),
      ..._scopeValues(scope),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
    await batch.commit(noResult: true);
  }

  @override
  Future<void> upsertUnits(List<InventoryUnitModel> units) async {
    if (units.isEmpty) return;
    final scope = _scope;
    final batch = (await database).batch();
    for (final unit in units) {
      batch.insert('scoped_catalog_products', {
        ...unit.product.toDb(),
        ..._scopeValues(scope),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      batch.insert('scoped_inventory_units', {
        ...unit.toDb(),
        ..._scopeValues(scope),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }
    await batch.commit(noResult: true);
  }

  @override
  Future<List<InventoryUnitModel>> addUnitsWithPendingOps({
    required List<InventoryUnitModel> units,
    required List<String> payloadJsons,
  }) async {
    if (units.length != payloadJsons.length) {
      throw ArgumentError('units and payloadJsons must have the same length');
    }
    if (units.isEmpty) return const [];
    final scope = _scope;
    final db = await database;
    return db.transaction((txn) async {
      final result = <InventoryUnitModel>[];
      for (var index = 0; index < units.length; index++) {
        final unit = units[index];
        final canonical = await _resolve(txn, unit.productId, scope);
        final rows = await txn.query(
          'scoped_catalog_products',
          where: '$_scopeWhere AND id = ?',
          whereArgs: _args(scope, [canonical]),
          limit: 1,
        );
        if (rows.isEmpty)
          throw StateError('Product not found: ${unit.productId}');
        final product = CatalogProductModel.fromDb(rows.first);
        final canonicalUnit = InventoryUnitModel(
          id: unit.id,
          productId: canonical,
          product: product,
          storageZone: unit.storageZone,
          weightGrams: unit.weightGrams,
          quantityLabel: unit.quantityLabel,
          serialCode: unit.serialCode,
          hasChestnyZnak: unit.hasChestnyZnak,
          addedAt: unit.addedAt,
          sealedExpiresAt: unit.sealedExpiresAt,
          isOpened: unit.isOpened,
          openedAt: unit.openedAt,
          afterOpenHours: unit.afterOpenHours,
          effectiveExpiresAt: unit.effectiveExpiresAt,
          status: unit.status,
          closedAt: unit.closedAt,
          updatedAt: unit.updatedAt,
        );
        final payload = jsonDecode(payloadJsons[index]) as Map<String, dynamic>;
        payload['product_id'] = canonical;
        payload['scope'] = scope.toPayload();
        await txn.insert('scoped_inventory_units', {
          ...canonicalUnit.toDb(),
          ..._scopeValues(scope),
        }, conflictAlgorithm: ConflictAlgorithm.replace);
        await txn.insert('scoped_pending_ops', {
          'op_type': 'add_unit',
          'payload_json': jsonEncode(payload),
          'created_at_unix': DateTime.now().millisecondsSinceEpoch ~/ 1000,
          ..._scopeValues(scope),
        });
        result.add(canonicalUnit);
      }
      return result;
    });
  }

  @override
  Future<void> deleteUnit(String unitId) async {
    final scope = _scope;
    await (await database).delete(
      'scoped_inventory_units',
      where: '$_scopeWhere AND id = ?',
      whereArgs: _args(scope, [unitId]),
    );
  }

  @override
  Future<List<ShoppingListModel>> getShoppingLists() async {
    final scope = _scope;
    final db = await database;
    final lists = await db.query(
      'scoped_shopping_lists',
      where: _scopeWhere,
      whereArgs: _args(scope),
      orderBy: 'updated_at_unix DESC',
    );
    final items = await db.query(
      'scoped_shopping_items',
      where: _scopeWhere,
      whereArgs: _args(scope),
      orderBy: 'sort_order ASC, updated_at_unix ASC',
    );
    final byList = <String, List<ShoppingItemModel>>{};
    for (final row in items) {
      final item = ShoppingItemModel.fromDb(row);
      byList.putIfAbsent(item.listId, () => []).add(item);
    }
    return lists
        .map(
          (row) => ShoppingListModel.fromDb(
            row,
            byList[row['id'] as String] ?? const [],
          ),
        )
        .toList();
  }

  @override
  Future<void> upsertShoppingList(
    ShoppingListModel list, {
    bool syncItems = false,
  }) async {
    final scope = _scope;
    final db = await database;
    await db.transaction((txn) async {
      await txn.insert('scoped_shopping_lists', {
        ...list.toDb(),
        ..._scopeValues(scope),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      if (syncItems) {
        await txn.delete(
          'scoped_shopping_items',
          where: '$_scopeWhere AND list_id = ?',
          whereArgs: _args(scope, [list.id]),
        );
        for (final item in list.items) {
          await txn.insert('scoped_shopping_items', {
            ...item.toDb(),
            ..._scopeValues(scope),
          }, conflictAlgorithm: ConflictAlgorithm.replace);
        }
      }
    });
  }

  @override
  Future<void> deleteShoppingList(String listId) async {
    final scope = _scope;
    final db = await database;
    final batch = db.batch();
    batch.delete(
      'scoped_shopping_items',
      where: '$_scopeWhere AND list_id = ?',
      whereArgs: _args(scope, [listId]),
    );
    batch.delete(
      'scoped_shopping_lists',
      where: '$_scopeWhere AND id = ?',
      whereArgs: _args(scope, [listId]),
    );
    await batch.commit(noResult: true);
  }

  @override
  Future<void> upsertShoppingItem(
    ShoppingItemModel item, {
    FoodDataScope? expectedScope,
  }) async {
    final scope = _scope;
    if (expectedScope != null && expectedScope != scope) {
      throw StateError('Shopping item belongs to another Food data scope');
    }
    await (await database).insert('scoped_shopping_items', {
      ...item.toDb(),
      ..._scopeValues(scope),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  @override
  Future<void> deleteShoppingItem(String itemId) async {
    final scope = _scope;
    await (await database).delete(
      'scoped_shopping_items',
      where: '$_scopeWhere AND id = ?',
      whereArgs: _args(scope, [itemId]),
    );
  }

  @override
  Future<void> uncheckAllShoppingItems(String listId) async {
    final scope = _scope;
    await (await database).update(
      'scoped_shopping_items',
      {
        'is_checked': 0,
        'updated_at_unix': DateTime.now().millisecondsSinceEpoch ~/ 1000,
      },
      where: '$_scopeWhere AND list_id = ?',
      whereArgs: _args(scope, [listId]),
    );
  }

  @override
  Future<int> enqueuePendingOp(
    String opType,
    String payloadJson, {
    FoodDataScope? expectedScope,
  }) async {
    final scope = _scope;
    if (expectedScope != null && expectedScope != scope) {
      throw StateError('Pending operation belongs to another Food data scope');
    }
    final payload = jsonDecode(payloadJson) as Map<String, dynamic>;
    payload['scope'] = scope.toPayload();
    return (await database).insert('scoped_pending_ops', {
      'op_type': opType,
      'payload_json': jsonEncode(payload),
      'created_at_unix': DateTime.now().millisecondsSinceEpoch ~/ 1000,
      ..._scopeValues(scope),
    });
  }

  @override
  Future<List<PendingOpModel>> getPendingOps() async {
    final scope = _scope;
    final rows = await (await database).query(
      'scoped_pending_ops',
      where: _scopeWhere,
      whereArgs: _args(scope),
      orderBy: 'id ASC',
    );
    return rows.map(PendingOpModel.fromDb).toList();
  }

  @override
  Future<void> removePendingOp(int id) async {
    final scope = _scope;
    await (await database).delete(
      'scoped_pending_ops',
      where: '$_scopeWhere AND id = ?',
      whereArgs: _args(scope, [id]),
    );
  }

  @override
  Future<int> countPendingOps() async {
    final scope = _scope;
    final rows = await (await database).rawQuery(
      'SELECT COUNT(*) AS cnt FROM scoped_pending_ops WHERE $_scopeWhere',
      _args(scope),
    );
    return Sqflite.firstIntValue(rows) ?? 0;
  }
}
