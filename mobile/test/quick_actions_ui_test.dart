import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/core/theme/oxwald_theme.dart';
import 'package:oxwaldfood/data/food_data_scope.dart';
import 'package:oxwaldfood/data/local/local_db.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/ecosystem/food_account.dart';
import 'package:oxwaldfood/ui/screens/home_shell.dart';
import 'package:oxwaldfood/ui/screens/scanner_screen.dart';

import 'support/fake_food_account.dart';
import 'support/ui_test_repository.dart';

Uri _action(String actionId, Map<String, Object?> payload) {
  final encoded = base64Url
      .encode(utf8.encode(jsonEncode(payload)))
      .replaceAll('=', '');
  return Uri(
    scheme: 'oxwald-food',
    host: 'action',
    path: actionId,
    queryParameters: {'payload': encoded},
  );
}

Future<void> _settle(WidgetTester tester) async {
  await tester.runAsync(() async {
    await tester.pump();
    await Future<void>.delayed(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
  });
}

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<FoodRepository> pumpHome(
    WidgetTester tester, {
    FoodRepository? existingRepo,
  }) async {
    late final FoodRepository repo;
    if (existingRepo != null) {
      repo = existingRepo;
    } else {
      final account = FakeFoodAccount(online: false)
        ..setFamilies(const [FoodFamily(id: 'family-1', name: 'Семья теста')]);
      repo = (await tester.runAsync(
        () => createUiTestRepository(account: account),
      ))!.$1;
    }
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.runAsync(() => closeUiTestRepository(repo));
    });
    await tester.runAsync(
      () => tester.pumpWidget(
        MaterialApp(
          theme: OxwaldTheme.darkTheme(),
          home: HomeShell(
            repo: repo,
            scannerCameraBuilder: (_, _) => const SizedBox.expand(),
          ),
        ),
      ),
    );
    await _settle(tester);
    return repo;
  }

  testWidgets(
    'cold-start scan resolves its barcode once without adding units',
    (tester) async {
      const barcode = '4607025392408';
      final repo = (await tester.runAsync(() async {
        final repo = (await createUiTestRepository(
          account: FakeFoodAccount(online: false),
        )).$1;
        final category = LocalDb.defaultCategories.firstWhere(
          (category) =>
              category.expiryPolicy == ExpiryPolicyType.autoByCategory,
        );
        await repo.createLocalProduct(
          title: 'Овощная смесь quick action',
          gtin: barcode,
          category: category,
        );
        await repo.handleActionUri(
          _action('food.scan_barcode', {'barcode': barcode}),
        );
        return repo;
      }))!;
      expect(repo.pendingScanRequest?.barcode, barcode);

      await pumpHome(tester, existingRepo: repo);

      expect(repo.pendingScanRequest, isNull);
      expect(find.byType(ScannerScreen), findsOneWidget);
      expect(find.text('В пакете: 1 шт.'), findsOneWidget);
      expect(repo.units, isEmpty);

      for (var index = 0; index < 3; index++) {
        await tester.pumpWidget(
          MaterialApp(
            theme: OxwaldTheme.darkTheme(),
            home: HomeShell(
              repo: repo,
              scannerCameraBuilder: (_, _) => const SizedBox.expand(),
            ),
          ),
        );
        await _settle(tester);
      }
      expect(find.text('В пакете: 1 шт.'), findsOneWidget);
      expect(repo.units, isEmpty);
    },
  );

  testWidgets('incoming scan action opens scanner only for the current scope', (
    tester,
  ) async {
    final repo = await pumpHome(tester);

    await tester.runAsync(() async {
      await repo.handleActionUri(
        _action('food.scan_barcode', {'barcode': '4601234567890'}),
      );
      await repo.selectScope(FoodDataScope.family('test-user', 'family-1'));
    });
    await _settle(tester);

    expect(find.byType(ScannerScreen), findsNothing);
    expect(find.text('Запасы'), findsWidgets);
    expect(repo.pendingScanRequest, isNull);
    expect(
      repo.catalogProducts.where((product) => product.gtin == '4601234567890'),
      isEmpty,
    );
    expect(repo.units, isEmpty);
    expect(repo.pendingOpsCount, 0);

    await tester.runAsync(
      () => repo.handleActionUri(
        _action('food.scan_barcode', {'barcode': '4601234567890'}),
      ),
    );
    await _settle(tester);

    expect(repo.selectedScope, FoodDataScope.family('test-user', 'family-1'));
    expect(find.byType(ScannerScreen), findsOneWidget);
    expect(find.text('Сканер'), findsWidgets);
    expect(repo.units, isEmpty);
  });

  testWidgets('shopping quick action is visible only in its scope', (
    tester,
  ) async {
    final repo = await pumpHome(tester);
    await tester.runAsync(() async {
      await repo.selectScope(FoodDataScope.family('test-user', 'family-1'));
      await repo.handleActionUri(
        _action('food.shopping.add', {
          'title': '  Молоко из quick action  ',
          'quantity_label': ' 2 л ',
        }),
      );
    });
    await _settle(tester);

    await tester.tap(find.text('Покупки'));
    await _settle(tester);
    expect(find.text('Молоко из quick action'), findsOneWidget);
    expect(find.text('2 л'), findsWidgets);

    await tester.runAsync(
      () => repo.selectScope(FoodDataScope.personal('test-user')),
    );
    await _settle(tester);
    expect(find.text('Молоко из quick action'), findsNothing);

    await tester.runAsync(
      () => repo.selectScope(FoodDataScope.family('test-user', 'family-1')),
    );
    await _settle(tester);
    expect(find.text('Молоко из quick action'), findsOneWidget);
  });
}
