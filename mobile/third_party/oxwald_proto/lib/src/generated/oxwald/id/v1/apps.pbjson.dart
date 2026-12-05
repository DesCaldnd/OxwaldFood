//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/apps.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use fileHandlerDescriptor instead')
const FileHandler$json = {
  '1': 'FileHandler',
  '2': [
    {'1': 'extensions', '3': 1, '4': 3, '5': 9, '10': 'extensions'},
    {'1': 'mime_types', '3': 2, '4': 3, '5': 9, '10': 'mimeTypes'},
    {'1': 'action_id', '3': 3, '4': 1, '5': 9, '10': 'actionId'},
    {'1': 'label', '3': 4, '4': 1, '5': 9, '10': 'label'},
  ],
};

/// Descriptor for `FileHandler`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List fileHandlerDescriptor = $convert.base64Decode(
    'CgtGaWxlSGFuZGxlchIeCgpleHRlbnNpb25zGAEgAygJUgpleHRlbnNpb25zEh0KCm1pbWVfdH'
    'lwZXMYAiADKAlSCW1pbWVUeXBlcxIbCglhY3Rpb25faWQYAyABKAlSCGFjdGlvbklkEhQKBWxh'
    'YmVsGAQgASgJUgVsYWJlbA==');

@$core.Deprecated('Use eventDescriptorDescriptor instead')
const EventDescriptor$json = {
  '1': 'EventDescriptor',
  '2': [
    {'1': 'event_type', '3': 1, '4': 1, '5': 9, '10': 'eventType'},
    {'1': 'description', '3': 2, '4': 1, '5': 9, '10': 'description'},
    {'1': 'payload_schema_json', '3': 3, '4': 1, '5': 9, '10': 'payloadSchemaJson'},
  ],
};

/// Descriptor for `EventDescriptor`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List eventDescriptorDescriptor = $convert.base64Decode(
    'Cg9FdmVudERlc2NyaXB0b3ISHQoKZXZlbnRfdHlwZRgBIAEoCVIJZXZlbnRUeXBlEiAKC2Rlc2'
    'NyaXB0aW9uGAIgASgJUgtkZXNjcmlwdGlvbhIuChNwYXlsb2FkX3NjaGVtYV9qc29uGAMgASgJ'
    'UhFwYXlsb2FkU2NoZW1hSnNvbg==');

@$core.Deprecated('Use actionDescriptorDescriptor instead')
const ActionDescriptor$json = {
  '1': 'ActionDescriptor',
  '2': [
    {'1': 'action_id', '3': 1, '4': 1, '5': 9, '10': 'actionId'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'description', '3': 3, '4': 1, '5': 9, '10': 'description'},
    {'1': 'payload_schema_json', '3': 4, '4': 1, '5': 9, '10': 'payloadSchemaJson'},
  ],
};

/// Descriptor for `ActionDescriptor`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List actionDescriptorDescriptor = $convert.base64Decode(
    'ChBBY3Rpb25EZXNjcmlwdG9yEhsKCWFjdGlvbl9pZBgBIAEoCVIIYWN0aW9uSWQSFAoFdGl0bG'
    'UYAiABKAlSBXRpdGxlEiAKC2Rlc2NyaXB0aW9uGAMgASgJUgtkZXNjcmlwdGlvbhIuChNwYXls'
    'b2FkX3NjaGVtYV9qc29uGAQgASgJUhFwYXlsb2FkU2NoZW1hSnNvbg==');

@$core.Deprecated('Use pulseMetricDisplayDescriptor instead')
const PulseMetricDisplay$json = {
  '1': 'PulseMetricDisplay',
  '2': [
    {'1': 'metric_key', '3': 1, '4': 1, '5': 9, '10': 'metricKey'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'unit', '3': 3, '4': 1, '5': 9, '10': 'unit'},
    {'1': 'chart_type', '3': 4, '4': 1, '5': 9, '10': 'chartType'},
  ],
};

/// Descriptor for `PulseMetricDisplay`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pulseMetricDisplayDescriptor = $convert.base64Decode(
    'ChJQdWxzZU1ldHJpY0Rpc3BsYXkSHQoKbWV0cmljX2tleRgBIAEoCVIJbWV0cmljS2V5EhQKBX'
    'RpdGxlGAIgASgJUgV0aXRsZRISCgR1bml0GAMgASgJUgR1bml0Eh0KCmNoYXJ0X3R5cGUYBCAB'
    'KAlSCWNoYXJ0VHlwZQ==');

@$core.Deprecated('Use pulseViewSpecDescriptor instead')
const PulseViewSpec$json = {
  '1': 'PulseViewSpec',
  '2': [
    {'1': 'primary_metrics', '3': 1, '4': 3, '5': 11, '6': '.oxwald.id.v1.PulseMetricDisplay', '10': 'primaryMetrics'},
    {'1': 'summary_template', '3': 2, '4': 1, '5': 9, '10': 'summaryTemplate'},
  ],
};

/// Descriptor for `PulseViewSpec`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pulseViewSpecDescriptor = $convert.base64Decode(
    'Cg1QdWxzZVZpZXdTcGVjEkkKD3ByaW1hcnlfbWV0cmljcxgBIAMoCzIgLm94d2FsZC5pZC52MS'
    '5QdWxzZU1ldHJpY0Rpc3BsYXlSDnByaW1hcnlNZXRyaWNzEikKEHN1bW1hcnlfdGVtcGxhdGUY'
    'AiABKAlSD3N1bW1hcnlUZW1wbGF0ZQ==');

@$core.Deprecated('Use appManifestDescriptor instead')
const AppManifest$json = {
  '1': 'AppManifest',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'tier', '3': 2, '4': 1, '5': 14, '6': '.oxwald.id.v1.AppTier', '10': 'tier'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 4, '4': 1, '5': 9, '10': 'description'},
    {'1': 'accent_hex', '3': 5, '4': 1, '5': 9, '10': 'accentHex'},
    {'1': 'icon_url', '3': 6, '4': 1, '5': 9, '10': 'iconUrl'},
    {'1': 'platforms', '3': 7, '4': 3, '5': 14, '6': '.oxwald.id.v1.DevicePlatform', '10': 'platforms'},
    {'1': 'android_package', '3': 8, '4': 1, '5': 9, '10': 'androidPackage'},
    {'1': 'uri_scheme', '3': 9, '4': 1, '5': 9, '10': 'uriScheme'},
    {'1': 'desktop_entry_id', '3': 10, '4': 1, '5': 9, '10': 'desktopEntryId'},
    {'1': 'file_handlers', '3': 11, '4': 3, '5': 11, '6': '.oxwald.id.v1.FileHandler', '10': 'fileHandlers'},
    {'1': 'emitted_events', '3': 12, '4': 3, '5': 11, '6': '.oxwald.id.v1.EventDescriptor', '10': 'emittedEvents'},
    {'1': 'supported_actions', '3': 13, '4': 3, '5': 11, '6': '.oxwald.id.v1.ActionDescriptor', '10': 'supportedActions'},
    {'1': 'pulse_view_spec', '3': 14, '4': 1, '5': 11, '6': '.oxwald.id.v1.PulseViewSpec', '10': 'pulseViewSpec'},
    {'1': 'updated_at', '3': 15, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'updatedAt'},
  ],
};

/// Descriptor for `AppManifest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List appManifestDescriptor = $convert.base64Decode(
    'CgtBcHBNYW5pZmVzdBIVCgZhcHBfaWQYASABKAlSBWFwcElkEikKBHRpZXIYAiABKA4yFS5veH'
    'dhbGQuaWQudjEuQXBwVGllclIEdGllchISCgRuYW1lGAMgASgJUgRuYW1lEiAKC2Rlc2NyaXB0'
    'aW9uGAQgASgJUgtkZXNjcmlwdGlvbhIdCgphY2NlbnRfaGV4GAUgASgJUglhY2NlbnRIZXgSGQ'
    'oIaWNvbl91cmwYBiABKAlSB2ljb25VcmwSOgoJcGxhdGZvcm1zGAcgAygOMhwub3h3YWxkLmlk'
    'LnYxLkRldmljZVBsYXRmb3JtUglwbGF0Zm9ybXMSJwoPYW5kcm9pZF9wYWNrYWdlGAggASgJUg'
    '5hbmRyb2lkUGFja2FnZRIdCgp1cmlfc2NoZW1lGAkgASgJUgl1cmlTY2hlbWUSKAoQZGVza3Rv'
    'cF9lbnRyeV9pZBgKIAEoCVIOZGVza3RvcEVudHJ5SWQSPgoNZmlsZV9oYW5kbGVycxgLIAMoCz'
    'IZLm94d2FsZC5pZC52MS5GaWxlSGFuZGxlclIMZmlsZUhhbmRsZXJzEkQKDmVtaXR0ZWRfZXZl'
    'bnRzGAwgAygLMh0ub3h3YWxkLmlkLnYxLkV2ZW50RGVzY3JpcHRvclINZW1pdHRlZEV2ZW50cx'
    'JLChFzdXBwb3J0ZWRfYWN0aW9ucxgNIAMoCzIeLm94d2FsZC5pZC52MS5BY3Rpb25EZXNjcmlw'
    'dG9yUhBzdXBwb3J0ZWRBY3Rpb25zEkMKD3B1bHNlX3ZpZXdfc3BlYxgOIAEoCzIbLm94d2FsZC'
    '5pZC52MS5QdWxzZVZpZXdTcGVjUg1wdWxzZVZpZXdTcGVjEjkKCnVwZGF0ZWRfYXQYDyABKAsy'
    'Gi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgl1cGRhdGVkQXQ=');

@$core.Deprecated('Use appReleaseDescriptor instead')
const AppRelease$json = {
  '1': 'AppRelease',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'platform', '3': 2, '4': 1, '5': 14, '6': '.oxwald.id.v1.DevicePlatform', '10': 'platform'},
    {'1': 'version', '3': 3, '4': 1, '5': 9, '10': 'version'},
    {'1': 'build_number', '3': 4, '4': 1, '5': 3, '10': 'buildNumber'},
    {'1': 'download_url', '3': 5, '4': 1, '5': 9, '10': 'downloadUrl'},
    {'1': 'sha256', '3': 6, '4': 1, '5': 9, '10': 'sha256'},
    {'1': 'signature_ed25519', '3': 7, '4': 1, '5': 12, '10': 'signatureEd25519'},
    {'1': 'changelog', '3': 8, '4': 1, '5': 9, '10': 'changelog'},
    {'1': 'published_at', '3': 9, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'publishedAt'},
  ],
};

/// Descriptor for `AppRelease`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List appReleaseDescriptor = $convert.base64Decode(
    'CgpBcHBSZWxlYXNlEhUKBmFwcF9pZBgBIAEoCVIFYXBwSWQSOAoIcGxhdGZvcm0YAiABKA4yHC'
    '5veHdhbGQuaWQudjEuRGV2aWNlUGxhdGZvcm1SCHBsYXRmb3JtEhgKB3ZlcnNpb24YAyABKAlS'
    'B3ZlcnNpb24SIQoMYnVpbGRfbnVtYmVyGAQgASgDUgtidWlsZE51bWJlchIhCgxkb3dubG9hZF'
    '91cmwYBSABKAlSC2Rvd25sb2FkVXJsEhYKBnNoYTI1NhgGIAEoCVIGc2hhMjU2EisKEXNpZ25h'
    'dHVyZV9lZDI1NTE5GAcgASgMUhBzaWduYXR1cmVFZDI1NTE5EhwKCWNoYW5nZWxvZxgIIAEoCV'
    'IJY2hhbmdlbG9nEj0KDHB1Ymxpc2hlZF9hdBgJIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1l'
    'c3RhbXBSC3B1Ymxpc2hlZEF0');

@$core.Deprecated('Use listAppsRequestDescriptor instead')
const ListAppsRequest$json = {
  '1': 'ListAppsRequest',
  '2': [
    {'1': 'tier_filter', '3': 1, '4': 1, '5': 14, '6': '.oxwald.id.v1.AppTier', '10': 'tierFilter'},
    {'1': 'platform_filter', '3': 2, '4': 1, '5': 14, '6': '.oxwald.id.v1.DevicePlatform', '10': 'platformFilter'},
  ],
};

/// Descriptor for `ListAppsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listAppsRequestDescriptor = $convert.base64Decode(
    'Cg9MaXN0QXBwc1JlcXVlc3QSNgoLdGllcl9maWx0ZXIYASABKA4yFS5veHdhbGQuaWQudjEuQX'
    'BwVGllclIKdGllckZpbHRlchJFCg9wbGF0Zm9ybV9maWx0ZXIYAiABKA4yHC5veHdhbGQuaWQu'
    'djEuRGV2aWNlUGxhdGZvcm1SDnBsYXRmb3JtRmlsdGVy');

@$core.Deprecated('Use listAppsResponseDescriptor instead')
const ListAppsResponse$json = {
  '1': 'ListAppsResponse',
  '2': [
    {'1': 'apps', '3': 1, '4': 3, '5': 11, '6': '.oxwald.id.v1.AppManifest', '10': 'apps'},
  ],
};

/// Descriptor for `ListAppsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listAppsResponseDescriptor = $convert.base64Decode(
    'ChBMaXN0QXBwc1Jlc3BvbnNlEi0KBGFwcHMYASADKAsyGS5veHdhbGQuaWQudjEuQXBwTWFuaW'
    'Zlc3RSBGFwcHM=');

@$core.Deprecated('Use getAppManifestRequestDescriptor instead')
const GetAppManifestRequest$json = {
  '1': 'GetAppManifestRequest',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
  ],
};

/// Descriptor for `GetAppManifestRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getAppManifestRequestDescriptor = $convert.base64Decode(
    'ChVHZXRBcHBNYW5pZmVzdFJlcXVlc3QSFQoGYXBwX2lkGAEgASgJUgVhcHBJZA==');

@$core.Deprecated('Use getAppManifestResponseDescriptor instead')
const GetAppManifestResponse$json = {
  '1': 'GetAppManifestResponse',
  '2': [
    {'1': 'manifest', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.AppManifest', '10': 'manifest'},
  ],
};

/// Descriptor for `GetAppManifestResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getAppManifestResponseDescriptor = $convert.base64Decode(
    'ChZHZXRBcHBNYW5pZmVzdFJlc3BvbnNlEjUKCG1hbmlmZXN0GAEgASgLMhkub3h3YWxkLmlkLn'
    'YxLkFwcE1hbmlmZXN0UghtYW5pZmVzdA==');

@$core.Deprecated('Use installedAppVersionDescriptor instead')
const InstalledAppVersion$json = {
  '1': 'InstalledAppVersion',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'platform', '3': 2, '4': 1, '5': 14, '6': '.oxwald.id.v1.DevicePlatform', '10': 'platform'},
    {'1': 'current_build_number', '3': 3, '4': 1, '5': 3, '10': 'currentBuildNumber'},
  ],
};

/// Descriptor for `InstalledAppVersion`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List installedAppVersionDescriptor = $convert.base64Decode(
    'ChNJbnN0YWxsZWRBcHBWZXJzaW9uEhUKBmFwcF9pZBgBIAEoCVIFYXBwSWQSOAoIcGxhdGZvcm'
    '0YAiABKA4yHC5veHdhbGQuaWQudjEuRGV2aWNlUGxhdGZvcm1SCHBsYXRmb3JtEjAKFGN1cnJl'
    'bnRfYnVpbGRfbnVtYmVyGAMgASgDUhJjdXJyZW50QnVpbGROdW1iZXI=');

@$core.Deprecated('Use checkUpdatesRequestDescriptor instead')
const CheckUpdatesRequest$json = {
  '1': 'CheckUpdatesRequest',
  '2': [
    {'1': 'installed', '3': 1, '4': 3, '5': 11, '6': '.oxwald.id.v1.InstalledAppVersion', '10': 'installed'},
  ],
};

/// Descriptor for `CheckUpdatesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List checkUpdatesRequestDescriptor = $convert.base64Decode(
    'ChNDaGVja1VwZGF0ZXNSZXF1ZXN0Ej8KCWluc3RhbGxlZBgBIAMoCzIhLm94d2FsZC5pZC52MS'
    '5JbnN0YWxsZWRBcHBWZXJzaW9uUglpbnN0YWxsZWQ=');

@$core.Deprecated('Use checkUpdatesResponseDescriptor instead')
const CheckUpdatesResponse$json = {
  '1': 'CheckUpdatesResponse',
  '2': [
    {'1': 'available_updates', '3': 1, '4': 3, '5': 11, '6': '.oxwald.id.v1.AppRelease', '10': 'availableUpdates'},
  ],
};

/// Descriptor for `CheckUpdatesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List checkUpdatesResponseDescriptor = $convert.base64Decode(
    'ChRDaGVja1VwZGF0ZXNSZXNwb25zZRJFChFhdmFpbGFibGVfdXBkYXRlcxgBIAMoCzIYLm94d2'
    'FsZC5pZC52MS5BcHBSZWxlYXNlUhBhdmFpbGFibGVVcGRhdGVz');

@$core.Deprecated('Use publishReleaseRequestDescriptor instead')
const PublishReleaseRequest$json = {
  '1': 'PublishReleaseRequest',
  '2': [
    {'1': 'release', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.AppRelease', '10': 'release'},
  ],
};

/// Descriptor for `PublishReleaseRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List publishReleaseRequestDescriptor = $convert.base64Decode(
    'ChVQdWJsaXNoUmVsZWFzZVJlcXVlc3QSMgoHcmVsZWFzZRgBIAEoCzIYLm94d2FsZC5pZC52MS'
    '5BcHBSZWxlYXNlUgdyZWxlYXNl');

@$core.Deprecated('Use publishReleaseResponseDescriptor instead')
const PublishReleaseResponse$json = {
  '1': 'PublishReleaseResponse',
  '2': [
    {'1': 'release', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.AppRelease', '10': 'release'},
  ],
};

/// Descriptor for `PublishReleaseResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List publishReleaseResponseDescriptor = $convert.base64Decode(
    'ChZQdWJsaXNoUmVsZWFzZVJlc3BvbnNlEjIKB3JlbGVhc2UYASABKAsyGC5veHdhbGQuaWQudj'
    'EuQXBwUmVsZWFzZVIHcmVsZWFzZQ==');
