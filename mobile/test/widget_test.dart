import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/core/theme/oxwald_theme.dart';
import 'package:oxwaldfood/data/local/local_db.dart';
import 'package:oxwaldfood/data/remote/grpc_client.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/main.dart';
import 'package:oxwaldfood/services/notification_service.dart';
import 'package:oxwaldfood/ui/screens/shopping_screen.dart';
import 'package:oxwaldfood/ui/widgets/expiry_timeline.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<FoodRepository> createTestRepo() async {
    final repo = FoodRepository(
      db: LocalDb(customPath: inMemoryDatabasePath),
      grpc: OxwaldGrpcClient(storage: MemoryTokenStorage()),
      notifications: NotificationService(enabled: false),
    );
    await repo.init();
    return repo;
  }

  testWidgets('OxwaldFoodApp launches to AuthScreen and enters offline HomeShell',
      (tester) async {
    final repo = (await tester.runAsync(createTestRepo))!;

    await tester.pumpWidget(OxwaldFoodApp(repo: repo));
    await tester.pumpAndSettle();

    expect(find.text('OxwaldFood'), findsOneWidget);
    expect(find.text('Продолжить локально (оффлайн)'), findsOneWidget);

    await tester.runAsync(() => repo.continueOffline());
    await tester.pumpAndSettle();

    expect(find.text('Оффлайн SQLite'), findsOneWidget);
    expect(find.text('Запасы'), findsWidgets);
    expect(find.text('Весовые'), findsOneWidget);
    expect(find.text('Покупки'), findsOneWidget);

    await tester.runAsync(() async {
      await repo.grpc.dispose();
      await repo.db.close();
    });
  });

  testWidgets('ExpiryTimeline renders stacks and switches horizons', (tester) async {
    final now = DateTime.now();
    final prod = LocalDb.defaultWeightedProducts.first;
    final stackSoon = ProductStack(
      productId: prod.id,
      storageZone: StorageZoneType.fridge,
      product: prod,
      units: [
        InventoryUnitModel(
          id: 'u1',
          productId: prod.id,
          product: prod,
          storageZone: StorageZoneType.fridge,
          addedAt: now,
          sealedExpiresAt: now.add(const Duration(days: 3)),
          effectiveExpiresAt: now.add(const Duration(days: 3)),
          updatedAt: now,
        ),
        InventoryUnitModel(
          id: 'u2',
          productId: prod.id,
          product: prod,
          storageZone: StorageZoneType.fridge,
          addedAt: now,
          sealedExpiresAt: now.add(const Duration(days: 5)),
          effectiveExpiresAt: now.add(const Duration(days: 5)),
          updatedAt: now,
        ),
      ],
    );

    ProductStack? tapped;
    await tester.pumpWidget(
      MaterialApp(
        theme: OxwaldTheme.darkTheme(),
        home: Scaffold(
          body: ExpiryTimeline(
            stacks: [stackSoon],
            onSelectStack: (s) => tapped = s,
          ),
        ),
      ),
    );

    expect(find.text('Шкала сроков годности'), findsOneWidget);
    expect(find.text('×2'), findsOneWidget);
    expect(find.text('7д'), findsOneWidget);
    expect(find.text('90д'), findsOneWidget);

    await tester.tap(find.text(prod.title));
    expect(tapped?.productId, prod.id);
  });

  testWidgets('ShoppingScreen toggles checkboxes, resets checks, and toggles reminder weekday',
      (tester) async {
    final repo = (await tester.runAsync(() async {
      final r = await createTestRepo();
      await r.continueOffline();
      final defaultList = r.shoppingLists.first;
      await r.addShoppingItem(listId: defaultList.id, title: 'Молоко', quantityLabel: '2 л');
      return r;
    }))!;

    await tester.pumpWidget(
      MaterialApp(
        theme: OxwaldTheme.darkTheme(),
        home: Scaffold(body: ShoppingScreen(repo: repo)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Молоко'), findsOneWidget);

    // Check item -> moves to Куплено section with Сбросить галочки
    await tester.runAsync(() => repo.toggleShoppingItem(repo.shoppingLists.first.items.first));
    await tester.pumpAndSettle();
    expect(find.text('Куплено (1)'), findsOneWidget);
    expect(find.text('Сбросить галочки'), findsOneWidget);

    // Reset checkboxes
    await tester.runAsync(() => repo.uncheckAllItems(repo.shoppingLists.first.id));
    await tester.pumpAndSettle();
    expect(find.text('Куплено (1)'), findsNothing);

    // Toggle Monday reminder pill (bit 0) -> 64 | 1 = 65
    await tester.runAsync(() async {
      final l = repo.shoppingLists.first;
      await repo.upsertShoppingList(
        id: l.id,
        title: l.title,
        reminderDaysMask: l.reminderDaysMask ^ 1,
        reminderTime: l.reminderTime,
      );
    });
    await tester.pumpAndSettle();
    expect(repo.shoppingLists.first.reminderDaysMask, 65);

    await tester.runAsync(() async {
      await repo.grpc.dispose();
      await repo.db.close();
    });
  });
}
