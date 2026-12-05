import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:cryptography/cryptography.dart' as crypto;
import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oxwald_proto/oxwald_proto.dart' as proto;
import 'package:oxwaldfood/ecosystem/food_updates.dart';

const _session = FoodUpdateSession(accountId: 'account', deviceId: 'device');
final _certificate = 'ab' * 32;
final _payload = utf8.encode('verified OxwaldFood APK');

void main() {
  late Directory temporary;
  late crypto.SimpleKeyPair keyPair;
  late String publicKey;
  late List<FoodUpdates> controllers;

  setUp(() async {
    temporary = await Directory.systemTemp.createTemp('food-updates-test-');
    keyPair = await crypto.Ed25519().newKeyPair();
    publicKey = base64.encode((await keyPair.extractPublicKey()).bytes);
    controllers = [];
  });

  tearDown(() async {
    for (final updates in controllers) {
      updates.dispose();
    }
    await temporary.delete(recursive: true);
  });

  Future<proto.AppRelease> release() async {
    final digest = sha256.convert(_payload);
    final signature = await crypto.Ed25519().sign(
      digest.bytes,
      keyPair: keyPair,
    );
    return proto.AppRelease(
      appId: foodAppId,
      platform: proto.DevicePlatform.DEVICE_PLATFORM_ANDROID,
      version: '2.3.4',
      buildNumber: Int64(8),
      downloadUrl: foodReleaseUrl('2.3.4'),
      sha256: digest.toString(),
      signatureEd25519: signature.bytes,
      changelog: 'Новые возможности',
    );
  }

  _Harness harness({
    bool supported = true,
    String? anchorKey,
    String? certificate,
    FoodUpdateSession? Function()? session,
    FoodInstalledBuild? installedBuild,
    FoodUpdateCheck? checkUpdates,
    FoodUpdateRequest? request,
    FoodInstallApk? installApk,
  }) {
    final fixture = _Harness(
      release: release,
      supported: supported,
      anchorKey: anchorKey ?? publicKey,
      certificate: certificate ?? _certificate,
      session: session ?? () => _session,
      installedBuild: installedBuild,
      checkUpdates: checkUpdates,
      request: request,
      installApk: installApk,
      temporary: temporary,
    );
    controllers.add(fixture.updates);
    return fixture;
  }

  test('checks AppsService identity and installs a verified APK', () async {
    final fixture = harness();
    await fixture.updates.check();

    expect(fixture.rpcCalls, 1);
    expect(fixture.request.installed, hasLength(1));
    expect(fixture.request.installed.single.appId, foodAppId);
    expect(
      fixture.request.installed.single.platform,
      proto.DevicePlatform.DEVICE_PLATFORM_ANDROID,
    );
    expect(fixture.request.installed.single.currentBuildNumber, Int64(7));
    expect(fixture.updates.state.enabled, isTrue);
    expect(fixture.updates.state.available, isTrue);
    expect(fixture.updates.state.checking, isFalse);
    expect(fixture.updates.state.version, '2.3.4');
    expect(fixture.updates.state.notes, 'Новые возможности');

    expect(await fixture.updates.install(), FoodInstallResult.opened);
    expect(fixture.downloadCalls, 1);
    expect(fixture.installCalls, 1);
    expect(
      fixture.installedApk!.path.replaceAll('\\', '/'),
      contains('updates/food'),
    );
    expect(fixture.installedApkBuild, 8);
    expect(fixture.installedApkVersion, '2.3.4');
    expect(fixture.installedCertificate, _certificate);
    expect(fixture.updates.state.downloading, isFalse);
  });

  test('rejects invalid, ambiguous and non-newer releases', () async {
    final mutations = <void Function(proto.AppRelease)>[
      (release) => release.signatureEd25519[0] ^= 0xff,
      (release) => release.signatureEd25519 = List.filled(63, 1),
      (release) => release.sha256 = sha256.convert([0]).toString(),
      (release) {
        release.version = '2.3';
        release.downloadUrl = foodReleaseUrl(release.version);
      },
      (release) => release.appId = 'other.app',
      (release) =>
          release.platform = proto.DevicePlatform.DEVICE_PLATFORM_LINUX,
      (release) => release.buildNumber = Int64(7),
      (release) => release.buildNumber = Int64(6),
      (release) => release.downloadUrl =
          'https://github.com/DesCaldnd/OxwaldFood/releases/download/v2.3.4/other.apk',
      (release) =>
          release.downloadUrl = 'https://evil.example/OxwaldFood-android.apk',
    ];
    for (final mutate in mutations) {
      final fixture = harness();
      fixture.nextRelease = await release();
      mutate(fixture.nextRelease!);
      await fixture.updates.check();
      expect(fixture.updates.state.enabled, isFalse);
      expect(fixture.updates.state.available, isFalse);
      expect(fixture.updates.state.checking, isFalse);
      expect(fixture.downloadCalls, 0);
      expect(fixture.installCalls, 0);
    }

    final duplicate = harness();
    duplicate.extraRelease = await release();
    await duplicate.updates.check();
    expect(duplicate.updates.state.enabled, isFalse);
    expect(duplicate.updates.state.error, isNotNull);
  });

  test('missing or malformed trust anchors perform no RPC', () async {
    for (final anchors in [
      ['', _certificate],
      ['not-base64', _certificate],
      [base64.encode(List.filled(31, 1)), _certificate],
      [publicKey, ''],
      [publicKey, 'AB' * 32],
      [publicKey, 'xyz'],
    ]) {
      final fixture = harness(anchorKey: anchors[0], certificate: anchors[1]);
      await fixture.updates.check();
      expect(fixture.rpcCalls, 0);
      expect(fixture.installedBuildCalls, 0);
      expect(fixture.updates.state.enabled, isFalse);
    }
  });

  test(
    'offline, no session and unsupported platforms perform no RPC',
    () async {
      final fixtures = [
        harness(session: () => null),
        harness(supported: false),
      ];
      for (final fixture in fixtures) {
        await fixture.updates.check();
        expect(fixture.rpcCalls, 0);
        expect(fixture.downloadCalls, 0);
        expect(fixture.updates.state.enabled, isFalse);
      }
    },
  );

  test(
    'session change during check disables updates without a stuck loader',
    () async {
      final pending = Completer<proto.CheckUpdatesResponse>();
      FoodUpdateSession? current = _session;
      final fixture = harness(
        session: () => current,
        checkUpdates: (request, session) => pending.future,
      );
      final checking = fixture.updates.check();
      await Future<void>.delayed(Duration.zero);
      expect(fixture.updates.state.checking, isTrue);
      current = null;
      pending.complete(
        proto.CheckUpdatesResponse(availableUpdates: [await release()]),
      );
      await checking;
      expect(fixture.updates.state.checking, isFalse);
      expect(fixture.updates.state.enabled, isFalse);
      expect(fixture.updates.state.available, isFalse);
    },
  );

  test(
    'corrupt APK is removed and never reaches the native installer',
    () async {
      final fixture = harness(
        request: (url) async => FoodUpdateResponse(
          HttpStatus.ok,
          Stream.value(utf8.encode('corrupt APK')),
        ),
      );
      await fixture.updates.check();
      await expectLater(
        fixture.updates.install(),
        throwsA(
          isA<FoodUpdateException>().having(
            (error) => error.code,
            'code',
            'checksum_mismatch',
          ),
        ),
      );
      expect(fixture.installCalls, 0);
      expect(fixture.updates.state.downloading, isFalse);
      final storage = Directory.fromUri(temporary.uri.resolve('updates/food/'));
      expect(storage.listSync(), isEmpty);
    },
  );

  test('repeat install reuses the verified cached APK', () async {
    final fixture = harness();
    await fixture.updates.check();
    await fixture.updates.install();
    await fixture.updates.install();
    expect(fixture.downloadCalls, 1);
    expect(fixture.installCalls, 2);
  });

  test('session loss before install disables the update without I/O', () async {
    FoodUpdateSession? current = _session;
    final fixture = harness(session: () => current);
    await fixture.updates.check();
    current = null;
    await expectLater(
      fixture.updates.install(),
      throwsA(isA<FoodUpdateException>()),
    );
    expect(fixture.updates.state.enabled, isFalse);
    expect(fixture.updates.state.available, isFalse);
    expect(fixture.downloadCalls, 0);
    expect(fixture.installCalls, 0);
  });

  test('session change during native install disables the update', () async {
    FoodUpdateSession? current = _session;
    final fixture = harness(
      session: () => current,
      installApk: (apk, build, version, certificate) async {
        current = null;
        return FoodInstallResult.opened;
      },
    );
    await fixture.updates.check();
    await expectLater(
      fixture.updates.install(),
      throwsA(
        isA<FoodUpdateException>().having(
          (error) => error.code,
          'code',
          'session_changed',
        ),
      ),
    );
    expect(fixture.updates.state.enabled, isFalse);
    expect(fixture.updates.state.available, isFalse);
    expect(fixture.updates.state.downloading, isFalse);
  });

  test('HTTP failure and dismiss leave the controller disabled', () async {
    final failed = harness(
      request: (url) async => FoodUpdateResponse(
        HttpStatus.badGateway,
        const Stream<List<int>>.empty(),
      ),
    );
    await failed.updates.check();
    await expectLater(
      failed.updates.install(),
      throwsA(isA<FoodUpdateException>()),
    );
    expect(failed.installCalls, 0);

    final dismissed = harness();
    await dismissed.updates.check();
    dismissed.updates.dismiss();
    expect(dismissed.updates.state.enabled, isFalse);
    expect(dismissed.updates.state.available, isFalse);
    expect(dismissed.updates.state.version, isEmpty);
  });

  test('download allowlist rejects user info, ports and insecure origins', () {
    expect(
      FoodUpdates.validDownloadUri(Uri.parse(foodReleaseUrl('1.2.3'))),
      isTrue,
    );
    expect(
      FoodUpdates.validDownloadUri(
        Uri.parse('https://user@github.com/OxwaldFood-android.apk'),
      ),
      isFalse,
    );
    expect(
      FoodUpdates.validDownloadUri(
        Uri.parse('https://github.com:444/OxwaldFood-android.apk'),
      ),
      isFalse,
    );
    expect(
      FoodUpdates.validDownloadUri(
        Uri.parse('http://github.com/OxwaldFood-android.apk'),
      ),
      isFalse,
    );
    expect(
      FoodUpdates.validDownloadUri(
        Uri.parse('https://release-assets.githubusercontent.com/apk'),
      ),
      isTrue,
    );
  });
}

final class _Harness {
  _Harness({
    required Future<proto.AppRelease> Function() release,
    required bool supported,
    required String anchorKey,
    required String certificate,
    required FoodUpdateSession? Function() session,
    required Directory temporary,
    FoodInstalledBuild? installedBuild,
    FoodUpdateCheck? checkUpdates,
    FoodUpdateRequest? request,
    FoodInstallApk? installApk,
  }) {
    updates = FoodUpdates(
      supported: supported,
      releasePublicKey: anchorKey,
      certificateSha256: certificate,
      session: session,
      installedBuild:
          installedBuild ??
          (value) async {
            installedBuildCalls++;
            expect(value, certificate);
            return 7;
          },
      checkUpdates:
          checkUpdates ??
          (value, expected) async {
            rpcCalls++;
            this.request = value;
            expect(expected, _session);
            nextRelease ??= await release();
            return proto.CheckUpdatesResponse(
              availableUpdates: [nextRelease!, ?extraRelease],
            );
          },
      request:
          request ??
          (url) async {
            downloadCalls++;
            expect(url, Uri.parse(nextRelease!.downloadUrl));
            return FoodUpdateResponse(HttpStatus.ok, Stream.value(_payload));
          },
      temporaryDirectory: () async => temporary,
      installApk:
          installApk ??
          (apk, build, version, value) async {
            installCalls++;
            installedApk = apk;
            installedApkBuild = build;
            installedApkVersion = version;
            installedCertificate = value;
            return FoodInstallResult.opened;
          },
    );
  }

  late final FoodUpdates updates;
  proto.AppRelease? nextRelease;
  proto.AppRelease? extraRelease;
  late proto.CheckUpdatesRequest request;
  int rpcCalls = 0;
  int installedBuildCalls = 0;
  int downloadCalls = 0;
  int installCalls = 0;
  File? installedApk;
  int? installedApkBuild;
  String? installedApkVersion;
  String? installedCertificate;
}
