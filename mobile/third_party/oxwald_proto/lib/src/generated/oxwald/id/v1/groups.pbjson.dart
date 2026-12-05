//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/groups.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use groupTypeDescriptor instead')
const GroupType$json = {
  '1': 'GroupType',
  '2': [
    {'1': 'GROUP_TYPE_UNSPECIFIED', '2': 0},
    {'1': 'GROUP_TYPE_FAMILY', '2': 1},
    {'1': 'GROUP_TYPE_TEAM', '2': 2},
  ],
};

/// Descriptor for `GroupType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List groupTypeDescriptor = $convert.base64Decode(
    'CglHcm91cFR5cGUSGgoWR1JPVVBfVFlQRV9VTlNQRUNJRklFRBAAEhUKEUdST1VQX1RZUEVfRk'
    'FNSUxZEAESEwoPR1JPVVBfVFlQRV9URUFNEAI=');

@$core.Deprecated('Use groupRoleDescriptor instead')
const GroupRole$json = {
  '1': 'GroupRole',
  '2': [
    {'1': 'GROUP_ROLE_UNSPECIFIED', '2': 0},
    {'1': 'GROUP_ROLE_OWNER', '2': 1},
    {'1': 'GROUP_ROLE_ADMIN', '2': 2},
    {'1': 'GROUP_ROLE_MEMBER', '2': 3},
    {'1': 'GROUP_ROLE_GUEST', '2': 4},
  ],
};

/// Descriptor for `GroupRole`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List groupRoleDescriptor = $convert.base64Decode(
    'CglHcm91cFJvbGUSGgoWR1JPVVBfUk9MRV9VTlNQRUNJRklFRBAAEhQKEEdST1VQX1JPTEVfT1'
    'dORVIQARIUChBHUk9VUF9ST0xFX0FETUlOEAISFQoRR1JPVVBfUk9MRV9NRU1CRVIQAxIUChBH'
    'Uk9VUF9ST0xFX0dVRVNUEAQ=');

@$core.Deprecated('Use groupMemberDescriptor instead')
const GroupMember$json = {
  '1': 'GroupMember',
  '2': [
    {'1': 'user_id', '3': 1, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'display_name', '3': 2, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'avatar_url', '3': 3, '4': 1, '5': 9, '10': 'avatarUrl'},
    {'1': 'role', '3': 4, '4': 1, '5': 14, '6': '.oxwald.id.v1.GroupRole', '10': 'role'},
    {'1': 'joined_at', '3': 5, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'joinedAt'},
    {'1': 'expires_at', '3': 6, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'expiresAt'},
  ],
};

/// Descriptor for `GroupMember`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List groupMemberDescriptor = $convert.base64Decode(
    'CgtHcm91cE1lbWJlchIXCgd1c2VyX2lkGAEgASgJUgZ1c2VySWQSIQoMZGlzcGxheV9uYW1lGA'
    'IgASgJUgtkaXNwbGF5TmFtZRIdCgphdmF0YXJfdXJsGAMgASgJUglhdmF0YXJVcmwSKwoEcm9s'
    'ZRgEIAEoDjIXLm94d2FsZC5pZC52MS5Hcm91cFJvbGVSBHJvbGUSNwoJam9pbmVkX2F0GAUgAS'
    'gLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIIam9pbmVkQXQSOQoKZXhwaXJlc19hdBgG'
    'IAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCWV4cGlyZXNBdA==');

@$core.Deprecated('Use appPermissionDescriptor instead')
const AppPermission$json = {
  '1': 'AppPermission',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'scopes', '3': 2, '4': 3, '5': 9, '10': 'scopes'},
  ],
};

/// Descriptor for `AppPermission`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List appPermissionDescriptor = $convert.base64Decode(
    'Cg1BcHBQZXJtaXNzaW9uEhUKBmFwcF9pZBgBIAEoCVIFYXBwSWQSFgoGc2NvcGVzGAIgAygJUg'
    'ZzY29wZXM=');

@$core.Deprecated('Use familyDescriptor instead')
const Family$json = {
  '1': 'Family',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'owner_id', '3': 3, '4': 1, '5': 9, '10': 'ownerId'},
    {'1': 'members', '3': 4, '4': 3, '5': 11, '6': '.oxwald.id.v1.GroupMember', '10': 'members'},
    {'1': 'created_at', '3': 5, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'createdAt'},
  ],
};

/// Descriptor for `Family`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List familyDescriptor = $convert.base64Decode(
    'CgZGYW1pbHkSDgoCaWQYASABKAlSAmlkEhIKBG5hbWUYAiABKAlSBG5hbWUSGQoIb3duZXJfaW'
    'QYAyABKAlSB293bmVySWQSMwoHbWVtYmVycxgEIAMoCzIZLm94d2FsZC5pZC52MS5Hcm91cE1l'
    'bWJlclIHbWVtYmVycxI5CgpjcmVhdGVkX2F0GAUgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbW'
    'VzdGFtcFIJY3JlYXRlZEF0');

@$core.Deprecated('Use teamDescriptor instead')
const Team$json = {
  '1': 'Team',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'owner_id', '3': 3, '4': 1, '5': 9, '10': 'ownerId'},
    {'1': 'members', '3': 4, '4': 3, '5': 11, '6': '.oxwald.id.v1.GroupMember', '10': 'members'},
    {'1': 'app_permissions', '3': 5, '4': 3, '5': 11, '6': '.oxwald.id.v1.AppPermission', '10': 'appPermissions'},
    {'1': 'created_at', '3': 6, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'createdAt'},
  ],
};

/// Descriptor for `Team`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List teamDescriptor = $convert.base64Decode(
    'CgRUZWFtEg4KAmlkGAEgASgJUgJpZBISCgRuYW1lGAIgASgJUgRuYW1lEhkKCG93bmVyX2lkGA'
    'MgASgJUgdvd25lcklkEjMKB21lbWJlcnMYBCADKAsyGS5veHdhbGQuaWQudjEuR3JvdXBNZW1i'
    'ZXJSB21lbWJlcnMSRAoPYXBwX3Blcm1pc3Npb25zGAUgAygLMhsub3h3YWxkLmlkLnYxLkFwcF'
    'Blcm1pc3Npb25SDmFwcFBlcm1pc3Npb25zEjkKCmNyZWF0ZWRfYXQYBiABKAsyGi5nb29nbGUu'
    'cHJvdG9idWYuVGltZXN0YW1wUgljcmVhdGVkQXQ=');

@$core.Deprecated('Use groupInviteDescriptor instead')
const GroupInvite$json = {
  '1': 'GroupInvite',
  '2': [
    {'1': 'invite_id', '3': 1, '4': 1, '5': 9, '10': 'inviteId'},
    {'1': 'group_type', '3': 2, '4': 1, '5': 14, '6': '.oxwald.id.v1.GroupType', '10': 'groupType'},
    {'1': 'group_id', '3': 3, '4': 1, '5': 9, '10': 'groupId'},
    {'1': 'role', '3': 4, '4': 1, '5': 14, '6': '.oxwald.id.v1.GroupRole', '10': 'role'},
    {'1': 'invite_link', '3': 5, '4': 1, '5': 9, '10': 'inviteLink'},
    {'1': 'qr_payload', '3': 6, '4': 1, '5': 9, '10': 'qrPayload'},
    {'1': 'short_code', '3': 7, '4': 1, '5': 9, '10': 'shortCode'},
    {'1': 'expires_at', '3': 8, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'expiresAt'},
    {'1': 'max_uses', '3': 9, '4': 1, '5': 13, '10': 'maxUses'},
  ],
};

/// Descriptor for `GroupInvite`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List groupInviteDescriptor = $convert.base64Decode(
    'CgtHcm91cEludml0ZRIbCglpbnZpdGVfaWQYASABKAlSCGludml0ZUlkEjYKCmdyb3VwX3R5cG'
    'UYAiABKA4yFy5veHdhbGQuaWQudjEuR3JvdXBUeXBlUglncm91cFR5cGUSGQoIZ3JvdXBfaWQY'
    'AyABKAlSB2dyb3VwSWQSKwoEcm9sZRgEIAEoDjIXLm94d2FsZC5pZC52MS5Hcm91cFJvbGVSBH'
    'JvbGUSHwoLaW52aXRlX2xpbmsYBSABKAlSCmludml0ZUxpbmsSHQoKcXJfcGF5bG9hZBgGIAEo'
    'CVIJcXJQYXlsb2FkEh0KCnNob3J0X2NvZGUYByABKAlSCXNob3J0Q29kZRI5CgpleHBpcmVzX2'
    'F0GAggASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIJZXhwaXJlc0F0EhkKCG1heF91'
    'c2VzGAkgASgNUgdtYXhVc2Vz');

@$core.Deprecated('Use getMyGroupsRequestDescriptor instead')
const GetMyGroupsRequest$json = {
  '1': 'GetMyGroupsRequest',
};

/// Descriptor for `GetMyGroupsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getMyGroupsRequestDescriptor = $convert.base64Decode(
    'ChJHZXRNeUdyb3Vwc1JlcXVlc3Q=');

@$core.Deprecated('Use getMyGroupsResponseDescriptor instead')
const GetMyGroupsResponse$json = {
  '1': 'GetMyGroupsResponse',
  '2': [
    {'1': 'family', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.Family', '10': 'family'},
    {'1': 'teams', '3': 2, '4': 3, '5': 11, '6': '.oxwald.id.v1.Team', '10': 'teams'},
  ],
};

/// Descriptor for `GetMyGroupsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getMyGroupsResponseDescriptor = $convert.base64Decode(
    'ChNHZXRNeUdyb3Vwc1Jlc3BvbnNlEiwKBmZhbWlseRgBIAEoCzIULm94d2FsZC5pZC52MS5GYW'
    '1pbHlSBmZhbWlseRIoCgV0ZWFtcxgCIAMoCzISLm94d2FsZC5pZC52MS5UZWFtUgV0ZWFtcw==');

@$core.Deprecated('Use createFamilyRequestDescriptor instead')
const CreateFamilyRequest$json = {
  '1': 'CreateFamilyRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
  ],
};

/// Descriptor for `CreateFamilyRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createFamilyRequestDescriptor = $convert.base64Decode(
    'ChNDcmVhdGVGYW1pbHlSZXF1ZXN0EhIKBG5hbWUYASABKAlSBG5hbWU=');

@$core.Deprecated('Use createFamilyResponseDescriptor instead')
const CreateFamilyResponse$json = {
  '1': 'CreateFamilyResponse',
  '2': [
    {'1': 'family', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.Family', '10': 'family'},
  ],
};

/// Descriptor for `CreateFamilyResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createFamilyResponseDescriptor = $convert.base64Decode(
    'ChRDcmVhdGVGYW1pbHlSZXNwb25zZRIsCgZmYW1pbHkYASABKAsyFC5veHdhbGQuaWQudjEuRm'
    'FtaWx5UgZmYW1pbHk=');

@$core.Deprecated('Use createTeamRequestDescriptor instead')
const CreateTeamRequest$json = {
  '1': 'CreateTeamRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'app_permissions', '3': 2, '4': 3, '5': 11, '6': '.oxwald.id.v1.AppPermission', '10': 'appPermissions'},
  ],
};

/// Descriptor for `CreateTeamRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createTeamRequestDescriptor = $convert.base64Decode(
    'ChFDcmVhdGVUZWFtUmVxdWVzdBISCgRuYW1lGAEgASgJUgRuYW1lEkQKD2FwcF9wZXJtaXNzaW'
    '9ucxgCIAMoCzIbLm94d2FsZC5pZC52MS5BcHBQZXJtaXNzaW9uUg5hcHBQZXJtaXNzaW9ucw==');

@$core.Deprecated('Use createTeamResponseDescriptor instead')
const CreateTeamResponse$json = {
  '1': 'CreateTeamResponse',
  '2': [
    {'1': 'team', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.Team', '10': 'team'},
  ],
};

/// Descriptor for `CreateTeamResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createTeamResponseDescriptor = $convert.base64Decode(
    'ChJDcmVhdGVUZWFtUmVzcG9uc2USJgoEdGVhbRgBIAEoCzISLm94d2FsZC5pZC52MS5UZWFtUg'
    'R0ZWFt');

@$core.Deprecated('Use createInviteRequestDescriptor instead')
const CreateInviteRequest$json = {
  '1': 'CreateInviteRequest',
  '2': [
    {'1': 'group_type', '3': 1, '4': 1, '5': 14, '6': '.oxwald.id.v1.GroupType', '10': 'groupType'},
    {'1': 'group_id', '3': 2, '4': 1, '5': 9, '10': 'groupId'},
    {'1': 'role', '3': 3, '4': 1, '5': 14, '6': '.oxwald.id.v1.GroupRole', '10': 'role'},
    {'1': 'expires_at', '3': 4, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'expiresAt'},
    {'1': 'max_uses', '3': 5, '4': 1, '5': 13, '10': 'maxUses'},
  ],
};

/// Descriptor for `CreateInviteRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createInviteRequestDescriptor = $convert.base64Decode(
    'ChNDcmVhdGVJbnZpdGVSZXF1ZXN0EjYKCmdyb3VwX3R5cGUYASABKA4yFy5veHdhbGQuaWQudj'
    'EuR3JvdXBUeXBlUglncm91cFR5cGUSGQoIZ3JvdXBfaWQYAiABKAlSB2dyb3VwSWQSKwoEcm9s'
    'ZRgDIAEoDjIXLm94d2FsZC5pZC52MS5Hcm91cFJvbGVSBHJvbGUSOQoKZXhwaXJlc19hdBgEIA'
    'EoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCWV4cGlyZXNBdBIZCghtYXhfdXNlcxgF'
    'IAEoDVIHbWF4VXNlcw==');

@$core.Deprecated('Use createInviteResponseDescriptor instead')
const CreateInviteResponse$json = {
  '1': 'CreateInviteResponse',
  '2': [
    {'1': 'invite', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.GroupInvite', '10': 'invite'},
  ],
};

/// Descriptor for `CreateInviteResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createInviteResponseDescriptor = $convert.base64Decode(
    'ChRDcmVhdGVJbnZpdGVSZXNwb25zZRIxCgZpbnZpdGUYASABKAsyGS5veHdhbGQuaWQudjEuR3'
    'JvdXBJbnZpdGVSBmludml0ZQ==');

@$core.Deprecated('Use acceptInviteRequestDescriptor instead')
const AcceptInviteRequest$json = {
  '1': 'AcceptInviteRequest',
  '2': [
    {'1': 'code_or_token', '3': 1, '4': 1, '5': 9, '10': 'codeOrToken'},
  ],
};

/// Descriptor for `AcceptInviteRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List acceptInviteRequestDescriptor = $convert.base64Decode(
    'ChNBY2NlcHRJbnZpdGVSZXF1ZXN0EiIKDWNvZGVfb3JfdG9rZW4YASABKAlSC2NvZGVPclRva2'
    'Vu');

@$core.Deprecated('Use acceptInviteResponseDescriptor instead')
const AcceptInviteResponse$json = {
  '1': 'AcceptInviteResponse',
  '2': [
    {'1': 'group_type', '3': 1, '4': 1, '5': 14, '6': '.oxwald.id.v1.GroupType', '10': 'groupType'},
    {'1': 'group_id', '3': 2, '4': 1, '5': 9, '10': 'groupId'},
    {'1': 'assigned_role', '3': 3, '4': 1, '5': 14, '6': '.oxwald.id.v1.GroupRole', '10': 'assignedRole'},
  ],
};

/// Descriptor for `AcceptInviteResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List acceptInviteResponseDescriptor = $convert.base64Decode(
    'ChRBY2NlcHRJbnZpdGVSZXNwb25zZRI2Cgpncm91cF90eXBlGAEgASgOMhcub3h3YWxkLmlkLn'
    'YxLkdyb3VwVHlwZVIJZ3JvdXBUeXBlEhkKCGdyb3VwX2lkGAIgASgJUgdncm91cElkEjwKDWFz'
    'c2lnbmVkX3JvbGUYAyABKA4yFy5veHdhbGQuaWQudjEuR3JvdXBSb2xlUgxhc3NpZ25lZFJvbG'
    'U=');

@$core.Deprecated('Use updateMemberRoleRequestDescriptor instead')
const UpdateMemberRoleRequest$json = {
  '1': 'UpdateMemberRoleRequest',
  '2': [
    {'1': 'group_type', '3': 1, '4': 1, '5': 14, '6': '.oxwald.id.v1.GroupType', '10': 'groupType'},
    {'1': 'group_id', '3': 2, '4': 1, '5': 9, '10': 'groupId'},
    {'1': 'user_id', '3': 3, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'role', '3': 4, '4': 1, '5': 14, '6': '.oxwald.id.v1.GroupRole', '10': 'role'},
    {'1': 'expires_at', '3': 5, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'expiresAt'},
  ],
};

/// Descriptor for `UpdateMemberRoleRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateMemberRoleRequestDescriptor = $convert.base64Decode(
    'ChdVcGRhdGVNZW1iZXJSb2xlUmVxdWVzdBI2Cgpncm91cF90eXBlGAEgASgOMhcub3h3YWxkLm'
    'lkLnYxLkdyb3VwVHlwZVIJZ3JvdXBUeXBlEhkKCGdyb3VwX2lkGAIgASgJUgdncm91cElkEhcK'
    'B3VzZXJfaWQYAyABKAlSBnVzZXJJZBIrCgRyb2xlGAQgASgOMhcub3h3YWxkLmlkLnYxLkdyb3'
    'VwUm9sZVIEcm9sZRI5CgpleHBpcmVzX2F0GAUgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVz'
    'dGFtcFIJZXhwaXJlc0F0');

@$core.Deprecated('Use updateMemberRoleResponseDescriptor instead')
const UpdateMemberRoleResponse$json = {
  '1': 'UpdateMemberRoleResponse',
  '2': [
    {'1': 'member', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.GroupMember', '10': 'member'},
  ],
};

/// Descriptor for `UpdateMemberRoleResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateMemberRoleResponseDescriptor = $convert.base64Decode(
    'ChhVcGRhdGVNZW1iZXJSb2xlUmVzcG9uc2USMQoGbWVtYmVyGAEgASgLMhkub3h3YWxkLmlkLn'
    'YxLkdyb3VwTWVtYmVyUgZtZW1iZXI=');

@$core.Deprecated('Use removeMemberRequestDescriptor instead')
const RemoveMemberRequest$json = {
  '1': 'RemoveMemberRequest',
  '2': [
    {'1': 'group_type', '3': 1, '4': 1, '5': 14, '6': '.oxwald.id.v1.GroupType', '10': 'groupType'},
    {'1': 'group_id', '3': 2, '4': 1, '5': 9, '10': 'groupId'},
    {'1': 'user_id', '3': 3, '4': 1, '5': 9, '10': 'userId'},
  ],
};

/// Descriptor for `RemoveMemberRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeMemberRequestDescriptor = $convert.base64Decode(
    'ChNSZW1vdmVNZW1iZXJSZXF1ZXN0EjYKCmdyb3VwX3R5cGUYASABKA4yFy5veHdhbGQuaWQudj'
    'EuR3JvdXBUeXBlUglncm91cFR5cGUSGQoIZ3JvdXBfaWQYAiABKAlSB2dyb3VwSWQSFwoHdXNl'
    'cl9pZBgDIAEoCVIGdXNlcklk');

@$core.Deprecated('Use removeMemberResponseDescriptor instead')
const RemoveMemberResponse$json = {
  '1': 'RemoveMemberResponse',
  '2': [
    {'1': 'removed', '3': 1, '4': 1, '5': 8, '10': 'removed'},
  ],
};

/// Descriptor for `RemoveMemberResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeMemberResponseDescriptor = $convert.base64Decode(
    'ChRSZW1vdmVNZW1iZXJSZXNwb25zZRIYCgdyZW1vdmVkGAEgASgIUgdyZW1vdmVk');

@$core.Deprecated('Use leaveGroupRequestDescriptor instead')
const LeaveGroupRequest$json = {
  '1': 'LeaveGroupRequest',
  '2': [
    {'1': 'group_type', '3': 1, '4': 1, '5': 14, '6': '.oxwald.id.v1.GroupType', '10': 'groupType'},
    {'1': 'group_id', '3': 2, '4': 1, '5': 9, '10': 'groupId'},
  ],
};

/// Descriptor for `LeaveGroupRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List leaveGroupRequestDescriptor = $convert.base64Decode(
    'ChFMZWF2ZUdyb3VwUmVxdWVzdBI2Cgpncm91cF90eXBlGAEgASgOMhcub3h3YWxkLmlkLnYxLk'
    'dyb3VwVHlwZVIJZ3JvdXBUeXBlEhkKCGdyb3VwX2lkGAIgASgJUgdncm91cElk');

@$core.Deprecated('Use leaveGroupResponseDescriptor instead')
const LeaveGroupResponse$json = {
  '1': 'LeaveGroupResponse',
  '2': [
    {'1': 'left', '3': 1, '4': 1, '5': 8, '10': 'left'},
  ],
};

/// Descriptor for `LeaveGroupResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List leaveGroupResponseDescriptor = $convert.base64Decode(
    'ChJMZWF2ZUdyb3VwUmVzcG9uc2USEgoEbGVmdBgBIAEoCFIEbGVmdA==');
