import 'dart:convert';

import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import 'package:oxwaldfood/core/models/inventory_models.dart';

class LocalDb {
  Database? _db;
  final String? customPath;

  LocalDb({this.customPath});

  bool get isOpen => _db != null && _db!.isOpen;

  Future<Database> get database async {
    if (_db != null && _db!.isOpen) return _db!;
    await init();
    return _db!;
  }

  Future<void> init() async {
    if (_db != null && _db!.isOpen) return;
    final dbPath =
        customPath ?? p.join(await getDatabasesPath(), 'oxwaldfood.db');
    _db = await openDatabase(
      dbPath,
      version: 3,
      onCreate: (db, version) async {
        await _createSchema(db);
        await _seedDefaults(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          final semiFinished = defaultCategories.firstWhere(
            (c) => c.id == 'cat-semi-finished',
          );
          await db.insert(
            'categories',
            semiFinished.toDb(),
            conflictAlgorithm: ConflictAlgorithm.ignore,
          );
        }
        if (oldVersion < 3) {
          await _createProductAliasesSchema(db);
        }
      },
    );
  }

  Future<void> close() async {
    if (_db != null && _db!.isOpen) {
      await _db!.close();
    }
    _db = null;
  }

  Future<void> _createSchema(Database db) async {
    await db.execute('''
      CREATE TABLE categories (
        id TEXT PRIMARY KEY,
        slug TEXT NOT NULL,
        title_ru TEXT NOT NULL,
        requires_chestny_znak INTEGER NOT NULL DEFAULT 0,
        expiry_policy TEXT NOT NULL DEFAULT 'packageDate',
        freeze_policy TEXT NOT NULL DEFAULT 'allowed',
        freeze_note_ru TEXT NOT NULL DEFAULT '',
        shelf_days_fridge INTEGER NOT NULL DEFAULT 7,
        shelf_days_pantry INTEGER NOT NULL DEFAULT 14,
        shelf_days_freezer INTEGER NOT NULL DEFAULT 90,
        after_open_hours INTEGER NOT NULL DEFAULT 72,
        icon_key TEXT NOT NULL DEFAULT 'food',
        default_zone TEXT NOT NULL DEFAULT 'fridge'
      );
    ''');

    await db.execute('''
      CREATE TABLE catalog_products (
        id TEXT PRIMARY KEY,
        gtin TEXT NOT NULL DEFAULT '',
        is_weighted INTEGER NOT NULL DEFAULT 0,
        title TEXT NOT NULL,
        variety TEXT NOT NULL DEFAULT '',
        brand TEXT NOT NULL DEFAULT '',
        category_id TEXT NOT NULL DEFAULT '',
        category_title_ru TEXT NOT NULL DEFAULT '',
        image_url TEXT NOT NULL DEFAULT '',
        kcal_100g REAL NOT NULL DEFAULT 0,
        proteins_100g REAL NOT NULL DEFAULT 0,
        fats_100g REAL NOT NULL DEFAULT 0,
        carbs_100g REAL NOT NULL DEFAULT 0,
        nutriscore TEXT NOT NULL DEFAULT '',
        requires_chestny_znak INTEGER NOT NULL DEFAULT 0,
        expiry_policy TEXT NOT NULL DEFAULT 'packageDate',
        freeze_policy TEXT NOT NULL DEFAULT 'allowed',
        freeze_note_ru TEXT NOT NULL DEFAULT '',
        shelf_days_fridge INTEGER NOT NULL DEFAULT 7,
        shelf_days_pantry INTEGER NOT NULL DEFAULT 14,
        shelf_days_freezer INTEGER NOT NULL DEFAULT 90,
        after_open_hours INTEGER NOT NULL DEFAULT 72,
        icon_key TEXT NOT NULL DEFAULT 'food',
        default_zone TEXT NOT NULL DEFAULT 'fridge',
        source TEXT NOT NULL DEFAULT 'local'
      );
    ''');
    await db.execute(
      'CREATE INDEX idx_catalog_gtin ON catalog_products(gtin);',
    );

    await db.execute('''
      CREATE TABLE weighted_codes (
        plu_prefix TEXT PRIMARY KEY,
        product_id TEXT NOT NULL,
        store_hint TEXT NOT NULL DEFAULT ''
      );
    ''');

    await db.execute('''
      CREATE TABLE inventory_units (
        id TEXT PRIMARY KEY,
        product_id TEXT NOT NULL,
        storage_zone TEXT NOT NULL DEFAULT 'fridge',
        weight_grams INTEGER NOT NULL DEFAULT 0,
        quantity_label TEXT NOT NULL DEFAULT '',
        serial_code TEXT NOT NULL DEFAULT '',
        has_chestny_znak INTEGER NOT NULL DEFAULT 0,
        added_at_unix INTEGER NOT NULL,
        sealed_expires_at_unix INTEGER NOT NULL,
        is_opened INTEGER NOT NULL DEFAULT 0,
        opened_at_unix INTEGER NOT NULL DEFAULT 0,
        after_open_hours INTEGER NOT NULL DEFAULT 72,
        effective_expires_at_unix INTEGER NOT NULL,
        status TEXT NOT NULL DEFAULT 'inStock',
        closed_at_unix INTEGER NOT NULL DEFAULT 0,
        updated_at_unix INTEGER NOT NULL
      );
    ''');
    await db.execute(
      'CREATE INDEX idx_units_status ON inventory_units(status);',
    );

    await db.execute('''
      CREATE TABLE shopping_lists (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        share_token TEXT NOT NULL DEFAULT '',
        share_url TEXT NOT NULL DEFAULT '',
        share_editable INTEGER NOT NULL DEFAULT 1,
        reminder_days_mask INTEGER NOT NULL DEFAULT 64,
        reminder_time TEXT NOT NULL DEFAULT '11:00',
        updated_at_unix INTEGER NOT NULL
      );
    ''');

    await db.execute('''
      CREATE TABLE shopping_items (
        id TEXT PRIMARY KEY,
        list_id TEXT NOT NULL,
        title TEXT NOT NULL,
        quantity_label TEXT NOT NULL DEFAULT '',
        is_checked INTEGER NOT NULL DEFAULT 0,
        sort_order INTEGER NOT NULL DEFAULT 0,
        updated_at_unix INTEGER NOT NULL
      );
    ''');
    await db.execute(
      'CREATE INDEX idx_shopping_items_list ON shopping_items(list_id);',
    );

    await db.execute('''
      CREATE TABLE pending_ops (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        op_type TEXT NOT NULL,
        payload_json TEXT NOT NULL,
        created_at_unix INTEGER NOT NULL
      );
    ''');

    await db.execute('''
      CREATE TABLE app_meta (
        key TEXT PRIMARY KEY,
        value TEXT NOT NULL
      );
    ''');

    await _createProductAliasesSchema(db);
  }

  Future<void> _createProductAliasesSchema(DatabaseExecutor db) async {
    await db.execute('''
      CREATE TABLE product_aliases (
        alias_id TEXT PRIMARY KEY,
        canonical_id TEXT NOT NULL
      );
    ''');
  }

  Future<String> _resolveProductId(
    DatabaseExecutor db,
    String productId,
  ) async {
    var current = productId;
    final visited = <String>{};
    while (visited.add(current)) {
      final rows = await db.query(
        'product_aliases',
        where: 'alias_id = ?',
        whereArgs: [current],
        limit: 1,
      );
      if (rows.isEmpty) return current;
      current = rows.first['canonical_id'] as String;
    }
    throw StateError('Product alias cycle detected for $productId');
  }

  Future<String> resolveProductId(String productId) async {
    final db = await database;
    return _resolveProductId(db, productId);
  }

  Future<void> _seedDefaults(Database db) async {
    final batch = db.batch();
    for (final cat in defaultCategories) {
      batch.insert(
        'categories',
        cat.toDb(),
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }
    for (final prod in defaultWeightedProducts) {
      batch.insert(
        'catalog_products',
        prod.toDb(),
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }
    final nowUnix = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    batch.insert('shopping_lists', {
      'id': 'default-weekly-list',
      'title': 'Покупки на неделю',
      'share_token': '',
      'share_url': '',
      'share_editable': 1,
      'reminder_days_mask': 64, // Воскресенье
      'reminder_time': '11:00',
      'updated_at_unix': nowUnix,
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
    await batch.commit(noResult: true);
  }

  // --- Meta ---
  Future<String?> getMeta(String key) async {
    final db = await database;
    final rows = await db.query(
      'app_meta',
      where: 'key = ?',
      whereArgs: [key],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return rows.first['value'] as String?;
  }

  Future<void> setMeta(String key, String value) async {
    final db = await database;
    await db.insert('app_meta', {
      'key': key,
      'value': value,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  // --- Categories ---
  Future<List<CategoryModel>> getCategories() async {
    final db = await database;
    final rows = await db.query('categories', orderBy: 'title_ru ASC');
    return rows.map(CategoryModel.fromDb).toList();
  }

  Future<void> upsertCategories(List<CategoryModel> categories) async {
    if (categories.isEmpty) return;
    final db = await database;
    final batch = db.batch();
    for (final c in categories) {
      batch.insert(
        'categories',
        c.toDb(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
  }

  // --- Catalog Products ---
  Future<List<CatalogProductModel>> getCatalogProducts({
    bool weightedOnly = false,
    String query = '',
    int limit = 100,
  }) async {
    final db = await database;
    final rows = await db.query(
      'catalog_products',
      where: weightedOnly ? 'is_weighted = 1' : null,
      orderBy: 'title ASC',
    );
    var products = rows.map(CatalogProductModel.fromDb).toList();
    final q = query.trim().toLowerCase();
    if (q.isNotEmpty) {
      products = products.where((p) {
        return p.title.toLowerCase().contains(q) ||
            p.variety.toLowerCase().contains(q) ||
            p.brand.toLowerCase().contains(q) ||
            p.categoryTitleRu.toLowerCase().contains(q) ||
            p.gtin.toLowerCase().contains(q);
      }).toList();
    }
    if (products.length > limit) {
      return products.sublist(0, limit);
    }
    return products;
  }

  Future<CatalogProductModel?> getProductById(String id) async {
    final db = await database;
    final canonicalId = await _resolveProductId(db, id);
    final rows = await db.query(
      'catalog_products',
      where: 'id = ?',
      whereArgs: [canonicalId],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return CatalogProductModel.fromDb(rows.first);
  }

  Future<CatalogProductModel?> getProductByGtin(String gtin) async {
    final db = await database;
    final clean = gtin.trim();
    final ean13 = clean.length == 14 && clean.startsWith('0')
        ? clean.substring(1)
        : clean;
    final gtin14 = clean.length == 13 ? '0$clean' : clean;
    final rows = await db.query(
      'catalog_products',
      where: 'gtin = ? OR gtin = ? OR gtin = ?',
      whereArgs: [clean, ean13, gtin14],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return CatalogProductModel.fromDb(rows.first);
  }

  Future<void> upsertProduct(CatalogProductModel product) async {
    final db = await database;
    await db.insert(
      'catalog_products',
      product.toDb(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> upsertProducts(List<CatalogProductModel> products) async {
    if (products.isEmpty) return;
    final db = await database;
    final batch = db.batch();
    for (final prod in products) {
      batch.insert(
        'catalog_products',
        prod.toDb(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
  }

  Future<CatalogProductModel> remapCreatedProduct({
    required String localProductId,
    required CatalogProductModel serverProduct,
  }) async {
    if (serverProduct.id.isEmpty) {
      throw StateError('Server returned an empty product ID');
    }

    final db = await database;
    await db.transaction((txn) async {
      if (localProductId != serverProduct.id) {
        await txn.insert('product_aliases', {
          'alias_id': localProductId,
          'canonical_id': serverProduct.id,
        }, conflictAlgorithm: ConflictAlgorithm.replace);
      }
      final localRows = await txn.query(
        'catalog_products',
        where: 'id = ?',
        whereArgs: [localProductId],
        limit: 1,
      );
      final localTitle = localRows.isEmpty
          ? null
          : localRows.first['title'] as String?;
      await txn.insert('catalog_products', {
        ...serverProduct.toDb(),
        'title': ?localTitle,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      await txn.update(
        'inventory_units',
        {'product_id': serverProduct.id},
        where: 'product_id = ?',
        whereArgs: [localProductId],
      );
      await txn.update(
        'weighted_codes',
        {'product_id': serverProduct.id},
        where: 'product_id = ?',
        whereArgs: [localProductId],
      );

      final pendingOps = await txn.query('pending_ops');
      for (final op in pendingOps) {
        final opType = op['op_type'] as String;
        final data =
            jsonDecode(op['payload_json'] as String) as Map<String, dynamic>;
        var changed = false;
        if ((opType == 'add_unit' || opType == 'bind_weighted') &&
            data['product_id'] == localProductId) {
          data['product_id'] = serverProduct.id;
          changed = true;
        } else if (opType == 'upsert_product' && data['id'] == localProductId) {
          data['id'] = serverProduct.id;
          changed = true;
        }
        if (changed) {
          await txn.update(
            'pending_ops',
            {'payload_json': jsonEncode(data)},
            where: 'id = ?',
            whereArgs: [op['id']],
          );
        }
      }

      if (serverProduct.id != localProductId) {
        await txn.delete(
          'catalog_products',
          where: 'id = ?',
          whereArgs: [localProductId],
        );
      }
    });
    return serverProduct;
  }

  Future<CatalogProductModel?> renameProductAndEnqueue({
    required String productId,
    required String title,
    required String payloadJson,
  }) async {
    final db = await database;
    return db.transaction((txn) async {
      final canonicalId = await _resolveProductId(txn, productId);
      final rows = await txn.query(
        'catalog_products',
        where: 'id = ?',
        whereArgs: [canonicalId],
        limit: 1,
      );
      if (rows.isEmpty) return null;

      await txn.update(
        'catalog_products',
        {'title': title},
        where: 'id = ?',
        whereArgs: [canonicalId],
      );
      final payload = jsonDecode(payloadJson) as Map<String, dynamic>;
      payload['id'] = canonicalId;
      await txn.insert('pending_ops', {
        'op_type': 'upsert_product',
        'payload_json': jsonEncode(payload),
        'created_at_unix': DateTime.now().millisecondsSinceEpoch ~/ 1000,
      });
      return CatalogProductModel.fromDb({...rows.first, 'title': title});
    });
  }

  // --- Weighted Codes ---
  Future<CatalogProductModel?> getProductByWeightedPlu(String pluPrefix) async {
    final db = await database;
    final rows = await db.query(
      'weighted_codes',
      where: 'plu_prefix = ?',
      whereArgs: [pluPrefix],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    final productId = rows.first['product_id'] as String;
    return getProductById(productId);
  }

  Future<String> bindWeightedCode(
    String pluPrefix,
    String productId, {
    String storeHint = '',
  }) async {
    final db = await database;
    return db.transaction((txn) async {
      final canonicalId = await _resolveProductId(txn, productId);
      await txn.insert('weighted_codes', {
        'plu_prefix': pluPrefix,
        'product_id': canonicalId,
        'store_hint': storeHint,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      return canonicalId;
    });
  }

  // --- Inventory Units ---
  Future<List<InventoryUnitModel>> getInventoryUnits({
    bool includeClosed = false,
  }) async {
    final db = await database;
    final productRows = await db.query('catalog_products');
    final productMap = <String, CatalogProductModel>{
      for (final row in productRows)
        row['id'] as String: CatalogProductModel.fromDb(row),
    };

    final unitRows = await db.query(
      'inventory_units',
      where: includeClosed ? null : "status = 'inStock'",
      orderBy: 'effective_expires_at_unix ASC',
    );

    final result = <InventoryUnitModel>[];
    for (final row in unitRows) {
      final pid = row['product_id'] as String;
      final prod =
          productMap[pid] ??
          CatalogProductModel(
            id: pid,
            gtin: '',
            isWeighted: false,
            title: 'Продукт',
            categoryId: 'cat-other',
          );
      result.add(InventoryUnitModel.fromDb(row, prod));
    }
    return result;
  }

  Future<void> upsertUnit(InventoryUnitModel unit) async {
    final db = await database;
    await db.insert(
      'catalog_products',
      unit.product.toDb(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    await db.insert(
      'inventory_units',
      unit.toDb(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> upsertUnits(List<InventoryUnitModel> units) async {
    if (units.isEmpty) return;
    final db = await database;
    final batch = db.batch();
    for (final unit in units) {
      batch.insert(
        'catalog_products',
        unit.product.toDb(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      batch.insert(
        'inventory_units',
        unit.toDb(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
  }

  Future<List<InventoryUnitModel>> addUnitsWithPendingOps({
    required List<InventoryUnitModel> units,
    required List<String> payloadJsons,
  }) async {
    if (units.length != payloadJsons.length) {
      throw ArgumentError('units and payloadJsons must have the same length');
    }
    if (units.isEmpty) return const [];

    final db = await database;
    final nowUnix = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    return db.transaction((txn) async {
      final canonicalUnits = <InventoryUnitModel>[];
      for (var i = 0; i < units.length; i++) {
        final unit = units[i];
        final canonicalId = await _resolveProductId(txn, unit.productId);
        final productRows = await txn.query(
          'catalog_products',
          where: 'id = ?',
          whereArgs: [canonicalId],
          limit: 1,
        );
        if (productRows.isEmpty) {
          throw StateError('Product not found: ${unit.productId}');
        }
        final product = CatalogProductModel.fromDb(productRows.first);
        final canonicalUnit = InventoryUnitModel(
          id: unit.id,
          productId: canonicalId,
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
        final payload = jsonDecode(payloadJsons[i]) as Map<String, dynamic>;
        payload['product_id'] = canonicalId;
        await txn.insert(
          'catalog_products',
          product.toDb(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
        await txn.insert(
          'inventory_units',
          canonicalUnit.toDb(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
        await txn.insert('pending_ops', {
          'op_type': 'add_unit',
          'payload_json': jsonEncode(payload),
          'created_at_unix': nowUnix,
        });
        canonicalUnits.add(canonicalUnit);
      }
      return canonicalUnits;
    });
  }

  Future<void> deleteUnit(String unitId) async {
    final db = await database;
    await db.delete('inventory_units', where: 'id = ?', whereArgs: [unitId]);
  }

  // --- Shopping Lists & Items ---
  Future<List<ShoppingListModel>> getShoppingLists() async {
    final db = await database;
    final listRows = await db.query(
      'shopping_lists',
      orderBy: 'updated_at_unix DESC',
    );
    final itemRows = await db.query(
      'shopping_items',
      orderBy: 'sort_order ASC, updated_at_unix ASC',
    );

    final itemsByList = <String, List<ShoppingItemModel>>{};
    for (final row in itemRows) {
      final item = ShoppingItemModel.fromDb(row);
      itemsByList.putIfAbsent(item.listId, () => []).add(item);
    }

    return listRows
        .map(
          (r) => ShoppingListModel.fromDb(
            r,
            itemsByList[r['id'] as String] ?? const [],
          ),
        )
        .toList();
  }

  Future<void> upsertShoppingList(
    ShoppingListModel list, {
    bool syncItems = false,
  }) async {
    final db = await database;
    final batch = db.batch();
    batch.insert(
      'shopping_lists',
      list.toDb(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    if (syncItems) {
      batch.delete(
        'shopping_items',
        where: 'list_id = ?',
        whereArgs: [list.id],
      );
      for (final item in list.items) {
        batch.insert(
          'shopping_items',
          item.toDb(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    }
    await batch.commit(noResult: true);
  }

  Future<void> deleteShoppingList(String listId) async {
    final db = await database;
    final batch = db.batch();
    batch.delete('shopping_items', where: 'list_id = ?', whereArgs: [listId]);
    batch.delete('shopping_lists', where: 'id = ?', whereArgs: [listId]);
    await batch.commit(noResult: true);
  }

  Future<void> upsertShoppingItem(ShoppingItemModel item) async {
    final db = await database;
    await db.insert(
      'shopping_items',
      item.toDb(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> deleteShoppingItem(String itemId) async {
    final db = await database;
    await db.delete('shopping_items', where: 'id = ?', whereArgs: [itemId]);
  }

  Future<void> uncheckAllShoppingItems(String listId) async {
    final db = await database;
    final nowUnix = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    await db.update(
      'shopping_items',
      {'is_checked': 0, 'updated_at_unix': nowUnix},
      where: 'list_id = ?',
      whereArgs: [listId],
    );
  }

  // --- Offline Mutation Outbox ---
  Future<int> enqueuePendingOp(String opType, String payloadJson) async {
    final db = await database;
    return db.insert('pending_ops', {
      'op_type': opType,
      'payload_json': payloadJson,
      'created_at_unix': DateTime.now().millisecondsSinceEpoch ~/ 1000,
    });
  }

  Future<List<PendingOpModel>> getPendingOps() async {
    final db = await database;
    final rows = await db.query('pending_ops', orderBy: 'id ASC');
    return rows.map(PendingOpModel.fromDb).toList();
  }

  Future<void> removePendingOp(int id) async {
    final db = await database;
    await db.delete('pending_ops', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> countPendingOps() async {
    final db = await database;
    final res = await db.rawQuery('SELECT COUNT(*) as cnt FROM pending_ops');
    return Sqflite.firstIntValue(res) ?? 0;
  }

  // --- Default Russian Seed Data ---
  static const List<CategoryModel> defaultCategories = [
    CategoryModel(
      id: 'cat-dairy',
      slug: 'dairy',
      titleRu: 'Молочные продукты',
      requiresChestnyZnak: true,
      expiryPolicy: ExpiryPolicyType.packageDate,
      freezePolicy: FreezePolicyType.warnQuality,
      freezeNoteRu:
          'Молоко и кефир при разморозке могут расслоиться — лучше для выпечки.',
      shelfDaysFridge: 7,
      shelfDaysPantry: 1,
      shelfDaysFreezer: 60,
      afterOpenHours: 72,
      iconKey: 'dairy',
      defaultZone: StorageZoneType.fridge,
    ),
    CategoryModel(
      id: 'cat-cheese',
      slug: 'cheese',
      titleRu: 'Сыры',
      requiresChestnyZnak: true,
      expiryPolicy: ExpiryPolicyType.packageDate,
      freezePolicy: FreezePolicyType.warnQuality,
      freezeNoteRu:
          'Твёрдый сыр можно заморозить для пиццы/запеканок, но он станет крошливым.',
      shelfDaysFridge: 14,
      shelfDaysPantry: 1,
      shelfDaysFreezer: 90,
      afterOpenHours: 120,
      iconKey: 'cheese',
      defaultZone: StorageZoneType.fridge,
    ),
    CategoryModel(
      id: 'cat-meat',
      slug: 'meat',
      titleRu: 'Мясо и птица',
      requiresChestnyZnak: false,
      expiryPolicy: ExpiryPolicyType.packageDate,
      freezePolicy: FreezePolicyType.allowed,
      freezeNoteRu: 'Отлично хранится в морозилке до 90 дней.',
      shelfDaysFridge: 3,
      shelfDaysPantry: 0,
      shelfDaysFreezer: 90,
      afterOpenHours: 24,
      iconKey: 'meat',
      defaultZone: StorageZoneType.fridge,
    ),
    CategoryModel(
      id: 'cat-fish',
      slug: 'fish',
      titleRu: 'Рыба и морепродукты',
      requiresChestnyZnak: false,
      expiryPolicy: ExpiryPolicyType.packageDate,
      freezePolicy: FreezePolicyType.allowed,
      freezeNoteRu: 'Можно замораживать до 90 дней.',
      shelfDaysFridge: 2,
      shelfDaysPantry: 0,
      shelfDaysFreezer: 90,
      afterOpenHours: 24,
      iconKey: 'fish',
      defaultZone: StorageZoneType.fridge,
    ),
    CategoryModel(
      id: 'cat-vegetables',
      slug: 'vegetables',
      titleRu: 'Овощи и корнеплоды',
      requiresChestnyZnak: false,
      expiryPolicy: ExpiryPolicyType.autoByCategory,
      freezePolicy: FreezePolicyType.warnQuality,
      freezeNoteRu:
          'Сырой картофель, огурцы и томаты теряют текстуру при заморозке.',
      shelfDaysFridge: 14,
      shelfDaysPantry: 21,
      shelfDaysFreezer: 90,
      afterOpenHours: 168,
      iconKey: 'vegetable',
      defaultZone: StorageZoneType.pantry,
    ),
    CategoryModel(
      id: 'cat-fresh-veg',
      slug: 'fresh-veg',
      titleRu: 'Свежие огурцы и томаты',
      requiresChestnyZnak: false,
      expiryPolicy: ExpiryPolicyType.autoByCategory,
      freezePolicy: FreezePolicyType.forbidden,
      freezeNoteRu:
          'Свежие огурцы и салатные овощи содержат много воды — после заморозки превращаются в кашу.',
      shelfDaysFridge: 8,
      shelfDaysPantry: 4,
      shelfDaysFreezer: 0,
      afterOpenHours: 120,
      iconKey: 'vegetable',
      defaultZone: StorageZoneType.fridge,
    ),
    CategoryModel(
      id: 'cat-fruits',
      slug: 'fruits',
      titleRu: 'Фрукты и ягоды',
      requiresChestnyZnak: false,
      expiryPolicy: ExpiryPolicyType.autoByCategory,
      freezePolicy: FreezePolicyType.warnQuality,
      freezeNoteRu: 'После заморозки фрукты подходят для смузи и компотов.',
      shelfDaysFridge: 10,
      shelfDaysPantry: 6,
      shelfDaysFreezer: 120,
      afterOpenHours: 120,
      iconKey: 'fruit',
      defaultZone: StorageZoneType.fridge,
    ),
    CategoryModel(
      id: 'cat-greens',
      slug: 'greens',
      titleRu: 'Зелень',
      requiresChestnyZnak: false,
      expiryPolicy: ExpiryPolicyType.autoByCategory,
      freezePolicy: FreezePolicyType.allowed,
      freezeNoteRu:
          'Нарезанная зелень отлично переносит заморозку до 120 дней.',
      shelfDaysFridge: 6,
      shelfDaysPantry: 1,
      shelfDaysFreezer: 120,
      afterOpenHours: 96,
      iconKey: 'greens',
      defaultZone: StorageZoneType.fridge,
    ),
    CategoryModel(
      id: 'cat-eggs',
      slug: 'eggs',
      titleRu: 'Яйца',
      requiresChestnyZnak: false,
      expiryPolicy: ExpiryPolicyType.packageDate,
      freezePolicy: FreezePolicyType.forbidden,
      freezeNoteRu:
          'Сырые яйца в скорлупе нельзя замораживать — скорлупа лопнет.',
      shelfDaysFridge: 25,
      shelfDaysPantry: 14,
      shelfDaysFreezer: 0,
      afterOpenHours: 600,
      iconKey: 'eggs',
      defaultZone: StorageZoneType.fridge,
    ),
    CategoryModel(
      id: 'cat-bakery',
      slug: 'bakery',
      titleRu: 'Хлеб и выпечка',
      requiresChestnyZnak: false,
      expiryPolicy: ExpiryPolicyType.packageDate,
      freezePolicy: FreezePolicyType.allowed,
      freezeNoteRu: 'Хлеб отлично хранится в морозилке до 60 дней.',
      shelfDaysFridge: 7,
      shelfDaysPantry: 4,
      shelfDaysFreezer: 60,
      afterOpenHours: 72,
      iconKey: 'bakery',
      defaultZone: StorageZoneType.pantry,
    ),
    CategoryModel(
      id: 'cat-grocery',
      slug: 'grocery',
      titleRu: 'Крупы и макароны',
      requiresChestnyZnak: false,
      expiryPolicy: ExpiryPolicyType.packageDate,
      freezePolicy: FreezePolicyType.forbidden,
      freezeNoteRu:
          'Сухие крупы и макароны не требуют заморозки — храните в сухой полке.',
      shelfDaysFridge: 180,
      shelfDaysPantry: 365,
      shelfDaysFreezer: 0,
      afterOpenHours: 2160,
      iconKey: 'grocery',
      defaultZone: StorageZoneType.pantry,
    ),
    CategoryModel(
      id: 'cat-drinks',
      slug: 'drinks',
      titleRu: 'Напитки и вода',
      requiresChestnyZnak: true,
      expiryPolicy: ExpiryPolicyType.packageDate,
      freezePolicy: FreezePolicyType.forbidden,
      freezeNoteRu: 'Герметичные бутылки и банки могут лопнуть в морозилке.',
      shelfDaysFridge: 14,
      shelfDaysPantry: 90,
      shelfDaysFreezer: 0,
      afterOpenHours: 72,
      iconKey: 'drink',
      defaultZone: StorageZoneType.fridge,
    ),
    CategoryModel(
      id: 'cat-sauces',
      slug: 'sauces',
      titleRu: 'Соусы и консервы',
      requiresChestnyZnak: false,
      expiryPolicy: ExpiryPolicyType.packageDate,
      freezePolicy: FreezePolicyType.forbidden,
      freezeNoteRu:
          'Майонез и стеклянные банки нельзя замораживать (расслаиваются/лопаются).',
      shelfDaysFridge: 60,
      shelfDaysPantry: 180,
      shelfDaysFreezer: 0,
      afterOpenHours: 336,
      iconKey: 'sauce',
      defaultZone: StorageZoneType.fridge,
    ),
    CategoryModel(
      id: 'cat-semi-finished',
      slug: 'semi-finished',
      titleRu: 'Полуфабрикаты',
      requiresChestnyZnak: false,
      expiryPolicy: ExpiryPolicyType.packageDate,
      freezePolicy: FreezePolicyType.allowed,
      freezeNoteRu: 'Большинство полуфабрикатов можно заморозить до 90 дней.',
      shelfDaysFridge: 3,
      shelfDaysPantry: 0,
      shelfDaysFreezer: 90,
      afterOpenHours: 24,
      iconKey: 'food',
      defaultZone: StorageZoneType.fridge,
    ),
  ];

  static const List<CatalogProductModel> defaultWeightedProducts = [
    CatalogProductModel(
      id: 'w-potato-regular',
      gtin: '',
      isWeighted: true,
      title: 'Картофель обыкновенный',
      variety: 'Мытый / белый',
      categoryId: 'cat-vegetables',
      categoryTitleRu: 'Овощи и корнеплоды',
      kcal100g: 77,
      proteins100g: 2.0,
      fats100g: 0.4,
      carbs100g: 16.3,
      nutriscore: 'A',
      expiryPolicy: ExpiryPolicyType.autoByCategory,
      freezePolicy: FreezePolicyType.forbidden,
      freezeNoteRu:
          'Сырой картофель в морозилке становится сладким и водянистым.',
      shelfDaysFridge: 21,
      shelfDaysPantry: 30,
      shelfDaysFreezer: 0,
      afterOpenHours: 504,
      iconKey: 'vegetable',
      defaultZone: StorageZoneType.pantry,
      source: 'seed',
    ),
    CatalogProductModel(
      id: 'w-potato-red',
      gtin: '',
      isWeighted: true,
      title: 'Картофель красный',
      variety: 'Для жарки и запекания',
      categoryId: 'cat-vegetables',
      categoryTitleRu: 'Овощи и корнеплоды',
      kcal100g: 75,
      proteins100g: 2.1,
      fats100g: 0.3,
      carbs100g: 15.9,
      nutriscore: 'A',
      expiryPolicy: ExpiryPolicyType.autoByCategory,
      freezePolicy: FreezePolicyType.forbidden,
      freezeNoteRu: 'Сырой картофель нельзя замораживать.',
      shelfDaysFridge: 21,
      shelfDaysPantry: 28,
      shelfDaysFreezer: 0,
      afterOpenHours: 504,
      iconKey: 'vegetable',
      defaultZone: StorageZoneType.pantry,
      source: 'seed',
    ),
    CatalogProductModel(
      id: 'w-carrot',
      gtin: '',
      isWeighted: true,
      title: 'Морковь',
      variety: 'Мытая',
      categoryId: 'cat-vegetables',
      categoryTitleRu: 'Овощи и корнеплоды',
      kcal100g: 35,
      proteins100g: 1.3,
      fats100g: 0.1,
      carbs100g: 6.9,
      nutriscore: 'A',
      expiryPolicy: ExpiryPolicyType.autoByCategory,
      freezePolicy: FreezePolicyType.allowed,
      freezeNoteRu:
          'Натёртую морковь удобно замораживать порционно до 120 дней.',
      shelfDaysFridge: 21,
      shelfDaysPantry: 10,
      shelfDaysFreezer: 120,
      afterOpenHours: 336,
      iconKey: 'vegetable',
      defaultZone: StorageZoneType.fridge,
      source: 'seed',
    ),
    CatalogProductModel(
      id: 'w-onion',
      gtin: '',
      isWeighted: true,
      title: 'Лук репчатый',
      variety: 'Золотистый',
      categoryId: 'cat-vegetables',
      categoryTitleRu: 'Овощи и корнеплоды',
      kcal100g: 41,
      proteins100g: 1.4,
      fats100g: 0.2,
      carbs100g: 8.2,
      nutriscore: 'A',
      expiryPolicy: ExpiryPolicyType.autoByCategory,
      freezePolicy: FreezePolicyType.warnQuality,
      freezeNoteRu: 'После заморозки подходит только для жарки и супов.',
      shelfDaysFridge: 30,
      shelfDaysPantry: 45,
      shelfDaysFreezer: 90,
      afterOpenHours: 720,
      iconKey: 'vegetable',
      defaultZone: StorageZoneType.pantry,
      source: 'seed',
    ),
    CatalogProductModel(
      id: 'w-tomato-pink',
      gtin: '',
      isWeighted: true,
      title: 'Томаты розовые',
      variety: 'Салатные',
      categoryId: 'cat-fresh-veg',
      categoryTitleRu: 'Свежие огурцы и томаты',
      kcal100g: 20,
      proteins100g: 0.9,
      fats100g: 0.2,
      carbs100g: 3.9,
      nutriscore: 'A',
      expiryPolicy: ExpiryPolicyType.autoByCategory,
      freezePolicy: FreezePolicyType.warnQuality,
      freezeNoteRu: 'После разморозки годятся только для соусов и рагу.',
      shelfDaysFridge: 7,
      shelfDaysPantry: 4,
      shelfDaysFreezer: 90,
      afterOpenHours: 96,
      iconKey: 'vegetable',
      defaultZone: StorageZoneType.fridge,
      source: 'seed',
    ),
    CatalogProductModel(
      id: 'w-cucumber',
      gtin: '',
      isWeighted: true,
      title: 'Огурцы короткоплодные',
      variety: 'Свежие',
      categoryId: 'cat-fresh-veg',
      categoryTitleRu: 'Свежие огурцы и томаты',
      kcal100g: 15,
      proteins100g: 0.8,
      fats100g: 0.1,
      carbs100g: 2.8,
      nutriscore: 'A',
      expiryPolicy: ExpiryPolicyType.autoByCategory,
      freezePolicy: FreezePolicyType.forbidden,
      freezeNoteRu:
          'Огурцы на 95% состоят из воды — заморозка полностью разрушает текстуру.',
      shelfDaysFridge: 7,
      shelfDaysPantry: 2,
      shelfDaysFreezer: 0,
      afterOpenHours: 96,
      iconKey: 'vegetable',
      defaultZone: StorageZoneType.fridge,
      source: 'seed',
    ),
    CatalogProductModel(
      id: 'w-apple-gala',
      gtin: '',
      isWeighted: true,
      title: 'Яблоки Гала',
      variety: 'Сладкие',
      categoryId: 'cat-fruits',
      categoryTitleRu: 'Фрукты и ягоды',
      kcal100g: 52,
      proteins100g: 0.3,
      fats100g: 0.2,
      carbs100g: 13.8,
      nutriscore: 'A',
      expiryPolicy: ExpiryPolicyType.autoByCategory,
      freezePolicy: FreezePolicyType.warnQuality,
      freezeNoteRu: 'После разморозки подходят для пирогов и компота.',
      shelfDaysFridge: 21,
      shelfDaysPantry: 10,
      shelfDaysFreezer: 120,
      afterOpenHours: 240,
      iconKey: 'fruit',
      defaultZone: StorageZoneType.fridge,
      source: 'seed',
    ),
    CatalogProductModel(
      id: 'w-banana',
      gtin: '',
      isWeighted: true,
      title: 'Бананы',
      variety: 'Спелые',
      categoryId: 'cat-fruits',
      categoryTitleRu: 'Фрукты и ягоды',
      kcal100g: 89,
      proteins100g: 1.1,
      fats100g: 0.3,
      carbs100g: 22.8,
      nutriscore: 'A',
      expiryPolicy: ExpiryPolicyType.autoByCategory,
      freezePolicy: FreezePolicyType.allowed,
      freezeNoteRu:
          'Очищенные бананы отлично замораживаются для смузи до 90 дней.',
      shelfDaysFridge: 5,
      shelfDaysPantry: 5,
      shelfDaysFreezer: 90,
      afterOpenHours: 96,
      iconKey: 'fruit',
      defaultZone: StorageZoneType.pantry,
      source: 'seed',
    ),
    CatalogProductModel(
      id: 'w-dill',
      gtin: '',
      isWeighted: true,
      title: 'Укроп свежий',
      variety: 'Пучок / весовой',
      categoryId: 'cat-greens',
      categoryTitleRu: 'Зелень',
      kcal100g: 40,
      proteins100g: 2.5,
      fats100g: 0.5,
      carbs100g: 6.3,
      nutriscore: 'A',
      expiryPolicy: ExpiryPolicyType.autoByCategory,
      freezePolicy: FreezePolicyType.allowed,
      freezeNoteRu: 'Отлично замораживается в нарезанном виде до 120 дней.',
      shelfDaysFridge: 6,
      shelfDaysPantry: 1,
      shelfDaysFreezer: 120,
      afterOpenHours: 72,
      iconKey: 'greens',
      defaultZone: StorageZoneType.fridge,
      source: 'seed',
    ),
    CatalogProductModel(
      id: 'w-chicken-fillet',
      gtin: '',
      isWeighted: true,
      title: 'Куриное филе (весовое)',
      variety: 'Охлаждённое',
      categoryId: 'cat-meat',
      categoryTitleRu: 'Мясо и птица',
      kcal100g: 113,
      proteins100g: 23.6,
      fats100g: 1.9,
      carbs100g: 0.4,
      nutriscore: 'A',
      expiryPolicy: ExpiryPolicyType.autoByCategory,
      freezePolicy: FreezePolicyType.allowed,
      freezeNoteRu: 'Отлично переносит заморозку до 90 дней.',
      shelfDaysFridge: 3,
      shelfDaysPantry: 0,
      shelfDaysFreezer: 90,
      afterOpenHours: 24,
      iconKey: 'meat',
      defaultZone: StorageZoneType.fridge,
      source: 'seed',
    ),
    CatalogProductModel(
      id: 'w-cheese-russian',
      gtin: '',
      isWeighted: true,
      title: 'Сыр Российский (весовой)',
      variety: 'Полутвёрдый 50%',
      categoryId: 'cat-cheese',
      categoryTitleRu: 'Сыры',
      kcal100g: 363,
      proteins100g: 23.4,
      fats100g: 30.0,
      carbs100g: 0.0,
      nutriscore: 'D',
      expiryPolicy: ExpiryPolicyType.autoByCategory,
      freezePolicy: FreezePolicyType.warnQuality,
      freezeNoteRu: 'После заморозки лучше использовать в тёртом виде.',
      shelfDaysFridge: 14,
      shelfDaysPantry: 0,
      shelfDaysFreezer: 90,
      afterOpenHours: 120,
      iconKey: 'cheese',
      defaultZone: StorageZoneType.fridge,
      source: 'seed',
    ),
    CatalogProductModel(
      id: 'w-mushrooms',
      gtin: '',
      isWeighted: true,
      title: 'Шампиньоны свежие',
      variety: 'Весовые',
      categoryId: 'cat-vegetables',
      categoryTitleRu: 'Овощи и корнеплоды',
      kcal100g: 27,
      proteins100g: 4.3,
      fats100g: 1.0,
      carbs100g: 0.1,
      nutriscore: 'A',
      expiryPolicy: ExpiryPolicyType.autoByCategory,
      freezePolicy: FreezePolicyType.allowed,
      freezeNoteRu: 'Нарезанные грибы можно замораживать до 90 дней.',
      shelfDaysFridge: 5,
      shelfDaysPantry: 1,
      shelfDaysFreezer: 90,
      afterOpenHours: 72,
      iconKey: 'vegetable',
      defaultZone: StorageZoneType.fridge,
      source: 'seed',
    ),
    CatalogProductModel(
      id: 'w-avocado',
      gtin: '',
      isWeighted: true,
      title: 'Авокадо Хасс',
      variety: 'Спелое',
      categoryId: 'cat-fruits',
      categoryTitleRu: 'Фрукты и ягоды',
      kcal100g: 160,
      proteins100g: 2.0,
      fats100g: 14.7,
      carbs100g: 8.5,
      nutriscore: 'A',
      expiryPolicy: ExpiryPolicyType.autoByCategory,
      freezePolicy: FreezePolicyType.warnQuality,
      freezeNoteRu: 'Замораживать лучше в виде пюре с лимонным соком.',
      shelfDaysFridge: 6,
      shelfDaysPantry: 4,
      shelfDaysFreezer: 60,
      afterOpenHours: 48,
      iconKey: 'fruit',
      defaultZone: StorageZoneType.fridge,
      source: 'seed',
    ),
  ];
}
