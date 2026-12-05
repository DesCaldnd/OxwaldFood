import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:oxwald_design/oxwald_design.dart' as design;
import 'package:qr_flutter/qr_flutter.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/core/theme/oxwald_theme.dart';
import 'package:oxwaldfood/data/food_data_scope.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/ecosystem/food_account.dart';
import 'package:oxwaldfood/ecosystem/pass_food_auth.dart';
import 'package:oxwaldfood/main.dart';
import 'package:oxwaldfood/ui/screens/auth_screen.dart';
import 'package:oxwaldfood/ui/screens/home_shell.dart';

import 'support/fake_food_account.dart';
import 'support/ui_test_repository.dart';

Future<void> settle(WidgetTester tester) async {
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 300)),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<(FoodRepository, FakeFoodAccount)> pumpAuth(
    WidgetTester tester, {
    FakeFoodAccount? account,
  }) async {
    final result = await tester.runAsync(
      () => createUiTestRepository(
        account: account ?? FakeFoodAccount(userId: null),
      ),
    );
    final (repo, testAccount) = result!;
    await tester.pumpWidget(
      MaterialApp(
        theme: OxwaldTheme.darkTheme(),
        home: AuthScreen(repo: repo),
      ),
    );
    await settle(tester);
    return (repo, testAccount);
  }

  Future<void> close(WidgetTester tester, FoodRepository repo) async {
    await settle(tester);
    await tester.runAsync(() async {
      for (
        var attempt = 0;
        attempt < 100 && repo.catalogProducts.isEmpty;
        attempt++
      ) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
    });
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.runAsync(() => closeUiTestRepository(repo));
  }

  testWidgets('SSO uses OxwaldPass and offers saved credential restore', (
    tester,
  ) async {
    final (repo, account) = await pumpAuth(tester);
    expect(find.byType(design.OxwaldSsoButton), findsOneWidget);
    expect(account.savedCredentialAttempts, 1);

    final sso = tester.widget<design.OxwaldSsoButton>(
      find.byKey(const Key('auth-sso-button')),
    );
    await tester.runAsync(() async {
      sso.onPressed!();
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pump();
    expect(account.isAuthenticated, isTrue);
    expect(repo.isOfflineMode, isFalse);
    expect(find.text('Мастер-пароль'), findsNothing);
    expect(find.text('Настройки сервера'), findsNothing);
    await close(tester, repo);
  });

  testWidgets('password fallback trims identifier and preserves password', (
    tester,
  ) async {
    final (repo, account) = await pumpAuth(tester);
    await tester.enterText(
      find.byKey(const Key('auth-identifier-field')),
      ' food@example.test ',
    );
    await tester.enterText(
      find.byKey(const Key('auth-password-field')),
      'secret',
    );
    final submit = tester.widget<FilledButton>(
      find.byKey(const Key('auth-password-submit')),
    );
    await tester.runAsync(() async {
      submit.onPressed!();
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pump();
    expect(account.passwordCalls, [('food@example.test', 'secret', null)]);
    await close(tester, repo);
  });

  testWidgets('TOTP requires six digits and submits the actual code', (
    tester,
  ) async {
    final (repo, account) = await pumpAuth(tester);
    await tester.enterText(
      find.byKey(const Key('auth-identifier-field')),
      'food@example.test',
    );
    await tester.enterText(
      find.byKey(const Key('auth-password-field')),
      'secret',
    );
    await tester.runAsync(() async => account.requireTotp());
    await settle(tester);
    await tester.enterText(find.byKey(const Key('auth-totp-field')), '12 34');
    await tester.tap(find.byKey(const Key('auth-password-submit')));
    await tester.pump();
    expect(find.text('Введите шестизначный код'), findsOneWidget);
    expect(account.passwordCalls, isEmpty);

    await tester.enterText(find.byKey(const Key('auth-totp-field')), '123456');
    final submit = tester.widget<FilledButton>(
      find.byKey(const Key('auth-password-submit')),
    );
    await tester.runAsync(() async {
      submit.onPressed!();
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pump();
    expect(account.passwordCalls, [('food@example.test', 'secret', '123456')]);
    await close(tester, repo);
  });

  testWidgets('QR grant shows code and QR and cancellation calls repository', (
    tester,
  ) async {
    final (repo, account) = await pumpAuth(tester);
    await tester.runAsync(() async {
      account.showGrant(
        FoodDeviceGrant(
          code: 'device-code',
          userCode: 'FOOD-1234',
          url: Uri.parse('https://oxwald.ru/pass/device?code=FOOD-1234'),
          expiresAt: DateTime.now().add(const Duration(minutes: 5)),
          interval: const Duration(seconds: 5),
        ),
      );
    });
    await settle(tester);
    expect(find.text('FOOD-1234'), findsOneWidget);
    expect(find.byType(QrImageView), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('auth-grant-cancel')));
    await tester.tap(find.byKey(const Key('auth-grant-cancel')));
    await settle(tester);
    expect(account.cancels, 1);
    expect(account.grant, isNull);
    await close(tester, repo);
  });

  testWidgets('passkey forwards an optional identifier and shows its stage', (
    tester,
  ) async {
    final (repo, account) = await pumpAuth(tester);
    await tester.enterText(
      find.byKey(const Key('auth-identifier-field')),
      'food@example.test',
    );
    await tester.runAsync(() async {
      account.setPasskeyStage(FoodPasskeyStage.choosing);
    });
    await tester.pump();
    expect(find.text('Подтвердите выбор ключа в Android'), findsOneWidget);
    await tester.runAsync(() async {
      account.setPasskeyStage(null);
    });
    await settle(tester);
    final passkey = tester.widget<TextButton>(
      find.byKey(const Key('auth-passkey-button')),
    );
    await tester.runAsync(() async {
      passkey.onPressed!();
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pump();
    expect(account.passkeyIdentifiers, ['food@example.test']);
    await close(tester, repo);
  });

  testWidgets('account tab shows real profile stats and logs out', (
    tester,
  ) async {
    final account = FakeFoodAccount(online: false)
      ..setProfile(displayName: 'Oxwald User', email: 'food@example.test');
    final repo = (await tester.runAsync(() async {
      final result = await createUiTestRepository(account: account);
      final repo = result.$1;
      final product = repo.catalogProducts.first;
      await repo.addUnit(
        product: product,
        storageZone: StorageZoneType.fridge,
        sealedExpiresAt: DateTime.now().add(const Duration(days: 3)),
      );
      await repo.addShoppingItem(
        listId: repo.shoppingLists.first.id,
        title: 'Молоко',
      );
      return repo;
    }))!;
    await tester.pumpWidget(
      MaterialApp(
        theme: OxwaldTheme.darkTheme(),
        home: HomeShell(repo: repo),
      ),
    );
    await settle(tester);
    await tester.tap(find.text('Аккаунт'));
    await settle(tester);
    expect(find.text('Oxwald User'), findsOneWidget);
    expect(find.text('food@example.test'), findsWidgets);
    expect(find.text('Упаковки'), findsOneWidget);
    expect(find.text('Позиции в покупках'), findsOneWidget);
    expect(find.text('Активные устройства'), findsNothing);

    await tester.scrollUntilVisible(
      find.byKey(const Key('account-logout-button')),
      300,
      scrollable: find.descendant(
        of: find.byKey(const Key('account-scroll-view')),
        matching: find.byType(Scrollable),
      ),
    );
    final logout = tester.widget<design.OxwaldButton>(
      find.byKey(const Key('account-logout-button')),
    );
    await tester.runAsync(() async {
      logout.onPressed!();
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pump();
    expect(account.isAuthenticated, isFalse);
    expect(repo.isAuthenticated, isFalse);
    await close(tester, repo);
  });

  testWidgets('family switch selects isolated scope and returns to personal', (
    tester,
  ) async {
    final account = FakeFoodAccount(online: false)
      ..setFamilies(const [FoodFamily(id: 'family-1', name: 'Семья теста')]);
    final repo = (await tester.runAsync(() async {
      final result = await createUiTestRepository(account: account);
      final repo = result.$1;
      await repo.addShoppingItem(
        listId: repo.shoppingLists.first.id,
        title: 'Личное молоко',
      );
      return repo;
    }))!;
    await tester.pumpWidget(OxwaldFoodApp(repo: repo));
    await settle(tester);
    expect(find.byKey(const Key('food-context-switcher')), findsOneWidget);
    final switcher = tester.widget<design.OxwaldContextSwitcher>(
      find.byKey(const Key('food-context-switcher')),
    );
    final family = switcher.items.singleWhere(
      (item) => item.kind == design.OxwaldContextKind.family,
    );
    await tester.runAsync(() async {
      switcher.onSelected(family);
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pump();
    expect(repo.selectedScope, FoodDataScope.family('test-user', 'family-1'));
    expect(repo.shoppingLists.expand((list) => list.items), isEmpty);

    await tester.runAsync(
      () => repo.selectScope(FoodDataScope.personal('test-user')),
    );
    await settle(tester);
    expect(
      repo.shoppingLists.expand((list) => list.items).map((item) => item.title),
      contains('Личное молоко'),
    );
    await close(tester, repo);
  });
}
