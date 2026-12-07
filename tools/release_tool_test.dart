import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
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

  test('requires the exact reviewed main source claims', () async {
    const commit = 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa';
    await File.fromUri(directory.uri.resolve('SOURCE_COMMIT'))
        .writeAsString('$commit\n');
    final environment = {
      'GITHUB_REPOSITORY': 'DesCaldnd/OxwaldFood',
      'GITHUB_REF': 'refs/heads/main',
      'GITHUB_SHA': commit,
    };
    expect(
      await approvedSourceSha(directory, environment: environment),
      commit,
    );
    expect(
      () => approvedSourceSha(
        directory,
        environment: {...environment, 'GITHUB_REF': 'refs/heads/feature'},
      ),
      throwsFormatException,
    );
  });

  group('GitHub OIDC OxwaldPass publication', () {
    const commit = 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa';
    late HttpServer server;
    late GitHubOidcPublisher publisher;
    late List<_ObservedRequest> requests;
    late int passStatus;
    late String? readbackChange;

    setUp(() async {
      requests = [];
      passStatus = 200;
      readbackChange = null;
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(() => server.close(force: true));
      server.listen((request) async {
        final body = await utf8.decoder.bind(request).join();
        requests.add(_ObservedRequest(request, body));
        if (request.uri.path == '/oidc') {
          request.response
            ..statusCode = 200
            ..headers.contentType = ContentType.json
            ..write(jsonEncode({'value': 'oidc-secret-marker'}));
        } else if (passStatus != 200) {
          request.response
            ..statusCode = passStatus
            ..write('oidc-secret-marker github-request-secret');
        } else if (request.uri.path.endsWith('/verify')) {
          request.response.statusCode = 204;
        } else {
          final readback = Map<String, Object?>.from(
            jsonDecode(body) as Map<String, Object?>,
          );
          if (readbackChange != null) readback[readbackChange!] = 'different';
          request.response
            ..statusCode = 200
            ..headers.contentType = ContentType.json
            ..write(jsonEncode(readback));
        }
        await request.response.close();
      });
      publisher = GitHubOidcPublisher(
        environment: {
          'ACTIONS_ID_TOKEN_REQUEST_URL':
              'http://127.0.0.1:${server.port}/oidc?api-version=2.0',
          'ACTIONS_ID_TOKEN_REQUEST_TOKEN': 'github-request-secret',
        },
        endpoint: Uri.parse(
          'http://127.0.0.1:${server.port}/pass/releases/oxwald.food',
        ),
      );
    });

    test('verifies audience, bearer authorization and sourceSha', () async {
      await publisher.verify(commit);
      expect(requests, hasLength(2));
      expect(
        requests[0].uri.queryParameters['audience'],
        'https://oxwald.ru/pass/releases/oxwald.food',
      );
      expect(requests[0].authorization, 'Bearer github-request-secret');
      expect(requests[1].authorization, 'Bearer oidc-secret-marker');
      expect(requests[1].uri.path, '/pass/releases/oxwald.food/verify');
      expect(jsonDecode(requests[1].body), {'sourceSha': commit});
    });

    test(
      'publishes the exact signed JSON and accepts exact readback',
      () async {
        final release = await verifiedMetadata(
          directory,
          version: '1.2.1',
          buildNumber: 4,
          downloadUrl: Uri.parse(foodReleaseUrl('1.2.1')),
          signatureVerifier: checkFixtureSignature,
        );
        await publisher.publish(release, commit);
        final payload = jsonDecode(requests[1].body) as Map<String, Object?>;
        expect(payload, {
          'sourceSha': commit,
          'version': '1.2.1',
          'buildNumber': 4,
          'platform': 'ANDROID',
          'downloadUrl': foodReleaseUrl('1.2.1'),
          'sha256': digest.toString(),
          'signatureEd25519': base64Encode(List.filled(64, 7)),
          'changelog': 'OxwaldFood v1.2.1',
        });
        expect(requests[1].authorization, 'Bearer oidc-secret-marker');
      },
    );

    test('rejects a changed server readback', () async {
      readbackChange = 'sha256';
      final release = await verifiedMetadata(
        directory,
        version: '1.2.1',
        buildNumber: 4,
        downloadUrl: Uri.parse(foodReleaseUrl('1.2.1')),
        signatureVerifier: checkFixtureSignature,
      );
      await expectLater(
        publisher.publish(release, commit),
        throwsA(
          isA<OidcReleaseException>().having(
            (error) => error.message,
            'message',
            contains('differs'),
          ),
        ),
      );
    });

    test('sanitizes HTTP errors and never leaks either token', () async {
      passStatus = 403;
      String? message;
      try {
        await publisher.verify(commit);
      } on OidcReleaseException catch (error) {
        message = error.message;
      }
      expect(message, contains('HTTP 403'));
      expect(message, isNot(contains('oidc-secret-marker')));
      expect(message, isNot(contains('github-request-secret')));
    });

    test('fails closed when GitHub OIDC credentials are absent', () async {
      final missing = GitHubOidcPublisher(
        environment: const {},
        endpoint: Uri.parse(passReleaseEndpoint),
      );
      await expectLater(
        missing.verify(commit),
        throwsA(
          isA<OidcReleaseException>().having(
            (error) => error.message,
            'message',
            contains('id-token: write'),
          ),
        ),
      );
      expect(requests, isEmpty);
    });
  });
}

class _ObservedRequest {
  _ObservedRequest(HttpRequest request, this.body)
    : uri = request.uri,
      authorization = request.headers.value(HttpHeaders.authorizationHeader);
  final Uri uri;
  final String body;
  final String? authorization;
}
