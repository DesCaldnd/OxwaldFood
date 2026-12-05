//
//  Generated code. Do not modify.
//  source: oxwald/ecosystem/v1/notify.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use notificationPriorityDescriptor instead')
const NotificationPriority$json = {
  '1': 'NotificationPriority',
  '2': [
    {'1': 'NOTIFICATION_PRIORITY_UNSPECIFIED', '2': 0},
    {'1': 'NOTIFICATION_PRIORITY_LOW', '2': 1},
    {'1': 'NOTIFICATION_PRIORITY_NORMAL', '2': 2},
    {'1': 'NOTIFICATION_PRIORITY_HIGH', '2': 3},
    {'1': 'NOTIFICATION_PRIORITY_URGENT', '2': 4},
  ],
};

/// Descriptor for `NotificationPriority`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List notificationPriorityDescriptor = $convert.base64Decode(
    'ChROb3RpZmljYXRpb25Qcmlvcml0eRIlCiFOT1RJRklDQVRJT05fUFJJT1JJVFlfVU5TUEVDSU'
    'ZJRUQQABIdChlOT1RJRklDQVRJT05fUFJJT1JJVFlfTE9XEAESIAocTk9USUZJQ0FUSU9OX1BS'
    'SU9SSVRZX05PUk1BTBACEh4KGk5PVElGSUNBVElPTl9QUklPUklUWV9ISUdIEAMSIAocTk9USU'
    'ZJQ0FUSU9OX1BSSU9SSVRZX1VSR0VOVBAE');

@$core.Deprecated('Use notificationActionButtonDescriptor instead')
const NotificationActionButton$json = {
  '1': 'NotificationActionButton',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'label', '3': 2, '4': 1, '5': 9, '10': 'label'},
    {'1': 'target_app_id', '3': 3, '4': 1, '5': 9, '10': 'targetAppId'},
    {'1': 'action_id', '3': 4, '4': 1, '5': 9, '10': 'actionId'},
    {'1': 'payload_json', '3': 5, '4': 1, '5': 9, '10': 'payloadJson'},
    {'1': 'deep_link', '3': 6, '4': 1, '5': 9, '10': 'deepLink'},
  ],
};

/// Descriptor for `NotificationActionButton`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List notificationActionButtonDescriptor = $convert.base64Decode(
    'ChhOb3RpZmljYXRpb25BY3Rpb25CdXR0b24SDgoCaWQYASABKAlSAmlkEhQKBWxhYmVsGAIgAS'
    'gJUgVsYWJlbBIiCg10YXJnZXRfYXBwX2lkGAMgASgJUgt0YXJnZXRBcHBJZBIbCglhY3Rpb25f'
    'aWQYBCABKAlSCGFjdGlvbklkEiEKDHBheWxvYWRfanNvbhgFIAEoCVILcGF5bG9hZEpzb24SGw'
    'oJZGVlcF9saW5rGAYgASgJUghkZWVwTGluaw==');

@$core.Deprecated('Use notificationDescriptor instead')
const Notification$json = {
  '1': 'Notification',
  '2': [
    {'1': 'notification_id', '3': 1, '4': 1, '5': 9, '10': 'notificationId'},
    {'1': 'user_id', '3': 2, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'app_id', '3': 3, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'title', '3': 4, '4': 1, '5': 9, '10': 'title'},
    {'1': 'body', '3': 5, '4': 1, '5': 9, '10': 'body'},
    {'1': 'priority', '3': 6, '4': 1, '5': 14, '6': '.oxwald.ecosystem.v1.NotificationPriority', '10': 'priority'},
    {'1': 'action_buttons', '3': 7, '4': 3, '5': 11, '6': '.oxwald.ecosystem.v1.NotificationActionButton', '10': 'actionButtons'},
    {'1': 'collapse_key', '3': 8, '4': 1, '5': 9, '10': 'collapseKey'},
    {'1': 'deep_link', '3': 9, '4': 1, '5': 9, '10': 'deepLink'},
    {'1': 'read', '3': 10, '4': 1, '5': 8, '10': 'read'},
    {'1': 'created_at', '3': 11, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'createdAt'},
    {'1': 'read_at', '3': 12, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'readAt'},
  ],
};

/// Descriptor for `Notification`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List notificationDescriptor = $convert.base64Decode(
    'CgxOb3RpZmljYXRpb24SJwoPbm90aWZpY2F0aW9uX2lkGAEgASgJUg5ub3RpZmljYXRpb25JZB'
    'IXCgd1c2VyX2lkGAIgASgJUgZ1c2VySWQSFQoGYXBwX2lkGAMgASgJUgVhcHBJZBIUCgV0aXRs'
    'ZRgEIAEoCVIFdGl0bGUSEgoEYm9keRgFIAEoCVIEYm9keRJFCghwcmlvcml0eRgGIAEoDjIpLm'
    '94d2FsZC5lY29zeXN0ZW0udjEuTm90aWZpY2F0aW9uUHJpb3JpdHlSCHByaW9yaXR5ElQKDmFj'
    'dGlvbl9idXR0b25zGAcgAygLMi0ub3h3YWxkLmVjb3N5c3RlbS52MS5Ob3RpZmljYXRpb25BY3'
    'Rpb25CdXR0b25SDWFjdGlvbkJ1dHRvbnMSIQoMY29sbGFwc2Vfa2V5GAggASgJUgtjb2xsYXBz'
    'ZUtleRIbCglkZWVwX2xpbmsYCSABKAlSCGRlZXBMaW5rEhIKBHJlYWQYCiABKAhSBHJlYWQSOQ'
    'oKY3JlYXRlZF9hdBgLIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCWNyZWF0ZWRB'
    'dBIzCgdyZWFkX2F0GAwgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIGcmVhZEF0');

@$core.Deprecated('Use pushNotificationRequestDescriptor instead')
const PushNotificationRequest$json = {
  '1': 'PushNotificationRequest',
  '2': [
    {'1': 'user_id', '3': 1, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'app_id', '3': 2, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
    {'1': 'body', '3': 4, '4': 1, '5': 9, '10': 'body'},
    {'1': 'priority', '3': 5, '4': 1, '5': 14, '6': '.oxwald.ecosystem.v1.NotificationPriority', '10': 'priority'},
    {'1': 'action_buttons', '3': 6, '4': 3, '5': 11, '6': '.oxwald.ecosystem.v1.NotificationActionButton', '10': 'actionButtons'},
    {'1': 'collapse_key', '3': 7, '4': 1, '5': 9, '10': 'collapseKey'},
    {'1': 'deep_link', '3': 8, '4': 1, '5': 9, '10': 'deepLink'},
  ],
};

/// Descriptor for `PushNotificationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pushNotificationRequestDescriptor = $convert.base64Decode(
    'ChdQdXNoTm90aWZpY2F0aW9uUmVxdWVzdBIXCgd1c2VyX2lkGAEgASgJUgZ1c2VySWQSFQoGYX'
    'BwX2lkGAIgASgJUgVhcHBJZBIUCgV0aXRsZRgDIAEoCVIFdGl0bGUSEgoEYm9keRgEIAEoCVIE'
    'Ym9keRJFCghwcmlvcml0eRgFIAEoDjIpLm94d2FsZC5lY29zeXN0ZW0udjEuTm90aWZpY2F0aW'
    '9uUHJpb3JpdHlSCHByaW9yaXR5ElQKDmFjdGlvbl9idXR0b25zGAYgAygLMi0ub3h3YWxkLmVj'
    'b3N5c3RlbS52MS5Ob3RpZmljYXRpb25BY3Rpb25CdXR0b25SDWFjdGlvbkJ1dHRvbnMSIQoMY2'
    '9sbGFwc2Vfa2V5GAcgASgJUgtjb2xsYXBzZUtleRIbCglkZWVwX2xpbmsYCCABKAlSCGRlZXBM'
    'aW5r');

@$core.Deprecated('Use pushNotificationResponseDescriptor instead')
const PushNotificationResponse$json = {
  '1': 'PushNotificationResponse',
  '2': [
    {'1': 'notification', '3': 1, '4': 1, '5': 11, '6': '.oxwald.ecosystem.v1.Notification', '10': 'notification'},
  ],
};

/// Descriptor for `PushNotificationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pushNotificationResponseDescriptor = $convert.base64Decode(
    'ChhQdXNoTm90aWZpY2F0aW9uUmVzcG9uc2USRQoMbm90aWZpY2F0aW9uGAEgASgLMiEub3h3YW'
    'xkLmVjb3N5c3RlbS52MS5Ob3RpZmljYXRpb25SDG5vdGlmaWNhdGlvbg==');

@$core.Deprecated('Use subscribeNotificationsRequestDescriptor instead')
const SubscribeNotificationsRequest$json = {
  '1': 'SubscribeNotificationsRequest',
  '2': [
    {'1': 'since', '3': 1, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'since'},
    {'1': 'app_ids', '3': 2, '4': 3, '5': 9, '10': 'appIds'},
  ],
};

/// Descriptor for `SubscribeNotificationsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List subscribeNotificationsRequestDescriptor = $convert.base64Decode(
    'Ch1TdWJzY3JpYmVOb3RpZmljYXRpb25zUmVxdWVzdBIwCgVzaW5jZRgBIAEoCzIaLmdvb2dsZS'
    '5wcm90b2J1Zi5UaW1lc3RhbXBSBXNpbmNlEhcKB2FwcF9pZHMYAiADKAlSBmFwcElkcw==');

@$core.Deprecated('Use subscribeNotificationsResponseDescriptor instead')
const SubscribeNotificationsResponse$json = {
  '1': 'SubscribeNotificationsResponse',
  '2': [
    {'1': 'notification', '3': 1, '4': 1, '5': 11, '6': '.oxwald.ecosystem.v1.Notification', '10': 'notification'},
  ],
};

/// Descriptor for `SubscribeNotificationsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List subscribeNotificationsResponseDescriptor = $convert.base64Decode(
    'Ch5TdWJzY3JpYmVOb3RpZmljYXRpb25zUmVzcG9uc2USRQoMbm90aWZpY2F0aW9uGAEgASgLMi'
    'Eub3h3YWxkLmVjb3N5c3RlbS52MS5Ob3RpZmljYXRpb25SDG5vdGlmaWNhdGlvbg==');

@$core.Deprecated('Use markReadRequestDescriptor instead')
const MarkReadRequest$json = {
  '1': 'MarkReadRequest',
  '2': [
    {'1': 'notification_ids', '3': 1, '4': 3, '5': 9, '10': 'notificationIds'},
  ],
};

/// Descriptor for `MarkReadRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List markReadRequestDescriptor = $convert.base64Decode(
    'Cg9NYXJrUmVhZFJlcXVlc3QSKQoQbm90aWZpY2F0aW9uX2lkcxgBIAMoCVIPbm90aWZpY2F0aW'
    '9uSWRz');

@$core.Deprecated('Use markReadResponseDescriptor instead')
const MarkReadResponse$json = {
  '1': 'MarkReadResponse',
  '2': [
    {'1': 'marked_count', '3': 1, '4': 1, '5': 13, '10': 'markedCount'},
  ],
};

/// Descriptor for `MarkReadResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List markReadResponseDescriptor = $convert.base64Decode(
    'ChBNYXJrUmVhZFJlc3BvbnNlEiEKDG1hcmtlZF9jb3VudBgBIAEoDVILbWFya2VkQ291bnQ=');

@$core.Deprecated('Use executeNotificationActionRequestDescriptor instead')
const ExecuteNotificationActionRequest$json = {
  '1': 'ExecuteNotificationActionRequest',
  '2': [
    {'1': 'notification_id', '3': 1, '4': 1, '5': 9, '10': 'notificationId'},
    {'1': 'button_id', '3': 2, '4': 1, '5': 9, '10': 'buttonId'},
  ],
};

/// Descriptor for `ExecuteNotificationActionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List executeNotificationActionRequestDescriptor = $convert.base64Decode(
    'CiBFeGVjdXRlTm90aWZpY2F0aW9uQWN0aW9uUmVxdWVzdBInCg9ub3RpZmljYXRpb25faWQYAS'
    'ABKAlSDm5vdGlmaWNhdGlvbklkEhsKCWJ1dHRvbl9pZBgCIAEoCVIIYnV0dG9uSWQ=');

@$core.Deprecated('Use executeNotificationActionResponseDescriptor instead')
const ExecuteNotificationActionResponse$json = {
  '1': 'ExecuteNotificationActionResponse',
  '2': [
    {'1': 'dispatched', '3': 1, '4': 1, '5': 8, '10': 'dispatched'},
    {'1': 'target_app_id', '3': 2, '4': 1, '5': 9, '10': 'targetAppId'},
    {'1': 'action_id', '3': 3, '4': 1, '5': 9, '10': 'actionId'},
  ],
};

/// Descriptor for `ExecuteNotificationActionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List executeNotificationActionResponseDescriptor = $convert.base64Decode(
    'CiFFeGVjdXRlTm90aWZpY2F0aW9uQWN0aW9uUmVzcG9uc2USHgoKZGlzcGF0Y2hlZBgBIAEoCF'
    'IKZGlzcGF0Y2hlZBIiCg10YXJnZXRfYXBwX2lkGAIgASgJUgt0YXJnZXRBcHBJZBIbCglhY3Rp'
    'b25faWQYAyABKAlSCGFjdGlvbklk');
