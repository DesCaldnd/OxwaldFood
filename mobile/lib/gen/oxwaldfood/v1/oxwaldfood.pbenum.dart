// This is a generated file - do not edit.
//
// Generated from oxwaldfood/v1/oxwaldfood.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class StorageZone extends $pb.ProtobufEnum {
  static const StorageZone STORAGE_ZONE_UNSPECIFIED =
      StorageZone._(0, _omitEnumNames ? '' : 'STORAGE_ZONE_UNSPECIFIED');
  static const StorageZone STORAGE_ZONE_FRIDGE =
      StorageZone._(1, _omitEnumNames ? '' : 'STORAGE_ZONE_FRIDGE');
  static const StorageZone STORAGE_ZONE_FREEZER =
      StorageZone._(2, _omitEnumNames ? '' : 'STORAGE_ZONE_FREEZER');
  static const StorageZone STORAGE_ZONE_PANTRY =
      StorageZone._(3, _omitEnumNames ? '' : 'STORAGE_ZONE_PANTRY');

  static const $core.List<StorageZone> values = <StorageZone>[
    STORAGE_ZONE_UNSPECIFIED,
    STORAGE_ZONE_FRIDGE,
    STORAGE_ZONE_FREEZER,
    STORAGE_ZONE_PANTRY,
  ];

  static final $core.List<StorageZone?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static StorageZone? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StorageZone._(super.value, super.name);
}

class ExpiryPolicy extends $pb.ProtobufEnum {
  static const ExpiryPolicy EXPIRY_POLICY_UNSPECIFIED =
      ExpiryPolicy._(0, _omitEnumNames ? '' : 'EXPIRY_POLICY_UNSPECIFIED');
  static const ExpiryPolicy EXPIRY_POLICY_AUTO_BY_CATEGORY =
      ExpiryPolicy._(1, _omitEnumNames ? '' : 'EXPIRY_POLICY_AUTO_BY_CATEGORY');
  static const ExpiryPolicy EXPIRY_POLICY_PACKAGE_DATE =
      ExpiryPolicy._(2, _omitEnumNames ? '' : 'EXPIRY_POLICY_PACKAGE_DATE');

  static const $core.List<ExpiryPolicy> values = <ExpiryPolicy>[
    EXPIRY_POLICY_UNSPECIFIED,
    EXPIRY_POLICY_AUTO_BY_CATEGORY,
    EXPIRY_POLICY_PACKAGE_DATE,
  ];

  static final $core.List<ExpiryPolicy?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ExpiryPolicy? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ExpiryPolicy._(super.value, super.name);
}

class FreezePolicy extends $pb.ProtobufEnum {
  static const FreezePolicy FREEZE_POLICY_UNSPECIFIED =
      FreezePolicy._(0, _omitEnumNames ? '' : 'FREEZE_POLICY_UNSPECIFIED');
  static const FreezePolicy FREEZE_POLICY_ALLOWED =
      FreezePolicy._(1, _omitEnumNames ? '' : 'FREEZE_POLICY_ALLOWED');
  static const FreezePolicy FREEZE_POLICY_WARN_QUALITY =
      FreezePolicy._(2, _omitEnumNames ? '' : 'FREEZE_POLICY_WARN_QUALITY');
  static const FreezePolicy FREEZE_POLICY_FORBIDDEN =
      FreezePolicy._(3, _omitEnumNames ? '' : 'FREEZE_POLICY_FORBIDDEN');

  static const $core.List<FreezePolicy> values = <FreezePolicy>[
    FREEZE_POLICY_UNSPECIFIED,
    FREEZE_POLICY_ALLOWED,
    FREEZE_POLICY_WARN_QUALITY,
    FREEZE_POLICY_FORBIDDEN,
  ];

  static final $core.List<FreezePolicy?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static FreezePolicy? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const FreezePolicy._(super.value, super.name);
}

class UnitStatus extends $pb.ProtobufEnum {
  static const UnitStatus UNIT_STATUS_UNSPECIFIED =
      UnitStatus._(0, _omitEnumNames ? '' : 'UNIT_STATUS_UNSPECIFIED');
  static const UnitStatus UNIT_STATUS_IN_STOCK =
      UnitStatus._(1, _omitEnumNames ? '' : 'UNIT_STATUS_IN_STOCK');
  static const UnitStatus UNIT_STATUS_CONSUMED =
      UnitStatus._(2, _omitEnumNames ? '' : 'UNIT_STATUS_CONSUMED');
  static const UnitStatus UNIT_STATUS_DISCARDED =
      UnitStatus._(3, _omitEnumNames ? '' : 'UNIT_STATUS_DISCARDED');

  static const $core.List<UnitStatus> values = <UnitStatus>[
    UNIT_STATUS_UNSPECIFIED,
    UNIT_STATUS_IN_STOCK,
    UNIT_STATUS_CONSUMED,
    UNIT_STATUS_DISCARDED,
  ];

  static final $core.List<UnitStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static UnitStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const UnitStatus._(super.value, super.name);
}

class ScanCodeType extends $pb.ProtobufEnum {
  static const ScanCodeType SCAN_CODE_TYPE_UNSPECIFIED =
      ScanCodeType._(0, _omitEnumNames ? '' : 'SCAN_CODE_TYPE_UNSPECIFIED');
  static const ScanCodeType SCAN_CODE_TYPE_EAN =
      ScanCodeType._(1, _omitEnumNames ? '' : 'SCAN_CODE_TYPE_EAN');
  static const ScanCodeType SCAN_CODE_TYPE_CHESTNY_ZNAK =
      ScanCodeType._(2, _omitEnumNames ? '' : 'SCAN_CODE_TYPE_CHESTNY_ZNAK');
  static const ScanCodeType SCAN_CODE_TYPE_WEIGHTED_STORE =
      ScanCodeType._(3, _omitEnumNames ? '' : 'SCAN_CODE_TYPE_WEIGHTED_STORE');

  static const $core.List<ScanCodeType> values = <ScanCodeType>[
    SCAN_CODE_TYPE_UNSPECIFIED,
    SCAN_CODE_TYPE_EAN,
    SCAN_CODE_TYPE_CHESTNY_ZNAK,
    SCAN_CODE_TYPE_WEIGHTED_STORE,
  ];

  static final $core.List<ScanCodeType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ScanCodeType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ScanCodeType._(super.value, super.name);
}

class DataScopeType extends $pb.ProtobufEnum {
  static const DataScopeType DATA_SCOPE_TYPE_UNSPECIFIED =
      DataScopeType._(0, _omitEnumNames ? '' : 'DATA_SCOPE_TYPE_UNSPECIFIED');
  static const DataScopeType DATA_SCOPE_TYPE_USER =
      DataScopeType._(1, _omitEnumNames ? '' : 'DATA_SCOPE_TYPE_USER');
  static const DataScopeType DATA_SCOPE_TYPE_FAMILY =
      DataScopeType._(2, _omitEnumNames ? '' : 'DATA_SCOPE_TYPE_FAMILY');

  static const $core.List<DataScopeType> values = <DataScopeType>[
    DATA_SCOPE_TYPE_UNSPECIFIED,
    DATA_SCOPE_TYPE_USER,
    DATA_SCOPE_TYPE_FAMILY,
  ];

  static final $core.List<DataScopeType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static DataScopeType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DataScopeType._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
