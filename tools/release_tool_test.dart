import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart';
import 'package:oxwald_proto/oxwald_proto.dart';

import 'release.dart';

void main() {
  late Directory directory;
  late File apk;
  late File signature;
  final digest = sha256.convert([1, 2, 3]);

  Future<void> checkFixtureSignature(File signed, File sidecar) async {
    expect(await signed.readAsBytes(), [1, 2, 3]);
    expect(await sidecar.length(), 64);
  }

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('food-release-test-');
    apk = File.fromUri(directory.uri.resolve(foodApkName));
    await apk.writeAsBytes([1, 2, 3]);
    signature = File.fromUri(directory.uri.resolve(signatureName));
    await signature.writeAsBytes(List.filled(64, 7));
    await File.fromUri(directory.uri.resolve('SHA256SUMS'))
        .writeAsString('$digest  $foodApkName\n');
  });

  tearDown(() => directory.delete(recursive: true));

  test(
    'creates Food metadata with the raw 64-byte Ed25519 signature',
    () async {
      final metadata = await verifiedMetadata(
        directory,
        version: '1.2.1',
        buildNumber: 4,
        downloadUrl: Uri.parse(foodReleaseUrl('1.2.1')),
        signatureVerifier: checkFixtureSignature,
      );
      expect(metadata.appId, 'oxwald.food');
      expect(metadata.buildNumber.toInt(), 4);
      expect(metadata.sha256, digest.toString());
      expect(metadata.signatureEd25519, List.filled(64, 7));
      await expectLater(
        verifiedMetadata(
          directory,
          version: '1.2.1',
          buildNumber: 4,
          downloadUrl: Uri.parse('https://example.test/OxwaldFood-android.apk'),
          signatureVerifier: checkFixtureSignature,
        ),
        throwsFormatException,
      );
    },
  );

  test('rejects a tampered APK and malformed signature', () async {
    await apk.writeAsBytes([1, 2, 4]);
    await expectLater(
      verifyRelease(directory, signatureVerifier: checkFixtureSignature),
      throwsFormatException,
    );
    await apk.writeAsBytes([1, 2, 3]);
    await signature.writeAsBytes([1, 2]);
    await expectLater(verifyRelease(directory), throwsFormatException);
  });

  group('AppsService PublishRelease exact idempotent readback', () {
    late _ReleaseService service;
    late AppsServiceClient client;
    late AppRelease release;

    setUp(() async {
      service = _ReleaseService();
      final server = Server.create(services: [service]);
      await server.serve(address: InternetAddress.loopbackIPv4, port: 0);
      addTearDown(server.shutdown);
      final channel = ClientChannel(
        '127.0.0.1',
        port: server.port!,
        options: const ChannelOptions(
          credentials: ChannelCredentials.insecure(),
        ),
      );
      addTearDown(channel.shutdown);
      client = AppsServiceClient(channel);
      release = await verifiedMetadata(
        directory,
        version: '1.2.1',
        buildNumber: 4,
        downloadUrl: Uri.parse(foodReleaseUrl('1.2.1')),
        signatureVerifier: checkFixtureSignature,
      );
    });

    test('publishes once and accepts exact existing metadata', () async {
      expect(await checkPublishAccess(client, release), isFalse);
      await publishRelease(client, release);
      await publishRelease(client, release);
      expect(await checkPublishAccess(client, release), isTrue);
      expect(service.requestedBuilds, [3, 3, 3, 3]);
      expect(service.publishCalls, 2);
      expect(service.published!.signatureEd25519, List.filled(64, 7));
    });

    test('rejects conflicting metadata without accepting readback', () async {
      service.published = release;
      await publishRelease(client, release);
      service.published = AppRelease.fromBuffer(release.writeToBuffer())
        ..buildNumber = Int64(5);
      await expectLater(publishRelease(client, release), throwsFormatException);
      await expectLater(
        checkPublishAccess(client, release),
        throwsFormatException,
      );
    });

    test('requires the full Food manifest before publishing', () async {
      service.manifest.uriScheme = '';
      await expectLater(
        checkPublishAccess(client, release),
        throwsFormatException,
      );
      expect(service.requestedBuilds, isEmpty);
      expect(service.published, isNull);
    });
  });
}

class _ReleaseService extends AppsServiceBase {
  final manifest = AppManifest(
    appId: foodAppId,
    tier: AppTier.APP_TIER_ECOSYSTEM,
    platforms: [DevicePlatform.DEVICE_PLATFORM_ANDROID],
    androidPackage: foodAndroidPackage,
    uriScheme: foodUriScheme,
  );
  final requestedBuilds = <int>[];
  AppRelease? published;
  int publishCalls = 0;

  @override
  Future<ListAppsResponse> listApps(
    ServiceCall call,
    ListAppsRequest request,
  ) async => throw const GrpcError.unimplemented();

  @override
  Future<GetAppManifestResponse> getAppManifest(
    ServiceCall call,
    GetAppManifestRequest request,
  ) async => GetAppManifestResponse(manifest: manifest);

  @override
  Future<CheckUpdatesResponse> checkUpdates(
    ServiceCall call,
    CheckUpdatesRequest request,
  ) async {
    final installed = request.installed.single;
    expect(installed.appId, foodAppId);
    expect(installed.platform, DevicePlatform.DEVICE_PLATFORM_ANDROID);
    requestedBuilds.add(installed.currentBuildNumber.toInt());
    final update = published;
    return CheckUpdatesResponse(
      availableUpdates: [
        if (update != null && update.buildNumber > installed.currentBuildNumber)
          update,
      ],
    );
  }

  @override
  Future<PublishReleaseResponse> publishRelease(
    ServiceCall call,
    PublishReleaseRequest request,
  ) async {
    publishCalls++;
    if (published != null) throw const GrpcError.alreadyExists();
    published = request.release;
    return PublishReleaseResponse(release: published);
  }
}
