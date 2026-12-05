//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/devices.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// Operating system or runtime platform of a registered device.
class DevicePlatform extends $pb.ProtobufEnum {
  static const DevicePlatform DEVICE_PLATFORM_UNSPECIFIED = DevicePlatform._(0, _omitEnumNames ? '' : 'DEVICE_PLATFORM_UNSPECIFIED');
  static const DevicePlatform DEVICE_PLATFORM_ANDROID = DevicePlatform._(1, _omitEnumNames ? '' : 'DEVICE_PLATFORM_ANDROID');
  static const DevicePlatform DEVICE_PLATFORM_LINUX = DevicePlatform._(2, _omitEnumNames ? '' : 'DEVICE_PLATFORM_LINUX');
  static const DevicePlatform DEVICE_PLATFORM_WINDOWS = DevicePlatform._(3, _omitEnumNames ? '' : 'DEVICE_PLATFORM_WINDOWS');
  static const DevicePlatform DEVICE_PLATFORM_MACOS = DevicePlatform._(4, _omitEnumNames ? '' : 'DEVICE_PLATFORM_MACOS');
  static const DevicePlatform DEVICE_PLATFORM_SERVER_WORKER = DevicePlatform._(5, _omitEnumNames ? '' : 'DEVICE_PLATFORM_SERVER_WORKER');
  static const DevicePlatform DEVICE_PLATFORM_WEB = DevicePlatform._(6, _omitEnumNames ? '' : 'DEVICE_PLATFORM_WEB');

  static const $core.List<DevicePlatform> values = <DevicePlatform> [
    DEVICE_PLATFORM_UNSPECIFIED,
    DEVICE_PLATFORM_ANDROID,
    DEVICE_PLATFORM_LINUX,
    DEVICE_PLATFORM_WINDOWS,
    DEVICE_PLATFORM_MACOS,
    DEVICE_PLATFORM_SERVER_WORKER,
    DEVICE_PLATFORM_WEB,
  ];

  static final $core.Map<$core.int, DevicePlatform> _byValue = $pb.ProtobufEnum.initByValue(values);
  static DevicePlatform? valueOf($core.int value) => _byValue[value];

  const DevicePlatform._($core.int v, $core.String n) : super(v, n);
}

/// Type of peer presence change in P2P discovery.
class PeerEventType extends $pb.ProtobufEnum {
  static const PeerEventType PEER_EVENT_TYPE_UNSPECIFIED = PeerEventType._(0, _omitEnumNames ? '' : 'PEER_EVENT_TYPE_UNSPECIFIED');
  static const PeerEventType PEER_EVENT_TYPE_ONLINE = PeerEventType._(1, _omitEnumNames ? '' : 'PEER_EVENT_TYPE_ONLINE');
  static const PeerEventType PEER_EVENT_TYPE_UPDATED = PeerEventType._(2, _omitEnumNames ? '' : 'PEER_EVENT_TYPE_UPDATED');
  static const PeerEventType PEER_EVENT_TYPE_OFFLINE = PeerEventType._(3, _omitEnumNames ? '' : 'PEER_EVENT_TYPE_OFFLINE');

  static const $core.List<PeerEventType> values = <PeerEventType> [
    PEER_EVENT_TYPE_UNSPECIFIED,
    PEER_EVENT_TYPE_ONLINE,
    PEER_EVENT_TYPE_UPDATED,
    PEER_EVENT_TYPE_OFFLINE,
  ];

  static final $core.Map<$core.int, PeerEventType> _byValue = $pb.ProtobufEnum.initByValue(values);
  static PeerEventType? valueOf($core.int value) => _byValue[value];

  const PeerEventType._($core.int v, $core.String n) : super(v, n);
}


const _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
