// This is a generated file - do not edit.
//
// Generated from oxwaldfood/v1/oxwaldfood.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use storageZoneDescriptor instead')
const StorageZone$json = {
  '1': 'StorageZone',
  '2': [
    {'1': 'STORAGE_ZONE_UNSPECIFIED', '2': 0},
    {'1': 'STORAGE_ZONE_FRIDGE', '2': 1},
    {'1': 'STORAGE_ZONE_FREEZER', '2': 2},
    {'1': 'STORAGE_ZONE_PANTRY', '2': 3},
  ],
};

/// Descriptor for `StorageZone`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List storageZoneDescriptor = $convert.base64Decode(
    'CgtTdG9yYWdlWm9uZRIcChhTVE9SQUdFX1pPTkVfVU5TUEVDSUZJRUQQABIXChNTVE9SQUdFX1'
    'pPTkVfRlJJREdFEAESGAoUU1RPUkFHRV9aT05FX0ZSRUVaRVIQAhIXChNTVE9SQUdFX1pPTkVf'
    'UEFOVFJZEAM=');

@$core.Deprecated('Use expiryPolicyDescriptor instead')
const ExpiryPolicy$json = {
  '1': 'ExpiryPolicy',
  '2': [
    {'1': 'EXPIRY_POLICY_UNSPECIFIED', '2': 0},
    {'1': 'EXPIRY_POLICY_AUTO_BY_CATEGORY', '2': 1},
    {'1': 'EXPIRY_POLICY_PACKAGE_DATE', '2': 2},
  ],
};

/// Descriptor for `ExpiryPolicy`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List expiryPolicyDescriptor = $convert.base64Decode(
    'CgxFeHBpcnlQb2xpY3kSHQoZRVhQSVJZX1BPTElDWV9VTlNQRUNJRklFRBAAEiIKHkVYUElSWV'
    '9QT0xJQ1lfQVVUT19CWV9DQVRFR09SWRABEh4KGkVYUElSWV9QT0xJQ1lfUEFDS0FHRV9EQVRF'
    'EAI=');

@$core.Deprecated('Use freezePolicyDescriptor instead')
const FreezePolicy$json = {
  '1': 'FreezePolicy',
  '2': [
    {'1': 'FREEZE_POLICY_UNSPECIFIED', '2': 0},
    {'1': 'FREEZE_POLICY_ALLOWED', '2': 1},
    {'1': 'FREEZE_POLICY_WARN_QUALITY', '2': 2},
    {'1': 'FREEZE_POLICY_FORBIDDEN', '2': 3},
  ],
};

/// Descriptor for `FreezePolicy`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List freezePolicyDescriptor = $convert.base64Decode(
    'CgxGcmVlemVQb2xpY3kSHQoZRlJFRVpFX1BPTElDWV9VTlNQRUNJRklFRBAAEhkKFUZSRUVaRV'
    '9QT0xJQ1lfQUxMT1dFRBABEh4KGkZSRUVaRV9QT0xJQ1lfV0FSTl9RVUFMSVRZEAISGwoXRlJF'
    'RVpFX1BPTElDWV9GT1JCSURERU4QAw==');

@$core.Deprecated('Use unitStatusDescriptor instead')
const UnitStatus$json = {
  '1': 'UnitStatus',
  '2': [
    {'1': 'UNIT_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'UNIT_STATUS_IN_STOCK', '2': 1},
    {'1': 'UNIT_STATUS_CONSUMED', '2': 2},
    {'1': 'UNIT_STATUS_DISCARDED', '2': 3},
  ],
};

/// Descriptor for `UnitStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List unitStatusDescriptor = $convert.base64Decode(
    'CgpVbml0U3RhdHVzEhsKF1VOSVRfU1RBVFVTX1VOU1BFQ0lGSUVEEAASGAoUVU5JVF9TVEFUVV'
    'NfSU5fU1RPQ0sQARIYChRVTklUX1NUQVRVU19DT05TVU1FRBACEhkKFVVOSVRfU1RBVFVTX0RJ'
    'U0NBUkRFRBAD');

@$core.Deprecated('Use scanCodeTypeDescriptor instead')
const ScanCodeType$json = {
  '1': 'ScanCodeType',
  '2': [
    {'1': 'SCAN_CODE_TYPE_UNSPECIFIED', '2': 0},
    {'1': 'SCAN_CODE_TYPE_EAN', '2': 1},
    {'1': 'SCAN_CODE_TYPE_CHESTNY_ZNAK', '2': 2},
    {'1': 'SCAN_CODE_TYPE_WEIGHTED_STORE', '2': 3},
  ],
};

/// Descriptor for `ScanCodeType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List scanCodeTypeDescriptor = $convert.base64Decode(
    'CgxTY2FuQ29kZVR5cGUSHgoaU0NBTl9DT0RFX1RZUEVfVU5TUEVDSUZJRUQQABIWChJTQ0FOX0'
    'NPREVfVFlQRV9FQU4QARIfChtTQ0FOX0NPREVfVFlQRV9DSEVTVE5ZX1pOQUsQAhIhCh1TQ0FO'
    'X0NPREVfVFlQRV9XRUlHSFRFRF9TVE9SRRAD');

@$core.Deprecated('Use dataScopeTypeDescriptor instead')
const DataScopeType$json = {
  '1': 'DataScopeType',
  '2': [
    {'1': 'DATA_SCOPE_TYPE_UNSPECIFIED', '2': 0},
    {'1': 'DATA_SCOPE_TYPE_USER', '2': 1},
    {'1': 'DATA_SCOPE_TYPE_FAMILY', '2': 2},
  ],
};

/// Descriptor for `DataScopeType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List dataScopeTypeDescriptor = $convert.base64Decode(
    'Cg1EYXRhU2NvcGVUeXBlEh8KG0RBVEFfU0NPUEVfVFlQRV9VTlNQRUNJRklFRBAAEhgKFERBVE'
    'FfU0NPUEVfVFlQRV9VU0VSEAESGgoWREFUQV9TQ09QRV9UWVBFX0ZBTUlMWRAC');

@$core.Deprecated('Use emptyResponseDescriptor instead')
const EmptyResponse$json = {
  '1': 'EmptyResponse',
};

/// Descriptor for `EmptyResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List emptyResponseDescriptor =
    $convert.base64Decode('Cg1FbXB0eVJlc3BvbnNl');

@$core.Deprecated('Use dataScopeDescriptor instead')
const DataScope$json = {
  '1': 'DataScope',
  '2': [
    {
      '1': 'type',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.DataScopeType',
      '10': 'type'
    },
    {'1': 'scope_id', '3': 2, '4': 1, '5': 9, '10': 'scopeId'},
  ],
};

/// Descriptor for `DataScope`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dataScopeDescriptor = $convert.base64Decode(
    'CglEYXRhU2NvcGUSMAoEdHlwZRgBIAEoDjIcLm94d2FsZGZvb2QudjEuRGF0YVNjb3BlVHlwZV'
    'IEdHlwZRIZCghzY29wZV9pZBgCIAEoCVIHc2NvcGVJZA==');

@$core.Deprecated('Use categoryDescriptor instead')
const Category$json = {
  '1': 'Category',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'slug', '3': 2, '4': 1, '5': 9, '10': 'slug'},
    {'1': 'title_ru', '3': 3, '4': 1, '5': 9, '10': 'titleRu'},
    {
      '1': 'requires_chestny_znak',
      '3': 4,
      '4': 1,
      '5': 8,
      '10': 'requiresChestnyZnak'
    },
    {
      '1': 'expiry_policy',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.ExpiryPolicy',
      '10': 'expiryPolicy'
    },
    {
      '1': 'freeze_policy',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.FreezePolicy',
      '10': 'freezePolicy'
    },
    {'1': 'freeze_note_ru', '3': 7, '4': 1, '5': 9, '10': 'freezeNoteRu'},
    {'1': 'shelf_days_fridge', '3': 8, '4': 1, '5': 5, '10': 'shelfDaysFridge'},
    {'1': 'shelf_days_pantry', '3': 9, '4': 1, '5': 5, '10': 'shelfDaysPantry'},
    {
      '1': 'shelf_days_freezer',
      '3': 10,
      '4': 1,
      '5': 5,
      '10': 'shelfDaysFreezer'
    },
    {'1': 'after_open_hours', '3': 11, '4': 1, '5': 5, '10': 'afterOpenHours'},
    {'1': 'icon_key', '3': 12, '4': 1, '5': 9, '10': 'iconKey'},
    {
      '1': 'default_zone',
      '3': 13,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.StorageZone',
      '10': 'defaultZone'
    },
  ],
};

/// Descriptor for `Category`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List categoryDescriptor = $convert.base64Decode(
    'CghDYXRlZ29yeRIOCgJpZBgBIAEoCVICaWQSEgoEc2x1ZxgCIAEoCVIEc2x1ZxIZCgh0aXRsZV'
    '9ydRgDIAEoCVIHdGl0bGVSdRIyChVyZXF1aXJlc19jaGVzdG55X3puYWsYBCABKAhSE3JlcXVp'
    'cmVzQ2hlc3RueVpuYWsSQAoNZXhwaXJ5X3BvbGljeRgFIAEoDjIbLm94d2FsZGZvb2QudjEuRX'
    'hwaXJ5UG9saWN5UgxleHBpcnlQb2xpY3kSQAoNZnJlZXplX3BvbGljeRgGIAEoDjIbLm94d2Fs'
    'ZGZvb2QudjEuRnJlZXplUG9saWN5UgxmcmVlemVQb2xpY3kSJAoOZnJlZXplX25vdGVfcnUYBy'
    'ABKAlSDGZyZWV6ZU5vdGVSdRIqChFzaGVsZl9kYXlzX2ZyaWRnZRgIIAEoBVIPc2hlbGZEYXlz'
    'RnJpZGdlEioKEXNoZWxmX2RheXNfcGFudHJ5GAkgASgFUg9zaGVsZkRheXNQYW50cnkSLAoSc2'
    'hlbGZfZGF5c19mcmVlemVyGAogASgFUhBzaGVsZkRheXNGcmVlemVyEigKEGFmdGVyX29wZW5f'
    'aG91cnMYCyABKAVSDmFmdGVyT3BlbkhvdXJzEhkKCGljb25fa2V5GAwgASgJUgdpY29uS2V5Ej'
    '0KDGRlZmF1bHRfem9uZRgNIAEoDjIaLm94d2FsZGZvb2QudjEuU3RvcmFnZVpvbmVSC2RlZmF1'
    'bHRab25l');

@$core.Deprecated('Use catalogProductDescriptor instead')
const CatalogProduct$json = {
  '1': 'CatalogProduct',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'gtin', '3': 2, '4': 1, '5': 9, '10': 'gtin'},
    {'1': 'is_weighted', '3': 3, '4': 1, '5': 8, '10': 'isWeighted'},
    {'1': 'title', '3': 4, '4': 1, '5': 9, '10': 'title'},
    {'1': 'variety', '3': 5, '4': 1, '5': 9, '10': 'variety'},
    {'1': 'brand', '3': 6, '4': 1, '5': 9, '10': 'brand'},
    {'1': 'category_id', '3': 7, '4': 1, '5': 9, '10': 'categoryId'},
    {'1': 'category_title_ru', '3': 8, '4': 1, '5': 9, '10': 'categoryTitleRu'},
    {'1': 'image_url', '3': 9, '4': 1, '5': 9, '10': 'imageUrl'},
    {'1': 'kcal_100g', '3': 10, '4': 1, '5': 1, '10': 'kcal100g'},
    {'1': 'proteins_100g', '3': 11, '4': 1, '5': 1, '10': 'proteins100g'},
    {'1': 'fats_100g', '3': 12, '4': 1, '5': 1, '10': 'fats100g'},
    {'1': 'carbs_100g', '3': 13, '4': 1, '5': 1, '10': 'carbs100g'},
    {'1': 'nutriscore', '3': 14, '4': 1, '5': 9, '10': 'nutriscore'},
    {
      '1': 'requires_chestny_znak',
      '3': 15,
      '4': 1,
      '5': 8,
      '10': 'requiresChestnyZnak'
    },
    {
      '1': 'expiry_policy',
      '3': 16,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.ExpiryPolicy',
      '10': 'expiryPolicy'
    },
    {
      '1': 'freeze_policy',
      '3': 17,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.FreezePolicy',
      '10': 'freezePolicy'
    },
    {'1': 'freeze_note_ru', '3': 18, '4': 1, '5': 9, '10': 'freezeNoteRu'},
    {
      '1': 'shelf_days_fridge',
      '3': 19,
      '4': 1,
      '5': 5,
      '10': 'shelfDaysFridge'
    },
    {
      '1': 'shelf_days_pantry',
      '3': 20,
      '4': 1,
      '5': 5,
      '10': 'shelfDaysPantry'
    },
    {
      '1': 'shelf_days_freezer',
      '3': 21,
      '4': 1,
      '5': 5,
      '10': 'shelfDaysFreezer'
    },
    {'1': 'after_open_hours', '3': 22, '4': 1, '5': 5, '10': 'afterOpenHours'},
    {'1': 'icon_key', '3': 23, '4': 1, '5': 9, '10': 'iconKey'},
    {
      '1': 'default_zone',
      '3': 24,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.StorageZone',
      '10': 'defaultZone'
    },
    {'1': 'source', '3': 25, '4': 1, '5': 9, '10': 'source'},
  ],
};

/// Descriptor for `CatalogProduct`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List catalogProductDescriptor = $convert.base64Decode(
    'Cg5DYXRhbG9nUHJvZHVjdBIOCgJpZBgBIAEoCVICaWQSEgoEZ3RpbhgCIAEoCVIEZ3RpbhIfCg'
    'tpc193ZWlnaHRlZBgDIAEoCFIKaXNXZWlnaHRlZBIUCgV0aXRsZRgEIAEoCVIFdGl0bGUSGAoH'
    'dmFyaWV0eRgFIAEoCVIHdmFyaWV0eRIUCgVicmFuZBgGIAEoCVIFYnJhbmQSHwoLY2F0ZWdvcn'
    'lfaWQYByABKAlSCmNhdGVnb3J5SWQSKgoRY2F0ZWdvcnlfdGl0bGVfcnUYCCABKAlSD2NhdGVn'
    'b3J5VGl0bGVSdRIbCglpbWFnZV91cmwYCSABKAlSCGltYWdlVXJsEhsKCWtjYWxfMTAwZxgKIA'
    'EoAVIIa2NhbDEwMGcSIwoNcHJvdGVpbnNfMTAwZxgLIAEoAVIMcHJvdGVpbnMxMDBnEhsKCWZh'
    'dHNfMTAwZxgMIAEoAVIIZmF0czEwMGcSHQoKY2FyYnNfMTAwZxgNIAEoAVIJY2FyYnMxMDBnEh'
    '4KCm51dHJpc2NvcmUYDiABKAlSCm51dHJpc2NvcmUSMgoVcmVxdWlyZXNfY2hlc3RueV96bmFr'
    'GA8gASgIUhNyZXF1aXJlc0NoZXN0bnlabmFrEkAKDWV4cGlyeV9wb2xpY3kYECABKA4yGy5veH'
    'dhbGRmb29kLnYxLkV4cGlyeVBvbGljeVIMZXhwaXJ5UG9saWN5EkAKDWZyZWV6ZV9wb2xpY3kY'
    'ESABKA4yGy5veHdhbGRmb29kLnYxLkZyZWV6ZVBvbGljeVIMZnJlZXplUG9saWN5EiQKDmZyZW'
    'V6ZV9ub3RlX3J1GBIgASgJUgxmcmVlemVOb3RlUnUSKgoRc2hlbGZfZGF5c19mcmlkZ2UYEyAB'
    'KAVSD3NoZWxmRGF5c0ZyaWRnZRIqChFzaGVsZl9kYXlzX3BhbnRyeRgUIAEoBVIPc2hlbGZEYX'
    'lzUGFudHJ5EiwKEnNoZWxmX2RheXNfZnJlZXplchgVIAEoBVIQc2hlbGZEYXlzRnJlZXplchIo'
    'ChBhZnRlcl9vcGVuX2hvdXJzGBYgASgFUg5hZnRlck9wZW5Ib3VycxIZCghpY29uX2tleRgXIA'
    'EoCVIHaWNvbktleRI9CgxkZWZhdWx0X3pvbmUYGCABKA4yGi5veHdhbGRmb29kLnYxLlN0b3Jh'
    'Z2Vab25lUgtkZWZhdWx0Wm9uZRIWCgZzb3VyY2UYGSABKAlSBnNvdXJjZQ==');

@$core.Deprecated('Use resolveScanRequestDescriptor instead')
const ResolveScanRequest$json = {
  '1': 'ResolveScanRequest',
  '2': [
    {'1': 'raw_code', '3': 1, '4': 1, '5': 9, '10': 'rawCode'},
    {
      '1': 'code_type_hint',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.ScanCodeType',
      '10': 'codeTypeHint'
    },
    {'1': 'expected_gtin', '3': 3, '4': 1, '5': 9, '10': 'expectedGtin'},
  ],
};

/// Descriptor for `ResolveScanRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resolveScanRequestDescriptor = $convert.base64Decode(
    'ChJSZXNvbHZlU2NhblJlcXVlc3QSGQoIcmF3X2NvZGUYASABKAlSB3Jhd0NvZGUSQQoOY29kZV'
    '90eXBlX2hpbnQYAiABKA4yGy5veHdhbGRmb29kLnYxLlNjYW5Db2RlVHlwZVIMY29kZVR5cGVI'
    'aW50EiMKDWV4cGVjdGVkX2d0aW4YAyABKAlSDGV4cGVjdGVkR3Rpbg==');

@$core.Deprecated('Use resolveScanResponseDescriptor instead')
const ResolveScanResponse$json = {
  '1': 'ResolveScanResponse',
  '2': [
    {
      '1': 'detected_type',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.ScanCodeType',
      '10': 'detectedType'
    },
    {'1': 'found_in_catalog', '3': 2, '4': 1, '5': 8, '10': 'foundInCatalog'},
    {
      '1': 'product',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.CatalogProduct',
      '10': 'product'
    },
    {
      '1': 'needs_chestny_znak',
      '3': 4,
      '4': 1,
      '5': 8,
      '10': 'needsChestnyZnak'
    },
    {
      '1': 'chestny_znak_verified',
      '3': 5,
      '4': 1,
      '5': 8,
      '10': 'chestnyZnakVerified'
    },
    {'1': 'extracted_gtin', '3': 6, '4': 1, '5': 9, '10': 'extractedGtin'},
    {'1': 'serial_code', '3': 7, '4': 1, '5': 9, '10': 'serialCode'},
    {'1': 'weight_grams', '3': 8, '4': 1, '5': 5, '10': 'weightGrams'},
    {
      '1': 'weighted_plu_prefix',
      '3': 9,
      '4': 1,
      '5': 9,
      '10': 'weightedPluPrefix'
    },
    {
      '1': 'needs_manual_expiry',
      '3': 10,
      '4': 1,
      '5': 8,
      '10': 'needsManualExpiry'
    },
    {
      '1': 'suggested_expires_at_unix',
      '3': 11,
      '4': 1,
      '5': 3,
      '10': 'suggestedExpiresAtUnix'
    },
    {'1': 'expiry_source', '3': 12, '4': 1, '5': 9, '10': 'expirySource'},
    {
      '1': 'suggested_zone',
      '3': 13,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.StorageZone',
      '10': 'suggestedZone'
    },
    {'1': 'warning_message', '3': 14, '4': 1, '5': 9, '10': 'warningMessage'},
  ],
};

/// Descriptor for `ResolveScanResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resolveScanResponseDescriptor = $convert.base64Decode(
    'ChNSZXNvbHZlU2NhblJlc3BvbnNlEkAKDWRldGVjdGVkX3R5cGUYASABKA4yGy5veHdhbGRmb2'
    '9kLnYxLlNjYW5Db2RlVHlwZVIMZGV0ZWN0ZWRUeXBlEigKEGZvdW5kX2luX2NhdGFsb2cYAiAB'
    'KAhSDmZvdW5kSW5DYXRhbG9nEjcKB3Byb2R1Y3QYAyABKAsyHS5veHdhbGRmb29kLnYxLkNhdG'
    'Fsb2dQcm9kdWN0Ugdwcm9kdWN0EiwKEm5lZWRzX2NoZXN0bnlfem5haxgEIAEoCFIQbmVlZHND'
    'aGVzdG55Wm5haxIyChVjaGVzdG55X3puYWtfdmVyaWZpZWQYBSABKAhSE2NoZXN0bnlabmFrVm'
    'VyaWZpZWQSJQoOZXh0cmFjdGVkX2d0aW4YBiABKAlSDWV4dHJhY3RlZEd0aW4SHwoLc2VyaWFs'
    'X2NvZGUYByABKAlSCnNlcmlhbENvZGUSIQoMd2VpZ2h0X2dyYW1zGAggASgFUgt3ZWlnaHRHcm'
    'FtcxIuChN3ZWlnaHRlZF9wbHVfcHJlZml4GAkgASgJUhF3ZWlnaHRlZFBsdVByZWZpeBIuChNu'
    'ZWVkc19tYW51YWxfZXhwaXJ5GAogASgIUhFuZWVkc01hbnVhbEV4cGlyeRI5ChlzdWdnZXN0ZW'
    'RfZXhwaXJlc19hdF91bml4GAsgASgDUhZzdWdnZXN0ZWRFeHBpcmVzQXRVbml4EiMKDWV4cGly'
    'eV9zb3VyY2UYDCABKAlSDGV4cGlyeVNvdXJjZRJBCg5zdWdnZXN0ZWRfem9uZRgNIAEoDjIaLm'
    '94d2FsZGZvb2QudjEuU3RvcmFnZVpvbmVSDXN1Z2dlc3RlZFpvbmUSJwoPd2FybmluZ19tZXNz'
    'YWdlGA4gASgJUg53YXJuaW5nTWVzc2FnZQ==');

@$core.Deprecated('Use bindWeightedCodeRequestDescriptor instead')
const BindWeightedCodeRequest$json = {
  '1': 'BindWeightedCodeRequest',
  '2': [
    {'1': 'plu_prefix', '3': 1, '4': 1, '5': 9, '10': 'pluPrefix'},
    {'1': 'product_id', '3': 2, '4': 1, '5': 9, '10': 'productId'},
    {'1': 'store_hint', '3': 3, '4': 1, '5': 9, '10': 'storeHint'},
  ],
};

/// Descriptor for `BindWeightedCodeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bindWeightedCodeRequestDescriptor = $convert.base64Decode(
    'ChdCaW5kV2VpZ2h0ZWRDb2RlUmVxdWVzdBIdCgpwbHVfcHJlZml4GAEgASgJUglwbHVQcmVmaX'
    'gSHQoKcHJvZHVjdF9pZBgCIAEoCVIJcHJvZHVjdElkEh0KCnN0b3JlX2hpbnQYAyABKAlSCXN0'
    'b3JlSGludA==');

@$core.Deprecated('Use searchCatalogRequestDescriptor instead')
const SearchCatalogRequest$json = {
  '1': 'SearchCatalogRequest',
  '2': [
    {'1': 'query', '3': 1, '4': 1, '5': 9, '10': 'query'},
    {'1': 'weighted_only', '3': 2, '4': 1, '5': 8, '10': 'weightedOnly'},
    {'1': 'limit', '3': 3, '4': 1, '5': 5, '10': 'limit'},
  ],
};

/// Descriptor for `SearchCatalogRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List searchCatalogRequestDescriptor = $convert.base64Decode(
    'ChRTZWFyY2hDYXRhbG9nUmVxdWVzdBIUCgVxdWVyeRgBIAEoCVIFcXVlcnkSIwoNd2VpZ2h0ZW'
    'Rfb25seRgCIAEoCFIMd2VpZ2h0ZWRPbmx5EhQKBWxpbWl0GAMgASgFUgVsaW1pdA==');

@$core.Deprecated('Use searchCatalogResponseDescriptor instead')
const SearchCatalogResponse$json = {
  '1': 'SearchCatalogResponse',
  '2': [
    {
      '1': 'products',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.oxwaldfood.v1.CatalogProduct',
      '10': 'products'
    },
  ],
};

/// Descriptor for `SearchCatalogResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List searchCatalogResponseDescriptor = $convert.base64Decode(
    'ChVTZWFyY2hDYXRhbG9nUmVzcG9uc2USOQoIcHJvZHVjdHMYASADKAsyHS5veHdhbGRmb29kLn'
    'YxLkNhdGFsb2dQcm9kdWN0Ughwcm9kdWN0cw==');

@$core.Deprecated('Use upsertCatalogProductRequestDescriptor instead')
const UpsertCatalogProductRequest$json = {
  '1': 'UpsertCatalogProductRequest',
  '2': [
    {'1': 'id', '3': 12, '4': 1, '5': 9, '9': 0, '10': 'id', '17': true},
    {'1': 'gtin', '3': 1, '4': 1, '5': 9, '10': 'gtin'},
    {'1': 'is_weighted', '3': 2, '4': 1, '5': 8, '10': 'isWeighted'},
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
    {'1': 'variety', '3': 4, '4': 1, '5': 9, '10': 'variety'},
    {'1': 'brand', '3': 5, '4': 1, '5': 9, '10': 'brand'},
    {'1': 'category_id', '3': 6, '4': 1, '5': 9, '10': 'categoryId'},
    {
      '1': 'custom_after_open_hours',
      '3': 7,
      '4': 1,
      '5': 5,
      '10': 'customAfterOpenHours'
    },
    {'1': 'kcal_100g', '3': 8, '4': 1, '5': 1, '10': 'kcal100g'},
    {'1': 'proteins_100g', '3': 9, '4': 1, '5': 1, '10': 'proteins100g'},
    {'1': 'fats_100g', '3': 10, '4': 1, '5': 1, '10': 'fats100g'},
    {'1': 'carbs_100g', '3': 11, '4': 1, '5': 1, '10': 'carbs100g'},
  ],
  '8': [
    {'1': '_id'},
  ],
};

/// Descriptor for `UpsertCatalogProductRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertCatalogProductRequestDescriptor = $convert.base64Decode(
    'ChtVcHNlcnRDYXRhbG9nUHJvZHVjdFJlcXVlc3QSEwoCaWQYDCABKAlIAFICaWSIAQESEgoEZ3'
    'RpbhgBIAEoCVIEZ3RpbhIfCgtpc193ZWlnaHRlZBgCIAEoCFIKaXNXZWlnaHRlZBIUCgV0aXRs'
    'ZRgDIAEoCVIFdGl0bGUSGAoHdmFyaWV0eRgEIAEoCVIHdmFyaWV0eRIUCgVicmFuZBgFIAEoCV'
    'IFYnJhbmQSHwoLY2F0ZWdvcnlfaWQYBiABKAlSCmNhdGVnb3J5SWQSNQoXY3VzdG9tX2FmdGVy'
    'X29wZW5faG91cnMYByABKAVSFGN1c3RvbUFmdGVyT3BlbkhvdXJzEhsKCWtjYWxfMTAwZxgIIA'
    'EoAVIIa2NhbDEwMGcSIwoNcHJvdGVpbnNfMTAwZxgJIAEoAVIMcHJvdGVpbnMxMDBnEhsKCWZh'
    'dHNfMTAwZxgKIAEoAVIIZmF0czEwMGcSHQoKY2FyYnNfMTAwZxgLIAEoAVIJY2FyYnMxMDBnQg'
    'UKA19pZA==');

@$core.Deprecated('Use listCategoriesRequestDescriptor instead')
const ListCategoriesRequest$json = {
  '1': 'ListCategoriesRequest',
};

/// Descriptor for `ListCategoriesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listCategoriesRequestDescriptor =
    $convert.base64Decode('ChVMaXN0Q2F0ZWdvcmllc1JlcXVlc3Q=');

@$core.Deprecated('Use listCategoriesResponseDescriptor instead')
const ListCategoriesResponse$json = {
  '1': 'ListCategoriesResponse',
  '2': [
    {
      '1': 'categories',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.oxwaldfood.v1.Category',
      '10': 'categories'
    },
  ],
};

/// Descriptor for `ListCategoriesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listCategoriesResponseDescriptor =
    $convert.base64Decode(
        'ChZMaXN0Q2F0ZWdvcmllc1Jlc3BvbnNlEjcKCmNhdGVnb3JpZXMYASADKAsyFy5veHdhbGRmb2'
        '9kLnYxLkNhdGVnb3J5UgpjYXRlZ29yaWVz');

@$core.Deprecated('Use inventoryUnitDescriptor instead')
const InventoryUnit$json = {
  '1': 'InventoryUnit',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'product_id', '3': 2, '4': 1, '5': 9, '10': 'productId'},
    {
      '1': 'product',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.CatalogProduct',
      '10': 'product'
    },
    {
      '1': 'storage_zone',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.StorageZone',
      '10': 'storageZone'
    },
    {'1': 'weight_grams', '3': 5, '4': 1, '5': 5, '10': 'weightGrams'},
    {'1': 'quantity_label', '3': 6, '4': 1, '5': 9, '10': 'quantityLabel'},
    {'1': 'serial_code', '3': 7, '4': 1, '5': 9, '10': 'serialCode'},
    {'1': 'has_chestny_znak', '3': 8, '4': 1, '5': 8, '10': 'hasChestnyZnak'},
    {'1': 'added_at_unix', '3': 9, '4': 1, '5': 3, '10': 'addedAtUnix'},
    {
      '1': 'sealed_expires_at_unix',
      '3': 10,
      '4': 1,
      '5': 3,
      '10': 'sealedExpiresAtUnix'
    },
    {'1': 'is_opened', '3': 11, '4': 1, '5': 8, '10': 'isOpened'},
    {'1': 'opened_at_unix', '3': 12, '4': 1, '5': 3, '10': 'openedAtUnix'},
    {'1': 'after_open_hours', '3': 13, '4': 1, '5': 5, '10': 'afterOpenHours'},
    {
      '1': 'effective_expires_at_unix',
      '3': 14,
      '4': 1,
      '5': 3,
      '10': 'effectiveExpiresAtUnix'
    },
    {
      '1': 'status',
      '3': 15,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.UnitStatus',
      '10': 'status'
    },
    {'1': 'closed_at_unix', '3': 16, '4': 1, '5': 3, '10': 'closedAtUnix'},
    {'1': 'updated_at_unix', '3': 17, '4': 1, '5': 3, '10': 'updatedAtUnix'},
    {
      '1': 'scope',
      '3': 18,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `InventoryUnit`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List inventoryUnitDescriptor = $convert.base64Decode(
    'Cg1JbnZlbnRvcnlVbml0Eg4KAmlkGAEgASgJUgJpZBIdCgpwcm9kdWN0X2lkGAIgASgJUglwcm'
    '9kdWN0SWQSNwoHcHJvZHVjdBgDIAEoCzIdLm94d2FsZGZvb2QudjEuQ2F0YWxvZ1Byb2R1Y3RS'
    'B3Byb2R1Y3QSPQoMc3RvcmFnZV96b25lGAQgASgOMhoub3h3YWxkZm9vZC52MS5TdG9yYWdlWm'
    '9uZVILc3RvcmFnZVpvbmUSIQoMd2VpZ2h0X2dyYW1zGAUgASgFUgt3ZWlnaHRHcmFtcxIlCg5x'
    'dWFudGl0eV9sYWJlbBgGIAEoCVINcXVhbnRpdHlMYWJlbBIfCgtzZXJpYWxfY29kZRgHIAEoCV'
    'IKc2VyaWFsQ29kZRIoChBoYXNfY2hlc3RueV96bmFrGAggASgIUg5oYXNDaGVzdG55Wm5haxIi'
    'Cg1hZGRlZF9hdF91bml4GAkgASgDUgthZGRlZEF0VW5peBIzChZzZWFsZWRfZXhwaXJlc19hdF'
    '91bml4GAogASgDUhNzZWFsZWRFeHBpcmVzQXRVbml4EhsKCWlzX29wZW5lZBgLIAEoCFIIaXNP'
    'cGVuZWQSJAoOb3BlbmVkX2F0X3VuaXgYDCABKANSDG9wZW5lZEF0VW5peBIoChBhZnRlcl9vcG'
    'VuX2hvdXJzGA0gASgFUg5hZnRlck9wZW5Ib3VycxI5ChllZmZlY3RpdmVfZXhwaXJlc19hdF91'
    'bml4GA4gASgDUhZlZmZlY3RpdmVFeHBpcmVzQXRVbml4EjEKBnN0YXR1cxgPIAEoDjIZLm94d2'
    'FsZGZvb2QudjEuVW5pdFN0YXR1c1IGc3RhdHVzEiQKDmNsb3NlZF9hdF91bml4GBAgASgDUgxj'
    'bG9zZWRBdFVuaXgSJgoPdXBkYXRlZF9hdF91bml4GBEgASgDUg11cGRhdGVkQXRVbml4Ei4KBX'
    'Njb3BlGBIgASgLMhgub3h3YWxkZm9vZC52MS5EYXRhU2NvcGVSBXNjb3Bl');

@$core.Deprecated('Use addUnitInputDescriptor instead')
const AddUnitInput$json = {
  '1': 'AddUnitInput',
  '2': [
    {'1': 'client_unit_id', '3': 1, '4': 1, '5': 9, '10': 'clientUnitId'},
    {'1': 'product_id', '3': 2, '4': 1, '5': 9, '10': 'productId'},
    {
      '1': 'storage_zone',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.StorageZone',
      '10': 'storageZone'
    },
    {'1': 'weight_grams', '3': 4, '4': 1, '5': 5, '10': 'weightGrams'},
    {'1': 'quantity_label', '3': 5, '4': 1, '5': 9, '10': 'quantityLabel'},
    {'1': 'serial_code', '3': 6, '4': 1, '5': 9, '10': 'serialCode'},
    {'1': 'has_chestny_znak', '3': 7, '4': 1, '5': 8, '10': 'hasChestnyZnak'},
    {
      '1': 'sealed_expires_at_unix',
      '3': 8,
      '4': 1,
      '5': 3,
      '10': 'sealedExpiresAtUnix'
    },
    {'1': 'after_open_hours', '3': 9, '4': 1, '5': 5, '10': 'afterOpenHours'},
  ],
};

/// Descriptor for `AddUnitInput`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addUnitInputDescriptor = $convert.base64Decode(
    'CgxBZGRVbml0SW5wdXQSJAoOY2xpZW50X3VuaXRfaWQYASABKAlSDGNsaWVudFVuaXRJZBIdCg'
    'pwcm9kdWN0X2lkGAIgASgJUglwcm9kdWN0SWQSPQoMc3RvcmFnZV96b25lGAMgASgOMhoub3h3'
    'YWxkZm9vZC52MS5TdG9yYWdlWm9uZVILc3RvcmFnZVpvbmUSIQoMd2VpZ2h0X2dyYW1zGAQgAS'
    'gFUgt3ZWlnaHRHcmFtcxIlCg5xdWFudGl0eV9sYWJlbBgFIAEoCVINcXVhbnRpdHlMYWJlbBIf'
    'CgtzZXJpYWxfY29kZRgGIAEoCVIKc2VyaWFsQ29kZRIoChBoYXNfY2hlc3RueV96bmFrGAcgAS'
    'gIUg5oYXNDaGVzdG55Wm5haxIzChZzZWFsZWRfZXhwaXJlc19hdF91bml4GAggASgDUhNzZWFs'
    'ZWRFeHBpcmVzQXRVbml4EigKEGFmdGVyX29wZW5faG91cnMYCSABKAVSDmFmdGVyT3BlbkhvdX'
    'Jz');

@$core.Deprecated('Use addUnitsRequestDescriptor instead')
const AddUnitsRequest$json = {
  '1': 'AddUnitsRequest',
  '2': [
    {
      '1': 'units',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.oxwaldfood.v1.AddUnitInput',
      '10': 'units'
    },
    {
      '1': 'scope',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `AddUnitsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addUnitsRequestDescriptor = $convert.base64Decode(
    'Cg9BZGRVbml0c1JlcXVlc3QSMQoFdW5pdHMYASADKAsyGy5veHdhbGRmb29kLnYxLkFkZFVuaX'
    'RJbnB1dFIFdW5pdHMSLgoFc2NvcGUYAiABKAsyGC5veHdhbGRmb29kLnYxLkRhdGFTY29wZVIF'
    'c2NvcGU=');

@$core.Deprecated('Use addUnitsResponseDescriptor instead')
const AddUnitsResponse$json = {
  '1': 'AddUnitsResponse',
  '2': [
    {
      '1': 'units',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.oxwaldfood.v1.InventoryUnit',
      '10': 'units'
    },
    {
      '1': 'scope',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `AddUnitsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addUnitsResponseDescriptor = $convert.base64Decode(
    'ChBBZGRVbml0c1Jlc3BvbnNlEjIKBXVuaXRzGAEgAygLMhwub3h3YWxkZm9vZC52MS5JbnZlbn'
    'RvcnlVbml0UgV1bml0cxIuCgVzY29wZRgCIAEoCzIYLm94d2FsZGZvb2QudjEuRGF0YVNjb3Bl'
    'UgVzY29wZQ==');

@$core.Deprecated('Use listUnitsRequestDescriptor instead')
const ListUnitsRequest$json = {
  '1': 'ListUnitsRequest',
  '2': [
    {
      '1': 'zone_filter',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.StorageZone',
      '10': 'zoneFilter'
    },
    {'1': 'include_closed', '3': 2, '4': 1, '5': 8, '10': 'includeClosed'},
    {
      '1': 'scope',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `ListUnitsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listUnitsRequestDescriptor = $convert.base64Decode(
    'ChBMaXN0VW5pdHNSZXF1ZXN0EjsKC3pvbmVfZmlsdGVyGAEgASgOMhoub3h3YWxkZm9vZC52MS'
    '5TdG9yYWdlWm9uZVIKem9uZUZpbHRlchIlCg5pbmNsdWRlX2Nsb3NlZBgCIAEoCFINaW5jbHVk'
    'ZUNsb3NlZBIuCgVzY29wZRgDIAEoCzIYLm94d2FsZGZvb2QudjEuRGF0YVNjb3BlUgVzY29wZQ'
    '==');

@$core.Deprecated('Use listUnitsResponseDescriptor instead')
const ListUnitsResponse$json = {
  '1': 'ListUnitsResponse',
  '2': [
    {
      '1': 'units',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.oxwaldfood.v1.InventoryUnit',
      '10': 'units'
    },
    {'1': 'server_time_unix', '3': 2, '4': 1, '5': 3, '10': 'serverTimeUnix'},
    {
      '1': 'scope',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `ListUnitsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listUnitsResponseDescriptor = $convert.base64Decode(
    'ChFMaXN0VW5pdHNSZXNwb25zZRIyCgV1bml0cxgBIAMoCzIcLm94d2FsZGZvb2QudjEuSW52ZW'
    '50b3J5VW5pdFIFdW5pdHMSKAoQc2VydmVyX3RpbWVfdW5peBgCIAEoA1IOc2VydmVyVGltZVVu'
    'aXgSLgoFc2NvcGUYAyABKAsyGC5veHdhbGRmb29kLnYxLkRhdGFTY29wZVIFc2NvcGU=');

@$core.Deprecated('Use openUnitRequestDescriptor instead')
const OpenUnitRequest$json = {
  '1': 'OpenUnitRequest',
  '2': [
    {'1': 'unit_id', '3': 1, '4': 1, '5': 9, '10': 'unitId'},
    {'1': 'product_id', '3': 2, '4': 1, '5': 9, '10': 'productId'},
    {
      '1': 'storage_zone',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.StorageZone',
      '10': 'storageZone'
    },
    {
      '1': 'override_after_open_hours',
      '3': 4,
      '4': 1,
      '5': 5,
      '10': 'overrideAfterOpenHours'
    },
    {
      '1': 'scope',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `OpenUnitRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List openUnitRequestDescriptor = $convert.base64Decode(
    'Cg9PcGVuVW5pdFJlcXVlc3QSFwoHdW5pdF9pZBgBIAEoCVIGdW5pdElkEh0KCnByb2R1Y3RfaW'
    'QYAiABKAlSCXByb2R1Y3RJZBI9CgxzdG9yYWdlX3pvbmUYAyABKA4yGi5veHdhbGRmb29kLnYx'
    'LlN0b3JhZ2Vab25lUgtzdG9yYWdlWm9uZRI5ChlvdmVycmlkZV9hZnRlcl9vcGVuX2hvdXJzGA'
    'QgASgFUhZvdmVycmlkZUFmdGVyT3BlbkhvdXJzEi4KBXNjb3BlGAUgASgLMhgub3h3YWxkZm9v'
    'ZC52MS5EYXRhU2NvcGVSBXNjb3Bl');

@$core.Deprecated('Use unopenUnitRequestDescriptor instead')
const UnopenUnitRequest$json = {
  '1': 'UnopenUnitRequest',
  '2': [
    {'1': 'unit_id', '3': 1, '4': 1, '5': 9, '10': 'unitId'},
    {
      '1': 'scope',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `UnopenUnitRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unopenUnitRequestDescriptor = $convert.base64Decode(
    'ChFVbm9wZW5Vbml0UmVxdWVzdBIXCgd1bml0X2lkGAEgASgJUgZ1bml0SWQSLgoFc2NvcGUYAi'
    'ABKAsyGC5veHdhbGRmb29kLnYxLkRhdGFTY29wZVIFc2NvcGU=');

@$core.Deprecated('Use completeUnitRequestDescriptor instead')
const CompleteUnitRequest$json = {
  '1': 'CompleteUnitRequest',
  '2': [
    {'1': 'unit_id', '3': 1, '4': 1, '5': 9, '10': 'unitId'},
    {'1': 'product_id', '3': 2, '4': 1, '5': 9, '10': 'productId'},
    {
      '1': 'storage_zone',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.StorageZone',
      '10': 'storageZone'
    },
    {
      '1': 'target_status',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.UnitStatus',
      '10': 'targetStatus'
    },
    {
      '1': 'scope',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `CompleteUnitRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List completeUnitRequestDescriptor = $convert.base64Decode(
    'ChNDb21wbGV0ZVVuaXRSZXF1ZXN0EhcKB3VuaXRfaWQYASABKAlSBnVuaXRJZBIdCgpwcm9kdW'
    'N0X2lkGAIgASgJUglwcm9kdWN0SWQSPQoMc3RvcmFnZV96b25lGAMgASgOMhoub3h3YWxkZm9v'
    'ZC52MS5TdG9yYWdlWm9uZVILc3RvcmFnZVpvbmUSPgoNdGFyZ2V0X3N0YXR1cxgEIAEoDjIZLm'
    '94d2FsZGZvb2QudjEuVW5pdFN0YXR1c1IMdGFyZ2V0U3RhdHVzEi4KBXNjb3BlGAUgASgLMhgu'
    'b3h3YWxkZm9vZC52MS5EYXRhU2NvcGVSBXNjb3Bl');

@$core.Deprecated('Use restoreUnitRequestDescriptor instead')
const RestoreUnitRequest$json = {
  '1': 'RestoreUnitRequest',
  '2': [
    {'1': 'unit_id', '3': 1, '4': 1, '5': 9, '10': 'unitId'},
    {
      '1': 'scope',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `RestoreUnitRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List restoreUnitRequestDescriptor = $convert.base64Decode(
    'ChJSZXN0b3JlVW5pdFJlcXVlc3QSFwoHdW5pdF9pZBgBIAEoCVIGdW5pdElkEi4KBXNjb3BlGA'
    'IgASgLMhgub3h3YWxkZm9vZC52MS5EYXRhU2NvcGVSBXNjb3Bl');

@$core.Deprecated('Use moveToZoneRequestDescriptor instead')
const MoveToZoneRequest$json = {
  '1': 'MoveToZoneRequest',
  '2': [
    {'1': 'unit_id', '3': 1, '4': 1, '5': 9, '10': 'unitId'},
    {'1': 'product_id', '3': 2, '4': 1, '5': 9, '10': 'productId'},
    {
      '1': 'from_zone',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.StorageZone',
      '10': 'fromZone'
    },
    {
      '1': 'target_zone',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.StorageZone',
      '10': 'targetZone'
    },
    {'1': 'force_freeze', '3': 5, '4': 1, '5': 8, '10': 'forceFreeze'},
    {
      '1': 'scope',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `MoveToZoneRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List moveToZoneRequestDescriptor = $convert.base64Decode(
    'ChFNb3ZlVG9ab25lUmVxdWVzdBIXCgd1bml0X2lkGAEgASgJUgZ1bml0SWQSHQoKcHJvZHVjdF'
    '9pZBgCIAEoCVIJcHJvZHVjdElkEjcKCWZyb21fem9uZRgDIAEoDjIaLm94d2FsZGZvb2QudjEu'
    'U3RvcmFnZVpvbmVSCGZyb21ab25lEjsKC3RhcmdldF96b25lGAQgASgOMhoub3h3YWxkZm9vZC'
    '52MS5TdG9yYWdlWm9uZVIKdGFyZ2V0Wm9uZRIhCgxmb3JjZV9mcmVlemUYBSABKAhSC2ZvcmNl'
    'RnJlZXplEi4KBXNjb3BlGAYgASgLMhgub3h3YWxkZm9vZC52MS5EYXRhU2NvcGVSBXNjb3Bl');

@$core.Deprecated('Use moveToZoneResponseDescriptor instead')
const MoveToZoneResponse$json = {
  '1': 'MoveToZoneResponse',
  '2': [
    {'1': 'moved', '3': 1, '4': 1, '5': 8, '10': 'moved'},
    {
      '1': 'freeze_policy',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.oxwaldfood.v1.FreezePolicy',
      '10': 'freezePolicy'
    },
    {'1': 'warning_message', '3': 3, '4': 1, '5': 9, '10': 'warningMessage'},
    {
      '1': 'unit',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.InventoryUnit',
      '10': 'unit'
    },
    {
      '1': 'scope',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `MoveToZoneResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List moveToZoneResponseDescriptor = $convert.base64Decode(
    'ChJNb3ZlVG9ab25lUmVzcG9uc2USFAoFbW92ZWQYASABKAhSBW1vdmVkEkAKDWZyZWV6ZV9wb2'
    'xpY3kYAiABKA4yGy5veHdhbGRmb29kLnYxLkZyZWV6ZVBvbGljeVIMZnJlZXplUG9saWN5EicK'
    'D3dhcm5pbmdfbWVzc2FnZRgDIAEoCVIOd2FybmluZ01lc3NhZ2USMAoEdW5pdBgEIAEoCzIcLm'
    '94d2FsZGZvb2QudjEuSW52ZW50b3J5VW5pdFIEdW5pdBIuCgVzY29wZRgFIAEoCzIYLm94d2Fs'
    'ZGZvb2QudjEuRGF0YVNjb3BlUgVzY29wZQ==');

@$core.Deprecated('Use updateUnitRequestDescriptor instead')
const UpdateUnitRequest$json = {
  '1': 'UpdateUnitRequest',
  '2': [
    {'1': 'unit_id', '3': 1, '4': 1, '5': 9, '10': 'unitId'},
    {
      '1': 'sealed_expires_at_unix',
      '3': 2,
      '4': 1,
      '5': 3,
      '10': 'sealedExpiresAtUnix'
    },
    {'1': 'quantity_label', '3': 3, '4': 1, '5': 9, '10': 'quantityLabel'},
    {
      '1': 'scope',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `UpdateUnitRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateUnitRequestDescriptor = $convert.base64Decode(
    'ChFVcGRhdGVVbml0UmVxdWVzdBIXCgd1bml0X2lkGAEgASgJUgZ1bml0SWQSMwoWc2VhbGVkX2'
    'V4cGlyZXNfYXRfdW5peBgCIAEoA1ITc2VhbGVkRXhwaXJlc0F0VW5peBIlCg5xdWFudGl0eV9s'
    'YWJlbBgDIAEoCVINcXVhbnRpdHlMYWJlbBIuCgVzY29wZRgEIAEoCzIYLm94d2FsZGZvb2Qudj'
    'EuRGF0YVNjb3BlUgVzY29wZQ==');

@$core.Deprecated('Use syncSnapshotRequestDescriptor instead')
const SyncSnapshotRequest$json = {
  '1': 'SyncSnapshotRequest',
  '2': [
    {'1': 'since_unix', '3': 1, '4': 1, '5': 3, '10': 'sinceUnix'},
    {
      '1': 'scope',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `SyncSnapshotRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List syncSnapshotRequestDescriptor = $convert.base64Decode(
    'ChNTeW5jU25hcHNob3RSZXF1ZXN0Eh0KCnNpbmNlX3VuaXgYASABKANSCXNpbmNlVW5peBIuCg'
    'VzY29wZRgCIAEoCzIYLm94d2FsZGZvb2QudjEuRGF0YVNjb3BlUgVzY29wZQ==');

@$core.Deprecated('Use syncSnapshotResponseDescriptor instead')
const SyncSnapshotResponse$json = {
  '1': 'SyncSnapshotResponse',
  '2': [
    {
      '1': 'units',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.oxwaldfood.v1.InventoryUnit',
      '10': 'units'
    },
    {
      '1': 'catalog_products',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.oxwaldfood.v1.CatalogProduct',
      '10': 'catalogProducts'
    },
    {
      '1': 'categories',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.oxwaldfood.v1.Category',
      '10': 'categories'
    },
    {
      '1': 'shopping_lists',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.oxwaldfood.v1.ShoppingList',
      '10': 'shoppingLists'
    },
    {'1': 'server_time_unix', '3': 5, '4': 1, '5': 3, '10': 'serverTimeUnix'},
    {
      '1': 'scope',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `SyncSnapshotResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List syncSnapshotResponseDescriptor = $convert.base64Decode(
    'ChRTeW5jU25hcHNob3RSZXNwb25zZRIyCgV1bml0cxgBIAMoCzIcLm94d2FsZGZvb2QudjEuSW'
    '52ZW50b3J5VW5pdFIFdW5pdHMSSAoQY2F0YWxvZ19wcm9kdWN0cxgCIAMoCzIdLm94d2FsZGZv'
    'b2QudjEuQ2F0YWxvZ1Byb2R1Y3RSD2NhdGFsb2dQcm9kdWN0cxI3CgpjYXRlZ29yaWVzGAMgAy'
    'gLMhcub3h3YWxkZm9vZC52MS5DYXRlZ29yeVIKY2F0ZWdvcmllcxJCCg5zaG9wcGluZ19saXN0'
    'cxgEIAMoCzIbLm94d2FsZGZvb2QudjEuU2hvcHBpbmdMaXN0Ug1zaG9wcGluZ0xpc3RzEigKEH'
    'NlcnZlcl90aW1lX3VuaXgYBSABKANSDnNlcnZlclRpbWVVbml4Ei4KBXNjb3BlGAYgASgLMhgu'
    'b3h3YWxkZm9vZC52MS5EYXRhU2NvcGVSBXNjb3Bl');

@$core.Deprecated('Use shoppingListItemDescriptor instead')
const ShoppingListItem$json = {
  '1': 'ShoppingListItem',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'list_id', '3': 2, '4': 1, '5': 9, '10': 'listId'},
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
    {'1': 'quantity_label', '3': 4, '4': 1, '5': 9, '10': 'quantityLabel'},
    {'1': 'is_checked', '3': 5, '4': 1, '5': 8, '10': 'isChecked'},
    {'1': 'sort_order', '3': 6, '4': 1, '5': 5, '10': 'sortOrder'},
    {'1': 'updated_at_unix', '3': 7, '4': 1, '5': 3, '10': 'updatedAtUnix'},
    {
      '1': 'scope',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `ShoppingListItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List shoppingListItemDescriptor = $convert.base64Decode(
    'ChBTaG9wcGluZ0xpc3RJdGVtEg4KAmlkGAEgASgJUgJpZBIXCgdsaXN0X2lkGAIgASgJUgZsaX'
    'N0SWQSFAoFdGl0bGUYAyABKAlSBXRpdGxlEiUKDnF1YW50aXR5X2xhYmVsGAQgASgJUg1xdWFu'
    'dGl0eUxhYmVsEh0KCmlzX2NoZWNrZWQYBSABKAhSCWlzQ2hlY2tlZBIdCgpzb3J0X29yZGVyGA'
    'YgASgFUglzb3J0T3JkZXISJgoPdXBkYXRlZF9hdF91bml4GAcgASgDUg11cGRhdGVkQXRVbml4'
    'Ei4KBXNjb3BlGAggASgLMhgub3h3YWxkZm9vZC52MS5EYXRhU2NvcGVSBXNjb3Bl');

@$core.Deprecated('Use shoppingListDescriptor instead')
const ShoppingList$json = {
  '1': 'ShoppingList',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'share_token', '3': 3, '4': 1, '5': 9, '10': 'shareToken'},
    {'1': 'share_url', '3': 4, '4': 1, '5': 9, '10': 'shareUrl'},
    {'1': 'share_editable', '3': 5, '4': 1, '5': 8, '10': 'shareEditable'},
    {
      '1': 'reminder_days_mask',
      '3': 6,
      '4': 1,
      '5': 5,
      '10': 'reminderDaysMask'
    },
    {'1': 'reminder_time', '3': 7, '4': 1, '5': 9, '10': 'reminderTime'},
    {
      '1': 'items',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.oxwaldfood.v1.ShoppingListItem',
      '10': 'items'
    },
    {'1': 'updated_at_unix', '3': 9, '4': 1, '5': 3, '10': 'updatedAtUnix'},
    {
      '1': 'scope',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `ShoppingList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List shoppingListDescriptor = $convert.base64Decode(
    'CgxTaG9wcGluZ0xpc3QSDgoCaWQYASABKAlSAmlkEhQKBXRpdGxlGAIgASgJUgV0aXRsZRIfCg'
    'tzaGFyZV90b2tlbhgDIAEoCVIKc2hhcmVUb2tlbhIbCglzaGFyZV91cmwYBCABKAlSCHNoYXJl'
    'VXJsEiUKDnNoYXJlX2VkaXRhYmxlGAUgASgIUg1zaGFyZUVkaXRhYmxlEiwKEnJlbWluZGVyX2'
    'RheXNfbWFzaxgGIAEoBVIQcmVtaW5kZXJEYXlzTWFzaxIjCg1yZW1pbmRlcl90aW1lGAcgASgJ'
    'UgxyZW1pbmRlclRpbWUSNQoFaXRlbXMYCCADKAsyHy5veHdhbGRmb29kLnYxLlNob3BwaW5nTG'
    'lzdEl0ZW1SBWl0ZW1zEiYKD3VwZGF0ZWRfYXRfdW5peBgJIAEoA1INdXBkYXRlZEF0VW5peBIu'
    'CgVzY29wZRgKIAEoCzIYLm94d2FsZGZvb2QudjEuRGF0YVNjb3BlUgVzY29wZQ==');

@$core.Deprecated('Use listShoppingListsRequestDescriptor instead')
const ListShoppingListsRequest$json = {
  '1': 'ListShoppingListsRequest',
  '2': [
    {
      '1': 'scope',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `ListShoppingListsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listShoppingListsRequestDescriptor =
    $convert.base64Decode(
        'ChhMaXN0U2hvcHBpbmdMaXN0c1JlcXVlc3QSLgoFc2NvcGUYASABKAsyGC5veHdhbGRmb29kLn'
        'YxLkRhdGFTY29wZVIFc2NvcGU=');

@$core.Deprecated('Use listShoppingListsResponseDescriptor instead')
const ListShoppingListsResponse$json = {
  '1': 'ListShoppingListsResponse',
  '2': [
    {
      '1': 'lists',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.oxwaldfood.v1.ShoppingList',
      '10': 'lists'
    },
    {
      '1': 'scope',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `ListShoppingListsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listShoppingListsResponseDescriptor = $convert.base64Decode(
    'ChlMaXN0U2hvcHBpbmdMaXN0c1Jlc3BvbnNlEjEKBWxpc3RzGAEgAygLMhsub3h3YWxkZm9vZC'
    '52MS5TaG9wcGluZ0xpc3RSBWxpc3RzEi4KBXNjb3BlGAIgASgLMhgub3h3YWxkZm9vZC52MS5E'
    'YXRhU2NvcGVSBXNjb3Bl');

@$core.Deprecated('Use upsertShoppingListRequestDescriptor instead')
const UpsertShoppingListRequest$json = {
  '1': 'UpsertShoppingListRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {
      '1': 'reminder_days_mask',
      '3': 3,
      '4': 1,
      '5': 5,
      '10': 'reminderDaysMask'
    },
    {'1': 'reminder_time', '3': 4, '4': 1, '5': 9, '10': 'reminderTime'},
    {
      '1': 'scope',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `UpsertShoppingListRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertShoppingListRequestDescriptor = $convert.base64Decode(
    'ChlVcHNlcnRTaG9wcGluZ0xpc3RSZXF1ZXN0Eg4KAmlkGAEgASgJUgJpZBIUCgV0aXRsZRgCIA'
    'EoCVIFdGl0bGUSLAoScmVtaW5kZXJfZGF5c19tYXNrGAMgASgFUhByZW1pbmRlckRheXNNYXNr'
    'EiMKDXJlbWluZGVyX3RpbWUYBCABKAlSDHJlbWluZGVyVGltZRIuCgVzY29wZRgFIAEoCzIYLm'
    '94d2FsZGZvb2QudjEuRGF0YVNjb3BlUgVzY29wZQ==');

@$core.Deprecated('Use deleteShoppingListRequestDescriptor instead')
const DeleteShoppingListRequest$json = {
  '1': 'DeleteShoppingListRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {
      '1': 'scope',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `DeleteShoppingListRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteShoppingListRequestDescriptor =
    $convert.base64Decode(
        'ChlEZWxldGVTaG9wcGluZ0xpc3RSZXF1ZXN0Eg4KAmlkGAEgASgJUgJpZBIuCgVzY29wZRgCIA'
        'EoCzIYLm94d2FsZGZvb2QudjEuRGF0YVNjb3BlUgVzY29wZQ==');

@$core.Deprecated('Use upsertShoppingItemRequestDescriptor instead')
const UpsertShoppingItemRequest$json = {
  '1': 'UpsertShoppingItemRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'list_id', '3': 2, '4': 1, '5': 9, '10': 'listId'},
    {'1': 'title', '3': 3, '4': 1, '5': 9, '10': 'title'},
    {'1': 'quantity_label', '3': 4, '4': 1, '5': 9, '10': 'quantityLabel'},
    {
      '1': 'scope',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `UpsertShoppingItemRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertShoppingItemRequestDescriptor = $convert.base64Decode(
    'ChlVcHNlcnRTaG9wcGluZ0l0ZW1SZXF1ZXN0Eg4KAmlkGAEgASgJUgJpZBIXCgdsaXN0X2lkGA'
    'IgASgJUgZsaXN0SWQSFAoFdGl0bGUYAyABKAlSBXRpdGxlEiUKDnF1YW50aXR5X2xhYmVsGAQg'
    'ASgJUg1xdWFudGl0eUxhYmVsEi4KBXNjb3BlGAUgASgLMhgub3h3YWxkZm9vZC52MS5EYXRhU2'
    'NvcGVSBXNjb3Bl');

@$core.Deprecated('Use toggleShoppingItemRequestDescriptor instead')
const ToggleShoppingItemRequest$json = {
  '1': 'ToggleShoppingItemRequest',
  '2': [
    {'1': 'item_id', '3': 1, '4': 1, '5': 9, '10': 'itemId'},
    {'1': 'is_checked', '3': 2, '4': 1, '5': 8, '10': 'isChecked'},
    {
      '1': 'scope',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `ToggleShoppingItemRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List toggleShoppingItemRequestDescriptor = $convert.base64Decode(
    'ChlUb2dnbGVTaG9wcGluZ0l0ZW1SZXF1ZXN0EhcKB2l0ZW1faWQYASABKAlSBml0ZW1JZBIdCg'
    'ppc19jaGVja2VkGAIgASgIUglpc0NoZWNrZWQSLgoFc2NvcGUYAyABKAsyGC5veHdhbGRmb29k'
    'LnYxLkRhdGFTY29wZVIFc2NvcGU=');

@$core.Deprecated('Use deleteShoppingItemRequestDescriptor instead')
const DeleteShoppingItemRequest$json = {
  '1': 'DeleteShoppingItemRequest',
  '2': [
    {'1': 'item_id', '3': 1, '4': 1, '5': 9, '10': 'itemId'},
    {
      '1': 'scope',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `DeleteShoppingItemRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteShoppingItemRequestDescriptor =
    $convert.base64Decode(
        'ChlEZWxldGVTaG9wcGluZ0l0ZW1SZXF1ZXN0EhcKB2l0ZW1faWQYASABKAlSBml0ZW1JZBIuCg'
        'VzY29wZRgCIAEoCzIYLm94d2FsZGZvb2QudjEuRGF0YVNjb3BlUgVzY29wZQ==');

@$core.Deprecated('Use uncheckAllItemsRequestDescriptor instead')
const UncheckAllItemsRequest$json = {
  '1': 'UncheckAllItemsRequest',
  '2': [
    {'1': 'list_id', '3': 1, '4': 1, '5': 9, '10': 'listId'},
    {
      '1': 'scope',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `UncheckAllItemsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List uncheckAllItemsRequestDescriptor =
    $convert.base64Decode(
        'ChZVbmNoZWNrQWxsSXRlbXNSZXF1ZXN0EhcKB2xpc3RfaWQYASABKAlSBmxpc3RJZBIuCgVzY2'
        '9wZRgCIAEoCzIYLm94d2FsZGZvb2QudjEuRGF0YVNjb3BlUgVzY29wZQ==');

@$core.Deprecated('Use enableShareLinkRequestDescriptor instead')
const EnableShareLinkRequest$json = {
  '1': 'EnableShareLinkRequest',
  '2': [
    {'1': 'list_id', '3': 1, '4': 1, '5': 9, '10': 'listId'},
    {'1': 'editable', '3': 2, '4': 1, '5': 8, '10': 'editable'},
    {'1': 'regenerate', '3': 3, '4': 1, '5': 8, '10': 'regenerate'},
    {
      '1': 'scope',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `EnableShareLinkRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List enableShareLinkRequestDescriptor = $convert.base64Decode(
    'ChZFbmFibGVTaGFyZUxpbmtSZXF1ZXN0EhcKB2xpc3RfaWQYASABKAlSBmxpc3RJZBIaCghlZG'
    'l0YWJsZRgCIAEoCFIIZWRpdGFibGUSHgoKcmVnZW5lcmF0ZRgDIAEoCFIKcmVnZW5lcmF0ZRIu'
    'CgVzY29wZRgEIAEoCzIYLm94d2FsZGZvb2QudjEuRGF0YVNjb3BlUgVzY29wZQ==');

@$core.Deprecated('Use shareLinkResponseDescriptor instead')
const ShareLinkResponse$json = {
  '1': 'ShareLinkResponse',
  '2': [
    {'1': 'share_token', '3': 1, '4': 1, '5': 9, '10': 'shareToken'},
    {'1': 'share_url', '3': 2, '4': 1, '5': 9, '10': 'shareUrl'},
    {'1': 'editable', '3': 3, '4': 1, '5': 8, '10': 'editable'},
    {
      '1': 'scope',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `ShareLinkResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List shareLinkResponseDescriptor = $convert.base64Decode(
    'ChFTaGFyZUxpbmtSZXNwb25zZRIfCgtzaGFyZV90b2tlbhgBIAEoCVIKc2hhcmVUb2tlbhIbCg'
    'lzaGFyZV91cmwYAiABKAlSCHNoYXJlVXJsEhoKCGVkaXRhYmxlGAMgASgIUghlZGl0YWJsZRIu'
    'CgVzY29wZRgEIAEoCzIYLm94d2FsZGZvb2QudjEuRGF0YVNjb3BlUgVzY29wZQ==');

@$core.Deprecated('Use revokeShareLinkRequestDescriptor instead')
const RevokeShareLinkRequest$json = {
  '1': 'RevokeShareLinkRequest',
  '2': [
    {'1': 'list_id', '3': 1, '4': 1, '5': 9, '10': 'listId'},
    {
      '1': 'scope',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.oxwaldfood.v1.DataScope',
      '10': 'scope'
    },
  ],
};

/// Descriptor for `RevokeShareLinkRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List revokeShareLinkRequestDescriptor =
    $convert.base64Decode(
        'ChZSZXZva2VTaGFyZUxpbmtSZXF1ZXN0EhcKB2xpc3RfaWQYASABKAlSBmxpc3RJZBIuCgVzY2'
        '9wZRgCIAEoCzIYLm94d2FsZGZvb2QudjEuRGF0YVNjb3BlUgVzY29wZQ==');
