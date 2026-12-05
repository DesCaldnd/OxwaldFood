import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/data/local/local_db.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  group('LocalDb SQLite CRUD & Outbox', () {
    late LocalDb db;

    setUp(() async {
      db = LocalDb(customPath: inMemoryDatabasePath);
      await db.init();
    });

    tearDown(() async {
      await db.close();
    });

    test(
      'seeds Russian categories, weighted produce, and default shopping list',
      () async {
        final categories = await db.getCategories();
        expect(categories.length, greaterThanOrEqualTo(10));
        expect(
          categories.any((c) => c.slug == 'dairy' && c.requiresChestnyZnak),
          isTrue,
        );
        expect(categories.any((c) => c.id == 'cat-semi-finished'), isTrue);

        final potatoes = await db.getCatalogProducts(
          weightedOnly: true,
          query: 'картофель',
        );
        expect(potatoes.length, greaterThanOrEqualTo(2));

        final lists = await db.getShoppingLists();
        expect(lists.length, 1);
        expect(lists.first.reminderDaysMask, 64);
      },
    );

    test(
      'persists inventory units, weighted PLU bindings, shopping items, and pending_ops',
      () async {
        final now = DateTime.now();
        final carrot = (await db.getCatalogProducts(
          weightedOnly: true,
          query: 'Морковь',
        )).first;

        // Bind weighted PLU
        await db.bindWeightedCode('2200111', carrot.id, storeHint: 'Пятёрочка');
        final resolved = await db.getProductByWeightedPlu('2200111');
        expect(resolved?.id, carrot.id);

        // Upsert inventory unit
        final unit = InventoryUnitModel(
          id: 'unit-1',
          productId: carrot.id,
          product: carrot,
          storageZone: StorageZoneType.fridge,
          weightGrams: 750,
          quantityLabel: '750 г',
          addedAt: now,
          sealedExpiresAt: now.add(const Duration(days: 10)),
          effectiveExpiresAt: now.add(const Duration(days: 10)),
          updatedAt: now,
        );
        await db.upsertUnit(unit);
        final units = await db.getInventoryUnits();
        expect(units.length, 1);
        expect(units.first.weightGrams, 750);

        // Shopping item + uncheckAll
        final list = (await db.getShoppingLists()).first;
        await db.upsertShoppingItem(
          ShoppingItemModel(
            id: 'item-1',
            listId: list.id,
            title: 'Кефир',
            quantityLabel: '1 л',
            isChecked: true,
            sortOrder: 1,
            updatedAt: now,
          ),
        );
        var loadedList = (await db.getShoppingLists()).first;
        expect(loadedList.checkedItems.length, 1);

        await db.uncheckAllShoppingItems(list.id);
        loadedList = (await db.getShoppingLists()).first;
        expect(loadedList.checkedItems, isEmpty);
        expect(loadedList.uncheckedItems.length, 1);

        // Outbox pending_ops
        final opId = await db.enqueuePendingOp('add_unit', '{"id":"unit-1"}');
        expect(await db.countPendingOps(), 1);
        final ops = await db.getPendingOps();
        expect(ops.first.opType, 'add_unit');
        await db.removePendingOp(opId);
        expect(await db.countPendingOps(), 0);
      },
    );
  });
}
