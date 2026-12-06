import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:cryptography/cryptography.dart' as crypto;
import 'package:fixnum/fixnum.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as flutter;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:oxwald_design/oxwald_design.dart' as design;
import 'package:oxwald_proto/oxwald_proto.dart' as proto;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:oxwaldfood/core/theme/oxwald_theme.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/ecosystem/food_updates.dart';
import 'package:oxwaldfood/ui/screens/home_shell.dart';

import 'support/fake_food_account.dart';
import 'support/golden_path.dart';
import 'support/ui_test_repository.dart';

ThemeData updateTestTheme() {
  final base = OxwaldTheme.darkTheme();
  final textTheme = base.textTheme.apply(fontFamily: 'Roboto');
  return base.copyWith(textTheme: textTheme, primaryTextTheme: textTheme);
}

Future<void> settleUpdateUi(WidgetTester tester) async {
  await tester.runAsync(() async {
    await tester.pump();
    await Future<void>.delayed(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();
  });
}

Future<void> openAccountTab(WidgetTester tester) async {
  await tester.tap(find.text('Аккаунт'));
  await tester.pumpAndSettle();
}

void main() {
  late _UpdateFixture fixture;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    final roboto = FontLoader('Roboto')
      ..addFont(
        File(
          'test/fonts/Roboto-Regular.ttf',
        ).readAsBytes().then((bytes) => ByteData.view(bytes.buffer)),
      )
      ..addFont(
        File(
          'test/fonts/Roboto-Medium.ttf',
        ).readAsBytes().then((bytes) => ByteData.view(bytes.buffer)),
      );
    await roboto.load();
  });

  setUp(() async {
    fixture = await _UpdateFixture.create();
  });

  tearDown(() async {
    await fixture.temporary.delete(recursive: true);
  });

  Future<FoodRepository> pumpHome(WidgetTester tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final repo = (await tester.runAsync(
      () => createUiTestRepository(
        account: fixture.account,
        updates: fixture.updates,
      ),
    ))!.$1;
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.runAsync(() => closeUiTestRepository(repo));
    });
    await tester.runAsync(
      () => tester.pumpWidget(
        MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: updateTestTheme(),
          home: HomeShell(repo: repo),
        ),
      ),
    );
    await settleUpdateUi(tester);
    return repo;
  }

  testWidgets('available update installs and has an intentional golden', (
    tester,
  ) async {
    await pumpHome(tester);
    await openAccountTab(tester);

    expect(fixture.checks, 1);
    expect(find.byType(design.OxwaldUpdateBanner), findsOneWidget);
    expect(find.text('Доступно обновление OxwaldFood 2.3.4'), findsOneWidget);
    expect(find.text('Обновить'), findsOneWidget);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile(goldenPath('account_update_compact_390x844')),
    );

    fixture.installBarrier = Completer<FoodInstallResult>();
    await tester.runAsync(() async {
      await tester.tap(find.text('Обновить'));
      await Future<void>.delayed(const Duration(milliseconds: 100));
      await tester.pump();
      expect(find.text('Обновляем OxwaldFood до 2.3.4…'), findsOneWidget);
      expect(find.text('Обновление…'), findsNothing);
      expect(
        find.descendant(
          of: find.byKey(const Key('food-update-banner')),
          matching: find.byType(flutter.CircularProgressIndicator),
        ),
        findsOneWidget,
      );

      fixture.installBarrier!.complete(FoodInstallResult.opened);
      final deadline = DateTime.now().add(const Duration(seconds: 5));
      while (fixture.updates.state.downloading &&
          DateTime.now().isBefore(deadline)) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    });
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(fixture.installs, 1);
    expect(find.text('Доступно обновление OxwaldFood 2.3.4'), findsOneWidget);
  });

  testWidgets('dismiss hides the update without another check', (tester) async {
    await pumpHome(tester);
    await openAccountTab(tester);
    await tester.tap(
      find.descendant(
        of: find.byKey(const Key('food-update-banner')),
        matching: find.byIcon(Icons.close_rounded),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(design.OxwaldUpdateBanner), findsNothing);
    expect(fixture.checks, 1);
    fixture.account.setOnline(false);
    fixture.account.setOnline(true);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await settleUpdateUi(tester);
    expect(fixture.checks, 1);
  });

  testWidgets('check error can be dismissed and retried', (tester) async {
    fixture.failCheck = true;
    await pumpHome(tester);
    await openAccountTab(tester);

    expect(
      find.text('Не удалось проверить обновление OxwaldFood.'),
      findsOneWidget,
    );
    expect(find.text('Повторить'), findsOneWidget);
    fixture.failCheck = false;
    await tester.tap(find.text('Повторить'));
    await settleUpdateUi(tester);

    expect(fixture.checks, 2);
    expect(find.text('Доступно обновление OxwaldFood 2.3.4'), findsOneWidget);
  });

  testWidgets('offline and background do not check; lifecycle is throttled', (
    tester,
  ) async {
    fixture.account.setOnline(false);
    final repo = await pumpHome(tester);
    expect(fixture.checks, 0);
    expect(fixture.installedBuildCalls, 0);
    expect(find.byType(design.OxwaldUpdateBanner), findsNothing);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    fixture.account.setOnline(true);
    await settleUpdateUi(tester);
    expect(fixture.checks, 0);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await settleUpdateUi(tester);
    expect(fixture.checks, 1);

    for (var index = 0; index < 3; index++) {
      await tester.pumpWidget(
        MaterialApp(
          theme: updateTestTheme(),
          home: HomeShell(repo: repo),
        ),
      );
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await settleUpdateUi(tester);
    }
    expect(fixture.checks, 1);
  });
}

final class _UpdateFixture {
  _UpdateFixture._();

  static const session = FoodUpdateSession(
    accountId: 'test-user',
    deviceId: 'test-device',
  );
  static final certificate = 'ab' * 32;
  static final payload = utf8.encode('verified OxwaldFood APK');

  late final FakeFoodAccount account;
  late final FoodUpdates updates;
  late final Directory temporary;
  Completer<FoodInstallResult>? installBarrier;
  bool failCheck = false;
  int checks = 0;
  int installedBuildCalls = 0;
  int installs = 0;

  static Future<_UpdateFixture> create() async {
    final fixture = _UpdateFixture._();
    fixture.account = FakeFoodAccount();
    fixture.temporary = await Directory.systemTemp.createTemp(
      'food-updates-ui-test-',
    );
    final keyPair = await crypto.Ed25519().newKeyPair();
    final publicKey = base64.encode((await keyPair.extractPublicKey()).bytes);
    final digest = sha256.convert(payload);
    final signature = await crypto.Ed25519().sign(
      digest.bytes,
      keyPair: keyPair,
    );
    final release = proto.AppRelease(
      appId: foodAppId,
      platform: proto.DevicePlatform.DEVICE_PLATFORM_ANDROID,
      version: '2.3.4',
      buildNumber: Int64(8),
      downloadUrl: foodReleaseUrl('2.3.4'),
      sha256: digest.toString(),
      signatureEd25519: signature.bytes,
      changelog: 'Новые возможности',
    );
    fixture.updates = FoodUpdates(
      supported: true,
      releasePublicKey: publicKey,
      certificateSha256: certificate,
      session: () => fixture.account.isAuthenticated && fixture.account.isOnline
          ? session
          : null,
      installedBuild: (value) async {
        fixture.installedBuildCalls++;
        return 7;
      },
      checkUpdates: (request, expected) async {
        fixture.checks++;
        if (fixture.failCheck) throw Exception('offline');
        return proto.CheckUpdatesResponse(availableUpdates: [release]);
      },
      request: (url) async =>
          FoodUpdateResponse(HttpStatus.ok, Stream.value(payload)),
      temporaryDirectory: () async => fixture.temporary,
      installApk: (apk, build, version, certificate) async {
        fixture.installs++;
        return await fixture.installBarrier?.future ?? FoodInstallResult.opened;
      },
    );
    return fixture;
  }
}
