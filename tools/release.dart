import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:fixnum/fixnum.dart';
import 'package:oxwald_proto/oxwald_proto.dart';

const foodAppId = 'oxwald.food';
const foodAndroidPackage = 'ru.oxwald.food';
const foodUriScheme = 'oxwald-food';
const foodApkName = 'OxwaldFood-android.apk';
const signatureName = '$foodApkName.sig';
String foodReleaseUrl(String version) =>
    'https://github.com/DesCaldnd/OxwaldFood/releases/download/v$version/$foodApkName';
typedef ReleaseSignatureVerifier = Future<void> Function(
  File apk,
  File signature,
);

Future<void> main(List<String> args) async {
  try {
    if (args.length == 2 && args[0] == 'verify') {
      await verifyRelease(Directory(args[1]));
    } else if (args.length == 5 &&
        (args[0] == 'preflight' || args[0] == 'publish')) {
      final directory = Directory(args[1]);
      final release = await verifiedMetadata(
        directory,
        version: args[2],
        buildNumber: int.parse(args[3]),
        downloadUrl: Uri.parse(args[4]),
      );
      final sourceSha = await approvedSourceSha(directory);
      final publisher = GitHubOidcPublisher(environment: Platform.environment);
      if (args[0] == 'preflight') {
        await publisher.verify(sourceSha);
      } else {
        await publisher.publish(release, sourceSha);
      }
    } else {
      throw const FormatException(
        'Use release.dart verify <directory> or '
        'preflight|publish <directory> <version> <build-number> <download-url>.',
      );
    }
  } on FormatException catch (error) {
    stderr.writeln(error.message);
    exitCode = 1;
  } on OidcReleaseException catch (error) {
    stderr.writeln(error.message);
    exitCode = 1;
  }
}

Future<Digest> verifyRelease(
  Directory directory, {
  ReleaseSignatureVerifier signatureVerifier = verifyReleaseSignature,
}) async {
  final digest = await _apkDigest(directory);
  final expectedLine = await _asset(directory, 'SHA256SUMS').readAsString();
  if (_checksumLine(digest) != expectedLine) {
    throw const FormatException('Release checksum does not match the APK.');
  }
  await signatureVerifier(
    _asset(directory, foodApkName),
    _asset(directory, signatureName),
  );
  return digest;
}

Future<void> verifyReleaseSignature(File apk, File signature) async {
  if (!await signature.exists() || await signature.length() != 64) {
    throw const FormatException(
      'Expected a 64-byte Ed25519 release signature.',
    );
  }
  final javaName = Platform.isWindows ? 'java.exe' : 'java';
  final javaHome = Platform.environment['JAVA_HOME'];
  final executable = javaHome == null
      ? javaName
      : File.fromUri(Directory(javaHome).uri.resolve('bin/$javaName')).path;
  final result = await Process.run(executable, [
    'tools/AndroidReleaseSignature.java',
    'verify',
    apk.path,
    signature.path,
  ]);
  if (result.exitCode != 0) {
    throw const FormatException(
      'Ed25519 signature does not match the raw APK SHA-256 digest.',
    );
  }
}

Future<AppRelease> verifiedMetadata(
  Directory directory, {
  required String version,
  required int buildNumber,
  required Uri downloadUrl,
  ReleaseSignatureVerifier signatureVerifier = verifyReleaseSignature,
}) async {
  if (!_validVersion(version) ||
      buildNumber < 1 ||
      buildNumber > 2100000000 ||
      downloadUrl.toString() != foodReleaseUrl(version)) {
    throw const FormatException(
      'Invalid Android release version or download URL.',
    );
  }
  final digest = await verifyRelease(
    directory,
    signatureVerifier: signatureVerifier,
  );
  final signature = await _asset(directory, signatureName).readAsBytes();
  return AppRelease(
    appId: foodAppId,
    platform: DevicePlatform.DEVICE_PLATFORM_ANDROID,
    version: version,
    buildNumber: Int64(buildNumber),
    downloadUrl: downloadUrl.toString(),
    sha256: digest.toString(),
    signatureEd25519: signature,
  );
}

const passReleaseAudience = 'https://oxwald.ru/pass/releases/oxwald.food';
const passReleaseEndpoint = passReleaseAudience;
const _sha256Pattern = r'^[0-9a-f]{40}$';

class OidcReleaseException implements Exception {
  const OidcReleaseException(this.message);
  final String message;
}

Future<String> approvedSourceSha(
  Directory directory, {
  Map<String, String>? environment,
}) async {
  final env = environment ?? Platform.environment;
  final sourceSha = await _asset(directory, 'SOURCE_COMMIT').readAsString();
  final commit = sourceSha.trim();
  if (env['GITHUB_REPOSITORY'] != 'DesCaldnd/OxwaldFood' ||
      env['GITHUB_REF'] != 'refs/heads/main' ||
      env['GITHUB_SHA'] != commit ||
      !RegExp(_sha256Pattern).hasMatch(commit)) {
    throw const FormatException(
      'OxwaldPass OIDC release requires the exact reviewed Food main commit.',
    );
  }
  return commit;
}

class GitHubOidcPublisher {
  GitHubOidcPublisher({
    required Map<String, String> environment,
    Uri? endpoint,
    HttpClient? httpClient,
  }) : _environment = environment,
       _endpoint = endpoint ?? Uri.parse(passReleaseEndpoint),
       _http = httpClient ?? HttpClient();

  final Map<String, String> _environment;
  final Uri _endpoint;
  final HttpClient _http;

  Future<void> verify(String sourceSha) async {
    _validateSourceSha(sourceSha);
    final token = await _requestOidcToken();
    await _post(
      _endpoint.replace(path: '${_endpoint.path}/verify'),
      bearer: token,
      payload: {'sourceSha': sourceSha},
      expectedStatus: 204,
      label: 'OxwaldPass OIDC verification',
    );
  }

  Future<void> publish(AppRelease release, String sourceSha) async {
    _validateSourceSha(sourceSha);
    final signature = base64Encode(release.signatureEd25519);
    final payload = <String, Object>{
      'sourceSha': sourceSha,
      'version': release.version,
      'buildNumber': release.buildNumber.toInt(),
      'platform': 'ANDROID',
      'downloadUrl': release.downloadUrl,
      'sha256': release.sha256,
      'signatureEd25519': signature,
      'changelog': 'OxwaldFood v${release.version}',
    };
    final token = await _requestOidcToken();
    final response = await _post(
      _endpoint,
      bearer: token,
      payload: payload,
      expectedStatus: 200,
      label: 'OxwaldPass OIDC publication',
    );
    if (response == null || !_exactReadback(response, payload)) {
      throw const OidcReleaseException(
        'OxwaldPass returned a release record that differs from the signed request.',
      );
    }
  }

  bool _exactReadback(Map<String, Object?> response, Map<String, Object> sent) {
    const fields = [
      'sourceSha',
      'version',
      'buildNumber',
      'platform',
      'downloadUrl',
      'sha256',
      'signatureEd25519',
      'changelog',
    ];
    return fields.every((field) => response[field] == sent[field]);
  }

  Future<String> _requestOidcToken() async {
    final rawUrl = _environment['ACTIONS_ID_TOKEN_REQUEST_URL'];
    final bearer = _environment['ACTIONS_ID_TOKEN_REQUEST_TOKEN'];
    if (rawUrl == null || rawUrl.isEmpty || bearer == null || bearer.isEmpty) {
      throw const OidcReleaseException(
        'GitHub Actions OIDC credentials are unavailable; publish requires id-token: write.',
      );
    }
    final requestUri = Uri.parse(rawUrl);
    _validateRequestUri(requestUri, 'GitHub Actions OIDC');
    final query = Map<String, String>.from(requestUri.queryParameters)
      ..['audience'] = passReleaseAudience;
    final response = await _request(
      'GET',
      requestUri.replace(queryParameters: query),
      bearer: bearer,
      expectedStatus: 200,
      label: 'GitHub Actions OIDC',
    );
    final token = response?['value'];
    if (token is! String || token.isEmpty) {
      throw const OidcReleaseException(
        'GitHub Actions OIDC returned an invalid response.',
      );
    }
    return token;
  }

  Future<Map<String, Object?>?> _post(
    Uri uri, {
    required String bearer,
    required Map<String, Object> payload,
    required int expectedStatus,
    required String label,
  }) {
    _validateRequestUri(uri, label);
    return _request(
      'POST',
      uri,
      bearer: bearer,
      payload: payload,
      expectedStatus: expectedStatus,
      label: label,
    );
  }

  Future<Map<String, Object?>?> _request(
    String method,
    Uri uri, {
    required String bearer,
    Map<String, Object>? payload,
    required int expectedStatus,
    required String label,
  }) async {
    try {
      final request = await _http
          .openUrl(method, uri)
          .timeout(const Duration(seconds: 30));
      request.followRedirects = false;
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $bearer');
      if (payload != null) {
        final encoded = utf8.encode(jsonEncode(payload));
        request.headers.set(
          HttpHeaders.contentTypeHeader,
          'application/json; charset=utf-8',
        );
        request.contentLength = encoded.length;
        request.add(encoded);
      }
      final response = await request.close().timeout(
        const Duration(seconds: 30),
      );
      final body = await response
          .fold<BytesBuilder>(BytesBuilder(copy: false), (buffer, chunk) {
            if (buffer.length + chunk.length > 65536) {
              throw const OidcReleaseException('OIDC response is too large.');
            }
            return buffer..add(chunk);
          })
          .timeout(const Duration(seconds: 30));
      if (response.statusCode != expectedStatus) {
        throw OidcReleaseException(
          '$label returned HTTP ${response.statusCode}.',
        );
      }
      if (expectedStatus == 204) return null;
      final decoded = jsonDecode(utf8.decode(body.takeBytes()));
      if (decoded is! Map<String, Object?>) {
        throw OidcReleaseException('$label returned invalid JSON.');
      }
      return decoded;
    } on OidcReleaseException {
      rethrow;
    } catch (_) {
      // Never include URLs, authorization headers, or service response bodies.
      throw OidcReleaseException('$label failed without exposing credentials.');
    }
  }

  static void _validateSourceSha(String sourceSha) {
    if (!RegExp(_sha256Pattern).hasMatch(sourceSha)) {
      throw const FormatException('Invalid reviewed source commit.');
    }
  }

  static void _validateRequestUri(Uri uri, String label) {
    final loopback = ['localhost', '127.0.0.1', '::1'].contains(uri.host);
    if (!uri.hasScheme ||
        (uri.scheme != 'https' && !(uri.scheme == 'http' && loopback)) ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.hasFragment) {
      throw OidcReleaseException('$label requires a safe HTTPS endpoint.');
    }
  }
}

bool _validVersion(String value) =>
    RegExp(r'^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$')
        .hasMatch(value);

File _asset(Directory directory, String name) =>
    File.fromUri(directory.uri.resolve(name));
Future<Digest> _apkDigest(Directory directory) =>
    sha256.bind(_asset(directory, foodApkName).openRead()).first;
String _checksumLine(Digest digest) => '$digest  $foodApkName\n';
