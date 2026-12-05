//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/devices.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use devicePlatformDescriptor instead')
const DevicePlatform$json = {
  '1': 'DevicePlatform',
  '2': [
    {'1': 'DEVICE_PLATFORM_UNSPECIFIED', '2': 0},
    {'1': 'DEVICE_PLATFORM_ANDROID', '2': 1},
    {'1': 'DEVICE_PLATFORM_LINUX', '2': 2},
    {'1': 'DEVICE_PLATFORM_WINDOWS', '2': 3},
    {'1': 'DEVICE_PLATFORM_MACOS', '2': 4},
    {'1': 'DEVICE_PLATFORM_SERVER_WORKER', '2': 5},
    {'1': 'DEVICE_PLATFORM_WEB', '2': 6},
  ],
};

/// Descriptor for `DevicePlatform`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List devicePlatformDescriptor = $convert.base64Decode(
    'Cg5EZXZpY2VQbGF0Zm9ybRIfChtERVZJQ0VfUExBVEZPUk1fVU5TUEVDSUZJRUQQABIbChdERV'
    'ZJQ0VfUExBVEZPUk1fQU5EUk9JRBABEhkKFURFVklDRV9QTEFURk9STV9MSU5VWBACEhsKF0RF'
    'VklDRV9QTEFURk9STV9XSU5ET1dTEAMSGQoVREVWSUNFX1BMQVRGT1JNX01BQ09TEAQSIQodRE'
    'VWSUNFX1BMQVRGT1JNX1NFUlZFUl9XT1JLRVIQBRIXChNERVZJQ0VfUExBVEZPUk1fV0VCEAY=');

@$core.Deprecated('Use peerEventTypeDescriptor instead')
const PeerEventType$json = {
  '1': 'PeerEventType',
  '2': [
    {'1': 'PEER_EVENT_TYPE_UNSPECIFIED', '2': 0},
    {'1': 'PEER_EVENT_TYPE_ONLINE', '2': 1},
    {'1': 'PEER_EVENT_TYPE_UPDATED', '2': 2},
    {'1': 'PEER_EVENT_TYPE_OFFLINE', '2': 3},
  ],
};

/// Descriptor for `PeerEventType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List peerEventTypeDescriptor = $convert.base64Decode(
    'Cg1QZWVyRXZlbnRUeXBlEh8KG1BFRVJfRVZFTlRfVFlQRV9VTlNQRUNJRklFRBAAEhoKFlBFRV'
    'JfRVZFTlRfVFlQRV9PTkxJTkUQARIbChdQRUVSX0VWRU5UX1RZUEVfVVBEQVRFRBACEhsKF1BF'
    'RVJfRVZFTlRfVFlQRV9PRkZMSU5FEAM=');

@$core.Deprecated('Use deviceDescriptor instead')
const Device$json = {
  '1': 'Device',
  '2': [
    {'1': 'device_id', '3': 1, '4': 1, '5': 9, '10': 'deviceId'},
    {'1': 'user_id', '3': 2, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'platform', '3': 4, '4': 1, '5': 14, '6': '.oxwald.id.v1.DevicePlatform', '10': 'platform'},
    {'1': 'ed25519_pub', '3': 5, '4': 1, '5': 12, '10': 'ed25519Pub'},
    {'1': 'x25519_pub', '3': 6, '4': 1, '5': 12, '10': 'x25519Pub'},
    {'1': 'capabilities', '3': 7, '4': 3, '5': 9, '10': 'capabilities'},
    {'1': 'lan_endpoints', '3': 8, '4': 3, '5': 9, '10': 'lanEndpoints'},
    {'1': 'last_seen_at', '3': 9, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'lastSeenAt'},
    {'1': 'revoked_at', '3': 10, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'revokedAt'},
  ],
};

/// Descriptor for `Device`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deviceDescriptor = $convert.base64Decode(
    'CgZEZXZpY2USGwoJZGV2aWNlX2lkGAEgASgJUghkZXZpY2VJZBIXCgd1c2VyX2lkGAIgASgJUg'
    'Z1c2VySWQSEgoEbmFtZRgDIAEoCVIEbmFtZRI4CghwbGF0Zm9ybRgEIAEoDjIcLm94d2FsZC5p'
    'ZC52MS5EZXZpY2VQbGF0Zm9ybVIIcGxhdGZvcm0SHwoLZWQyNTUxOV9wdWIYBSABKAxSCmVkMj'
    'U1MTlQdWISHQoKeDI1NTE5X3B1YhgGIAEoDFIJeDI1NTE5UHViEiIKDGNhcGFiaWxpdGllcxgH'
    'IAMoCVIMY2FwYWJpbGl0aWVzEiMKDWxhbl9lbmRwb2ludHMYCCADKAlSDGxhbkVuZHBvaW50cx'
    'I8CgxsYXN0X3NlZW5fYXQYCSABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgpsYXN0'
    'U2VlbkF0EjkKCnJldm9rZWRfYXQYCiABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUg'
    'lyZXZva2VkQXQ=');

@$core.Deprecated('Use deviceKeyEntryDescriptor instead')
const DeviceKeyEntry$json = {
  '1': 'DeviceKeyEntry',
  '2': [
    {'1': 'device_id', '3': 1, '4': 1, '5': 9, '10': 'deviceId'},
    {'1': 'user_id', '3': 2, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'platform', '3': 4, '4': 1, '5': 14, '6': '.oxwald.id.v1.DevicePlatform', '10': 'platform'},
    {'1': 'ed25519_pub', '3': 5, '4': 1, '5': 12, '10': 'ed25519Pub'},
    {'1': 'x25519_pub', '3': 6, '4': 1, '5': 12, '10': 'x25519Pub'},
    {'1': 'capabilities', '3': 7, '4': 3, '5': 9, '10': 'capabilities'},
  ],
};

/// Descriptor for `DeviceKeyEntry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deviceKeyEntryDescriptor = $convert.base64Decode(
    'Cg5EZXZpY2VLZXlFbnRyeRIbCglkZXZpY2VfaWQYASABKAlSCGRldmljZUlkEhcKB3VzZXJfaW'
    'QYAiABKAlSBnVzZXJJZBISCgRuYW1lGAMgASgJUgRuYW1lEjgKCHBsYXRmb3JtGAQgASgOMhwu'
    'b3h3YWxkLmlkLnYxLkRldmljZVBsYXRmb3JtUghwbGF0Zm9ybRIfCgtlZDI1NTE5X3B1YhgFIA'
    'EoDFIKZWQyNTUxOVB1YhIdCgp4MjU1MTlfcHViGAYgASgMUgl4MjU1MTlQdWISIgoMY2FwYWJp'
    'bGl0aWVzGAcgAygJUgxjYXBhYmlsaXRpZXM=');

@$core.Deprecated('Use groupDeviceKeysBundleDescriptor instead')
const GroupDeviceKeysBundle$json = {
  '1': 'GroupDeviceKeysBundle',
  '2': [
    {'1': 'group_type', '3': 1, '4': 1, '5': 14, '6': '.oxwald.id.v1.GroupType', '10': 'groupType'},
    {'1': 'group_id', '3': 2, '4': 1, '5': 9, '10': 'groupId'},
    {'1': 'devices', '3': 3, '4': 3, '5': 11, '6': '.oxwald.id.v1.DeviceKeyEntry', '10': 'devices'},
    {'1': 'issued_at', '3': 4, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'issuedAt'},
    {'1': 'expires_at', '3': 5, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'expiresAt'},
    {'1': 'payload', '3': 6, '4': 1, '5': 12, '10': 'payload'},
    {'1': 'server_signature_ed25519', '3': 7, '4': 1, '5': 12, '10': 'serverSignatureEd25519'},
    {'1': 'signing_key_id', '3': 8, '4': 1, '5': 9, '10': 'signingKeyId'},
  ],
};

/// Descriptor for `GroupDeviceKeysBundle`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List groupDeviceKeysBundleDescriptor = $convert.base64Decode(
    'ChVHcm91cERldmljZUtleXNCdW5kbGUSNgoKZ3JvdXBfdHlwZRgBIAEoDjIXLm94d2FsZC5pZC'
    '52MS5Hcm91cFR5cGVSCWdyb3VwVHlwZRIZCghncm91cF9pZBgCIAEoCVIHZ3JvdXBJZBI2Cgdk'
    'ZXZpY2VzGAMgAygLMhwub3h3YWxkLmlkLnYxLkRldmljZUtleUVudHJ5UgdkZXZpY2VzEjcKCW'
    'lzc3VlZF9hdBgEIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCGlzc3VlZEF0EjkK'
    'CmV4cGlyZXNfYXQYBSABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUglleHBpcmVzQX'
    'QSGAoHcGF5bG9hZBgGIAEoDFIHcGF5bG9hZBI4ChhzZXJ2ZXJfc2lnbmF0dXJlX2VkMjU1MTkY'
    'ByABKAxSFnNlcnZlclNpZ25hdHVyZUVkMjU1MTkSJAoOc2lnbmluZ19rZXlfaWQYCCABKAlSDH'
    'NpZ25pbmdLZXlJZA==');

@$core.Deprecated('Use peerEndpointDescriptor instead')
const PeerEndpoint$json = {
  '1': 'PeerEndpoint',
  '2': [
    {'1': 'device_id', '3': 1, '4': 1, '5': 9, '10': 'deviceId'},
    {'1': 'user_id', '3': 2, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'app_id', '3': 3, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'addresses', '3': 4, '4': 3, '5': 9, '10': 'addresses'},
    {'1': 'capabilities', '3': 5, '4': 3, '5': 9, '10': 'capabilities'},
    {'1': 'metadata', '3': 6, '4': 3, '5': 11, '6': '.oxwald.id.v1.PeerEndpoint.MetadataEntry', '10': 'metadata'},
    {'1': 'updated_at', '3': 7, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'updatedAt'},
    {'1': 'expires_at', '3': 8, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'expiresAt'},
  ],
  '3': [PeerEndpoint_MetadataEntry$json],
};

@$core.Deprecated('Use peerEndpointDescriptor instead')
const PeerEndpoint_MetadataEntry$json = {
  '1': 'MetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `PeerEndpoint`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List peerEndpointDescriptor = $convert.base64Decode(
    'CgxQZWVyRW5kcG9pbnQSGwoJZGV2aWNlX2lkGAEgASgJUghkZXZpY2VJZBIXCgd1c2VyX2lkGA'
    'IgASgJUgZ1c2VySWQSFQoGYXBwX2lkGAMgASgJUgVhcHBJZBIcCglhZGRyZXNzZXMYBCADKAlS'
    'CWFkZHJlc3NlcxIiCgxjYXBhYmlsaXRpZXMYBSADKAlSDGNhcGFiaWxpdGllcxJECghtZXRhZG'
    'F0YRgGIAMoCzIoLm94d2FsZC5pZC52MS5QZWVyRW5kcG9pbnQuTWV0YWRhdGFFbnRyeVIIbWV0'
    'YWRhdGESOQoKdXBkYXRlZF9hdBgHIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCX'
    'VwZGF0ZWRBdBI5CgpleHBpcmVzX2F0GAggASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFt'
    'cFIJZXhwaXJlc0F0GjsKDU1ldGFkYXRhRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdW'
    'UYAiABKAlSBXZhbHVlOgI4AQ==');

@$core.Deprecated('Use peerEventDescriptor instead')
const PeerEvent$json = {
  '1': 'PeerEvent',
  '2': [
    {'1': 'type', '3': 1, '4': 1, '5': 14, '6': '.oxwald.id.v1.PeerEventType', '10': 'type'},
    {'1': 'peer', '3': 2, '4': 1, '5': 11, '6': '.oxwald.id.v1.PeerEndpoint', '10': 'peer'},
    {'1': 'occurred_at', '3': 3, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'occurredAt'},
  ],
};

/// Descriptor for `PeerEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List peerEventDescriptor = $convert.base64Decode(
    'CglQZWVyRXZlbnQSLwoEdHlwZRgBIAEoDjIbLm94d2FsZC5pZC52MS5QZWVyRXZlbnRUeXBlUg'
    'R0eXBlEi4KBHBlZXIYAiABKAsyGi5veHdhbGQuaWQudjEuUGVlckVuZHBvaW50UgRwZWVyEjsK'
    'C29jY3VycmVkX2F0GAMgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIKb2NjdXJyZW'
    'RBdA==');

@$core.Deprecated('Use registerDeviceRequestDescriptor instead')
const RegisterDeviceRequest$json = {
  '1': 'RegisterDeviceRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'platform', '3': 2, '4': 1, '5': 14, '6': '.oxwald.id.v1.DevicePlatform', '10': 'platform'},
    {'1': 'ed25519_pub', '3': 3, '4': 1, '5': 12, '10': 'ed25519Pub'},
    {'1': 'x25519_pub', '3': 4, '4': 1, '5': 12, '10': 'x25519Pub'},
    {'1': 'capabilities', '3': 5, '4': 3, '5': 9, '10': 'capabilities'},
    {'1': 'lan_endpoints', '3': 6, '4': 3, '5': 9, '10': 'lanEndpoints'},
  ],
};

/// Descriptor for `RegisterDeviceRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List registerDeviceRequestDescriptor = $convert.base64Decode(
    'ChVSZWdpc3RlckRldmljZVJlcXVlc3QSEgoEbmFtZRgBIAEoCVIEbmFtZRI4CghwbGF0Zm9ybR'
    'gCIAEoDjIcLm94d2FsZC5pZC52MS5EZXZpY2VQbGF0Zm9ybVIIcGxhdGZvcm0SHwoLZWQyNTUx'
    'OV9wdWIYAyABKAxSCmVkMjU1MTlQdWISHQoKeDI1NTE5X3B1YhgEIAEoDFIJeDI1NTE5UHViEi'
    'IKDGNhcGFiaWxpdGllcxgFIAMoCVIMY2FwYWJpbGl0aWVzEiMKDWxhbl9lbmRwb2ludHMYBiAD'
    'KAlSDGxhbkVuZHBvaW50cw==');

@$core.Deprecated('Use registerDeviceResponseDescriptor instead')
const RegisterDeviceResponse$json = {
  '1': 'RegisterDeviceResponse',
  '2': [
    {'1': 'device', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.Device', '10': 'device'},
  ],
};

/// Descriptor for `RegisterDeviceResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List registerDeviceResponseDescriptor = $convert.base64Decode(
    'ChZSZWdpc3RlckRldmljZVJlc3BvbnNlEiwKBmRldmljZRgBIAEoCzIULm94d2FsZC5pZC52MS'
    '5EZXZpY2VSBmRldmljZQ==');

@$core.Deprecated('Use updateDeviceHeartbeatRequestDescriptor instead')
const UpdateDeviceHeartbeatRequest$json = {
  '1': 'UpdateDeviceHeartbeatRequest',
  '2': [
    {'1': 'device_id', '3': 1, '4': 1, '5': 9, '10': 'deviceId'},
    {'1': 'capabilities', '3': 2, '4': 3, '5': 9, '10': 'capabilities'},
    {'1': 'lan_endpoints', '3': 3, '4': 3, '5': 9, '10': 'lanEndpoints'},
  ],
};

/// Descriptor for `UpdateDeviceHeartbeatRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateDeviceHeartbeatRequestDescriptor = $convert.base64Decode(
    'ChxVcGRhdGVEZXZpY2VIZWFydGJlYXRSZXF1ZXN0EhsKCWRldmljZV9pZBgBIAEoCVIIZGV2aW'
    'NlSWQSIgoMY2FwYWJpbGl0aWVzGAIgAygJUgxjYXBhYmlsaXRpZXMSIwoNbGFuX2VuZHBvaW50'
    'cxgDIAMoCVIMbGFuRW5kcG9pbnRz');

@$core.Deprecated('Use updateDeviceHeartbeatResponseDescriptor instead')
const UpdateDeviceHeartbeatResponse$json = {
  '1': 'UpdateDeviceHeartbeatResponse',
  '2': [
    {'1': 'last_seen_at', '3': 1, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'lastSeenAt'},
  ],
};

/// Descriptor for `UpdateDeviceHeartbeatResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateDeviceHeartbeatResponseDescriptor = $convert.base64Decode(
    'Ch1VcGRhdGVEZXZpY2VIZWFydGJlYXRSZXNwb25zZRI8CgxsYXN0X3NlZW5fYXQYASABKAsyGi'
    '5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgpsYXN0U2VlbkF0');

@$core.Deprecated('Use listMyDevicesRequestDescriptor instead')
const ListMyDevicesRequest$json = {
  '1': 'ListMyDevicesRequest',
  '2': [
    {'1': 'include_revoked', '3': 1, '4': 1, '5': 8, '10': 'includeRevoked'},
  ],
};

/// Descriptor for `ListMyDevicesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listMyDevicesRequestDescriptor = $convert.base64Decode(
    'ChRMaXN0TXlEZXZpY2VzUmVxdWVzdBInCg9pbmNsdWRlX3Jldm9rZWQYASABKAhSDmluY2x1ZG'
    'VSZXZva2Vk');

@$core.Deprecated('Use listMyDevicesResponseDescriptor instead')
const ListMyDevicesResponse$json = {
  '1': 'ListMyDevicesResponse',
  '2': [
    {'1': 'devices', '3': 1, '4': 3, '5': 11, '6': '.oxwald.id.v1.Device', '10': 'devices'},
  ],
};

/// Descriptor for `ListMyDevicesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listMyDevicesResponseDescriptor = $convert.base64Decode(
    'ChVMaXN0TXlEZXZpY2VzUmVzcG9uc2USLgoHZGV2aWNlcxgBIAMoCzIULm94d2FsZC5pZC52MS'
    '5EZXZpY2VSB2RldmljZXM=');

@$core.Deprecated('Use revokeDeviceRequestDescriptor instead')
const RevokeDeviceRequest$json = {
  '1': 'RevokeDeviceRequest',
  '2': [
    {'1': 'device_id', '3': 1, '4': 1, '5': 9, '10': 'deviceId'},
    {'1': 'reason', '3': 2, '4': 1, '5': 9, '10': 'reason'},
  ],
};

/// Descriptor for `RevokeDeviceRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List revokeDeviceRequestDescriptor = $convert.base64Decode(
    'ChNSZXZva2VEZXZpY2VSZXF1ZXN0EhsKCWRldmljZV9pZBgBIAEoCVIIZGV2aWNlSWQSFgoGcm'
    'Vhc29uGAIgASgJUgZyZWFzb24=');

@$core.Deprecated('Use revokeDeviceResponseDescriptor instead')
const RevokeDeviceResponse$json = {
  '1': 'RevokeDeviceResponse',
  '2': [
    {'1': 'revoked_at', '3': 1, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'revokedAt'},
  ],
};

/// Descriptor for `RevokeDeviceResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List revokeDeviceResponseDescriptor = $convert.base64Decode(
    'ChRSZXZva2VEZXZpY2VSZXNwb25zZRI5CgpyZXZva2VkX2F0GAEgASgLMhouZ29vZ2xlLnByb3'
    'RvYnVmLlRpbWVzdGFtcFIJcmV2b2tlZEF0');

@$core.Deprecated('Use listGroupDeviceKeysRequestDescriptor instead')
const ListGroupDeviceKeysRequest$json = {
  '1': 'ListGroupDeviceKeysRequest',
  '2': [
    {'1': 'group_type', '3': 1, '4': 1, '5': 14, '6': '.oxwald.id.v1.GroupType', '10': 'groupType'},
    {'1': 'group_id', '3': 2, '4': 1, '5': 9, '10': 'groupId'},
  ],
};

/// Descriptor for `ListGroupDeviceKeysRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listGroupDeviceKeysRequestDescriptor = $convert.base64Decode(
    'ChpMaXN0R3JvdXBEZXZpY2VLZXlzUmVxdWVzdBI2Cgpncm91cF90eXBlGAEgASgOMhcub3h3YW'
    'xkLmlkLnYxLkdyb3VwVHlwZVIJZ3JvdXBUeXBlEhkKCGdyb3VwX2lkGAIgASgJUgdncm91cElk');

@$core.Deprecated('Use listGroupDeviceKeysResponseDescriptor instead')
const ListGroupDeviceKeysResponse$json = {
  '1': 'ListGroupDeviceKeysResponse',
  '2': [
    {'1': 'bundle', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.GroupDeviceKeysBundle', '10': 'bundle'},
  ],
};

/// Descriptor for `ListGroupDeviceKeysResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listGroupDeviceKeysResponseDescriptor = $convert.base64Decode(
    'ChtMaXN0R3JvdXBEZXZpY2VLZXlzUmVzcG9uc2USOwoGYnVuZGxlGAEgASgLMiMub3h3YWxkLm'
    'lkLnYxLkdyb3VwRGV2aWNlS2V5c0J1bmRsZVIGYnVuZGxl');

@$core.Deprecated('Use publishP2PEndpointRequestDescriptor instead')
const PublishP2PEndpointRequest$json = {
  '1': 'PublishP2PEndpointRequest',
  '2': [
    {'1': 'device_id', '3': 1, '4': 1, '5': 9, '10': 'deviceId'},
    {'1': 'app_id', '3': 2, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'addresses', '3': 3, '4': 3, '5': 9, '10': 'addresses'},
    {'1': 'capabilities', '3': 4, '4': 3, '5': 9, '10': 'capabilities'},
    {'1': 'metadata', '3': 5, '4': 3, '5': 11, '6': '.oxwald.id.v1.PublishP2PEndpointRequest.MetadataEntry', '10': 'metadata'},
    {'1': 'ttl_sec', '3': 6, '4': 1, '5': 13, '10': 'ttlSec'},
  ],
  '3': [PublishP2PEndpointRequest_MetadataEntry$json],
};

@$core.Deprecated('Use publishP2PEndpointRequestDescriptor instead')
const PublishP2PEndpointRequest_MetadataEntry$json = {
  '1': 'MetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `PublishP2PEndpointRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List publishP2PEndpointRequestDescriptor = $convert.base64Decode(
    'ChlQdWJsaXNoUDJQRW5kcG9pbnRSZXF1ZXN0EhsKCWRldmljZV9pZBgBIAEoCVIIZGV2aWNlSW'
    'QSFQoGYXBwX2lkGAIgASgJUgVhcHBJZBIcCglhZGRyZXNzZXMYAyADKAlSCWFkZHJlc3NlcxIi'
    'CgxjYXBhYmlsaXRpZXMYBCADKAlSDGNhcGFiaWxpdGllcxJRCghtZXRhZGF0YRgFIAMoCzI1Lm'
    '94d2FsZC5pZC52MS5QdWJsaXNoUDJQRW5kcG9pbnRSZXF1ZXN0Lk1ldGFkYXRhRW50cnlSCG1l'
    'dGFkYXRhEhcKB3R0bF9zZWMYBiABKA1SBnR0bFNlYxo7Cg1NZXRhZGF0YUVudHJ5EhAKA2tleR'
    'gBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use publishP2PEndpointResponseDescriptor instead')
const PublishP2PEndpointResponse$json = {
  '1': 'PublishP2PEndpointResponse',
  '2': [
    {'1': 'endpoint', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.PeerEndpoint', '10': 'endpoint'},
  ],
};

/// Descriptor for `PublishP2PEndpointResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List publishP2PEndpointResponseDescriptor = $convert.base64Decode(
    'ChpQdWJsaXNoUDJQRW5kcG9pbnRSZXNwb25zZRI2CghlbmRwb2ludBgBIAEoCzIaLm94d2FsZC'
    '5pZC52MS5QZWVyRW5kcG9pbnRSCGVuZHBvaW50');

@$core.Deprecated('Use watchGroupPeersRequestDescriptor instead')
const WatchGroupPeersRequest$json = {
  '1': 'WatchGroupPeersRequest',
  '2': [
    {'1': 'group_type', '3': 1, '4': 1, '5': 14, '6': '.oxwald.id.v1.GroupType', '10': 'groupType'},
    {'1': 'group_id', '3': 2, '4': 1, '5': 9, '10': 'groupId'},
    {'1': 'app_id', '3': 3, '4': 1, '5': 9, '10': 'appId'},
  ],
};

/// Descriptor for `WatchGroupPeersRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchGroupPeersRequestDescriptor = $convert.base64Decode(
    'ChZXYXRjaEdyb3VwUGVlcnNSZXF1ZXN0EjYKCmdyb3VwX3R5cGUYASABKA4yFy5veHdhbGQuaW'
    'QudjEuR3JvdXBUeXBlUglncm91cFR5cGUSGQoIZ3JvdXBfaWQYAiABKAlSB2dyb3VwSWQSFQoG'
    'YXBwX2lkGAMgASgJUgVhcHBJZA==');

@$core.Deprecated('Use watchGroupPeersResponseDescriptor instead')
const WatchGroupPeersResponse$json = {
  '1': 'WatchGroupPeersResponse',
  '2': [
    {'1': 'event', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.PeerEvent', '10': 'event'},
  ],
};

/// Descriptor for `WatchGroupPeersResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchGroupPeersResponseDescriptor = $convert.base64Decode(
    'ChdXYXRjaEdyb3VwUGVlcnNSZXNwb25zZRItCgVldmVudBgBIAEoCzIXLm94d2FsZC5pZC52MS'
    '5QZWVyRXZlbnRSBWV2ZW50');
