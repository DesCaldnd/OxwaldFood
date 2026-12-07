import 'dart:io';

import 'package:clock/clock.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/core/theme/oxwald_theme.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/ecosystem/food_account.dart';
import 'package:oxwaldfood/ui/screens/auth_screen.dart';
import 'package:oxwaldfood/ui/screens/home_shell.dart';

import 'support/fake_food_account.dart';
import 'support/golden_path.dart';
import 'support/ui_test_repository.dart';

void main() {
  final goldenNow = DateTime(2026, 12, 6, 1, 43, 38);

  void testGoldenWidgets(String description, WidgetTesterCallback body) {
    testWidgets(
      description,
      (tester) => withClock(Clock.fixed(goldenNow), () => body(tester)),
    );
  }

  Future<ByteData> loadFont(String path) async {
    final bytes = await File(path).readAsBytes();
    return ByteData.view(bytes.buffer);
  }

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    final roboto = FontLoader('Roboto')
      ..addFont(loadFont('test/fonts/Roboto-Regular.ttf'))
      ..addFont(loadFont('test/fonts/Roboto-Medium.ttf'));
    await roboto.load();
  });

  Future<FoodRepository> createRepository() async {
    final account = FakeFoodAccount(online: false)
      ..setProfile(displayName: 'Oxwald User', email: 'food@example.test')
      ..setFamilies(const [FoodFamily(id: 'family-1', name: 'Наша семья')]);
    final repo = (await createUiTestRepository(account: account)).$1;
    final product = repo.catalogProducts.firstWhere(
      (item) => item.id == 'w-chicken-fillet',
    );
    await repo.addUnit(
      product: product,
      storageZone: StorageZoneType.fridge,
      sealedExpiresAt: goldenNow.add(const Duration(days: 3)),
      weightGrams: 500,
      quantityLabel: '500 г',
    );
    await repo.addShoppingItem(
      listId: repo.shoppingLists.first.id,
      title: 'Молоко',
      quantityLabel: '2 л',
    );
    return repo;
  }

  Future<void> closeRepository(WidgetTester tester, FoodRepository repo) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.runAsync(() => closeUiTestRepository(repo));
  }

  ThemeData goldenTheme() {
    final baseTheme = OxwaldTheme.darkTheme();
    final textTheme = baseTheme.textTheme.apply(fontFamily: 'Roboto');
    return baseTheme.copyWith(
      textTheme: textTheme,
      primaryTextTheme: textTheme,
    );
  }

  Future<FoodRepository> pumpHome(
    WidgetTester tester, {
    Size size = const Size(390, 844),
    double textScale = 1,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);

    final repo = (await tester.runAsync(createRepository))!;
    addTearDown(() => closeRepository(tester, repo));
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: goldenTheme(),
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
          child: HomeShell(repo: repo),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return repo;
  }

  Future<void> expectGolden(String name) async {
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile(goldenPath(name)),
    );
  }

  testGoldenWidgets('auth OxwaldPass compact 390x844', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final repo = (await tester.runAsync(
      () => createUiTestRepository(account: FakeFoodAccount(userId: null)),
    ))!.$1;
    addTearDown(() => closeRepository(tester, repo));
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: goldenTheme(),
        home: AuthScreen(repo: repo),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await expectGolden('auth_compact_390x844');
  });

  testGoldenWidgets('baseline inventory compact 390x844', (tester) async {
    await pumpHome(tester);
    expect(tester.takeException(), isNull);
    await expectGolden('inventory_compact_390x844');
  });

  testGoldenWidgets('baseline weighted catalog compact 390x844', (
    tester,
  ) async {
    await pumpHome(tester);
    await tester.tap(find.text('Весовые'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await expectGolden('weighted_compact_390x844');
  });

  testGoldenWidgets('baseline shopping compact 390x844', (tester) async {
    await pumpHome(tester);
    await tester.tap(find.text('Покупки'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await expectGolden('shopping_compact_390x844');
  });

  testGoldenWidgets('baseline product details compact 390x844', (tester) async {
    await pumpHome(tester);
    final product = find.text('Куриное филе (весовое) (Охлаждённое)').first;
    await tester.ensureVisible(product);
    await tester.tap(product);
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Упаковки в группе (1)'),
      100,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Упаковки в группе (1)'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await expectGolden('product_details_compact_390x844');
  });

  testGoldenWidgets('account compact 390x844', (tester) async {
    await pumpHome(tester);
    await tester.tap(find.text('Аккаунт'));
    await tester.pumpAndSettle();
    expect(find.text('Oxwald User'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await expectGolden('account_compact_390x844');
  });

  testGoldenWidgets('baseline inventory narrow 360x800', (tester) async {
    await pumpHome(tester, size: const Size(360, 800));
    expect(tester.takeException(), isNull);
    await expectGolden('inventory_narrow_360x800');
  });

  testGoldenWidgets('baseline product details narrow with larger text', (
    tester,
  ) async {
    await pumpHome(tester, size: const Size(360, 800), textScale: 1.15);
    final product = find.text('Куриное филе (весовое) (Охлаждённое)').first;
    await tester.ensureVisible(product);
    await tester.tap(product);
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Упаковки в группе (1)'),
      100,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Упаковки в группе (1)'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await expectGolden('product_details_narrow_text_360x800');
  });

  testGoldenWidgets('account narrow with larger text', (tester) async {
    await pumpHome(tester, size: const Size(360, 800), textScale: 1.15);
    await tester.tap(find.text('Аккаунт'));
    await tester.pumpAndSettle();
    expect(find.text('Oxwald User'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await expectGolden('account_narrow_text_360x800');
  });
}
