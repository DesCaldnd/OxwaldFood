//
//  Generated code. Do not modify.
//  source: oxwald/pulse/v1/ingest.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use metricKindDescriptor instead')
const MetricKind$json = {
  '1': 'MetricKind',
  '2': [
    {'1': 'METRIC_KIND_UNSPECIFIED', '2': 0},
    {'1': 'METRIC_KIND_DURATION_SEC', '2': 1},
    {'1': 'METRIC_KIND_COUNT', '2': 2},
    {'1': 'METRIC_KIND_BYTES', '2': 3},
    {'1': 'METRIC_KIND_RATIO', '2': 4},
    {'1': 'METRIC_KIND_LABEL', '2': 5},
  ],
};

/// Descriptor for `MetricKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List metricKindDescriptor = $convert.base64Decode(
    'CgpNZXRyaWNLaW5kEhsKF01FVFJJQ19LSU5EX1VOU1BFQ0lGSUVEEAASHAoYTUVUUklDX0tJTk'
    'RfRFVSQVRJT05fU0VDEAESFQoRTUVUUklDX0tJTkRfQ09VTlQQAhIVChFNRVRSSUNfS0lORF9C'
    'WVRFUxADEhUKEU1FVFJJQ19LSU5EX1JBVElPEAQSFQoRTUVUUklDX0tJTkRfTEFCRUwQBQ==');

@$core.Deprecated('Use pulseEventDescriptor instead')
const PulseEvent$json = {
  '1': 'PulseEvent',
  '2': [
    {'1': 'event_id', '3': 1, '4': 1, '5': 9, '10': 'eventId'},
    {'1': 'app_id', '3': 2, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'device_id', '3': 3, '4': 1, '5': 9, '10': 'deviceId'},
    {'1': 'group_id', '3': 4, '4': 1, '5': 9, '10': 'groupId'},
    {'1': 'metric_key', '3': 5, '4': 1, '5': 9, '10': 'metricKey'},
    {'1': 'kind', '3': 6, '4': 1, '5': 14, '6': '.oxwald.pulse.v1.MetricKind', '10': 'kind'},
    {'1': 'num_value', '3': 7, '4': 1, '5': 1, '10': 'numValue'},
    {'1': 'str_value', '3': 8, '4': 1, '5': 9, '10': 'strValue'},
    {'1': 'tags', '3': 9, '4': 3, '5': 11, '6': '.oxwald.pulse.v1.PulseEvent.TagsEntry', '10': 'tags'},
    {'1': 'occurred_at', '3': 10, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'occurredAt'},
  ],
  '3': [PulseEvent_TagsEntry$json],
};

@$core.Deprecated('Use pulseEventDescriptor instead')
const PulseEvent_TagsEntry$json = {
  '1': 'TagsEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `PulseEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pulseEventDescriptor = $convert.base64Decode(
    'CgpQdWxzZUV2ZW50EhkKCGV2ZW50X2lkGAEgASgJUgdldmVudElkEhUKBmFwcF9pZBgCIAEoCV'
    'IFYXBwSWQSGwoJZGV2aWNlX2lkGAMgASgJUghkZXZpY2VJZBIZCghncm91cF9pZBgEIAEoCVIH'
    'Z3JvdXBJZBIdCgptZXRyaWNfa2V5GAUgASgJUgltZXRyaWNLZXkSLwoEa2luZBgGIAEoDjIbLm'
    '94d2FsZC5wdWxzZS52MS5NZXRyaWNLaW5kUgRraW5kEhsKCW51bV92YWx1ZRgHIAEoAVIIbnVt'
    'VmFsdWUSGwoJc3RyX3ZhbHVlGAggASgJUghzdHJWYWx1ZRI5CgR0YWdzGAkgAygLMiUub3h3YW'
    'xkLnB1bHNlLnYxLlB1bHNlRXZlbnQuVGFnc0VudHJ5UgR0YWdzEjsKC29jY3VycmVkX2F0GAog'
    'ASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIKb2NjdXJyZWRBdBo3CglUYWdzRW50cn'
    'kSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4AQ==');

@$core.Deprecated('Use ingestBatchRequestDescriptor instead')
const IngestBatchRequest$json = {
  '1': 'IngestBatchRequest',
  '2': [
    {'1': 'events', '3': 1, '4': 3, '5': 11, '6': '.oxwald.pulse.v1.PulseEvent', '10': 'events'},
  ],
};

/// Descriptor for `IngestBatchRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List ingestBatchRequestDescriptor = $convert.base64Decode(
    'ChJJbmdlc3RCYXRjaFJlcXVlc3QSMwoGZXZlbnRzGAEgAygLMhsub3h3YWxkLnB1bHNlLnYxLl'
    'B1bHNlRXZlbnRSBmV2ZW50cw==');

@$core.Deprecated('Use ingestBatchResponseDescriptor instead')
const IngestBatchResponse$json = {
  '1': 'IngestBatchResponse',
  '2': [
    {'1': 'accepted', '3': 1, '4': 1, '5': 13, '10': 'accepted'},
    {'1': 'deduplicated', '3': 2, '4': 1, '5': 13, '10': 'deduplicated'},
    {'1': 'rejected', '3': 3, '4': 1, '5': 13, '10': 'rejected'},
    {'1': 'retry_after_sec', '3': 4, '4': 1, '5': 13, '10': 'retryAfterSec'},
  ],
};

/// Descriptor for `IngestBatchResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List ingestBatchResponseDescriptor = $convert.base64Decode(
    'ChNJbmdlc3RCYXRjaFJlc3BvbnNlEhoKCGFjY2VwdGVkGAEgASgNUghhY2NlcHRlZBIiCgxkZW'
    'R1cGxpY2F0ZWQYAiABKA1SDGRlZHVwbGljYXRlZBIaCghyZWplY3RlZBgDIAEoDVIIcmVqZWN0'
    'ZWQSJgoPcmV0cnlfYWZ0ZXJfc2VjGAQgASgNUg1yZXRyeUFmdGVyU2Vj');
