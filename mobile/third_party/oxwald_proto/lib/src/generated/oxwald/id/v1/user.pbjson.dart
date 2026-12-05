//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/user.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use themeModeDescriptor instead')
const ThemeMode$json = {
  '1': 'ThemeMode',
  '2': [
    {'1': 'THEME_MODE_UNSPECIFIED', '2': 0},
    {'1': 'THEME_MODE_SYSTEM', '2': 1},
    {'1': 'THEME_MODE_DARK', '2': 2},
    {'1': 'THEME_MODE_LIGHT', '2': 3},
  ],
};

/// Descriptor for `ThemeMode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List themeModeDescriptor = $convert.base64Decode(
    'CglUaGVtZU1vZGUSGgoWVEhFTUVfTU9ERV9VTlNQRUNJRklFRBAAEhUKEVRIRU1FX01PREVfU1'
    'lTVEVNEAESEwoPVEhFTUVfTU9ERV9EQVJLEAISFAoQVEhFTUVfTU9ERV9MSUdIVBAD');

@$core.Deprecated('Use userThemePreferencesDescriptor instead')
const UserThemePreferences$json = {
  '1': 'UserThemePreferences',
  '2': [
    {'1': 'accent_hex', '3': 1, '4': 1, '5': 9, '10': 'accentHex'},
    {'1': 'theme_mode', '3': 2, '4': 1, '5': 14, '6': '.oxwald.id.v1.ThemeMode', '10': 'themeMode'},
    {'1': 'high_contrast', '3': 3, '4': 1, '5': 8, '10': 'highContrast'},
    {'1': 'reduced_motion', '3': 4, '4': 1, '5': 8, '10': 'reducedMotion'},
  ],
};

/// Descriptor for `UserThemePreferences`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userThemePreferencesDescriptor = $convert.base64Decode(
    'ChRVc2VyVGhlbWVQcmVmZXJlbmNlcxIdCgphY2NlbnRfaGV4GAEgASgJUglhY2NlbnRIZXgSNg'
    'oKdGhlbWVfbW9kZRgCIAEoDjIXLm94d2FsZC5pZC52MS5UaGVtZU1vZGVSCXRoZW1lTW9kZRIj'
    'Cg1oaWdoX2NvbnRyYXN0GAMgASgIUgxoaWdoQ29udHJhc3QSJQoOcmVkdWNlZF9tb3Rpb24YBC'
    'ABKAhSDXJlZHVjZWRNb3Rpb24=');

@$core.Deprecated('Use userProfileDescriptor instead')
const UserProfile$json = {
  '1': 'UserProfile',
  '2': [
    {'1': 'user_id', '3': 1, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'email', '3': 2, '4': 1, '5': 9, '10': 'email'},
    {'1': 'email_verified', '3': 3, '4': 1, '5': 8, '10': 'emailVerified'},
    {'1': 'display_name', '3': 4, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'avatar_url', '3': 5, '4': 1, '5': 9, '10': 'avatarUrl'},
    {'1': 'locale', '3': 6, '4': 1, '5': 9, '10': 'locale'},
    {'1': 'theme', '3': 7, '4': 1, '5': 11, '6': '.oxwald.id.v1.UserThemePreferences', '10': 'theme'},
    {'1': 'created_at', '3': 8, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'createdAt'},
    {'1': 'updated_at', '3': 9, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'updatedAt'},
  ],
};

/// Descriptor for `UserProfile`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userProfileDescriptor = $convert.base64Decode(
    'CgtVc2VyUHJvZmlsZRIXCgd1c2VyX2lkGAEgASgJUgZ1c2VySWQSFAoFZW1haWwYAiABKAlSBW'
    'VtYWlsEiUKDmVtYWlsX3ZlcmlmaWVkGAMgASgIUg1lbWFpbFZlcmlmaWVkEiEKDGRpc3BsYXlf'
    'bmFtZRgEIAEoCVILZGlzcGxheU5hbWUSHQoKYXZhdGFyX3VybBgFIAEoCVIJYXZhdGFyVXJsEh'
    'YKBmxvY2FsZRgGIAEoCVIGbG9jYWxlEjgKBXRoZW1lGAcgASgLMiIub3h3YWxkLmlkLnYxLlVz'
    'ZXJUaGVtZVByZWZlcmVuY2VzUgV0aGVtZRI5CgpjcmVhdGVkX2F0GAggASgLMhouZ29vZ2xlLn'
    'Byb3RvYnVmLlRpbWVzdGFtcFIJY3JlYXRlZEF0EjkKCnVwZGF0ZWRfYXQYCSABKAsyGi5nb29n'
    'bGUucHJvdG9idWYuVGltZXN0YW1wUgl1cGRhdGVkQXQ=');

@$core.Deprecated('Use getMyProfileRequestDescriptor instead')
const GetMyProfileRequest$json = {
  '1': 'GetMyProfileRequest',
};

/// Descriptor for `GetMyProfileRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getMyProfileRequestDescriptor = $convert.base64Decode(
    'ChNHZXRNeVByb2ZpbGVSZXF1ZXN0');

@$core.Deprecated('Use getMyProfileResponseDescriptor instead')
const GetMyProfileResponse$json = {
  '1': 'GetMyProfileResponse',
  '2': [
    {'1': 'profile', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.UserProfile', '10': 'profile'},
  ],
};

/// Descriptor for `GetMyProfileResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getMyProfileResponseDescriptor = $convert.base64Decode(
    'ChRHZXRNeVByb2ZpbGVSZXNwb25zZRIzCgdwcm9maWxlGAEgASgLMhkub3h3YWxkLmlkLnYxLl'
    'VzZXJQcm9maWxlUgdwcm9maWxl');

@$core.Deprecated('Use updateMyProfileRequestDescriptor instead')
const UpdateMyProfileRequest$json = {
  '1': 'UpdateMyProfileRequest',
  '2': [
    {'1': 'display_name', '3': 1, '4': 1, '5': 9, '9': 0, '10': 'displayName', '17': true},
    {'1': 'avatar_url', '3': 2, '4': 1, '5': 9, '9': 1, '10': 'avatarUrl', '17': true},
    {'1': 'locale', '3': 3, '4': 1, '5': 9, '9': 2, '10': 'locale', '17': true},
    {'1': 'theme', '3': 4, '4': 1, '5': 11, '6': '.oxwald.id.v1.UserThemePreferences', '10': 'theme'},
  ],
  '8': [
    {'1': '_display_name'},
    {'1': '_avatar_url'},
    {'1': '_locale'},
  ],
};

/// Descriptor for `UpdateMyProfileRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateMyProfileRequestDescriptor = $convert.base64Decode(
    'ChZVcGRhdGVNeVByb2ZpbGVSZXF1ZXN0EiYKDGRpc3BsYXlfbmFtZRgBIAEoCUgAUgtkaXNwbG'
    'F5TmFtZYgBARIiCgphdmF0YXJfdXJsGAIgASgJSAFSCWF2YXRhclVybIgBARIbCgZsb2NhbGUY'
    'AyABKAlIAlIGbG9jYWxliAEBEjgKBXRoZW1lGAQgASgLMiIub3h3YWxkLmlkLnYxLlVzZXJUaG'
    'VtZVByZWZlcmVuY2VzUgV0aGVtZUIPCg1fZGlzcGxheV9uYW1lQg0KC19hdmF0YXJfdXJsQgkK'
    'B19sb2NhbGU=');

@$core.Deprecated('Use updateMyProfileResponseDescriptor instead')
const UpdateMyProfileResponse$json = {
  '1': 'UpdateMyProfileResponse',
  '2': [
    {'1': 'profile', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.UserProfile', '10': 'profile'},
  ],
};

/// Descriptor for `UpdateMyProfileResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateMyProfileResponseDescriptor = $convert.base64Decode(
    'ChdVcGRhdGVNeVByb2ZpbGVSZXNwb25zZRIzCgdwcm9maWxlGAEgASgLMhkub3h3YWxkLmlkLn'
    'YxLlVzZXJQcm9maWxlUgdwcm9maWxl');
