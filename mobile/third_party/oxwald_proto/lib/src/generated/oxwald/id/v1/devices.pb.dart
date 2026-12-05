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

import '../../../google/protobuf/timestamp.pb.dart' as $6;
import 'devices.pbenum.dart';
import 'groups.pbenum.dart' as $1;

export 'devices.pbenum.dart';

/// Registered user or worker device with Ed25519 and X25519 public keys.
class Device extends $pb.GeneratedMessage {
  factory Device({
    $core.String? deviceId,
    $core.String? userId,
    $core.String? name,
    DevicePlatform? platform,
    $core.List<$core.int>? ed25519Pub,
    $core.List<$core.int>? x25519Pub,
    $core.Iterable<$core.String>? capabilities,
    $core.Iterable<$core.String>? lanEndpoints,
    $6.Timestamp? lastSeenAt,
    $6.Timestamp? revokedAt,
  }) {
    final $result = create();
    if (deviceId != null) {
      $result.deviceId = deviceId;
    }
    if (userId != null) {
      $result.userId = userId;
    }
    if (name != null) {
      $result.name = name;
    }
    if (platform != null) {
      $result.platform = platform;
    }
    if (ed25519Pub != null) {
      $result.ed25519Pub = ed25519Pub;
    }
    if (x25519Pub != null) {
      $result.x25519Pub = x25519Pub;
    }
    if (capabilities != null) {
      $result.capabilities.addAll(capabilities);
    }
    if (lanEndpoints != null) {
      $result.lanEndpoints.addAll(lanEndpoints);
    }
    if (lastSeenAt != null) {
      $result.lastSeenAt = lastSeenAt;
    }
    if (revokedAt != null) {
      $result.revokedAt = revokedAt;
    }
    return $result;
  }
  Device._() : super();
  factory Device.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Device.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Device', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'deviceId')
    ..aOS(2, _omitFieldNames ? '' : 'userId')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..e<DevicePlatform>(4, _omitFieldNames ? '' : 'platform', $pb.PbFieldType.OE, defaultOrMaker: DevicePlatform.DEVICE_PLATFORM_UNSPECIFIED, valueOf: DevicePlatform.valueOf, enumValues: DevicePlatform.values)
    ..a<$core.List<$core.int>>(5, _omitFieldNames ? '' : 'ed25519Pub', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(6, _omitFieldNames ? '' : 'x25519Pub', $pb.PbFieldType.OY)
    ..pPS(7, _omitFieldNames ? '' : 'capabilities')
    ..pPS(8, _omitFieldNames ? '' : 'lanEndpoints')
    ..aOM<$6.Timestamp>(9, _omitFieldNames ? '' : 'lastSeenAt', subBuilder: $6.Timestamp.create)
    ..aOM<$6.Timestamp>(10, _omitFieldNames ? '' : 'revokedAt', subBuilder: $6.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Device clone() => Device()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Device copyWith(void Function(Device) updates) => super.copyWith((message) => updates(message as Device)) as Device;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Device create() => Device._();
  Device createEmptyInstance() => create();
  static $pb.PbList<Device> createRepeated() => $pb.PbList<Device>();
  @$core.pragma('dart2js:noInline')
  static Device getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Device>(create);
  static Device? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get deviceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set deviceId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get userId => $_getSZ(1);
  @$pb.TagNumber(2)
  set userId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => clearField(3);

  @$pb.TagNumber(4)
  DevicePlatform get platform => $_getN(3);
  @$pb.TagNumber(4)
  set platform(DevicePlatform v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasPlatform() => $_has(3);
  @$pb.TagNumber(4)
  void clearPlatform() => clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.int> get ed25519Pub => $_getN(4);
  @$pb.TagNumber(5)
  set ed25519Pub($core.List<$core.int> v) { $_setBytes(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasEd25519Pub() => $_has(4);
  @$pb.TagNumber(5)
  void clearEd25519Pub() => clearField(5);

  @$pb.TagNumber(6)
  $core.List<$core.int> get x25519Pub => $_getN(5);
  @$pb.TagNumber(6)
  set x25519Pub($core.List<$core.int> v) { $_setBytes(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasX25519Pub() => $_has(5);
  @$pb.TagNumber(6)
  void clearX25519Pub() => clearField(6);

  @$pb.TagNumber(7)
  $core.List<$core.String> get capabilities => $_getList(6);

  @$pb.TagNumber(8)
  $core.List<$core.String> get lanEndpoints => $_getList(7);

  @$pb.TagNumber(9)
  $6.Timestamp get lastSeenAt => $_getN(8);
  @$pb.TagNumber(9)
  set lastSeenAt($6.Timestamp v) { setField(9, v); }
  @$pb.TagNumber(9)
  $core.bool hasLastSeenAt() => $_has(8);
  @$pb.TagNumber(9)
  void clearLastSeenAt() => clearField(9);
  @$pb.TagNumber(9)
  $6.Timestamp ensureLastSeenAt() => $_ensure(8);

  @$pb.TagNumber(10)
  $6.Timestamp get revokedAt => $_getN(9);
  @$pb.TagNumber(10)
  set revokedAt($6.Timestamp v) { setField(10, v); }
  @$pb.TagNumber(10)
  $core.bool hasRevokedAt() => $_has(9);
  @$pb.TagNumber(10)
  void clearRevokedAt() => clearField(10);
  @$pb.TagNumber(10)
  $6.Timestamp ensureRevokedAt() => $_ensure(9);
}

/// Public key directory entry for an active device.
class DeviceKeyEntry extends $pb.GeneratedMessage {
  factory DeviceKeyEntry({
    $core.String? deviceId,
    $core.String? userId,
    $core.String? name,
    DevicePlatform? platform,
    $core.List<$core.int>? ed25519Pub,
    $core.List<$core.int>? x25519Pub,
    $core.Iterable<$core.String>? capabilities,
  }) {
    final $result = create();
    if (deviceId != null) {
      $result.deviceId = deviceId;
    }
    if (userId != null) {
      $result.userId = userId;
    }
    if (name != null) {
      $result.name = name;
    }
    if (platform != null) {
      $result.platform = platform;
    }
    if (ed25519Pub != null) {
      $result.ed25519Pub = ed25519Pub;
    }
    if (x25519Pub != null) {
      $result.x25519Pub = x25519Pub;
    }
    if (capabilities != null) {
      $result.capabilities.addAll(capabilities);
    }
    return $result;
  }
  DeviceKeyEntry._() : super();
  factory DeviceKeyEntry.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory DeviceKeyEntry.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DeviceKeyEntry', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'deviceId')
    ..aOS(2, _omitFieldNames ? '' : 'userId')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..e<DevicePlatform>(4, _omitFieldNames ? '' : 'platform', $pb.PbFieldType.OE, defaultOrMaker: DevicePlatform.DEVICE_PLATFORM_UNSPECIFIED, valueOf: DevicePlatform.valueOf, enumValues: DevicePlatform.values)
    ..a<$core.List<$core.int>>(5, _omitFieldNames ? '' : 'ed25519Pub', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(6, _omitFieldNames ? '' : 'x25519Pub', $pb.PbFieldType.OY)
    ..pPS(7, _omitFieldNames ? '' : 'capabilities')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  DeviceKeyEntry clone() => DeviceKeyEntry()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  DeviceKeyEntry copyWith(void Function(DeviceKeyEntry) updates) => super.copyWith((message) => updates(message as DeviceKeyEntry)) as DeviceKeyEntry;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeviceKeyEntry create() => DeviceKeyEntry._();
  DeviceKeyEntry createEmptyInstance() => create();
  static $pb.PbList<DeviceKeyEntry> createRepeated() => $pb.PbList<DeviceKeyEntry>();
  @$core.pragma('dart2js:noInline')
  static DeviceKeyEntry getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeviceKeyEntry>(create);
  static DeviceKeyEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get deviceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set deviceId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get userId => $_getSZ(1);
  @$pb.TagNumber(2)
  set userId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => clearField(3);

  @$pb.TagNumber(4)
  DevicePlatform get platform => $_getN(3);
  @$pb.TagNumber(4)
  set platform(DevicePlatform v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasPlatform() => $_has(3);
  @$pb.TagNumber(4)
  void clearPlatform() => clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.int> get ed25519Pub => $_getN(4);
  @$pb.TagNumber(5)
  set ed25519Pub($core.List<$core.int> v) { $_setBytes(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasEd25519Pub() => $_has(4);
  @$pb.TagNumber(5)
  void clearEd25519Pub() => clearField(5);

  @$pb.TagNumber(6)
  $core.List<$core.int> get x25519Pub => $_getN(5);
  @$pb.TagNumber(6)
  set x25519Pub($core.List<$core.int> v) { $_setBytes(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasX25519Pub() => $_has(5);
  @$pb.TagNumber(6)
  void clearX25519Pub() => clearField(6);

  @$pb.TagNumber(7)
  $core.List<$core.String> get capabilities => $_getList(6);
}

/// Server-signed bundle of active device keys for a user, Family, or Team.
class GroupDeviceKeysBundle extends $pb.GeneratedMessage {
  factory GroupDeviceKeysBundle({
    $1.GroupType? groupType,
    $core.String? groupId,
    $core.Iterable<DeviceKeyEntry>? devices,
    $6.Timestamp? issuedAt,
    $6.Timestamp? expiresAt,
    $core.List<$core.int>? payload,
    $core.List<$core.int>? serverSignatureEd25519,
    $core.String? signingKeyId,
  }) {
    final $result = create();
    if (groupType != null) {
      $result.groupType = groupType;
    }
    if (groupId != null) {
      $result.groupId = groupId;
    }
    if (devices != null) {
      $result.devices.addAll(devices);
    }
    if (issuedAt != null) {
      $result.issuedAt = issuedAt;
    }
    if (expiresAt != null) {
      $result.expiresAt = expiresAt;
    }
    if (payload != null) {
      $result.payload = payload;
    }
    if (serverSignatureEd25519 != null) {
      $result.serverSignatureEd25519 = serverSignatureEd25519;
    }
    if (signingKeyId != null) {
      $result.signingKeyId = signingKeyId;
    }
    return $result;
  }
  GroupDeviceKeysBundle._() : super();
  factory GroupDeviceKeysBundle.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory GroupDeviceKeysBundle.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GroupDeviceKeysBundle', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..e<$1.GroupType>(1, _omitFieldNames ? '' : 'groupType', $pb.PbFieldType.OE, defaultOrMaker: $1.GroupType.GROUP_TYPE_UNSPECIFIED, valueOf: $1.GroupType.valueOf, enumValues: $1.GroupType.values)
    ..aOS(2, _omitFieldNames ? '' : 'groupId')
    ..pc<DeviceKeyEntry>(3, _omitFieldNames ? '' : 'devices', $pb.PbFieldType.PM, subBuilder: DeviceKeyEntry.create)
    ..aOM<$6.Timestamp>(4, _omitFieldNames ? '' : 'issuedAt', subBuilder: $6.Timestamp.create)
    ..aOM<$6.Timestamp>(5, _omitFieldNames ? '' : 'expiresAt', subBuilder: $6.Timestamp.create)
    ..a<$core.List<$core.int>>(6, _omitFieldNames ? '' : 'payload', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(7, _omitFieldNames ? '' : 'serverSignatureEd25519', $pb.PbFieldType.OY)
    ..aOS(8, _omitFieldNames ? '' : 'signingKeyId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  GroupDeviceKeysBundle clone() => GroupDeviceKeysBundle()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  GroupDeviceKeysBundle copyWith(void Function(GroupDeviceKeysBundle) updates) => super.copyWith((message) => updates(message as GroupDeviceKeysBundle)) as GroupDeviceKeysBundle;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GroupDeviceKeysBundle create() => GroupDeviceKeysBundle._();
  GroupDeviceKeysBundle createEmptyInstance() => create();
  static $pb.PbList<GroupDeviceKeysBundle> createRepeated() => $pb.PbList<GroupDeviceKeysBundle>();
  @$core.pragma('dart2js:noInline')
  static GroupDeviceKeysBundle getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GroupDeviceKeysBundle>(create);
  static GroupDeviceKeysBundle? _defaultInstance;

  @$pb.TagNumber(1)
  $1.GroupType get groupType => $_getN(0);
  @$pb.TagNumber(1)
  set groupType($1.GroupType v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasGroupType() => $_has(0);
  @$pb.TagNumber(1)
  void clearGroupType() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get groupId => $_getSZ(1);
  @$pb.TagNumber(2)
  set groupId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasGroupId() => $_has(1);
  @$pb.TagNumber(2)
  void clearGroupId() => clearField(2);

  @$pb.TagNumber(3)
  $core.List<DeviceKeyEntry> get devices => $_getList(2);

  @$pb.TagNumber(4)
  $6.Timestamp get issuedAt => $_getN(3);
  @$pb.TagNumber(4)
  set issuedAt($6.Timestamp v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasIssuedAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearIssuedAt() => clearField(4);
  @$pb.TagNumber(4)
  $6.Timestamp ensureIssuedAt() => $_ensure(3);

  @$pb.TagNumber(5)
  $6.Timestamp get expiresAt => $_getN(4);
  @$pb.TagNumber(5)
  set expiresAt($6.Timestamp v) { setField(5, v); }
  @$pb.TagNumber(5)
  $core.bool hasExpiresAt() => $_has(4);
  @$pb.TagNumber(5)
  void clearExpiresAt() => clearField(5);
  @$pb.TagNumber(5)
  $6.Timestamp ensureExpiresAt() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.List<$core.int> get payload => $_getN(5);
  @$pb.TagNumber(6)
  set payload($core.List<$core.int> v) { $_setBytes(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasPayload() => $_has(5);
  @$pb.TagNumber(6)
  void clearPayload() => clearField(6);

  @$pb.TagNumber(7)
  $core.List<$core.int> get serverSignatureEd25519 => $_getN(6);
  @$pb.TagNumber(7)
  set serverSignatureEd25519($core.List<$core.int> v) { $_setBytes(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasServerSignatureEd25519() => $_has(6);
  @$pb.TagNumber(7)
  void clearServerSignatureEd25519() => clearField(7);

  @$pb.TagNumber(8)
  $core.String get signingKeyId => $_getSZ(7);
  @$pb.TagNumber(8)
  set signingKeyId($core.String v) { $_setString(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasSigningKeyId() => $_has(7);
  @$pb.TagNumber(8)
  void clearSigningKeyId() => clearField(8);
}

/// Published P2P network endpoint for a device.
class PeerEndpoint extends $pb.GeneratedMessage {
  factory PeerEndpoint({
    $core.String? deviceId,
    $core.String? userId,
    $core.String? appId,
    $core.Iterable<$core.String>? addresses,
    $core.Iterable<$core.String>? capabilities,
    $core.Map<$core.String, $core.String>? metadata,
    $6.Timestamp? updatedAt,
    $6.Timestamp? expiresAt,
  }) {
    final $result = create();
    if (deviceId != null) {
      $result.deviceId = deviceId;
    }
    if (userId != null) {
      $result.userId = userId;
    }
    if (appId != null) {
      $result.appId = appId;
    }
    if (addresses != null) {
      $result.addresses.addAll(addresses);
    }
    if (capabilities != null) {
      $result.capabilities.addAll(capabilities);
    }
    if (metadata != null) {
      $result.metadata.addAll(metadata);
    }
    if (updatedAt != null) {
      $result.updatedAt = updatedAt;
    }
    if (expiresAt != null) {
      $result.expiresAt = expiresAt;
    }
    return $result;
  }
  PeerEndpoint._() : super();
  factory PeerEndpoint.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PeerEndpoint.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PeerEndpoint', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'deviceId')
    ..aOS(2, _omitFieldNames ? '' : 'userId')
    ..aOS(3, _omitFieldNames ? '' : 'appId')
    ..pPS(4, _omitFieldNames ? '' : 'addresses')
    ..pPS(5, _omitFieldNames ? '' : 'capabilities')
    ..m<$core.String, $core.String>(6, _omitFieldNames ? '' : 'metadata', entryClassName: 'PeerEndpoint.MetadataEntry', keyFieldType: $pb.PbFieldType.OS, valueFieldType: $pb.PbFieldType.OS, packageName: const $pb.PackageName('oxwald.id.v1'))
    ..aOM<$6.Timestamp>(7, _omitFieldNames ? '' : 'updatedAt', subBuilder: $6.Timestamp.create)
    ..aOM<$6.Timestamp>(8, _omitFieldNames ? '' : 'expiresAt', subBuilder: $6.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PeerEndpoint clone() => PeerEndpoint()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PeerEndpoint copyWith(void Function(PeerEndpoint) updates) => super.copyWith((message) => updates(message as PeerEndpoint)) as PeerEndpoint;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PeerEndpoint create() => PeerEndpoint._();
  PeerEndpoint createEmptyInstance() => create();
  static $pb.PbList<PeerEndpoint> createRepeated() => $pb.PbList<PeerEndpoint>();
  @$core.pragma('dart2js:noInline')
  static PeerEndpoint getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PeerEndpoint>(create);
  static PeerEndpoint? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get deviceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set deviceId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get userId => $_getSZ(1);
  @$pb.TagNumber(2)
  set userId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get appId => $_getSZ(2);
  @$pb.TagNumber(3)
  set appId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasAppId() => $_has(2);
  @$pb.TagNumber(3)
  void clearAppId() => clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.String> get addresses => $_getList(3);

  @$pb.TagNumber(5)
  $core.List<$core.String> get capabilities => $_getList(4);

  @$pb.TagNumber(6)
  $core.Map<$core.String, $core.String> get metadata => $_getMap(5);

  @$pb.TagNumber(7)
  $6.Timestamp get updatedAt => $_getN(6);
  @$pb.TagNumber(7)
  set updatedAt($6.Timestamp v) { setField(7, v); }
  @$pb.TagNumber(7)
  $core.bool hasUpdatedAt() => $_has(6);
  @$pb.TagNumber(7)
  void clearUpdatedAt() => clearField(7);
  @$pb.TagNumber(7)
  $6.Timestamp ensureUpdatedAt() => $_ensure(6);

  @$pb.TagNumber(8)
  $6.Timestamp get expiresAt => $_getN(7);
  @$pb.TagNumber(8)
  set expiresAt($6.Timestamp v) { setField(8, v); }
  @$pb.TagNumber(8)
  $core.bool hasExpiresAt() => $_has(7);
  @$pb.TagNumber(8)
  void clearExpiresAt() => clearField(8);
  @$pb.TagNumber(8)
  $6.Timestamp ensureExpiresAt() => $_ensure(7);
}

/// Presence update emitted on the P2P discovery stream.
class PeerEvent extends $pb.GeneratedMessage {
  factory PeerEvent({
    PeerEventType? type,
    PeerEndpoint? peer,
    $6.Timestamp? occurredAt,
  }) {
    final $result = create();
    if (type != null) {
      $result.type = type;
    }
    if (peer != null) {
      $result.peer = peer;
    }
    if (occurredAt != null) {
      $result.occurredAt = occurredAt;
    }
    return $result;
  }
  PeerEvent._() : super();
  factory PeerEvent.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PeerEvent.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PeerEvent', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..e<PeerEventType>(1, _omitFieldNames ? '' : 'type', $pb.PbFieldType.OE, defaultOrMaker: PeerEventType.PEER_EVENT_TYPE_UNSPECIFIED, valueOf: PeerEventType.valueOf, enumValues: PeerEventType.values)
    ..aOM<PeerEndpoint>(2, _omitFieldNames ? '' : 'peer', subBuilder: PeerEndpoint.create)
    ..aOM<$6.Timestamp>(3, _omitFieldNames ? '' : 'occurredAt', subBuilder: $6.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PeerEvent clone() => PeerEvent()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PeerEvent copyWith(void Function(PeerEvent) updates) => super.copyWith((message) => updates(message as PeerEvent)) as PeerEvent;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PeerEvent create() => PeerEvent._();
  PeerEvent createEmptyInstance() => create();
  static $pb.PbList<PeerEvent> createRepeated() => $pb.PbList<PeerEvent>();
  @$core.pragma('dart2js:noInline')
  static PeerEvent getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PeerEvent>(create);
  static PeerEvent? _defaultInstance;

  @$pb.TagNumber(1)
  PeerEventType get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(PeerEventType v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => clearField(1);

  @$pb.TagNumber(2)
  PeerEndpoint get peer => $_getN(1);
  @$pb.TagNumber(2)
  set peer(PeerEndpoint v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasPeer() => $_has(1);
  @$pb.TagNumber(2)
  void clearPeer() => clearField(2);
  @$pb.TagNumber(2)
  PeerEndpoint ensurePeer() => $_ensure(1);

  @$pb.TagNumber(3)
  $6.Timestamp get occurredAt => $_getN(2);
  @$pb.TagNumber(3)
  set occurredAt($6.Timestamp v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasOccurredAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearOccurredAt() => clearField(3);
  @$pb.TagNumber(3)
  $6.Timestamp ensureOccurredAt() => $_ensure(2);
}

class RegisterDeviceRequest extends $pb.GeneratedMessage {
  factory RegisterDeviceRequest({
    $core.String? name,
    DevicePlatform? platform,
    $core.List<$core.int>? ed25519Pub,
    $core.List<$core.int>? x25519Pub,
    $core.Iterable<$core.String>? capabilities,
    $core.Iterable<$core.String>? lanEndpoints,
  }) {
    final $result = create();
    if (name != null) {
      $result.name = name;
    }
    if (platform != null) {
      $result.platform = platform;
    }
    if (ed25519Pub != null) {
      $result.ed25519Pub = ed25519Pub;
    }
    if (x25519Pub != null) {
      $result.x25519Pub = x25519Pub;
    }
    if (capabilities != null) {
      $result.capabilities.addAll(capabilities);
    }
    if (lanEndpoints != null) {
      $result.lanEndpoints.addAll(lanEndpoints);
    }
    return $result;
  }
  RegisterDeviceRequest._() : super();
  factory RegisterDeviceRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RegisterDeviceRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RegisterDeviceRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..e<DevicePlatform>(2, _omitFieldNames ? '' : 'platform', $pb.PbFieldType.OE, defaultOrMaker: DevicePlatform.DEVICE_PLATFORM_UNSPECIFIED, valueOf: DevicePlatform.valueOf, enumValues: DevicePlatform.values)
    ..a<$core.List<$core.int>>(3, _omitFieldNames ? '' : 'ed25519Pub', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(4, _omitFieldNames ? '' : 'x25519Pub', $pb.PbFieldType.OY)
    ..pPS(5, _omitFieldNames ? '' : 'capabilities')
    ..pPS(6, _omitFieldNames ? '' : 'lanEndpoints')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RegisterDeviceRequest clone() => RegisterDeviceRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RegisterDeviceRequest copyWith(void Function(RegisterDeviceRequest) updates) => super.copyWith((message) => updates(message as RegisterDeviceRequest)) as RegisterDeviceRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RegisterDeviceRequest create() => RegisterDeviceRequest._();
  RegisterDeviceRequest createEmptyInstance() => create();
  static $pb.PbList<RegisterDeviceRequest> createRepeated() => $pb.PbList<RegisterDeviceRequest>();
  @$core.pragma('dart2js:noInline')
  static RegisterDeviceRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RegisterDeviceRequest>(create);
  static RegisterDeviceRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => clearField(1);

  @$pb.TagNumber(2)
  DevicePlatform get platform => $_getN(1);
  @$pb.TagNumber(2)
  set platform(DevicePlatform v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasPlatform() => $_has(1);
  @$pb.TagNumber(2)
  void clearPlatform() => clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get ed25519Pub => $_getN(2);
  @$pb.TagNumber(3)
  set ed25519Pub($core.List<$core.int> v) { $_setBytes(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasEd25519Pub() => $_has(2);
  @$pb.TagNumber(3)
  void clearEd25519Pub() => clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get x25519Pub => $_getN(3);
  @$pb.TagNumber(4)
  set x25519Pub($core.List<$core.int> v) { $_setBytes(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasX25519Pub() => $_has(3);
  @$pb.TagNumber(4)
  void clearX25519Pub() => clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.String> get capabilities => $_getList(4);

  @$pb.TagNumber(6)
  $core.List<$core.String> get lanEndpoints => $_getList(5);
}

class RegisterDeviceResponse extends $pb.GeneratedMessage {
  factory RegisterDeviceResponse({
    Device? device,
  }) {
    final $result = create();
    if (device != null) {
      $result.device = device;
    }
    return $result;
  }
  RegisterDeviceResponse._() : super();
  factory RegisterDeviceResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RegisterDeviceResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RegisterDeviceResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOM<Device>(1, _omitFieldNames ? '' : 'device', subBuilder: Device.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RegisterDeviceResponse clone() => RegisterDeviceResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RegisterDeviceResponse copyWith(void Function(RegisterDeviceResponse) updates) => super.copyWith((message) => updates(message as RegisterDeviceResponse)) as RegisterDeviceResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RegisterDeviceResponse create() => RegisterDeviceResponse._();
  RegisterDeviceResponse createEmptyInstance() => create();
  static $pb.PbList<RegisterDeviceResponse> createRepeated() => $pb.PbList<RegisterDeviceResponse>();
  @$core.pragma('dart2js:noInline')
  static RegisterDeviceResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RegisterDeviceResponse>(create);
  static RegisterDeviceResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Device get device => $_getN(0);
  @$pb.TagNumber(1)
  set device(Device v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasDevice() => $_has(0);
  @$pb.TagNumber(1)
  void clearDevice() => clearField(1);
  @$pb.TagNumber(1)
  Device ensureDevice() => $_ensure(0);
}

class UpdateDeviceHeartbeatRequest extends $pb.GeneratedMessage {
  factory UpdateDeviceHeartbeatRequest({
    $core.String? deviceId,
    $core.Iterable<$core.String>? capabilities,
    $core.Iterable<$core.String>? lanEndpoints,
  }) {
    final $result = create();
    if (deviceId != null) {
      $result.deviceId = deviceId;
    }
    if (capabilities != null) {
      $result.capabilities.addAll(capabilities);
    }
    if (lanEndpoints != null) {
      $result.lanEndpoints.addAll(lanEndpoints);
    }
    return $result;
  }
  UpdateDeviceHeartbeatRequest._() : super();
  factory UpdateDeviceHeartbeatRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UpdateDeviceHeartbeatRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UpdateDeviceHeartbeatRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'deviceId')
    ..pPS(2, _omitFieldNames ? '' : 'capabilities')
    ..pPS(3, _omitFieldNames ? '' : 'lanEndpoints')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UpdateDeviceHeartbeatRequest clone() => UpdateDeviceHeartbeatRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UpdateDeviceHeartbeatRequest copyWith(void Function(UpdateDeviceHeartbeatRequest) updates) => super.copyWith((message) => updates(message as UpdateDeviceHeartbeatRequest)) as UpdateDeviceHeartbeatRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateDeviceHeartbeatRequest create() => UpdateDeviceHeartbeatRequest._();
  UpdateDeviceHeartbeatRequest createEmptyInstance() => create();
  static $pb.PbList<UpdateDeviceHeartbeatRequest> createRepeated() => $pb.PbList<UpdateDeviceHeartbeatRequest>();
  @$core.pragma('dart2js:noInline')
  static UpdateDeviceHeartbeatRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdateDeviceHeartbeatRequest>(create);
  static UpdateDeviceHeartbeatRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get deviceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set deviceId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.String> get capabilities => $_getList(1);

  @$pb.TagNumber(3)
  $core.List<$core.String> get lanEndpoints => $_getList(2);
}

class UpdateDeviceHeartbeatResponse extends $pb.GeneratedMessage {
  factory UpdateDeviceHeartbeatResponse({
    $6.Timestamp? lastSeenAt,
  }) {
    final $result = create();
    if (lastSeenAt != null) {
      $result.lastSeenAt = lastSeenAt;
    }
    return $result;
  }
  UpdateDeviceHeartbeatResponse._() : super();
  factory UpdateDeviceHeartbeatResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UpdateDeviceHeartbeatResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UpdateDeviceHeartbeatResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOM<$6.Timestamp>(1, _omitFieldNames ? '' : 'lastSeenAt', subBuilder: $6.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UpdateDeviceHeartbeatResponse clone() => UpdateDeviceHeartbeatResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UpdateDeviceHeartbeatResponse copyWith(void Function(UpdateDeviceHeartbeatResponse) updates) => super.copyWith((message) => updates(message as UpdateDeviceHeartbeatResponse)) as UpdateDeviceHeartbeatResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateDeviceHeartbeatResponse create() => UpdateDeviceHeartbeatResponse._();
  UpdateDeviceHeartbeatResponse createEmptyInstance() => create();
  static $pb.PbList<UpdateDeviceHeartbeatResponse> createRepeated() => $pb.PbList<UpdateDeviceHeartbeatResponse>();
  @$core.pragma('dart2js:noInline')
  static UpdateDeviceHeartbeatResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdateDeviceHeartbeatResponse>(create);
  static UpdateDeviceHeartbeatResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $6.Timestamp get lastSeenAt => $_getN(0);
  @$pb.TagNumber(1)
  set lastSeenAt($6.Timestamp v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasLastSeenAt() => $_has(0);
  @$pb.TagNumber(1)
  void clearLastSeenAt() => clearField(1);
  @$pb.TagNumber(1)
  $6.Timestamp ensureLastSeenAt() => $_ensure(0);
}

class ListMyDevicesRequest extends $pb.GeneratedMessage {
  factory ListMyDevicesRequest({
    $core.bool? includeRevoked,
  }) {
    final $result = create();
    if (includeRevoked != null) {
      $result.includeRevoked = includeRevoked;
    }
    return $result;
  }
  ListMyDevicesRequest._() : super();
  factory ListMyDevicesRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ListMyDevicesRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListMyDevicesRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'includeRevoked')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ListMyDevicesRequest clone() => ListMyDevicesRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ListMyDevicesRequest copyWith(void Function(ListMyDevicesRequest) updates) => super.copyWith((message) => updates(message as ListMyDevicesRequest)) as ListMyDevicesRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListMyDevicesRequest create() => ListMyDevicesRequest._();
  ListMyDevicesRequest createEmptyInstance() => create();
  static $pb.PbList<ListMyDevicesRequest> createRepeated() => $pb.PbList<ListMyDevicesRequest>();
  @$core.pragma('dart2js:noInline')
  static ListMyDevicesRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListMyDevicesRequest>(create);
  static ListMyDevicesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get includeRevoked => $_getBF(0);
  @$pb.TagNumber(1)
  set includeRevoked($core.bool v) { $_setBool(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasIncludeRevoked() => $_has(0);
  @$pb.TagNumber(1)
  void clearIncludeRevoked() => clearField(1);
}

class ListMyDevicesResponse extends $pb.GeneratedMessage {
  factory ListMyDevicesResponse({
    $core.Iterable<Device>? devices,
  }) {
    final $result = create();
    if (devices != null) {
      $result.devices.addAll(devices);
    }
    return $result;
  }
  ListMyDevicesResponse._() : super();
  factory ListMyDevicesResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ListMyDevicesResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListMyDevicesResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..pc<Device>(1, _omitFieldNames ? '' : 'devices', $pb.PbFieldType.PM, subBuilder: Device.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ListMyDevicesResponse clone() => ListMyDevicesResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ListMyDevicesResponse copyWith(void Function(ListMyDevicesResponse) updates) => super.copyWith((message) => updates(message as ListMyDevicesResponse)) as ListMyDevicesResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListMyDevicesResponse create() => ListMyDevicesResponse._();
  ListMyDevicesResponse createEmptyInstance() => create();
  static $pb.PbList<ListMyDevicesResponse> createRepeated() => $pb.PbList<ListMyDevicesResponse>();
  @$core.pragma('dart2js:noInline')
  static ListMyDevicesResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListMyDevicesResponse>(create);
  static ListMyDevicesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<Device> get devices => $_getList(0);
}

class RevokeDeviceRequest extends $pb.GeneratedMessage {
  factory RevokeDeviceRequest({
    $core.String? deviceId,
    $core.String? reason,
  }) {
    final $result = create();
    if (deviceId != null) {
      $result.deviceId = deviceId;
    }
    if (reason != null) {
      $result.reason = reason;
    }
    return $result;
  }
  RevokeDeviceRequest._() : super();
  factory RevokeDeviceRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RevokeDeviceRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RevokeDeviceRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'deviceId')
    ..aOS(2, _omitFieldNames ? '' : 'reason')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RevokeDeviceRequest clone() => RevokeDeviceRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RevokeDeviceRequest copyWith(void Function(RevokeDeviceRequest) updates) => super.copyWith((message) => updates(message as RevokeDeviceRequest)) as RevokeDeviceRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RevokeDeviceRequest create() => RevokeDeviceRequest._();
  RevokeDeviceRequest createEmptyInstance() => create();
  static $pb.PbList<RevokeDeviceRequest> createRepeated() => $pb.PbList<RevokeDeviceRequest>();
  @$core.pragma('dart2js:noInline')
  static RevokeDeviceRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RevokeDeviceRequest>(create);
  static RevokeDeviceRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get deviceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set deviceId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get reason => $_getSZ(1);
  @$pb.TagNumber(2)
  set reason($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasReason() => $_has(1);
  @$pb.TagNumber(2)
  void clearReason() => clearField(2);
}

class RevokeDeviceResponse extends $pb.GeneratedMessage {
  factory RevokeDeviceResponse({
    $6.Timestamp? revokedAt,
  }) {
    final $result = create();
    if (revokedAt != null) {
      $result.revokedAt = revokedAt;
    }
    return $result;
  }
  RevokeDeviceResponse._() : super();
  factory RevokeDeviceResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RevokeDeviceResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RevokeDeviceResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOM<$6.Timestamp>(1, _omitFieldNames ? '' : 'revokedAt', subBuilder: $6.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RevokeDeviceResponse clone() => RevokeDeviceResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RevokeDeviceResponse copyWith(void Function(RevokeDeviceResponse) updates) => super.copyWith((message) => updates(message as RevokeDeviceResponse)) as RevokeDeviceResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RevokeDeviceResponse create() => RevokeDeviceResponse._();
  RevokeDeviceResponse createEmptyInstance() => create();
  static $pb.PbList<RevokeDeviceResponse> createRepeated() => $pb.PbList<RevokeDeviceResponse>();
  @$core.pragma('dart2js:noInline')
  static RevokeDeviceResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RevokeDeviceResponse>(create);
  static RevokeDeviceResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $6.Timestamp get revokedAt => $_getN(0);
  @$pb.TagNumber(1)
  set revokedAt($6.Timestamp v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasRevokedAt() => $_has(0);
  @$pb.TagNumber(1)
  void clearRevokedAt() => clearField(1);
  @$pb.TagNumber(1)
  $6.Timestamp ensureRevokedAt() => $_ensure(0);
}

class ListGroupDeviceKeysRequest extends $pb.GeneratedMessage {
  factory ListGroupDeviceKeysRequest({
    $1.GroupType? groupType,
    $core.String? groupId,
  }) {
    final $result = create();
    if (groupType != null) {
      $result.groupType = groupType;
    }
    if (groupId != null) {
      $result.groupId = groupId;
    }
    return $result;
  }
  ListGroupDeviceKeysRequest._() : super();
  factory ListGroupDeviceKeysRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ListGroupDeviceKeysRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListGroupDeviceKeysRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..e<$1.GroupType>(1, _omitFieldNames ? '' : 'groupType', $pb.PbFieldType.OE, defaultOrMaker: $1.GroupType.GROUP_TYPE_UNSPECIFIED, valueOf: $1.GroupType.valueOf, enumValues: $1.GroupType.values)
    ..aOS(2, _omitFieldNames ? '' : 'groupId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ListGroupDeviceKeysRequest clone() => ListGroupDeviceKeysRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ListGroupDeviceKeysRequest copyWith(void Function(ListGroupDeviceKeysRequest) updates) => super.copyWith((message) => updates(message as ListGroupDeviceKeysRequest)) as ListGroupDeviceKeysRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListGroupDeviceKeysRequest create() => ListGroupDeviceKeysRequest._();
  ListGroupDeviceKeysRequest createEmptyInstance() => create();
  static $pb.PbList<ListGroupDeviceKeysRequest> createRepeated() => $pb.PbList<ListGroupDeviceKeysRequest>();
  @$core.pragma('dart2js:noInline')
  static ListGroupDeviceKeysRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListGroupDeviceKeysRequest>(create);
  static ListGroupDeviceKeysRequest? _defaultInstance;

  /// Leave unspecified and group_id empty to query the caller's own devices.
  @$pb.TagNumber(1)
  $1.GroupType get groupType => $_getN(0);
  @$pb.TagNumber(1)
  set groupType($1.GroupType v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasGroupType() => $_has(0);
  @$pb.TagNumber(1)
  void clearGroupType() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get groupId => $_getSZ(1);
  @$pb.TagNumber(2)
  set groupId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasGroupId() => $_has(1);
  @$pb.TagNumber(2)
  void clearGroupId() => clearField(2);
}

class ListGroupDeviceKeysResponse extends $pb.GeneratedMessage {
  factory ListGroupDeviceKeysResponse({
    GroupDeviceKeysBundle? bundle,
  }) {
    final $result = create();
    if (bundle != null) {
      $result.bundle = bundle;
    }
    return $result;
  }
  ListGroupDeviceKeysResponse._() : super();
  factory ListGroupDeviceKeysResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ListGroupDeviceKeysResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListGroupDeviceKeysResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOM<GroupDeviceKeysBundle>(1, _omitFieldNames ? '' : 'bundle', subBuilder: GroupDeviceKeysBundle.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ListGroupDeviceKeysResponse clone() => ListGroupDeviceKeysResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ListGroupDeviceKeysResponse copyWith(void Function(ListGroupDeviceKeysResponse) updates) => super.copyWith((message) => updates(message as ListGroupDeviceKeysResponse)) as ListGroupDeviceKeysResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListGroupDeviceKeysResponse create() => ListGroupDeviceKeysResponse._();
  ListGroupDeviceKeysResponse createEmptyInstance() => create();
  static $pb.PbList<ListGroupDeviceKeysResponse> createRepeated() => $pb.PbList<ListGroupDeviceKeysResponse>();
  @$core.pragma('dart2js:noInline')
  static ListGroupDeviceKeysResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListGroupDeviceKeysResponse>(create);
  static ListGroupDeviceKeysResponse? _defaultInstance;

  @$pb.TagNumber(1)
  GroupDeviceKeysBundle get bundle => $_getN(0);
  @$pb.TagNumber(1)
  set bundle(GroupDeviceKeysBundle v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasBundle() => $_has(0);
  @$pb.TagNumber(1)
  void clearBundle() => clearField(1);
  @$pb.TagNumber(1)
  GroupDeviceKeysBundle ensureBundle() => $_ensure(0);
}

class PublishP2PEndpointRequest extends $pb.GeneratedMessage {
  factory PublishP2PEndpointRequest({
    $core.String? deviceId,
    $core.String? appId,
    $core.Iterable<$core.String>? addresses,
    $core.Iterable<$core.String>? capabilities,
    $core.Map<$core.String, $core.String>? metadata,
    $core.int? ttlSec,
  }) {
    final $result = create();
    if (deviceId != null) {
      $result.deviceId = deviceId;
    }
    if (appId != null) {
      $result.appId = appId;
    }
    if (addresses != null) {
      $result.addresses.addAll(addresses);
    }
    if (capabilities != null) {
      $result.capabilities.addAll(capabilities);
    }
    if (metadata != null) {
      $result.metadata.addAll(metadata);
    }
    if (ttlSec != null) {
      $result.ttlSec = ttlSec;
    }
    return $result;
  }
  PublishP2PEndpointRequest._() : super();
  factory PublishP2PEndpointRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PublishP2PEndpointRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PublishP2PEndpointRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'deviceId')
    ..aOS(2, _omitFieldNames ? '' : 'appId')
    ..pPS(3, _omitFieldNames ? '' : 'addresses')
    ..pPS(4, _omitFieldNames ? '' : 'capabilities')
    ..m<$core.String, $core.String>(5, _omitFieldNames ? '' : 'metadata', entryClassName: 'PublishP2PEndpointRequest.MetadataEntry', keyFieldType: $pb.PbFieldType.OS, valueFieldType: $pb.PbFieldType.OS, packageName: const $pb.PackageName('oxwald.id.v1'))
    ..a<$core.int>(6, _omitFieldNames ? '' : 'ttlSec', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PublishP2PEndpointRequest clone() => PublishP2PEndpointRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PublishP2PEndpointRequest copyWith(void Function(PublishP2PEndpointRequest) updates) => super.copyWith((message) => updates(message as PublishP2PEndpointRequest)) as PublishP2PEndpointRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PublishP2PEndpointRequest create() => PublishP2PEndpointRequest._();
  PublishP2PEndpointRequest createEmptyInstance() => create();
  static $pb.PbList<PublishP2PEndpointRequest> createRepeated() => $pb.PbList<PublishP2PEndpointRequest>();
  @$core.pragma('dart2js:noInline')
  static PublishP2PEndpointRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PublishP2PEndpointRequest>(create);
  static PublishP2PEndpointRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get deviceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set deviceId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get appId => $_getSZ(1);
  @$pb.TagNumber(2)
  set appId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasAppId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAppId() => clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.String> get addresses => $_getList(2);

  @$pb.TagNumber(4)
  $core.List<$core.String> get capabilities => $_getList(3);

  @$pb.TagNumber(5)
  $core.Map<$core.String, $core.String> get metadata => $_getMap(4);

  @$pb.TagNumber(6)
  $core.int get ttlSec => $_getIZ(5);
  @$pb.TagNumber(6)
  set ttlSec($core.int v) { $_setUnsignedInt32(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasTtlSec() => $_has(5);
  @$pb.TagNumber(6)
  void clearTtlSec() => clearField(6);
}

class PublishP2PEndpointResponse extends $pb.GeneratedMessage {
  factory PublishP2PEndpointResponse({
    PeerEndpoint? endpoint,
  }) {
    final $result = create();
    if (endpoint != null) {
      $result.endpoint = endpoint;
    }
    return $result;
  }
  PublishP2PEndpointResponse._() : super();
  factory PublishP2PEndpointResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PublishP2PEndpointResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PublishP2PEndpointResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOM<PeerEndpoint>(1, _omitFieldNames ? '' : 'endpoint', subBuilder: PeerEndpoint.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PublishP2PEndpointResponse clone() => PublishP2PEndpointResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PublishP2PEndpointResponse copyWith(void Function(PublishP2PEndpointResponse) updates) => super.copyWith((message) => updates(message as PublishP2PEndpointResponse)) as PublishP2PEndpointResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PublishP2PEndpointResponse create() => PublishP2PEndpointResponse._();
  PublishP2PEndpointResponse createEmptyInstance() => create();
  static $pb.PbList<PublishP2PEndpointResponse> createRepeated() => $pb.PbList<PublishP2PEndpointResponse>();
  @$core.pragma('dart2js:noInline')
  static PublishP2PEndpointResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PublishP2PEndpointResponse>(create);
  static PublishP2PEndpointResponse? _defaultInstance;

  @$pb.TagNumber(1)
  PeerEndpoint get endpoint => $_getN(0);
  @$pb.TagNumber(1)
  set endpoint(PeerEndpoint v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasEndpoint() => $_has(0);
  @$pb.TagNumber(1)
  void clearEndpoint() => clearField(1);
  @$pb.TagNumber(1)
  PeerEndpoint ensureEndpoint() => $_ensure(0);
}

class WatchGroupPeersRequest extends $pb.GeneratedMessage {
  factory WatchGroupPeersRequest({
    $1.GroupType? groupType,
    $core.String? groupId,
    $core.String? appId,
  }) {
    final $result = create();
    if (groupType != null) {
      $result.groupType = groupType;
    }
    if (groupId != null) {
      $result.groupId = groupId;
    }
    if (appId != null) {
      $result.appId = appId;
    }
    return $result;
  }
  WatchGroupPeersRequest._() : super();
  factory WatchGroupPeersRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory WatchGroupPeersRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WatchGroupPeersRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..e<$1.GroupType>(1, _omitFieldNames ? '' : 'groupType', $pb.PbFieldType.OE, defaultOrMaker: $1.GroupType.GROUP_TYPE_UNSPECIFIED, valueOf: $1.GroupType.valueOf, enumValues: $1.GroupType.values)
    ..aOS(2, _omitFieldNames ? '' : 'groupId')
    ..aOS(3, _omitFieldNames ? '' : 'appId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  WatchGroupPeersRequest clone() => WatchGroupPeersRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  WatchGroupPeersRequest copyWith(void Function(WatchGroupPeersRequest) updates) => super.copyWith((message) => updates(message as WatchGroupPeersRequest)) as WatchGroupPeersRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static WatchGroupPeersRequest create() => WatchGroupPeersRequest._();
  WatchGroupPeersRequest createEmptyInstance() => create();
  static $pb.PbList<WatchGroupPeersRequest> createRepeated() => $pb.PbList<WatchGroupPeersRequest>();
  @$core.pragma('dart2js:noInline')
  static WatchGroupPeersRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WatchGroupPeersRequest>(create);
  static WatchGroupPeersRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $1.GroupType get groupType => $_getN(0);
  @$pb.TagNumber(1)
  set groupType($1.GroupType v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasGroupType() => $_has(0);
  @$pb.TagNumber(1)
  void clearGroupType() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get groupId => $_getSZ(1);
  @$pb.TagNumber(2)
  set groupId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasGroupId() => $_has(1);
  @$pb.TagNumber(2)
  void clearGroupId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get appId => $_getSZ(2);
  @$pb.TagNumber(3)
  set appId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasAppId() => $_has(2);
  @$pb.TagNumber(3)
  void clearAppId() => clearField(3);
}

class WatchGroupPeersResponse extends $pb.GeneratedMessage {
  factory WatchGroupPeersResponse({
    PeerEvent? event,
  }) {
    final $result = create();
    if (event != null) {
      $result.event = event;
    }
    return $result;
  }
  WatchGroupPeersResponse._() : super();
  factory WatchGroupPeersResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory WatchGroupPeersResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WatchGroupPeersResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOM<PeerEvent>(1, _omitFieldNames ? '' : 'event', subBuilder: PeerEvent.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  WatchGroupPeersResponse clone() => WatchGroupPeersResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  WatchGroupPeersResponse copyWith(void Function(WatchGroupPeersResponse) updates) => super.copyWith((message) => updates(message as WatchGroupPeersResponse)) as WatchGroupPeersResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static WatchGroupPeersResponse create() => WatchGroupPeersResponse._();
  WatchGroupPeersResponse createEmptyInstance() => create();
  static $pb.PbList<WatchGroupPeersResponse> createRepeated() => $pb.PbList<WatchGroupPeersResponse>();
  @$core.pragma('dart2js:noInline')
  static WatchGroupPeersResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WatchGroupPeersResponse>(create);
  static WatchGroupPeersResponse? _defaultInstance;

  @$pb.TagNumber(1)
  PeerEvent get event => $_getN(0);
  @$pb.TagNumber(1)
  set event(PeerEvent v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasEvent() => $_has(0);
  @$pb.TagNumber(1)
  void clearEvent() => clearField(1);
  @$pb.TagNumber(1)
  PeerEvent ensureEvent() => $_ensure(0);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
