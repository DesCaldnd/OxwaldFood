import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:cryptography/cryptography.dart' as crypto;
import 'package:fixnum/fixnum.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:grpc/grpc.dart';
import 'package:oxwald_proto/oxwald_proto.dart' as proto;
import 'package:path_provider/path_provider.dart';

import 'food_account.dart';

const foodAppId = 'oxwald.food';
const foodAndroidPackage = 'ru.oxwald.food';
const foodApkAssetName = 'OxwaldFood-android.apk';
const foodReleaseKeyDefine = 'OXWALD_FOOD_RELEASE_ED25519';
const foodCertificateDefine = 'OXWALD_FOOD_APK_CERT_SHA256';
const _android = proto.DevicePlatform.DEVICE_PLATFORM_ANDROID;
const _maxApkBytes = 256 * 1024 * 1024;
const _networkTimeout = Duration(seconds: 30);
final _semver = RegExp(r'^(0|[1-9]\d*)\.(0|[1-9]\d*)\.(0|[1-9]\d*)$');
final _sha256 = RegExp(r'^[0-9a-f]{64}$');

String foodReleaseUrl(String version) =>
    'https://github.com/DesCaldnd/OxwaldFood/releases/download/v$version/$foodApkAssetName';

final class FoodUpdateException implements Exception {
  const FoodUpdateException(this.code, this.message);

  final String code;
  final String message;

  @override
  String toString() => message;
}

@immutable
final class FoodUpdateState {
  const FoodUpdateState({
    this.enabled = false,
    this.checking = false,
    this.available = false,
    this.downloading = false,
    this.version = '',
    this.notes = '',
    this.error,
  });

  final bool enabled;
  final bool checking;
  final bool available;
  final bool downloading;
  final String version;
  final String notes;
  final String? error;
}

enum FoodInstallResult { opened, permissionRequired }

@immutable
final class FoodUpdateSession {
  const FoodUpdateSession({required this.accountId, required this.deviceId});

  final String accountId;
  final String deviceId;

  @override
  bool operator ==(Object other) =>
      other is FoodUpdateSession &&
      other.accountId == accountId &&
      other.deviceId == deviceId;

  @override
  int get hashCode => Object.hash(accountId, deviceId);
}

final class FoodUpdateResponse {
  const FoodUpdateResponse(this.statusCode, this.body);

  final int statusCode;
  final Stream<List<int>> body;
}

typedef FoodUpdateRequest = Future<FoodUpdateResponse> Function(Uri url);
typedef FoodUpdateCheck =
    Future<proto.CheckUpdatesResponse> Function(
      proto.CheckUpdatesRequest request,
      FoodUpdateSession session,
    );
typedef FoodInstalledBuild = Future<int?> Function(String certificateSha256);
typedef FoodInstallApk =
    Future<FoodInstallResult> Function(
      File apk,
      int build,
      String version,
      String certificateSha256,
    );

/// UI-neutral OxwaldPass AppsService update controller for OxwaldUpdateBanner.
///
/// Both trust anchors are mandatory. No update, offline mode, unsupported
/// platforms, invalid installed signer and dismissed updates are all disabled.
final class FoodUpdates extends ChangeNotifier {
  FoodUpdates({
    required bool supported,
    required String releasePublicKey,
    required String certificateSha256,
    required FoodUpdateSession? Function() session,
    required FoodInstalledBuild installedBuild,
    required FoodUpdateCheck checkUpdates,
    required FoodUpdateRequest request,
    required Future<Directory> Function() temporaryDirectory,
    required FoodInstallApk installApk,
    void Function()? close,
  }) : _supported = supported,
       _releasePublicKey = releasePublicKey,
       _certificateSha256 = certificateSha256,
       _session = session,
       _installedBuild = installedBuild,
       _checkUpdates = checkUpdates,
       _request = request,
       _temporaryDirectory = temporaryDirectory,
       _installApk = installApk,
       _close = close;

  factory FoodUpdates.production(FoodAccount account) {
    const channel = MethodChannel('ru.oxwald.food/updates');
    final apps = proto.AppsServiceClient(account.channel);
    final client = HttpClient()..connectionTimeout = _networkTimeout;
    FoodUpdateSession? session() {
      final accountId = account.userId;
      final deviceId = account.deviceId;
      if (!account.isAuthenticated ||
          !account.isOnline ||
          accountId == null ||
          deviceId == null) {
        return null;
      }
      return FoodUpdateSession(accountId: accountId, deviceId: deviceId);
    }

    return FoodUpdates(
      supported: Platform.isAndroid,
      releasePublicKey: const String.fromEnvironment(foodReleaseKeyDefine),
      certificateSha256: const String.fromEnvironment(foodCertificateDefine),
      session: session,
      installedBuild: (certificate) => channel.invokeMethod<int>(
        'foodBuildNumber',
        {'certificate': certificate},
      ),
      checkUpdates: (request, expected) async {
        _requireAccountSession(account, expected);
        final options = await account.authenticatedOptions();
        _requireAccountSession(account, expected);
        return apps.checkUpdates(
          request,
          options: options.mergedWith(
            CallOptions(timeout: const Duration(seconds: 15)),
          ),
        );
      },
      request: (url) => githubRequest(client, url),
      temporaryDirectory: getTemporaryDirectory,
      installApk: (apk, build, version, certificate) async {
        final opened = await channel.invokeMethod<bool>('installFoodUpdate', {
          'path': apk.path,
          'build': build,
          'version': version,
          'certificate': certificate,
        });
        return opened == true
            ? FoodInstallResult.opened
            : FoodInstallResult.permissionRequired;
      },
      close: () => client.close(force: true),
    );
  }

  factory FoodUpdates.disabled() => FoodUpdates(
    supported: false,
    releasePublicKey: '',
    certificateSha256: '',
    session: () => null,
    installedBuild: (_) async => null,
    checkUpdates: (_, _) => throw StateError('Updates disabled'),
    request: (_) => throw StateError('Updates disabled'),
    temporaryDirectory: getTemporaryDirectory,
    installApk: (_, _, _, _) => throw StateError('Updates disabled'),
  );

  final bool _supported;
  final String _releasePublicKey;
  final String _certificateSha256;
  final FoodUpdateSession? Function() _session;
  final FoodInstalledBuild _installedBuild;
  final FoodUpdateCheck _checkUpdates;
  final FoodUpdateRequest _request;
  final Future<Directory> Function() _temporaryDirectory;
  final FoodInstallApk _installApk;
  final void Function()? _close;

  FoodUpdateState _state = const FoodUpdateState();
  proto.AppRelease? _release;
  FoodUpdateSession? _releaseSession;
  bool _checking = false;
  bool _installing = false;

  FoodUpdateState get state => _state;

  static bool validTrustAnchors(String encodedKey, String certificate) {
    if (!_sha256.hasMatch(certificate)) return false;
    try {
      return base64.decode(encodedKey).length == 32;
    } on FormatException {
      return false;
    }
  }

  Future<void> check() async {
    final session = _session();
    if (_checking ||
        _installing ||
        !_supported ||
        !validTrustAnchors(_releasePublicKey, _certificateSha256) ||
        session == null) {
      return;
    }
    _checking = true;
    _release = null;
    _releaseSession = null;
    _emit(const FoodUpdateState(checking: true));
    try {
      final currentBuild = await _installedBuild(_certificateSha256);
      _requireSession(session);
      if (currentBuild == null || currentBuild < 1) {
        throw const FoodUpdateException(
          'untrusted_installation',
          'Подпись установленного OxwaldFood не соответствует доверенному сертификату.',
        );
      }
      final response = await _checkUpdates(
        proto.CheckUpdatesRequest(
          installed: [
            proto.InstalledAppVersion(
              appId: foodAppId,
              platform: _android,
              currentBuildNumber: Int64(currentBuild),
            ),
          ],
        ),
        session,
      );
      _requireSession(session);
      final candidates = response.availableUpdates
          .where(
            (release) =>
                release.appId == foodAppId &&
                release.platform == _android &&
                release.buildNumber > Int64(currentBuild),
          )
          .toList();
      if (candidates.isEmpty) {
        _emit(const FoodUpdateState());
        return;
      }
      if (candidates.length != 1) {
        throw const FoodUpdateException(
          'ambiguous_update',
          'OxwaldPass вернул неоднозначное обновление OxwaldFood.',
        );
      }
      final release = proto.AppRelease.fromBuffer(
        candidates.single.writeToBuffer(),
      )..freeze();
      if (!await verifyRelease(release)) {
        throw const FoodUpdateException(
          'untrusted_release',
          'Не удалось проверить URL или подпись релиза OxwaldFood.',
        );
      }
      _requireSession(session);
      _release = release;
      _releaseSession = session;
      _emit(
        FoodUpdateState(
          enabled: true,
          available: true,
          version: release.version,
          notes: release.changelog,
        ),
      );
    } on FoodUpdateException catch (error) {
      if (_session() != session || error.code == 'session_changed') {
        _disable();
      } else {
        _emit(FoodUpdateState(error: error.message));
      }
    } on Exception {
      if (_session() != session) {
        _disable();
      } else {
        _emit(
          const FoodUpdateState(
            error: 'Не удалось проверить обновление OxwaldFood.',
          ),
        );
      }
    } finally {
      _checking = false;
    }
  }

  Future<FoodInstallResult> install() async {
    final release = _release;
    final session = _releaseSession;
    if (_installing) {
      throw const FoodUpdateException(
        'download_in_progress',
        'Обновление OxwaldFood уже загружается.',
      );
    }
    if (release == null || session == null || !_state.available) {
      throw const FoodUpdateException(
        'update_unavailable',
        'Обновление OxwaldFood недоступно.',
      );
    }
    try {
      _requireSession(session);
    } on FoodUpdateException {
      _disable();
      rethrow;
    }
    _installing = true;
    _emit(
      FoodUpdateState(
        enabled: true,
        available: true,
        downloading: true,
        version: release.version,
        notes: release.changelog,
      ),
    );
    Directory? staging;
    try {
      if (!await verifyRelease(release)) {
        throw const FoodUpdateException(
          'untrusted_release',
          'Подпись обновления OxwaldFood больше не действительна.',
        );
      }
      final currentBuild = await _installedBuild(_certificateSha256);
      _requireSession(session);
      if (currentBuild == null || release.buildNumber <= Int64(currentBuild)) {
        throw const FoodUpdateException(
          'already_installed',
          'Эта версия OxwaldFood уже установлена.',
        );
      }
      final cache = await _temporaryDirectory();
      _requireSession(session);
      final storage = Directory.fromUri(cache.uri.resolve('updates/food/'));
      await storage.create(recursive: true);
      final verified = File.fromUri(storage.uri.resolve(foodApkAssetName));
      if (!await _matches(verified, release.sha256)) {
        staging = await storage.createTemp('download-');
        final partial = File.fromUri(staging.uri.resolve(foodApkAssetName));
        await _save(await _request(Uri.parse(release.downloadUrl)), partial);
        if (!await _matches(partial, release.sha256)) {
          throw const FoodUpdateException(
            'checksum_mismatch',
            'Не совпадает контрольная сумма APK OxwaldFood.',
          );
        }
        _requireSession(session);
        await partial.rename(verified.path);
      }
      _requireSession(session);
      final result = await _installApk(
        verified,
        release.buildNumber.toInt(),
        release.version,
        _certificateSha256,
      );
      _requireSession(session);
      _state = FoodUpdateState(
        enabled: true,
        available: true,
        version: release.version,
        notes: release.changelog,
      );
      notifyListeners();
      return result;
    } on FoodUpdateException catch (error) {
      if (_session() != session || error.code == 'session_changed') {
        _disable();
      } else {
        _setInstallError(error.message);
      }
      rethrow;
    } on PlatformException catch (error) {
      final message = error.code == 'install_permission_required'
          ? 'Разрешите установку из неизвестных источников и повторите.'
          : 'Android не смог открыть установщик OxwaldFood.';
      _setInstallError(message);
      throw FoodUpdateException(error.code, message);
    } on Exception {
      _setInstallError('Не удалось загрузить обновление OxwaldFood.');
      rethrow;
    } finally {
      try {
        await staging?.delete(recursive: true);
      } on FileSystemException {
        // Cleanup must not replace a verification or installation error.
      } finally {
        _installing = false;
      }
    }
  }

  Future<bool> verifyRelease(proto.AppRelease release) async {
    if (release.appId != foodAppId ||
        release.platform != _android ||
        release.buildNumber <= Int64.ZERO ||
        release.buildNumber > Int64(2100000000) ||
        !_semver.hasMatch(release.version) ||
        !_sha256.hasMatch(release.sha256) ||
        release.downloadUrl != foodReleaseUrl(release.version) ||
        release.signatureEd25519.length != 64 ||
        !validTrustAnchors(_releasePublicKey, _certificateSha256)) {
      return false;
    }
    try {
      final digest = Uint8List.fromList(
        List.generate(
          32,
          (index) => int.parse(
            release.sha256.substring(index * 2, index * 2 + 2),
            radix: 16,
          ),
        ),
      );
      final key = base64.decode(_releasePublicKey);
      return await crypto.Ed25519().verify(
        digest,
        signature: crypto.Signature(
          Uint8List.fromList(release.signatureEd25519),
          publicKey: crypto.SimplePublicKey(
            key,
            type: crypto.KeyPairType.ed25519,
          ),
        ),
      );
    } on Exception {
      return false;
    }
  }

  void dismiss() {
    if (_installing) return;
    _release = null;
    _releaseSession = null;
    _emit(const FoodUpdateState());
  }

  void _setInstallError(String message) {
    final release = _release;
    _state = FoodUpdateState(
      enabled: release != null,
      available: release != null,
      version: release?.version ?? '',
      notes: release?.changelog ?? '',
      error: message,
    );
    notifyListeners();
  }

  void _emit(FoodUpdateState state) {
    _state = state;
    notifyListeners();
  }

  void _requireSession(FoodUpdateSession expected) {
    if (_session() != expected) {
      throw const FoodUpdateException(
        'session_changed',
        'Сеанс OxwaldPass завершён или изменился.',
      );
    }
  }

  void _disable() {
    _release = null;
    _releaseSession = null;
    _emit(const FoodUpdateState());
  }

  static Future<bool> _matches(File file, String expectedHash) async {
    if (!await file.exists() || await file.length() > _maxApkBytes) {
      return false;
    }
    return (await sha256.bind(file.openRead()).first).toString() ==
        expectedHash;
  }

  Future<void> _save(FoodUpdateResponse response, File file) async {
    if (response.statusCode != HttpStatus.ok) {
      await response.body.listen(null).cancel();
      throw const FoodUpdateException(
        'download_failed',
        'Не удалось загрузить APK OxwaldFood.',
      );
    }
    final output = await file.open(mode: FileMode.writeOnly);
    var size = 0;
    try {
      await for (final chunk in response.body) {
        size += chunk.length;
        if (size > _maxApkBytes) {
          throw const FoodUpdateException(
            'download_too_large',
            'APK OxwaldFood превышает допустимый размер.',
          );
        }
        await output.writeFrom(chunk);
      }
      await output.flush();
    } finally {
      await output.close();
    }
  }

  static void _requireAccountSession(
    FoodAccount account,
    FoodUpdateSession expected,
  ) {
    if (!account.isAuthenticated ||
        !account.isOnline ||
        account.userId != expected.accountId ||
        account.deviceId != expected.deviceId) {
      throw const FoodUpdateException(
        'session_changed',
        'Сеанс OxwaldPass завершён или изменился.',
      );
    }
  }

  static bool validDownloadUri(Uri uri) =>
      uri.scheme == 'https' &&
      const {
        'github.com',
        'release-assets.githubusercontent.com',
        'objects.githubusercontent.com',
      }.contains(uri.host) &&
      uri.userInfo.isEmpty &&
      !uri.hasPort;

  static Future<FoodUpdateResponse> githubRequest(
    HttpClient client,
    Uri url,
  ) async {
    for (var redirects = 0; redirects <= 5; redirects++) {
      if (!validDownloadUri(url)) {
        throw const FoodUpdateException(
          'invalid_download_origin',
          'Недопустимый адрес загрузки обновления.',
        );
      }
      final request = await client.getUrl(url).timeout(_networkTimeout);
      request.followRedirects = false;
      request.headers.set(HttpHeaders.userAgentHeader, 'OxwaldFood');
      final response = await request.close().timeout(_networkTimeout);
      if (!response.isRedirect) {
        return FoodUpdateResponse(
          response.statusCode,
          response.timeout(_networkTimeout),
        );
      }
      final location = response.headers.value(HttpHeaders.locationHeader);
      await response.listen(null).cancel();
      if (location == null) {
        throw const FoodUpdateException(
          'invalid_redirect',
          'GitHub не указал адрес загрузки обновления.',
        );
      }
      url = url.resolve(location);
    }
    throw const FoodUpdateException(
      'too_many_redirects',
      'Слишком много перенаправлений при загрузке.',
    );
  }

  @override
  void dispose() {
    _close?.call();
    super.dispose();
  }
}
