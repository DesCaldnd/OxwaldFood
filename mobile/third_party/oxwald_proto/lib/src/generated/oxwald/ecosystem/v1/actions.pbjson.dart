//
//  Generated code. Do not modify.
//  source: oxwald/ecosystem/v1/actions.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use automationRuleDescriptor instead')
const AutomationRule$json = {
  '1': 'AutomationRule',
  '2': [
    {'1': 'rule_id', '3': 1, '4': 1, '5': 9, '10': 'ruleId'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'enabled', '3': 3, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'source_app_id', '3': 4, '4': 1, '5': 9, '10': 'sourceAppId'},
    {'1': 'event_type', '3': 5, '4': 1, '5': 9, '10': 'eventType'},
    {'1': 'filter_expr', '3': 6, '4': 1, '5': 9, '10': 'filterExpr'},
    {'1': 'target_app_id', '3': 7, '4': 1, '5': 9, '10': 'targetAppId'},
    {'1': 'action_id', '3': 8, '4': 1, '5': 9, '10': 'actionId'},
    {'1': 'payload_template_json', '3': 9, '4': 1, '5': 9, '10': 'payloadTemplateJson'},
    {'1': 'updated_at', '3': 10, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'updatedAt'},
  ],
};

/// Descriptor for `AutomationRule`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List automationRuleDescriptor = $convert.base64Decode(
    'Cg5BdXRvbWF0aW9uUnVsZRIXCgdydWxlX2lkGAEgASgJUgZydWxlSWQSEgoEbmFtZRgCIAEoCV'
    'IEbmFtZRIYCgdlbmFibGVkGAMgASgIUgdlbmFibGVkEiIKDXNvdXJjZV9hcHBfaWQYBCABKAlS'
    'C3NvdXJjZUFwcElkEh0KCmV2ZW50X3R5cGUYBSABKAlSCWV2ZW50VHlwZRIfCgtmaWx0ZXJfZX'
    'hwchgGIAEoCVIKZmlsdGVyRXhwchIiCg10YXJnZXRfYXBwX2lkGAcgASgJUgt0YXJnZXRBcHBJ'
    'ZBIbCglhY3Rpb25faWQYCCABKAlSCGFjdGlvbklkEjIKFXBheWxvYWRfdGVtcGxhdGVfanNvbh'
    'gJIAEoCVITcGF5bG9hZFRlbXBsYXRlSnNvbhI5Cgp1cGRhdGVkX2F0GAogASgLMhouZ29vZ2xl'
    'LnByb3RvYnVmLlRpbWVzdGFtcFIJdXBkYXRlZEF0');

@$core.Deprecated('Use resolvedFileHandlerDescriptor instead')
const ResolvedFileHandler$json = {
  '1': 'ResolvedFileHandler',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'app_name', '3': 2, '4': 1, '5': 9, '10': 'appName'},
    {'1': 'android_package', '3': 3, '4': 1, '5': 9, '10': 'androidPackage'},
    {'1': 'uri_scheme', '3': 4, '4': 1, '5': 9, '10': 'uriScheme'},
    {'1': 'action_id', '3': 5, '4': 1, '5': 9, '10': 'actionId'},
    {'1': 'label', '3': 6, '4': 1, '5': 9, '10': 'label'},
    {'1': 'priority', '3': 7, '4': 1, '5': 5, '10': 'priority'},
  ],
};

/// Descriptor for `ResolvedFileHandler`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resolvedFileHandlerDescriptor = $convert.base64Decode(
    'ChNSZXNvbHZlZEZpbGVIYW5kbGVyEhUKBmFwcF9pZBgBIAEoCVIFYXBwSWQSGQoIYXBwX25hbW'
    'UYAiABKAlSB2FwcE5hbWUSJwoPYW5kcm9pZF9wYWNrYWdlGAMgASgJUg5hbmRyb2lkUGFja2Fn'
    'ZRIdCgp1cmlfc2NoZW1lGAQgASgJUgl1cmlTY2hlbWUSGwoJYWN0aW9uX2lkGAUgASgJUghhY3'
    'Rpb25JZBIUCgVsYWJlbBgGIAEoCVIFbGFiZWwSGgoIcHJpb3JpdHkYByABKAVSCHByaW9yaXR5');

@$core.Deprecated('Use emitEventRequestDescriptor instead')
const EmitEventRequest$json = {
  '1': 'EmitEventRequest',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'event_type', '3': 2, '4': 1, '5': 9, '10': 'eventType'},
    {'1': 'payload_json', '3': 3, '4': 1, '5': 9, '10': 'payloadJson'},
    {'1': 'user_id', '3': 4, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'group_id', '3': 5, '4': 1, '5': 9, '10': 'groupId'},
  ],
};

/// Descriptor for `EmitEventRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List emitEventRequestDescriptor = $convert.base64Decode(
    'ChBFbWl0RXZlbnRSZXF1ZXN0EhUKBmFwcF9pZBgBIAEoCVIFYXBwSWQSHQoKZXZlbnRfdHlwZR'
    'gCIAEoCVIJZXZlbnRUeXBlEiEKDHBheWxvYWRfanNvbhgDIAEoCVILcGF5bG9hZEpzb24SFwoH'
    'dXNlcl9pZBgEIAEoCVIGdXNlcklkEhkKCGdyb3VwX2lkGAUgASgJUgdncm91cElk');

@$core.Deprecated('Use emitEventResponseDescriptor instead')
const EmitEventResponse$json = {
  '1': 'EmitEventResponse',
  '2': [
    {'1': 'event_id', '3': 1, '4': 1, '5': 9, '10': 'eventId'},
    {'1': 'matched_rules', '3': 2, '4': 1, '5': 13, '10': 'matchedRules'},
  ],
};

/// Descriptor for `EmitEventResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List emitEventResponseDescriptor = $convert.base64Decode(
    'ChFFbWl0RXZlbnRSZXNwb25zZRIZCghldmVudF9pZBgBIAEoCVIHZXZlbnRJZBIjCg1tYXRjaG'
    'VkX3J1bGVzGAIgASgNUgxtYXRjaGVkUnVsZXM=');

@$core.Deprecated('Use listMyRulesRequestDescriptor instead')
const ListMyRulesRequest$json = {
  '1': 'ListMyRulesRequest',
  '2': [
    {'1': 'source_app_id', '3': 1, '4': 1, '5': 9, '10': 'sourceAppId'},
  ],
};

/// Descriptor for `ListMyRulesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listMyRulesRequestDescriptor = $convert.base64Decode(
    'ChJMaXN0TXlSdWxlc1JlcXVlc3QSIgoNc291cmNlX2FwcF9pZBgBIAEoCVILc291cmNlQXBwSW'
    'Q=');

@$core.Deprecated('Use listMyRulesResponseDescriptor instead')
const ListMyRulesResponse$json = {
  '1': 'ListMyRulesResponse',
  '2': [
    {'1': 'rules', '3': 1, '4': 3, '5': 11, '6': '.oxwald.ecosystem.v1.AutomationRule', '10': 'rules'},
  ],
};

/// Descriptor for `ListMyRulesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listMyRulesResponseDescriptor = $convert.base64Decode(
    'ChNMaXN0TXlSdWxlc1Jlc3BvbnNlEjkKBXJ1bGVzGAEgAygLMiMub3h3YWxkLmVjb3N5c3RlbS'
    '52MS5BdXRvbWF0aW9uUnVsZVIFcnVsZXM=');

@$core.Deprecated('Use upsertRuleRequestDescriptor instead')
const UpsertRuleRequest$json = {
  '1': 'UpsertRuleRequest',
  '2': [
    {'1': 'rule', '3': 1, '4': 1, '5': 11, '6': '.oxwald.ecosystem.v1.AutomationRule', '10': 'rule'},
  ],
};

/// Descriptor for `UpsertRuleRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertRuleRequestDescriptor = $convert.base64Decode(
    'ChFVcHNlcnRSdWxlUmVxdWVzdBI3CgRydWxlGAEgASgLMiMub3h3YWxkLmVjb3N5c3RlbS52MS'
    '5BdXRvbWF0aW9uUnVsZVIEcnVsZQ==');

@$core.Deprecated('Use upsertRuleResponseDescriptor instead')
const UpsertRuleResponse$json = {
  '1': 'UpsertRuleResponse',
  '2': [
    {'1': 'rule', '3': 1, '4': 1, '5': 11, '6': '.oxwald.ecosystem.v1.AutomationRule', '10': 'rule'},
  ],
};

/// Descriptor for `UpsertRuleResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertRuleResponseDescriptor = $convert.base64Decode(
    'ChJVcHNlcnRSdWxlUmVzcG9uc2USNwoEcnVsZRgBIAEoCzIjLm94d2FsZC5lY29zeXN0ZW0udj'
    'EuQXV0b21hdGlvblJ1bGVSBHJ1bGU=');

@$core.Deprecated('Use resolveFileHandlerRequestDescriptor instead')
const ResolveFileHandlerRequest$json = {
  '1': 'ResolveFileHandlerRequest',
  '2': [
    {'1': 'filename', '3': 1, '4': 1, '5': 9, '10': 'filename'},
    {'1': 'mime_type', '3': 2, '4': 1, '5': 9, '10': 'mimeType'},
  ],
};

/// Descriptor for `ResolveFileHandlerRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resolveFileHandlerRequestDescriptor = $convert.base64Decode(
    'ChlSZXNvbHZlRmlsZUhhbmRsZXJSZXF1ZXN0EhoKCGZpbGVuYW1lGAEgASgJUghmaWxlbmFtZR'
    'IbCgltaW1lX3R5cGUYAiABKAlSCG1pbWVUeXBl');

@$core.Deprecated('Use resolveFileHandlerResponseDescriptor instead')
const ResolveFileHandlerResponse$json = {
  '1': 'ResolveFileHandlerResponse',
  '2': [
    {'1': 'handlers', '3': 1, '4': 3, '5': 11, '6': '.oxwald.ecosystem.v1.ResolvedFileHandler', '10': 'handlers'},
  ],
};

/// Descriptor for `ResolveFileHandlerResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resolveFileHandlerResponseDescriptor = $convert.base64Decode(
    'ChpSZXNvbHZlRmlsZUhhbmRsZXJSZXNwb25zZRJECghoYW5kbGVycxgBIAMoCzIoLm94d2FsZC'
    '5lY29zeXN0ZW0udjEuUmVzb2x2ZWRGaWxlSGFuZGxlclIIaGFuZGxlcnM=');
