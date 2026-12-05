import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grpc/grpc.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:oxwald_auth/oxwald_auth.dart';
import 'package:oxwald_proto/oxwald_proto.dart' as proto;
import 'package:oxwaldfood/ecosystem/pass_food_auth.dart';

String _base64(List<int> data) => base64UrlEncode(data).replaceAll('=', '');

void main() {
  final issuer = Uri.parse('https://pass.example.test/pass');
  final now = DateTime.utc(2026, 12, 4, 12);
  final ed25519 = Ed25519();
  late SimpleKeyPair pair;
  late Map<String, Object> jwks;
  late InMemorySecureStorage storage;
  late ClientChannel channel;

  setUp(() async {
    pair = await ed25519.newKeyPair();
    jwks = {
      'keys': [
        {
          'kid': 'test-key',
          'kty': 'OKP',
          'crv': 'Ed25519',
          'x': _base64((await pair.extractPublicKey()).bytes),
        },
      ],
    };
    storage = InMemorySecureStorage();
    channel = ClientChannel(issuer.host);
  });

  tearDown(() => channel.shutdown());

  PassFoodAuth auth([Future<http.Response> Function(http.Request)? handler]) =>
      PassFoodAuth(
        issuer: issuer,
        channel: channel,
        storage: storage,
        clock: () => now,
        client: MockClient((request) async {
          if (request.url.path == '/pass/.well-known/jwks.json') {
            return http.Response(jsonEncode(jwks), 200);
          }
          return handler == null ? http.Response('{}', 500) : handler(request);
        }),
      );

  Future<String> jwt({String audience = 'oxwald.food'}) async {
    final header = _base64(
      utf8.encode(jsonEncode({'alg': 'EdDSA', 'kid': 'test-key'})),
    );
    final claims = _base64(
      utf8.encode(
        jsonEncode({
          'iss': issuer.toString(),
          'aud': audience,
          'azp': 'oxwald.food',
          'app_tier': 'ECOSYSTEM',
          'iat': now.millisecondsSinceEpoch ~/ 1000,
          'exp': now.millisecondsSinceEpoch ~/ 1000 + 300,
          'sub': 'food-account',
          'email': 'food@example.test',
          'scope': 'openid profile email',
        }),
      ),
    );
    final signature = await ed25519.sign(
      ascii.encode('$header.$claims'),
      keyPair: pair,
    );
    return '$header.$claims.${_base64(signature.bytes)}';
  }

  test('signed JWT accepts Food audience and rejects another app', () async {
    final transport = auth();
    addTearDown(transport.close);
    final principal = await transport.principal(
      await jwt(),
      'food-device',
      online: true,
    );
    expect(principal.userId, 'food-account');
    expect(principal.appId, 'oxwald.food');
    await expectLater(
      transport.principal(
        await jwt(audience: 'oxwald.ibook'),
        'food-device',
        online: true,
      ),
      throwsA(isA<PassAuthFailure>()),
    );
  });

  test('PKCE form exchange contains Food client and exact redirect', () async {
    final transport = auth((request) async {
      expect(request.url.path, '/pass/token');
      expect(request.bodyFields, {
        'grant_type': 'authorization_code',
        'client_id': 'oxwald.food',
        'code': 'code',
        'code_verifier': 'verifier',
        'redirect_uri': 'oxwald-sso://android',
      });
      return http.Response(
        '{"access_token":"access","refresh_token":"refresh","expires_in":300}',
        200,
      );
    });
    addTearDown(transport.close);
    final response = await transport.exchange(
      'code',
      'verifier',
      'oxwald-sso://android',
    );
    expect(transport.accessToken(response), 'access');
    expect(transport.refreshToken(response), 'refresh');
  });

  test(
    'signed raw protobuf passport is offline-bound and tamper-proof',
    () async {
      final transport = auth();
      addTearDown(transport.close);
      final passport = proto.OfflinePassport(
        passportId: 'passport',
        userId: 'food-account',
        deviceId: 'food-device',
        email: 'food@example.test',
        appTier: proto.AppTier.APP_TIER_ECOSYSTEM,
        issuedAt: proto.Timestamp.fromDateTime(now),
        expiresAt: proto.Timestamp.fromDateTime(
          now.add(const Duration(days: 30)),
        ),
      );
      final payload = passport.writeToBuffer();
      final signature = await ed25519.sign(payload, keyPair: pair);
      final envelope = proto.OfflinePassport(
        payload: payload,
        serverSignatureEd25519: signature.bytes,
        signingKeyId: 'test-key',
      );
      expect(
        await transport.verifyPassport(
          envelope,
          deviceId: 'food-device',
          userId: 'food-account',
          online: true,
        ),
        isNotNull,
      );
      expect(
        await transport.verifyPassport(
          envelope,
          deviceId: 'food-device',
          userId: 'food-account',
          online: false,
        ),
        isNotNull,
      );
      expect(
        await transport.verifyPassport(
          envelope,
          deviceId: 'other-device',
          userId: 'food-account',
          online: false,
        ),
        isNull,
      );
      expect(
        await transport.verifyPassport(
          envelope,
          deviceId: 'food-device',
          userId: 'other-account',
          online: false,
        ),
        isNull,
      );
      envelope.payload = [...payload]..[0] = 0;
      expect(
        await transport.verifyPassport(
          envelope,
          deviceId: 'food-device',
          userId: 'food-account',
          online: false,
        ),
        isNull,
      );
    },
  );

  FoodDeviceGrant grant() => FoodDeviceGrant(
    code: 'device-grant',
    userCode: 'TEST-CODE',
    url: issuer.replace(path: '/pass/device'),
    expiresAt: now.add(const Duration(minutes: 5)),
    interval: const Duration(seconds: 5),
  );

  test('password TOTP and passkey stay inside the Food device grant', () async {
    final bodies = <(String, Map<String, dynamic>)>[];
    final transport = auth((request) async {
      final body =
          jsonDecode(utf8.decode(request.bodyBytes)) as Map<String, dynamic>;
      bodies.add((request.url.path, body));
      if (request.url.path.endsWith('/passkey/start')) {
        return http.Response(
          jsonEncode({
            'session_id': 'ceremony',
            'publicKey': {
              'rpId': issuer.host,
              'challenge': 'sample',
              'userVerification': 'required',
            },
          }),
          200,
        );
      }
      return http.Response('{"approved":true}', 200);
    });
    addTearDown(transport.close);
    await transport.approveDeviceWithPassword(
      grant(),
      identifier: 'food@example.test',
      password: 'password',
      totp: '123456',
    );
    final challenge = await transport.beginDevicePasskey(
      grant(),
      identifier: 'food@example.test',
    );
    const credential = {'id': 'credential', 'response': <String, Object>{}};
    await transport.approveDeviceWithPasskey(grant(), challenge, credential);
    expect(bodies.map((body) => body.$1), [
      '/pass/api/v1/auth/device/password',
      '/pass/api/v1/auth/device/passkey/start',
      '/pass/api/v1/auth/device/passkey/finish',
    ]);
    expect(bodies[0].$2, {
      'client_id': 'oxwald.food',
      'device_code': 'device-grant',
      'identifier': 'food@example.test',
      'password': 'password',
      'totp_code': '123456',
    });
    expect(bodies[1].$2['identifier'], 'food@example.test');
    expect(bodies[2].$2['session_id'], 'ceremony');
    expect(bodies[2].$2['credential'], credential);
  });
}
