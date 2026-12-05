//
//  Generated code. Do not modify.
//  source: oxwald/pulse/v1/query.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use timeBucketDescriptor instead')
const TimeBucket$json = {
  '1': 'TimeBucket',
  '2': [
    {'1': 'TIME_BUCKET_UNSPECIFIED', '2': 0},
    {'1': 'TIME_BUCKET_HOUR', '2': 1},
    {'1': 'TIME_BUCKET_DAY', '2': 2},
    {'1': 'TIME_BUCKET_WEEK', '2': 3},
    {'1': 'TIME_BUCKET_MONTH', '2': 4},
  ],
};

/// Descriptor for `TimeBucket`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List timeBucketDescriptor = $convert.base64Decode(
    'CgpUaW1lQnVja2V0EhsKF1RJTUVfQlVDS0VUX1VOU1BFQ0lGSUVEEAASFAoQVElNRV9CVUNLRV'
    'RfSE9VUhABEhMKD1RJTUVfQlVDS0VUX0RBWRACEhQKEFRJTUVfQlVDS0VUX1dFRUsQAxIVChFU'
    'SU1FX0JVQ0tFVF9NT05USBAE');

@$core.Deprecated('Use metricAggregateDescriptor instead')
const MetricAggregate$json = {
  '1': 'MetricAggregate',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'metric_key', '3': 2, '4': 1, '5': 9, '10': 'metricKey'},
    {'1': 'kind', '3': 3, '4': 1, '5': 14, '6': '.oxwald.pulse.v1.MetricKind', '10': 'kind'},
    {'1': 'sum', '3': 4, '4': 1, '5': 1, '10': 'sum'},
    {'1': 'avg', '3': 5, '4': 1, '5': 1, '10': 'avg'},
    {'1': 'min', '3': 6, '4': 1, '5': 1, '10': 'min'},
    {'1': 'max', '3': 7, '4': 1, '5': 1, '10': 'max'},
    {'1': 'count', '3': 8, '4': 1, '5': 4, '10': 'count'},
    {'1': 'top_label', '3': 9, '4': 1, '5': 9, '10': 'topLabel'},
  ],
};

/// Descriptor for `MetricAggregate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List metricAggregateDescriptor = $convert.base64Decode(
    'Cg9NZXRyaWNBZ2dyZWdhdGUSFQoGYXBwX2lkGAEgASgJUgVhcHBJZBIdCgptZXRyaWNfa2V5GA'
    'IgASgJUgltZXRyaWNLZXkSLwoEa2luZBgDIAEoDjIbLm94d2FsZC5wdWxzZS52MS5NZXRyaWNL'
    'aW5kUgRraW5kEhAKA3N1bRgEIAEoAVIDc3VtEhAKA2F2ZxgFIAEoAVIDYXZnEhAKA21pbhgGIA'
    'EoAVIDbWluEhAKA21heBgHIAEoAVIDbWF4EhQKBWNvdW50GAggASgEUgVjb3VudBIbCgl0b3Bf'
    'bGFiZWwYCSABKAlSCHRvcExhYmVs');

@$core.Deprecated('Use timeSeriesPointDescriptor instead')
const TimeSeriesPoint$json = {
  '1': 'TimeSeriesPoint',
  '2': [
    {'1': 'bucket_start', '3': 1, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'bucketStart'},
    {'1': 'value', '3': 2, '4': 1, '5': 1, '10': 'value'},
    {'1': 'count', '3': 3, '4': 1, '5': 4, '10': 'count'},
  ],
};

/// Descriptor for `TimeSeriesPoint`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List timeSeriesPointDescriptor = $convert.base64Decode(
    'Cg9UaW1lU2VyaWVzUG9pbnQSPQoMYnVja2V0X3N0YXJ0GAEgASgLMhouZ29vZ2xlLnByb3RvYn'
    'VmLlRpbWVzdGFtcFILYnVja2V0U3RhcnQSFAoFdmFsdWUYAiABKAFSBXZhbHVlEhQKBWNvdW50'
    'GAMgASgEUgVjb3VudA==');

@$core.Deprecated('Use appUsageBreakdownDescriptor instead')
const AppUsageBreakdown$json = {
  '1': 'AppUsageBreakdown',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'total_events', '3': 2, '4': 1, '5': 4, '10': 'totalEvents'},
    {'1': 'total_duration_sec', '3': 3, '4': 1, '5': 1, '10': 'totalDurationSec'},
    {'1': 'metrics', '3': 4, '4': 3, '5': 11, '6': '.oxwald.pulse.v1.MetricAggregate', '10': 'metrics'},
  ],
};

/// Descriptor for `AppUsageBreakdown`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List appUsageBreakdownDescriptor = $convert.base64Decode(
    'ChFBcHBVc2FnZUJyZWFrZG93bhIVCgZhcHBfaWQYASABKAlSBWFwcElkEiEKDHRvdGFsX2V2ZW'
    '50cxgCIAEoBFILdG90YWxFdmVudHMSLAoSdG90YWxfZHVyYXRpb25fc2VjGAMgASgBUhB0b3Rh'
    'bER1cmF0aW9uU2VjEjoKB21ldHJpY3MYBCADKAsyIC5veHdhbGQucHVsc2UudjEuTWV0cmljQW'
    'dncmVnYXRlUgdtZXRyaWNz');

@$core.Deprecated('Use wrappedHighlightDescriptor instead')
const WrappedHighlight$json = {
  '1': 'WrappedHighlight',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'subtitle', '3': 3, '4': 1, '5': 9, '10': 'subtitle'},
    {'1': 'metric_key', '3': 4, '4': 1, '5': 9, '10': 'metricKey'},
    {'1': 'value', '3': 5, '4': 1, '5': 1, '10': 'value'},
    {'1': 'label', '3': 6, '4': 1, '5': 9, '10': 'label'},
  ],
};

/// Descriptor for `WrappedHighlight`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List wrappedHighlightDescriptor = $convert.base64Decode(
    'ChBXcmFwcGVkSGlnaGxpZ2h0EhUKBmFwcF9pZBgBIAEoCVIFYXBwSWQSFAoFdGl0bGUYAiABKA'
    'lSBXRpdGxlEhoKCHN1YnRpdGxlGAMgASgJUghzdWJ0aXRsZRIdCgptZXRyaWNfa2V5GAQgASgJ'
    'UgltZXRyaWNLZXkSFAoFdmFsdWUYBSABKAFSBXZhbHVlEhQKBWxhYmVsGAYgASgJUgVsYWJlbA'
    '==');

@$core.Deprecated('Use storageQuotaDescriptor instead')
const StorageQuota$json = {
  '1': 'StorageQuota',
  '2': [
    {'1': 'scope_id', '3': 1, '4': 1, '5': 9, '10': 'scopeId'},
    {'1': 'used_bytes', '3': 2, '4': 1, '5': 3, '10': 'usedBytes'},
    {'1': 'limit_bytes', '3': 3, '4': 1, '5': 3, '10': 'limitBytes'},
    {'1': 'usage_ratio', '3': 4, '4': 1, '5': 1, '10': 'usageRatio'},
  ],
};

/// Descriptor for `StorageQuota`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List storageQuotaDescriptor = $convert.base64Decode(
    'CgxTdG9yYWdlUXVvdGESGQoIc2NvcGVfaWQYASABKAlSB3Njb3BlSWQSHQoKdXNlZF9ieXRlcx'
    'gCIAEoA1IJdXNlZEJ5dGVzEh8KC2xpbWl0X2J5dGVzGAMgASgDUgpsaW1pdEJ5dGVzEh8KC3Vz'
    'YWdlX3JhdGlvGAQgASgBUgp1c2FnZVJhdGlv');

@$core.Deprecated('Use querySummaryRequestDescriptor instead')
const QuerySummaryRequest$json = {
  '1': 'QuerySummaryRequest',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'group_id', '3': 2, '4': 1, '5': 9, '10': 'groupId'},
    {'1': 'from', '3': 3, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'from'},
    {'1': 'to', '3': 4, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'to'},
    {'1': 'metric_keys', '3': 5, '4': 3, '5': 9, '10': 'metricKeys'},
  ],
};

/// Descriptor for `QuerySummaryRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List querySummaryRequestDescriptor = $convert.base64Decode(
    'ChNRdWVyeVN1bW1hcnlSZXF1ZXN0EhUKBmFwcF9pZBgBIAEoCVIFYXBwSWQSGQoIZ3JvdXBfaW'
    'QYAiABKAlSB2dyb3VwSWQSLgoEZnJvbRgDIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3Rh'
    'bXBSBGZyb20SKgoCdG8YBCABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgJ0bxIfCg'
    'ttZXRyaWNfa2V5cxgFIAMoCVIKbWV0cmljS2V5cw==');

@$core.Deprecated('Use querySummaryResponseDescriptor instead')
const QuerySummaryResponse$json = {
  '1': 'QuerySummaryResponse',
  '2': [
    {'1': 'aggregates', '3': 1, '4': 3, '5': 11, '6': '.oxwald.pulse.v1.MetricAggregate', '10': 'aggregates'},
  ],
};

/// Descriptor for `QuerySummaryResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List querySummaryResponseDescriptor = $convert.base64Decode(
    'ChRRdWVyeVN1bW1hcnlSZXNwb25zZRJACgphZ2dyZWdhdGVzGAEgAygLMiAub3h3YWxkLnB1bH'
    'NlLnYxLk1ldHJpY0FnZ3JlZ2F0ZVIKYWdncmVnYXRlcw==');

@$core.Deprecated('Use queryTimeSeriesRequestDescriptor instead')
const QueryTimeSeriesRequest$json = {
  '1': 'QueryTimeSeriesRequest',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'group_id', '3': 2, '4': 1, '5': 9, '10': 'groupId'},
    {'1': 'metric_key', '3': 3, '4': 1, '5': 9, '10': 'metricKey'},
    {'1': 'bucket', '3': 4, '4': 1, '5': 14, '6': '.oxwald.pulse.v1.TimeBucket', '10': 'bucket'},
    {'1': 'from', '3': 5, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'from'},
    {'1': 'to', '3': 6, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'to'},
    {'1': 'tag_filters', '3': 7, '4': 3, '5': 11, '6': '.oxwald.pulse.v1.QueryTimeSeriesRequest.TagFiltersEntry', '10': 'tagFilters'},
  ],
  '3': [QueryTimeSeriesRequest_TagFiltersEntry$json],
};

@$core.Deprecated('Use queryTimeSeriesRequestDescriptor instead')
const QueryTimeSeriesRequest_TagFiltersEntry$json = {
  '1': 'TagFiltersEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `QueryTimeSeriesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List queryTimeSeriesRequestDescriptor = $convert.base64Decode(
    'ChZRdWVyeVRpbWVTZXJpZXNSZXF1ZXN0EhUKBmFwcF9pZBgBIAEoCVIFYXBwSWQSGQoIZ3JvdX'
    'BfaWQYAiABKAlSB2dyb3VwSWQSHQoKbWV0cmljX2tleRgDIAEoCVIJbWV0cmljS2V5EjMKBmJ1'
    'Y2tldBgEIAEoDjIbLm94d2FsZC5wdWxzZS52MS5UaW1lQnVja2V0UgZidWNrZXQSLgoEZnJvbR'
    'gFIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSBGZyb20SKgoCdG8YBiABKAsyGi5n'
    'b29nbGUucHJvdG9idWYuVGltZXN0YW1wUgJ0bxJYCgt0YWdfZmlsdGVycxgHIAMoCzI3Lm94d2'
    'FsZC5wdWxzZS52MS5RdWVyeVRpbWVTZXJpZXNSZXF1ZXN0LlRhZ0ZpbHRlcnNFbnRyeVIKdGFn'
    'RmlsdGVycxo9Cg9UYWdGaWx0ZXJzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAi'
    'ABKAlSBXZhbHVlOgI4AQ==');

@$core.Deprecated('Use queryTimeSeriesResponseDescriptor instead')
const QueryTimeSeriesResponse$json = {
  '1': 'QueryTimeSeriesResponse',
  '2': [
    {'1': 'metric_key', '3': 1, '4': 1, '5': 9, '10': 'metricKey'},
    {'1': 'kind', '3': 2, '4': 1, '5': 14, '6': '.oxwald.pulse.v1.MetricKind', '10': 'kind'},
    {'1': 'points', '3': 3, '4': 3, '5': 11, '6': '.oxwald.pulse.v1.TimeSeriesPoint', '10': 'points'},
  ],
};

/// Descriptor for `QueryTimeSeriesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List queryTimeSeriesResponseDescriptor = $convert.base64Decode(
    'ChdRdWVyeVRpbWVTZXJpZXNSZXNwb25zZRIdCgptZXRyaWNfa2V5GAEgASgJUgltZXRyaWNLZX'
    'kSLwoEa2luZBgCIAEoDjIbLm94d2FsZC5wdWxzZS52MS5NZXRyaWNLaW5kUgRraW5kEjgKBnBv'
    'aW50cxgDIAMoCzIgLm94d2FsZC5wdWxzZS52MS5UaW1lU2VyaWVzUG9pbnRSBnBvaW50cw==');

@$core.Deprecated('Use queryAppBreakdownRequestDescriptor instead')
const QueryAppBreakdownRequest$json = {
  '1': 'QueryAppBreakdownRequest',
  '2': [
    {'1': 'group_id', '3': 1, '4': 1, '5': 9, '10': 'groupId'},
    {'1': 'from', '3': 2, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'from'},
    {'1': 'to', '3': 3, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'to'},
  ],
};

/// Descriptor for `QueryAppBreakdownRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List queryAppBreakdownRequestDescriptor = $convert.base64Decode(
    'ChhRdWVyeUFwcEJyZWFrZG93blJlcXVlc3QSGQoIZ3JvdXBfaWQYASABKAlSB2dyb3VwSWQSLg'
    'oEZnJvbRgCIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSBGZyb20SKgoCdG8YAyAB'
    'KAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgJ0bw==');

@$core.Deprecated('Use queryAppBreakdownResponseDescriptor instead')
const QueryAppBreakdownResponse$json = {
  '1': 'QueryAppBreakdownResponse',
  '2': [
    {'1': 'apps', '3': 1, '4': 3, '5': 11, '6': '.oxwald.pulse.v1.AppUsageBreakdown', '10': 'apps'},
  ],
};

/// Descriptor for `QueryAppBreakdownResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List queryAppBreakdownResponseDescriptor = $convert.base64Decode(
    'ChlRdWVyeUFwcEJyZWFrZG93blJlc3BvbnNlEjYKBGFwcHMYASADKAsyIi5veHdhbGQucHVsc2'
    'UudjEuQXBwVXNhZ2VCcmVha2Rvd25SBGFwcHM=');

@$core.Deprecated('Use queryWrappedRequestDescriptor instead')
const QueryWrappedRequest$json = {
  '1': 'QueryWrappedRequest',
  '2': [
    {'1': 'year', '3': 1, '4': 1, '5': 5, '10': 'year'},
    {'1': 'month', '3': 2, '4': 1, '5': 5, '10': 'month'},
    {'1': 'group_id', '3': 3, '4': 1, '5': 9, '10': 'groupId'},
  ],
};

/// Descriptor for `QueryWrappedRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List queryWrappedRequestDescriptor = $convert.base64Decode(
    'ChNRdWVyeVdyYXBwZWRSZXF1ZXN0EhIKBHllYXIYASABKAVSBHllYXISFAoFbW9udGgYAiABKA'
    'VSBW1vbnRoEhkKCGdyb3VwX2lkGAMgASgJUgdncm91cElk');

@$core.Deprecated('Use queryWrappedResponseDescriptor instead')
const QueryWrappedResponse$json = {
  '1': 'QueryWrappedResponse',
  '2': [
    {'1': 'year', '3': 1, '4': 1, '5': 5, '10': 'year'},
    {'1': 'month', '3': 2, '4': 1, '5': 5, '10': 'month'},
    {'1': 'highlights', '3': 3, '4': 3, '5': 11, '6': '.oxwald.pulse.v1.WrappedHighlight', '10': 'highlights'},
    {'1': 'top_apps', '3': 4, '4': 3, '5': 11, '6': '.oxwald.pulse.v1.AppUsageBreakdown', '10': 'topApps'},
  ],
};

/// Descriptor for `QueryWrappedResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List queryWrappedResponseDescriptor = $convert.base64Decode(
    'ChRRdWVyeVdyYXBwZWRSZXNwb25zZRISCgR5ZWFyGAEgASgFUgR5ZWFyEhQKBW1vbnRoGAIgAS'
    'gFUgVtb250aBJBCgpoaWdobGlnaHRzGAMgAygLMiEub3h3YWxkLnB1bHNlLnYxLldyYXBwZWRI'
    'aWdobGlnaHRSCmhpZ2hsaWdodHMSPQoIdG9wX2FwcHMYBCADKAsyIi5veHdhbGQucHVsc2Uudj'
    'EuQXBwVXNhZ2VCcmVha2Rvd25SB3RvcEFwcHM=');

@$core.Deprecated('Use getStorageUsageRequestDescriptor instead')
const GetStorageUsageRequest$json = {
  '1': 'GetStorageUsageRequest',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
  ],
};

/// Descriptor for `GetStorageUsageRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getStorageUsageRequestDescriptor = $convert.base64Decode(
    'ChZHZXRTdG9yYWdlVXNhZ2VSZXF1ZXN0EhUKBmFwcF9pZBgBIAEoCVIFYXBwSWQ=');

@$core.Deprecated('Use getStorageUsageResponseDescriptor instead')
const GetStorageUsageResponse$json = {
  '1': 'GetStorageUsageResponse',
  '2': [
    {'1': 'global', '3': 1, '4': 1, '5': 11, '6': '.oxwald.pulse.v1.StorageQuota', '10': 'global'},
    {'1': 'per_app', '3': 2, '4': 3, '5': 11, '6': '.oxwald.pulse.v1.StorageQuota', '10': 'perApp'},
    {'1': 'per_user', '3': 3, '4': 1, '5': 11, '6': '.oxwald.pulse.v1.StorageQuota', '10': 'perUser'},
  ],
};

/// Descriptor for `GetStorageUsageResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getStorageUsageResponseDescriptor = $convert.base64Decode(
    'ChdHZXRTdG9yYWdlVXNhZ2VSZXNwb25zZRI1CgZnbG9iYWwYASABKAsyHS5veHdhbGQucHVsc2'
    'UudjEuU3RvcmFnZVF1b3RhUgZnbG9iYWwSNgoHcGVyX2FwcBgCIAMoCzIdLm94d2FsZC5wdWxz'
    'ZS52MS5TdG9yYWdlUXVvdGFSBnBlckFwcBI4CghwZXJfdXNlchgDIAEoCzIdLm94d2FsZC5wdW'
    'xzZS52MS5TdG9yYWdlUXVvdGFSB3BlclVzZXI=');
