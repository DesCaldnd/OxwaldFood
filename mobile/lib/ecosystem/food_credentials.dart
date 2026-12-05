import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';

const _foodChannel = MethodChannel('ru.oxwald.food/credentials');

enum FoodCredentialIssue {
  cancelled,
  unavailable,
  notConfigured,
  invalidRequest,
  emptyAssertion,
  invalidUserHandle,
  credentialMismatch,
  notAuthenticated,
  timedOut,
  syncUnavailable,
  domData,
  domNotAllowed,
  domInvalidState,
  domUnknown,
  providerFailure,
}

final class FoodCredentialException implements Exception {
  const FoodCredentialException(this.issue);

  final FoodCredentialIssue issue;
}

/// Android CredentialManager transport. Original Pass options are preserved.
class FoodCredentials {
  FoodCredentials({
    required String relyingPartyId,
    MethodChannel channel = _foodChannel,
  }) : _relyingPartyId = relyingPartyId,
       _channel = channel;

  final String _relyingPartyId;
  final MethodChannel _channel;
  static final _base64Url = RegExp(r'^[A-Za-z0-9_-]+={0,2}$');

  bool get supported => Platform.isAndroid;

  Future<Map<String, dynamic>> assertion(
    Map<String, dynamic> publicKey, {
    required bool immediatelyAvailable,
  }) async {
    final challenge = publicKey['challenge'];
    if (_relyingPartyId.isEmpty ||
        publicKey['rpId'] != _relyingPartyId ||
        publicKey['userVerification'] != 'required' ||
        challenge is! String ||
        challenge.length > 4096 ||
        !_base64Url.hasMatch(challenge)) {
      throw const FoodCredentialException(FoodCredentialIssue.invalidRequest);
    }
    final String? encoded;
    try {
      base64Url.decode(base64Url.normalize(challenge));
      encoded = await _channel.invokeMethod<String>('authenticatePasskey', {
        'options': jsonEncode(publicKey),
        'immediate': immediatelyAvailable,
      });
    } on PlatformException catch (error) {
      throw FoodCredentialException(switch (error.code) {
        'cancelled' => FoodCredentialIssue.cancelled,
        'unavailable' => FoodCredentialIssue.unavailable,
        'dom_security' => FoodCredentialIssue.notConfigured,
        'invalid_request' => FoodCredentialIssue.invalidRequest,
        'empty_assertion' => FoodCredentialIssue.emptyAssertion,
        'not_authenticated' => FoodCredentialIssue.notAuthenticated,
        'dom_timeout' => FoodCredentialIssue.timedOut,
        'sync_unavailable' => FoodCredentialIssue.syncUnavailable,
        'dom_data' => FoodCredentialIssue.domData,
        'dom_not_allowed' => FoodCredentialIssue.domNotAllowed,
        'dom_invalid_state' => FoodCredentialIssue.domInvalidState,
        'dom_unknown' => FoodCredentialIssue.domUnknown,
        _ => FoodCredentialIssue.providerFailure,
      });
    } on MissingPluginException {
      throw const FoodCredentialException(FoodCredentialIssue.unavailable);
    } on FormatException {
      throw const FoodCredentialException(FoodCredentialIssue.invalidRequest);
    }
    try {
      final result = encoded == null ? null : jsonDecode(encoded);
      if (result is! Map<String, dynamic> ||
          result['type'] != 'public-key' ||
          !_present(result['id']) ||
          !_present(result['rawId'])) {
        throw const FoodCredentialException(FoodCredentialIssue.emptyAssertion);
      }
      final response = result['response'];
      if (response is! Map<String, dynamic> ||
          !_present(response['clientDataJSON']) ||
          !_present(response['authenticatorData']) ||
          !_present(response['signature'])) {
        throw const FoodCredentialException(FoodCredentialIssue.emptyAssertion);
      }
      final handle = response['userHandle'];
      if (handle == null || handle == '') response.remove('userHandle');
      return result;
    } on FormatException {
      throw const FoodCredentialException(FoodCredentialIssue.emptyAssertion);
    }
  }

  static bool _present(Object? field) => field is String && field.isNotEmpty;

  Future<void> cancel() async {
    try {
      await _channel.invokeMethod<void>('cancelPasskey');
    } on MissingPluginException {
      // The activity may already be closed.
    }
  }
}
