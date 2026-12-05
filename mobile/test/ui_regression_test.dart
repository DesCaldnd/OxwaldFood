import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/core/theme/oxwald_theme.dart';
import 'package:oxwaldfood/data/local/local_db.dart';
import 'package:oxwaldfood/data/local/scoped_local_db.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/services/notification_service.dart';
import 'package:oxwaldfood/ui/product_title_validation.dart';
import 'package:oxwaldfood/ui/screens/scanner_screen.dart';
import 'package:oxwaldfood/ui/widgets/expiry_timeline.dart';
import 'package:oxwaldfood/ui/widgets/product_avatar.dart';
import 'package:oxwaldfood/ui/widgets/product_detail_sheet.dart';

import 'support/fake_food_account.dart';
import 'support/ui_test_repository.dart';

class CountingFoodRepository extends FoodRepository {
  final List<int> addBatchSizes = [];
  Completer<void>? addUnitsBarrier;
  Object? addUnitsError;

  CountingFoodRepository({
    required super.db,
    required super.grpc,
    required super.account,
    required super.notifications,
  });

  @override
  Future<List<InventoryUnitModel>> addUnits(List<LocalUnitInput> inputs) async {
    addBatchSizes.add(inputs.length);
    final barrier = addUnitsBarrier;
    if (barrier != null) await barrier.future;
    final error = addUnitsError;
    if (error != null) throw error;
    return super.addUnits(inputs);
  }
}

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<CountingFoodRepository> createTestRepo() async {
    final account = FakeFoodAccount(online: false);
    final repo = CountingFoodRepository(
      account: account,
      db: ScopedLocalDb(customPath: inMemoryDatabasePath),
      grpc: UiTestGrpcClient(account: account),
      notifications: NotificationService(enabled: false),
    );
    await repo.init();
    return repo;
  }

  Future<void> closeRepo(FoodRepository repo) => closeUiTestRepository(repo);

  InventoryUnitModel unit({
    required CatalogProductModel product,
    required StorageZoneType zone,
    String id = 'unit-1',
  }) {
    final now = DateTime.now();
    return InventoryUnitModel(
      id: id,
      productId: product.id,
      product: product,
      storageZone: zone,
      addedAt: now,
      sealedExpiresAt: now.add(const Duration(days: 3)),
      effectiveExpiresAt: now.add(const Duration(days: 3)),
      updatedAt: now,
    );
  }

  ProductStack stackFor(StorageZoneType zone) {
    final product = LocalDb.defaultWeightedProducts.first;
    final item = unit(product: product, zone: zone);
    return ProductStack(
      productId: product.id,
      storageZone: zone,
      product: product,
      units: [item],
    );
  }

  group('ExpiryTimeline narrow layouts', () {
    for (final width in [320.0, 360.0]) {
      for (final scale in [1.0, 2.0]) {
        testWidgets('no overflow at ${width.toInt()} px, text scale $scale', (
          tester,
        ) async {
          tester.view.devicePixelRatio = 1.0;
          tester.view.physicalSize = Size(width, 800);
          addTearDown(tester.view.reset);

          await tester.pumpWidget(
            MaterialApp(
              theme: OxwaldTheme.darkTheme(),
              home: MediaQuery(
                data: MediaQueryData(textScaler: TextScaler.linear(scale)),
                child: Scaffold(
                  body: ExpiryTimeline(
                    stacks: [stackFor(StorageZoneType.fridge)],
                    onSelectStack: (_) {},
                  ),
                ),
              ),
            ),
          );

          expect(find.text('90д'), findsOneWidget);
          expect(tester.takeException(), isNull);

          await tester.tap(find.byKey(const Key('expiry-horizon-90')));
          await tester.pump();
          expect(tester.takeException(), isNull);
        });
      }
    }
  });

  group('Product detail transfers', () {
    for (final source in StorageZoneType.values) {
      for (final target in StorageZoneType.values) {
        if (source == target) continue;
        testWidgets(
          'moves the last unit ${source.name} -> ${target.name} and follows it',
          (tester) async {
            final repo = (await tester.runAsync(createTestRepo))!;
            final product = LocalDb.defaultWeightedProducts.firstWhere(
              (product) => product.id == 'w-chicken-fillet',
            );
            await tester.runAsync(
              () => repo.addUnit(
                product: product,
                storageZone: source,
                sealedExpiresAt: DateTime.now().add(const Duration(days: 3)),
              ),
            );
            final initial = repo.allStacks.single;

            await tester.pumpWidget(
              MaterialApp(
                theme: OxwaldTheme.darkTheme(),
                home: Scaffold(
                  body: Builder(
                    builder: (context) => FilledButton(
                      onPressed: () => showProductDetailSheet(
                        context: context,
                        repo: repo,
                        initialStack: initial,
                      ),
                      child: const Text('Открыть'),
                    ),
                  ),
                ),
              ),
            );
            await tester.tap(find.text('Открыть'));
            await tester.pumpAndSettle();

            final moveKey = Key(
              'move-${repo.units.single.id}-to-${target.name}',
            );
            await tester.ensureVisible(find.byKey(moveKey));
            final moveInkWell = tester.widget<InkWell>(
              find.descendant(
                of: find.byKey(moveKey),
                matching: find.byType(InkWell),
              ),
            );
            await tester.runAsync(() async {
              moveInkWell.onTap!();
              await Future<void>.delayed(const Duration(milliseconds: 500));
            });
            await tester.pump();
            await tester.pumpAndSettle();

            expect(repo.units.single.storageZone, target);
            expect(find.text(target.titleRu), findsWidgets);
            expect(find.textContaining('в этой зоне завершены'), findsNothing);
            expect(find.text('Упаковки в группе (1)'), findsOneWidget);
            expect(tester.takeException(), isNull);

            await tester.pumpWidget(const SizedBox.shrink());
            await tester.runAsync(() => closeRepo(repo));
          },
        );
      }
    }
  });

  testWidgets(
    'product title edit rejects digits only and saves a normal name with digits',
    (tester) async {
      final repo = (await tester.runAsync(createTestRepo))!;
      final product = LocalDb.defaultWeightedProducts.firstWhere(
        (product) => product.id == 'w-chicken-fillet',
      );
      await tester.runAsync(
        () => repo.addUnit(
          product: product,
          storageZone: StorageZoneType.fridge,
          sealedExpiresAt: DateTime.now().add(const Duration(days: 3)),
        ),
      );
      final initial = repo.allStacks.single;

      await tester.pumpWidget(
        MaterialApp(
          theme: OxwaldTheme.darkTheme(),
          home: Scaffold(
            body: Builder(
              builder: (context) => FilledButton(
                onPressed: () => showProductDetailSheet(
                  context: context,
                  repo: repo,
                  initialStack: initial,
                ),
                child: const Text('Открыть'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Открыть'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('edit-product-title')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('rename-product-title-field')),
        '123456',
      );
      await tester.tap(find.byKey(const Key('rename-product-save')));
      await tester.pump();

      expect(find.text('Введите название, а не только цифры'), findsOneWidget);
      expect(repo.units.single.product.title, product.title);
      expect(
        find.byKey(const Key('rename-product-title-field')),
        findsOneWidget,
      );

      const newTitle = 'Куриное филе 2 шт';
      await tester.enterText(
        find.byKey(const Key('rename-product-title-field')),
        newTitle,
      );
      final saveButton = tester.widget<FilledButton>(
        find.byKey(const Key('rename-product-save')),
      );
      await tester.runAsync(() async {
        saveButton.onPressed!();
        await Future<void>.delayed(const Duration(milliseconds: 500));
      });
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('rename-product-title-field')), findsNothing);
      expect(repo.units.single.product.title, newTitle);
      expect(find.textContaining(newTitle), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.runAsync(() => closeRepo(repo));
    },
  );

  testWidgets(
    'camera duplicates are ignored but manual second package is added',
    (tester) async {
      final repo = (await tester.runAsync(createTestRepo))!;
      const code = '4607025392408';
      final category = LocalDb.defaultCategories.firstWhere(
        (category) => category.expiryPolicy == ExpiryPolicyType.autoByCategory,
      );
      await tester.runAsync(
        () => repo.createLocalProduct(
          title: 'Овощная смесь 2 шт',
          gtin: code,
          category: category,
        ),
      );

      Future<void> Function(String rawCode)? detect;
      await tester.pumpWidget(
        MaterialApp(
          theme: OxwaldTheme.darkTheme(),
          home: Scaffold(
            body: ScannerScreen(
              repo: repo,
              cameraBuilder: (context, onDetect) {
                detect = onDetect;
                return const SizedBox.expand();
              },
            ),
          ),
        ),
      );

      await tester.runAsync(() => detect!(code));
      await tester.runAsync(() => detect!(code));
      await tester.runAsync(() => detect!(code));
      await tester.pumpAndSettle();
      expect(find.text('В пакете: 1 шт.'), findsOneWidget);

      await tester.tap(find.byTooltip('Ввести вручную'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), code);
      final check = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, 'Проверить'),
      );
      await tester.runAsync(() async {
        check.onPressed!();
      });
      await tester.pump();
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pumpAndSettle();

      expect(find.text('В пакете: 2 шт.'), findsOneWidget);
      await tester.runAsync(() => detect!(code));
      await tester.pumpAndSettle();
      expect(find.text('В пакете: 2 шт.'), findsOneWidget);

      final flushButton = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, 'Разложить всё по зонам'),
      );
      await tester.runAsync(() async {
        flushButton.onPressed!();
        await Future<void>.delayed(const Duration(milliseconds: 500));
      });
      await tester.pumpAndSettle();

      expect(repo.addBatchSizes, [2]);
      expect(repo.units, hasLength(2));
      expect(repo.units.map((unit) => unit.product.id).toSet(), hasLength(1));
      expect(find.text('В пакете: 0 шт.'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.runAsync(() => closeRepo(repo));
    },
  );

  testWidgets(
    'conveyor double flush is gated and a failed batch can be retried',
    (tester) async {
      final repo = (await tester.runAsync(createTestRepo))!;
      const code = '4607025392408';
      final category = LocalDb.defaultCategories.firstWhere(
        (category) => category.expiryPolicy == ExpiryPolicyType.autoByCategory,
      );
      await tester.runAsync(
        () => repo.createLocalProduct(
          title: 'Овощная смесь 2 шт',
          gtin: code,
          category: category,
        ),
      );

      Future<void> Function(String rawCode)? detect;
      await tester.pumpWidget(
        MaterialApp(
          theme: OxwaldTheme.darkTheme(),
          home: Scaffold(
            body: ScannerScreen(
              repo: repo,
              cameraBuilder: (context, onDetect) {
                detect = onDetect;
                return const SizedBox.expand();
              },
            ),
          ),
        ),
      );
      await tester.runAsync(() => detect!(code));
      await tester.tap(find.byTooltip('Ввести вручную'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), code);
      final check = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, 'Проверить'),
      );
      await tester.runAsync(() async {
        check.onPressed!();
      });
      await tester.pump();
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pumpAndSettle();
      expect(find.text('В пакете: 2 шт.'), findsOneWidget);
      final initialPendingOps = (await tester.runAsync(
        () => repo.db.countPendingOps(),
      ))!;

      repo.addUnitsBarrier = Completer<void>();
      repo.addUnitsError = StateError('controlled failure');
      final firstFlush = tester
          .widget<FilledButton>(find.byKey(const Key('flush-conveyor')))
          .onPressed!;
      await tester.runAsync(() async {
        firstFlush();
        await Future<void>.delayed(const Duration(milliseconds: 50));
      });
      await tester.pump();

      final busyButton = tester.widget<FilledButton>(
        find.byKey(const Key('flush-conveyor')),
      );
      expect(busyButton.onPressed, isNull);
      expect(find.text('Раскладываем…'), findsOneWidget);

      await tester.runAsync(() {
        firstFlush();
        return Future<void>.value();
      });
      await tester.pump();
      expect(repo.addBatchSizes, [2]);
      expect(repo.units, isEmpty);
      expect(
        await tester.runAsync(() => repo.db.countPendingOps()),
        initialPendingOps,
      );

      await tester.runAsync(() async {
        repo.addUnitsBarrier!.complete();
        await Future<void>.delayed(const Duration(milliseconds: 100));
      });
      await tester.pumpAndSettle();

      final retryButton = tester.widget<FilledButton>(
        find.byKey(const Key('flush-conveyor')),
      );
      expect(retryButton.onPressed, isNotNull);
      expect(find.text('В пакете: 2 шт.'), findsOneWidget);
      expect(repo.units, isEmpty);
      expect(
        await tester.runAsync(() => repo.db.countPendingOps()),
        initialPendingOps,
      );

      repo.addUnitsBarrier = null;
      repo.addUnitsError = null;
      await tester.runAsync(() async {
        retryButton.onPressed!();
        await Future<void>.delayed(const Duration(milliseconds: 500));
      });
      await tester.pumpAndSettle();

      expect(repo.addBatchSizes, [2, 2]);
      expect(repo.units, hasLength(2));
      expect(
        await tester.runAsync(() => repo.db.countPendingOps()),
        initialPendingOps + 2,
      );
      expect(find.text('В пакете: 0 шт.'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.runAsync(() => closeRepo(repo));
    },
  );

  test(
    'product title validation rejects digits only and allows normal digits',
    () {
      expect(isValidProductTitle('123456'), isFalse);
      expect(isValidProductTitle('  42  '), isFalse);
      expect(isValidProductTitle('   '), isFalse);
      expect(isValidProductTitle('Сыр 50%'), isTrue);
      expect(isValidProductTitle('Кефир 2,5%'), isTrue);
      expect(isValidProductTitle('7 злаков'), isTrue);
    },
  );

  testWidgets('all local/server seed icon keys have offline Material icons', (
    tester,
  ) async {
    const serverSeedKeys = {
      'milk',
      'yogurt',
      'cottage_cheese',
      'cheese',
      'butter',
      'bottle',
      'can',
      'oil',
      'vegetable',
      'potato',
      'herb',
      'fruit',
      'berry',
      'meat',
      'fish',
      'egg',
      'bread',
      'sauce',
      'carrot',
      'onion',
      'garlic',
      'tomato',
      'cucumber',
      'pepper',
      'cabbage',
      'broccoli',
      'zucchini',
      'eggplant',
      'salad',
      'apple',
      'banana',
      'pear',
      'orange',
      'lemon',
      'avocado',
      'grape',
    };
    final keys = {
      ...serverSeedKeys,
      ...LocalDb.defaultCategories.map((category) => category.iconKey),
      ...LocalDb.defaultWeightedProducts.map((product) => product.iconKey),
      'semi-finished',
      'semi_finished',
      'food',
    };

    for (final key in keys) {
      expect(
        ProductAvatar.iconByKey,
        contains(key),
        reason: 'Missing iconKey: $key',
      );
      expect(ProductAvatar.iconForKey(key), isNot(Icons.kitchen_rounded));
    }

    await tester.pumpWidget(
      MaterialApp(
        theme: OxwaldTheme.darkTheme(),
        home: Scaffold(
          body: SingleChildScrollView(
            child: Wrap(
              children: keys
                  .map(
                    (key) => ProductAvatar(
                      key: ValueKey(key),
                      imageUrl: '',
                      iconKey: key,
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
      ),
    );
    expect(find.byType(Image), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
