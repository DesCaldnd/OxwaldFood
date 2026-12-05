import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oxwaldfood/ecosystem/food_credentials.dart';

const _channel = MethodChannel('food-test/passkey');
const _options = {
  'rpId': 'oxwald.ru',
  'challenge': 'dGVzdC1jaGFsbGVuZ2U',
  'userVerification': 'required',
};
const _signed = {
  'clientDataJSON': 'Y2xpZW50',
  'authenticatorData': 'YXV0aA',
  'signature': 'c2ln',
  'userHandle': 'dXNlcg',
};

Map<String, dynamic> _assertion(Map<String, Object?> response) => {
  'id': 'aWQ',
  'rawId': 'aWQ',
  'type': 'public-key',
  'response': response,
};

Matcher _issue(FoodCredentialIssue expected) => throwsA(
  isA<FoodCredentialException>().having(
    (error) => error.issue,
    'issue',
    expected,
  ),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final platform =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final credentials = FoodCredentials(
    relyingPartyId: 'oxwald.ru',
    channel: _channel,
  );
  late List<MethodCall> calls;
  late Object? nativeResponse;
  late PlatformException? nativeError;

  setUp(() {
    calls = [];
    nativeResponse = jsonEncode(_assertion(_signed));
    nativeError = null;
    platform.setMockMethodCallHandler(_channel, (call) async {
      calls.add(call);
      if (call.method == 'cancelPasskey') return null;
      if (nativeError case final error?) throw error;
      return nativeResponse;
    });
  });

  tearDown(() => platform.setMockMethodCallHandler(_channel, null));

  test('preserves Pass options and Android immediate preference', () async {
    final actual = await credentials.assertion(
      _options,
      immediatelyAvailable: true,
    );
    expect(actual, _assertion(_signed));
    expect(calls.single.method, 'authenticatePasskey');
    expect(calls.single.arguments, {
      'options': jsonEncode(_options),
      'immediate': true,
    });
  });

  test(
    'rejects foreign rpId, verification downgrade and bad challenge',
    () async {
      for (final modification in [
        {'rpId': 'other.invalid'},
        {'userVerification': 'preferred'},
        {'challenge': 'A'},
      ]) {
        await expectLater(
          credentials.assertion({
            ..._options,
            ...modification,
          }, immediatelyAvailable: false),
          _issue(FoodCredentialIssue.invalidRequest),
        );
      }
      expect(calls, isEmpty);
    },
  );

  test('rejects incomplete native assertion', () async {
    for (final result in [
      null,
      '{}',
      'invalid',
      jsonEncode(_assertion({..._signed, 'signature': ''})),
    ]) {
      nativeResponse = result;
      await expectLater(
        credentials.assertion(_options, immediatelyAvailable: false),
        _issue(FoodCredentialIssue.emptyAssertion),
      );
    }
  });

  test('maps native failures without exposing platform details', () async {
    for (final (code, issue) in [
      ('cancelled', FoodCredentialIssue.cancelled),
      ('unavailable', FoodCredentialIssue.unavailable),
      ('not_authenticated', FoodCredentialIssue.notAuthenticated),
      ('dom_timeout', FoodCredentialIssue.timedOut),
      ('dom_security', FoodCredentialIssue.notConfigured),
      ('dom_data', FoodCredentialIssue.domData),
      ('dom_not_allowed', FoodCredentialIssue.domNotAllowed),
      ('dom_invalid_state', FoodCredentialIssue.domInvalidState),
      ('dom_unknown', FoodCredentialIssue.domUnknown),
      ('sync_unavailable', FoodCredentialIssue.syncUnavailable),
      ('unknown_vendor', FoodCredentialIssue.providerFailure),
    ]) {
      nativeError = PlatformException(
        code: code,
        message: 'private platform detail',
      );
      await expectLater(
        credentials.assertion(_options, immediatelyAvailable: false),
        _issue(issue),
      );
    }
  });

  test('cancels the active native request', () async {
    await credentials.cancel();
    expect(calls.single.method, 'cancelPasskey');
  });
}
