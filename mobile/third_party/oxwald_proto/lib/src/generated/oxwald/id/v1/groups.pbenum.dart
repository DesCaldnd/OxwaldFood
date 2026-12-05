//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/groups.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// Distinguishes a single-per-user Family from multi-membership Teams.
class GroupType extends $pb.ProtobufEnum {
  static const GroupType GROUP_TYPE_UNSPECIFIED = GroupType._(0, _omitEnumNames ? '' : 'GROUP_TYPE_UNSPECIFIED');
  static const GroupType GROUP_TYPE_FAMILY = GroupType._(1, _omitEnumNames ? '' : 'GROUP_TYPE_FAMILY');
  static const GroupType GROUP_TYPE_TEAM = GroupType._(2, _omitEnumNames ? '' : 'GROUP_TYPE_TEAM');

  static const $core.List<GroupType> values = <GroupType> [
    GROUP_TYPE_UNSPECIFIED,
    GROUP_TYPE_FAMILY,
    GROUP_TYPE_TEAM,
  ];

  static final $core.Map<$core.int, GroupType> _byValue = $pb.ProtobufEnum.initByValue(values);
  static GroupType? valueOf($core.int value) => _byValue[value];

  const GroupType._($core.int v, $core.String n) : super(v, n);
}

/// Role assigned to a member within a Family or Team.
class GroupRole extends $pb.ProtobufEnum {
  static const GroupRole GROUP_ROLE_UNSPECIFIED = GroupRole._(0, _omitEnumNames ? '' : 'GROUP_ROLE_UNSPECIFIED');
  static const GroupRole GROUP_ROLE_OWNER = GroupRole._(1, _omitEnumNames ? '' : 'GROUP_ROLE_OWNER');
  static const GroupRole GROUP_ROLE_ADMIN = GroupRole._(2, _omitEnumNames ? '' : 'GROUP_ROLE_ADMIN');
  static const GroupRole GROUP_ROLE_MEMBER = GroupRole._(3, _omitEnumNames ? '' : 'GROUP_ROLE_MEMBER');
  static const GroupRole GROUP_ROLE_GUEST = GroupRole._(4, _omitEnumNames ? '' : 'GROUP_ROLE_GUEST');

  static const $core.List<GroupRole> values = <GroupRole> [
    GROUP_ROLE_UNSPECIFIED,
    GROUP_ROLE_OWNER,
    GROUP_ROLE_ADMIN,
    GROUP_ROLE_MEMBER,
    GROUP_ROLE_GUEST,
  ];

  static final $core.Map<$core.int, GroupRole> _byValue = $pb.ProtobufEnum.initByValue(values);
  static GroupRole? valueOf($core.int value) => _byValue[value];

  const GroupRole._($core.int v, $core.String n) : super(v, n);
}


const _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
