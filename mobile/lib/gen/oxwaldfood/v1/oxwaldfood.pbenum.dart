//
//  Generated code. Do not modify.
//  source: oxwaldfood/v1/oxwaldfood.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class StorageZone extends $pb.ProtobufEnum {
  static const StorageZone STORAGE_ZONE_UNSPECIFIED = StorageZone._(0, _omitEnumNames ? '' : 'STORAGE_ZONE_UNSPECIFIED');
  static const StorageZone STORAGE_ZONE_FRIDGE = StorageZone._(1, _omitEnumNames ? '' : 'STORAGE_ZONE_FRIDGE');
  static const StorageZone STORAGE_ZONE_FREEZER = StorageZone._(2, _omitEnumNames ? '' : 'STORAGE_ZONE_FREEZER');
  static const StorageZone STORAGE_ZONE_PANTRY = StorageZone._(3, _omitEnumNames ? '' : 'STORAGE_ZONE_PANTRY');

  static const $core.List<StorageZone> values = <StorageZone> [
    STORAGE_ZONE_UNSPECIFIED,
    STORAGE_ZONE_FRIDGE,
    STORAGE_ZONE_FREEZER,
    STORAGE_ZONE_PANTRY,
  ];

  static final $core.Map<$core.int, StorageZone> _byValue = $pb.ProtobufEnum.initByValue(values);
  static StorageZone? valueOf($core.int value) => _byValue[value];

  const StorageZone._($core.int v, $core.String n) : super(v, n);
}

class ExpiryPolicy extends $pb.ProtobufEnum {
  static const ExpiryPolicy EXPIRY_POLICY_UNSPECIFIED = ExpiryPolicy._(0, _omitEnumNames ? '' : 'EXPIRY_POLICY_UNSPECIFIED');
  static const ExpiryPolicy EXPIRY_POLICY_AUTO_BY_CATEGORY = ExpiryPolicy._(1, _omitEnumNames ? '' : 'EXPIRY_POLICY_AUTO_BY_CATEGORY');
  static const ExpiryPolicy EXPIRY_POLICY_PACKAGE_DATE = ExpiryPolicy._(2, _omitEnumNames ? '' : 'EXPIRY_POLICY_PACKAGE_DATE');

  static const $core.List<ExpiryPolicy> values = <ExpiryPolicy> [
    EXPIRY_POLICY_UNSPECIFIED,
    EXPIRY_POLICY_AUTO_BY_CATEGORY,
    EXPIRY_POLICY_PACKAGE_DATE,
  ];

  static final $core.Map<$core.int, ExpiryPolicy> _byValue = $pb.ProtobufEnum.initByValue(values);
  static ExpiryPolicy? valueOf($core.int value) => _byValue[value];

  const ExpiryPolicy._($core.int v, $core.String n) : super(v, n);
}

class FreezePolicy extends $pb.ProtobufEnum {
  static const FreezePolicy FREEZE_POLICY_UNSPECIFIED = FreezePolicy._(0, _omitEnumNames ? '' : 'FREEZE_POLICY_UNSPECIFIED');
  static const FreezePolicy FREEZE_POLICY_ALLOWED = FreezePolicy._(1, _omitEnumNames ? '' : 'FREEZE_POLICY_ALLOWED');
  static const FreezePolicy FREEZE_POLICY_WARN_QUALITY = FreezePolicy._(2, _omitEnumNames ? '' : 'FREEZE_POLICY_WARN_QUALITY');
  static const FreezePolicy FREEZE_POLICY_FORBIDDEN = FreezePolicy._(3, _omitEnumNames ? '' : 'FREEZE_POLICY_FORBIDDEN');

  static const $core.List<FreezePolicy> values = <FreezePolicy> [
    FREEZE_POLICY_UNSPECIFIED,
    FREEZE_POLICY_ALLOWED,
    FREEZE_POLICY_WARN_QUALITY,
    FREEZE_POLICY_FORBIDDEN,
  ];

  static final $core.Map<$core.int, FreezePolicy> _byValue = $pb.ProtobufEnum.initByValue(values);
  static FreezePolicy? valueOf($core.int value) => _byValue[value];

  const FreezePolicy._($core.int v, $core.String n) : super(v, n);
}

class UnitStatus extends $pb.ProtobufEnum {
  static const UnitStatus UNIT_STATUS_UNSPECIFIED = UnitStatus._(0, _omitEnumNames ? '' : 'UNIT_STATUS_UNSPECIFIED');
  static const UnitStatus UNIT_STATUS_IN_STOCK = UnitStatus._(1, _omitEnumNames ? '' : 'UNIT_STATUS_IN_STOCK');
  static const UnitStatus UNIT_STATUS_CONSUMED = UnitStatus._(2, _omitEnumNames ? '' : 'UNIT_STATUS_CONSUMED');
  static const UnitStatus UNIT_STATUS_DISCARDED = UnitStatus._(3, _omitEnumNames ? '' : 'UNIT_STATUS_DISCARDED');

  static const $core.List<UnitStatus> values = <UnitStatus> [
    UNIT_STATUS_UNSPECIFIED,
    UNIT_STATUS_IN_STOCK,
    UNIT_STATUS_CONSUMED,
    UNIT_STATUS_DISCARDED,
  ];

  static final $core.Map<$core.int, UnitStatus> _byValue = $pb.ProtobufEnum.initByValue(values);
  static UnitStatus? valueOf($core.int value) => _byValue[value];

  const UnitStatus._($core.int v, $core.String n) : super(v, n);
}

class ScanCodeType extends $pb.ProtobufEnum {
  static const ScanCodeType SCAN_CODE_TYPE_UNSPECIFIED = ScanCodeType._(0, _omitEnumNames ? '' : 'SCAN_CODE_TYPE_UNSPECIFIED');
  static const ScanCodeType SCAN_CODE_TYPE_EAN = ScanCodeType._(1, _omitEnumNames ? '' : 'SCAN_CODE_TYPE_EAN');
  static const ScanCodeType SCAN_CODE_TYPE_CHESTNY_ZNAK = ScanCodeType._(2, _omitEnumNames ? '' : 'SCAN_CODE_TYPE_CHESTNY_ZNAK');
  static const ScanCodeType SCAN_CODE_TYPE_WEIGHTED_STORE = ScanCodeType._(3, _omitEnumNames ? '' : 'SCAN_CODE_TYPE_WEIGHTED_STORE');

  static const $core.List<ScanCodeType> values = <ScanCodeType> [
    SCAN_CODE_TYPE_UNSPECIFIED,
    SCAN_CODE_TYPE_EAN,
    SCAN_CODE_TYPE_CHESTNY_ZNAK,
    SCAN_CODE_TYPE_WEIGHTED_STORE,
  ];

  static final $core.Map<$core.int, ScanCodeType> _byValue = $pb.ProtobufEnum.initByValue(values);
  static ScanCodeType? valueOf($core.int value) => _byValue[value];

  const ScanCodeType._($core.int v, $core.String n) : super(v, n);
}


const _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
