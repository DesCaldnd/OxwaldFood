//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/auth.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use appTierDescriptor instead')
const AppTier$json = {
  '1': 'AppTier',
  '2': [
    {'1': 'APP_TIER_UNSPECIFIED', '2': 0},
    {'1': 'APP_TIER_ECOSYSTEM', '2': 1},
    {'1': 'APP_TIER_EXTERNAL', '2': 2},
  ],
};

/// Descriptor for `AppTier`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List appTierDescriptor = $convert.base64Decode(
    'CgdBcHBUaWVyEhgKFEFQUF9USUVSX1VOU1BFQ0lGSUVEEAASFgoSQVBQX1RJRVJfRUNPU1lTVE'
    'VNEAESFQoRQVBQX1RJRVJfRVhURVJOQUwQAg==');

@$core.Deprecated('Use qrLoginStateDescriptor instead')
const QrLoginState$json = {
  '1': 'QrLoginState',
  '2': [
    {'1': 'QR_LOGIN_STATE_UNSPECIFIED', '2': 0},
    {'1': 'QR_LOGIN_STATE_PENDING', '2': 1},
    {'1': 'QR_LOGIN_STATE_SCANNED', '2': 2},
    {'1': 'QR_LOGIN_STATE_APPROVED', '2': 3},
    {'1': 'QR_LOGIN_STATE_DENIED', '2': 4},
    {'1': 'QR_LOGIN_STATE_EXPIRED', '2': 5},
  ],
};

/// Descriptor for `QrLoginState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List qrLoginStateDescriptor = $convert.base64Decode(
    'CgxRckxvZ2luU3RhdGUSHgoaUVJfTE9HSU5fU1RBVEVfVU5TUEVDSUZJRUQQABIaChZRUl9MT0'
    'dJTl9TVEFURV9QRU5ESU5HEAESGgoWUVJfTE9HSU5fU1RBVEVfU0NBTk5FRBACEhsKF1FSX0xP'
    'R0lOX1NUQVRFX0FQUFJPVkVEEAMSGQoVUVJfTE9HSU5fU1RBVEVfREVOSUVEEAQSGgoWUVJfTE'
    '9HSU5fU1RBVEVfRVhQSVJFRBAF');

@$core.Deprecated('Use revocationKindDescriptor instead')
const RevocationKind$json = {
  '1': 'RevocationKind',
  '2': [
    {'1': 'REVOCATION_KIND_UNSPECIFIED', '2': 0},
    {'1': 'REVOCATION_KIND_DEVICE', '2': 1},
    {'1': 'REVOCATION_KIND_SESSION', '2': 2},
    {'1': 'REVOCATION_KIND_USER', '2': 3},
    {'1': 'REVOCATION_KIND_GROUP_MEMBERSHIP', '2': 4},
  ],
};

/// Descriptor for `RevocationKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List revocationKindDescriptor = $convert.base64Decode(
    'Cg5SZXZvY2F0aW9uS2luZBIfChtSRVZPQ0FUSU9OX0tJTkRfVU5TUEVDSUZJRUQQABIaChZSRV'
    'ZPQ0FUSU9OX0tJTkRfREVWSUNFEAESGwoXUkVWT0NBVElPTl9LSU5EX1NFU1NJT04QAhIYChRS'
    'RVZPQ0FUSU9OX0tJTkRfVVNFUhADEiQKIFJFVk9DQVRJT05fS0lORF9HUk9VUF9NRU1CRVJTSE'
    'lQEAQ=');

@$core.Deprecated('Use qrLoginStatusDescriptor instead')
const QrLoginStatus$json = {
  '1': 'QrLoginStatus',
  '2': [
    {'1': 'challenge_id', '3': 1, '4': 1, '5': 9, '10': 'challengeId'},
    {'1': 'state', '3': 2, '4': 1, '5': 14, '6': '.oxwald.id.v1.QrLoginState', '10': 'state'},
    {'1': 'authorization_code', '3': 3, '4': 1, '5': 9, '10': 'authorizationCode'},
    {'1': 'redirect_uri', '3': 4, '4': 1, '5': 9, '10': 'redirectUri'},
    {'1': 'updated_at', '3': 5, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'updatedAt'},
  ],
};

/// Descriptor for `QrLoginStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List qrLoginStatusDescriptor = $convert.base64Decode(
    'Cg1RckxvZ2luU3RhdHVzEiEKDGNoYWxsZW5nZV9pZBgBIAEoCVILY2hhbGxlbmdlSWQSMAoFc3'
    'RhdGUYAiABKA4yGi5veHdhbGQuaWQudjEuUXJMb2dpblN0YXRlUgVzdGF0ZRItChJhdXRob3Jp'
    'emF0aW9uX2NvZGUYAyABKAlSEWF1dGhvcml6YXRpb25Db2RlEiEKDHJlZGlyZWN0X3VyaRgEIA'
    'EoCVILcmVkaXJlY3RVcmkSOQoKdXBkYXRlZF9hdBgFIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5U'
    'aW1lc3RhbXBSCXVwZGF0ZWRBdA==');

@$core.Deprecated('Use offlinePassportDescriptor instead')
const OfflinePassport$json = {
  '1': 'OfflinePassport',
  '2': [
    {'1': 'passport_id', '3': 1, '4': 1, '5': 9, '10': 'passportId'},
    {'1': 'user_id', '3': 2, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'device_id', '3': 3, '4': 1, '5': 9, '10': 'deviceId'},
    {'1': 'email', '3': 4, '4': 1, '5': 9, '10': 'email'},
    {'1': 'display_name', '3': 5, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'family_id', '3': 6, '4': 1, '5': 9, '10': 'familyId'},
    {'1': 'team_ids', '3': 7, '4': 3, '5': 9, '10': 'teamIds'},
    {'1': 'app_tier', '3': 8, '4': 1, '5': 14, '6': '.oxwald.id.v1.AppTier', '10': 'appTier'},
    {'1': 'scopes', '3': 9, '4': 3, '5': 9, '10': 'scopes'},
    {'1': 'issued_at', '3': 10, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'issuedAt'},
    {'1': 'expires_at', '3': 11, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'expiresAt'},
    {'1': 'payload', '3': 12, '4': 1, '5': 12, '10': 'payload'},
    {'1': 'server_signature_ed25519', '3': 13, '4': 1, '5': 12, '10': 'serverSignatureEd25519'},
    {'1': 'signing_key_id', '3': 14, '4': 1, '5': 9, '10': 'signingKeyId'},
  ],
};

/// Descriptor for `OfflinePassport`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List offlinePassportDescriptor = $convert.base64Decode(
    'Cg9PZmZsaW5lUGFzc3BvcnQSHwoLcGFzc3BvcnRfaWQYASABKAlSCnBhc3Nwb3J0SWQSFwoHdX'
    'Nlcl9pZBgCIAEoCVIGdXNlcklkEhsKCWRldmljZV9pZBgDIAEoCVIIZGV2aWNlSWQSFAoFZW1h'
    'aWwYBCABKAlSBWVtYWlsEiEKDGRpc3BsYXlfbmFtZRgFIAEoCVILZGlzcGxheU5hbWUSGwoJZm'
    'FtaWx5X2lkGAYgASgJUghmYW1pbHlJZBIZCgh0ZWFtX2lkcxgHIAMoCVIHdGVhbUlkcxIwCghh'
    'cHBfdGllchgIIAEoDjIVLm94d2FsZC5pZC52MS5BcHBUaWVyUgdhcHBUaWVyEhYKBnNjb3Blcx'
    'gJIAMoCVIGc2NvcGVzEjcKCWlzc3VlZF9hdBgKIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1l'
    'c3RhbXBSCGlzc3VlZEF0EjkKCmV4cGlyZXNfYXQYCyABKAsyGi5nb29nbGUucHJvdG9idWYuVG'
    'ltZXN0YW1wUglleHBpcmVzQXQSGAoHcGF5bG9hZBgMIAEoDFIHcGF5bG9hZBI4ChhzZXJ2ZXJf'
    'c2lnbmF0dXJlX2VkMjU1MTkYDSABKAxSFnNlcnZlclNpZ25hdHVyZUVkMjU1MTkSJAoOc2lnbm'
    'luZ19rZXlfaWQYDiABKAlSDHNpZ25pbmdLZXlJZA==');

@$core.Deprecated('Use revocationEventDescriptor instead')
const RevocationEvent$json = {
  '1': 'RevocationEvent',
  '2': [
    {'1': 'event_id', '3': 1, '4': 1, '5': 9, '10': 'eventId'},
    {'1': 'kind', '3': 2, '4': 1, '5': 14, '6': '.oxwald.id.v1.RevocationKind', '10': 'kind'},
    {'1': 'user_id', '3': 3, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'device_id', '3': 4, '4': 1, '5': 9, '10': 'deviceId'},
    {'1': 'session_id', '3': 5, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'group_id', '3': 6, '4': 1, '5': 9, '10': 'groupId'},
    {'1': 'reason', '3': 7, '4': 1, '5': 9, '10': 'reason'},
    {'1': 'revoked_at', '3': 8, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'revokedAt'},
  ],
};

/// Descriptor for `RevocationEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List revocationEventDescriptor = $convert.base64Decode(
    'Cg9SZXZvY2F0aW9uRXZlbnQSGQoIZXZlbnRfaWQYASABKAlSB2V2ZW50SWQSMAoEa2luZBgCIA'
    'EoDjIcLm94d2FsZC5pZC52MS5SZXZvY2F0aW9uS2luZFIEa2luZBIXCgd1c2VyX2lkGAMgASgJ'
    'UgZ1c2VySWQSGwoJZGV2aWNlX2lkGAQgASgJUghkZXZpY2VJZBIdCgpzZXNzaW9uX2lkGAUgAS'
    'gJUglzZXNzaW9uSWQSGQoIZ3JvdXBfaWQYBiABKAlSB2dyb3VwSWQSFgoGcmVhc29uGAcgASgJ'
    'UgZyZWFzb24SOQoKcmV2b2tlZF9hdBgIIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbX'
    'BSCXJldm9rZWRBdA==');

@$core.Deprecated('Use startQrLoginRequestDescriptor instead')
const StartQrLoginRequest$json = {
  '1': 'StartQrLoginRequest',
  '2': [
    {'1': 'client_id', '3': 1, '4': 1, '5': 9, '10': 'clientId'},
    {'1': 'code_challenge', '3': 2, '4': 1, '5': 9, '10': 'codeChallenge'},
    {'1': 'code_challenge_method', '3': 3, '4': 1, '5': 9, '10': 'codeChallengeMethod'},
    {'1': 'scopes', '3': 4, '4': 3, '5': 9, '10': 'scopes'},
    {'1': 'device_name', '3': 5, '4': 1, '5': 9, '10': 'deviceName'},
  ],
};

/// Descriptor for `StartQrLoginRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List startQrLoginRequestDescriptor = $convert.base64Decode(
    'ChNTdGFydFFyTG9naW5SZXF1ZXN0EhsKCWNsaWVudF9pZBgBIAEoCVIIY2xpZW50SWQSJQoOY2'
    '9kZV9jaGFsbGVuZ2UYAiABKAlSDWNvZGVDaGFsbGVuZ2USMgoVY29kZV9jaGFsbGVuZ2VfbWV0'
    'aG9kGAMgASgJUhNjb2RlQ2hhbGxlbmdlTWV0aG9kEhYKBnNjb3BlcxgEIAMoCVIGc2NvcGVzEh'
    '8KC2RldmljZV9uYW1lGAUgASgJUgpkZXZpY2VOYW1l');

@$core.Deprecated('Use startQrLoginResponseDescriptor instead')
const StartQrLoginResponse$json = {
  '1': 'StartQrLoginResponse',
  '2': [
    {'1': 'challenge_id', '3': 1, '4': 1, '5': 9, '10': 'challengeId'},
    {'1': 'qr_payload', '3': 2, '4': 1, '5': 9, '10': 'qrPayload'},
    {'1': 'number_matching_choices', '3': 3, '4': 3, '5': 13, '10': 'numberMatchingChoices'},
    {'1': 'expected_number', '3': 4, '4': 1, '5': 13, '10': 'expectedNumber'},
    {'1': 'expires_at', '3': 5, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'expiresAt'},
  ],
};

/// Descriptor for `StartQrLoginResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List startQrLoginResponseDescriptor = $convert.base64Decode(
    'ChRTdGFydFFyTG9naW5SZXNwb25zZRIhCgxjaGFsbGVuZ2VfaWQYASABKAlSC2NoYWxsZW5nZU'
    'lkEh0KCnFyX3BheWxvYWQYAiABKAlSCXFyUGF5bG9hZBI2ChdudW1iZXJfbWF0Y2hpbmdfY2hv'
    'aWNlcxgDIAMoDVIVbnVtYmVyTWF0Y2hpbmdDaG9pY2VzEicKD2V4cGVjdGVkX251bWJlchgEIA'
    'EoDVIOZXhwZWN0ZWROdW1iZXISOQoKZXhwaXJlc19hdBgFIAEoCzIaLmdvb2dsZS5wcm90b2J1'
    'Zi5UaW1lc3RhbXBSCWV4cGlyZXNBdA==');

@$core.Deprecated('Use pollQrLoginRequestDescriptor instead')
const PollQrLoginRequest$json = {
  '1': 'PollQrLoginRequest',
  '2': [
    {'1': 'challenge_id', '3': 1, '4': 1, '5': 9, '10': 'challengeId'},
  ],
};

/// Descriptor for `PollQrLoginRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pollQrLoginRequestDescriptor = $convert.base64Decode(
    'ChJQb2xsUXJMb2dpblJlcXVlc3QSIQoMY2hhbGxlbmdlX2lkGAEgASgJUgtjaGFsbGVuZ2VJZA'
    '==');

@$core.Deprecated('Use pollQrLoginResponseDescriptor instead')
const PollQrLoginResponse$json = {
  '1': 'PollQrLoginResponse',
  '2': [
    {'1': 'status', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.QrLoginStatus', '10': 'status'},
  ],
};

/// Descriptor for `PollQrLoginResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pollQrLoginResponseDescriptor = $convert.base64Decode(
    'ChNQb2xsUXJMb2dpblJlc3BvbnNlEjMKBnN0YXR1cxgBIAEoCzIbLm94d2FsZC5pZC52MS5Rck'
    'xvZ2luU3RhdHVzUgZzdGF0dXM=');

@$core.Deprecated('Use approveQrLoginRequestDescriptor instead')
const ApproveQrLoginRequest$json = {
  '1': 'ApproveQrLoginRequest',
  '2': [
    {'1': 'challenge_id', '3': 1, '4': 1, '5': 9, '10': 'challengeId'},
    {'1': 'selected_number', '3': 2, '4': 1, '5': 13, '10': 'selectedNumber'},
    {'1': 'approver_device_id', '3': 3, '4': 1, '5': 9, '10': 'approverDeviceId'},
    {'1': 'device_signature_ed25519', '3': 4, '4': 1, '5': 12, '10': 'deviceSignatureEd25519'},
    {'1': 'approve', '3': 5, '4': 1, '5': 8, '10': 'approve'},
  ],
};

/// Descriptor for `ApproveQrLoginRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List approveQrLoginRequestDescriptor = $convert.base64Decode(
    'ChVBcHByb3ZlUXJMb2dpblJlcXVlc3QSIQoMY2hhbGxlbmdlX2lkGAEgASgJUgtjaGFsbGVuZ2'
    'VJZBInCg9zZWxlY3RlZF9udW1iZXIYAiABKA1SDnNlbGVjdGVkTnVtYmVyEiwKEmFwcHJvdmVy'
    'X2RldmljZV9pZBgDIAEoCVIQYXBwcm92ZXJEZXZpY2VJZBI4ChhkZXZpY2Vfc2lnbmF0dXJlX2'
    'VkMjU1MTkYBCABKAxSFmRldmljZVNpZ25hdHVyZUVkMjU1MTkSGAoHYXBwcm92ZRgFIAEoCFIH'
    'YXBwcm92ZQ==');

@$core.Deprecated('Use approveQrLoginResponseDescriptor instead')
const ApproveQrLoginResponse$json = {
  '1': 'ApproveQrLoginResponse',
  '2': [
    {'1': 'approved', '3': 1, '4': 1, '5': 8, '10': 'approved'},
  ],
};

/// Descriptor for `ApproveQrLoginResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List approveQrLoginResponseDescriptor = $convert.base64Decode(
    'ChZBcHByb3ZlUXJMb2dpblJlc3BvbnNlEhoKCGFwcHJvdmVkGAEgASgIUghhcHByb3ZlZA==');

@$core.Deprecated('Use issueOfflinePassportRequestDescriptor instead')
const IssueOfflinePassportRequest$json = {
  '1': 'IssueOfflinePassportRequest',
  '2': [
    {'1': 'device_id', '3': 1, '4': 1, '5': 9, '10': 'deviceId'},
    {'1': 'app_id', '3': 2, '4': 1, '5': 9, '10': 'appId'},
  ],
};

/// Descriptor for `IssueOfflinePassportRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List issueOfflinePassportRequestDescriptor = $convert.base64Decode(
    'ChtJc3N1ZU9mZmxpbmVQYXNzcG9ydFJlcXVlc3QSGwoJZGV2aWNlX2lkGAEgASgJUghkZXZpY2'
    'VJZBIVCgZhcHBfaWQYAiABKAlSBWFwcElk');

@$core.Deprecated('Use issueOfflinePassportResponseDescriptor instead')
const IssueOfflinePassportResponse$json = {
  '1': 'IssueOfflinePassportResponse',
  '2': [
    {'1': 'passport', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.OfflinePassport', '10': 'passport'},
  ],
};

/// Descriptor for `IssueOfflinePassportResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List issueOfflinePassportResponseDescriptor = $convert.base64Decode(
    'ChxJc3N1ZU9mZmxpbmVQYXNzcG9ydFJlc3BvbnNlEjkKCHBhc3Nwb3J0GAEgASgLMh0ub3h3YW'
    'xkLmlkLnYxLk9mZmxpbmVQYXNzcG9ydFIIcGFzc3BvcnQ=');

@$core.Deprecated('Use subscribeRevocationsRequestDescriptor instead')
const SubscribeRevocationsRequest$json = {
  '1': 'SubscribeRevocationsRequest',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'since', '3': 2, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'since'},
  ],
};

/// Descriptor for `SubscribeRevocationsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List subscribeRevocationsRequestDescriptor = $convert.base64Decode(
    'ChtTdWJzY3JpYmVSZXZvY2F0aW9uc1JlcXVlc3QSFQoGYXBwX2lkGAEgASgJUgVhcHBJZBIwCg'
    'VzaW5jZRgCIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSBXNpbmNl');

@$core.Deprecated('Use subscribeRevocationsResponseDescriptor instead')
const SubscribeRevocationsResponse$json = {
  '1': 'SubscribeRevocationsResponse',
  '2': [
    {'1': 'event', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.RevocationEvent', '10': 'event'},
  ],
};

/// Descriptor for `SubscribeRevocationsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List subscribeRevocationsResponseDescriptor = $convert.base64Decode(
    'ChxTdWJzY3JpYmVSZXZvY2F0aW9uc1Jlc3BvbnNlEjMKBWV2ZW50GAEgASgLMh0ub3h3YWxkLm'
    'lkLnYxLlJldm9jYXRpb25FdmVudFIFZXZlbnQ=');
