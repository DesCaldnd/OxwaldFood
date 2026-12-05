//
//  Generated code. Do not modify.
//  source: oxwald/ecosystem/v1/notify.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// Delivery priority for ecosystem notifications.
class NotificationPriority extends $pb.ProtobufEnum {
  static const NotificationPriority NOTIFICATION_PRIORITY_UNSPECIFIED = NotificationPriority._(0, _omitEnumNames ? '' : 'NOTIFICATION_PRIORITY_UNSPECIFIED');
  static const NotificationPriority NOTIFICATION_PRIORITY_LOW = NotificationPriority._(1, _omitEnumNames ? '' : 'NOTIFICATION_PRIORITY_LOW');
  static const NotificationPriority NOTIFICATION_PRIORITY_NORMAL = NotificationPriority._(2, _omitEnumNames ? '' : 'NOTIFICATION_PRIORITY_NORMAL');
  static const NotificationPriority NOTIFICATION_PRIORITY_HIGH = NotificationPriority._(3, _omitEnumNames ? '' : 'NOTIFICATION_PRIORITY_HIGH');
  static const NotificationPriority NOTIFICATION_PRIORITY_URGENT = NotificationPriority._(4, _omitEnumNames ? '' : 'NOTIFICATION_PRIORITY_URGENT');

  static const $core.List<NotificationPriority> values = <NotificationPriority> [
    NOTIFICATION_PRIORITY_UNSPECIFIED,
    NOTIFICATION_PRIORITY_LOW,
    NOTIFICATION_PRIORITY_NORMAL,
    NOTIFICATION_PRIORITY_HIGH,
    NOTIFICATION_PRIORITY_URGENT,
  ];

  static final $core.Map<$core.int, NotificationPriority> _byValue = $pb.ProtobufEnum.initByValue(values);
  static NotificationPriority? valueOf($core.int value) => _byValue[value];

  const NotificationPriority._($core.int v, $core.String n) : super(v, n);
}


const _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
