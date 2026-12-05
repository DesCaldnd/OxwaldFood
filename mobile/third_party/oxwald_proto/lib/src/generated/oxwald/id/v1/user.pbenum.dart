//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/user.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// Preferred color scheme mode for ecosystem applications.
class ThemeMode extends $pb.ProtobufEnum {
  static const ThemeMode THEME_MODE_UNSPECIFIED = ThemeMode._(0, _omitEnumNames ? '' : 'THEME_MODE_UNSPECIFIED');
  static const ThemeMode THEME_MODE_SYSTEM = ThemeMode._(1, _omitEnumNames ? '' : 'THEME_MODE_SYSTEM');
  static const ThemeMode THEME_MODE_DARK = ThemeMode._(2, _omitEnumNames ? '' : 'THEME_MODE_DARK');
  static const ThemeMode THEME_MODE_LIGHT = ThemeMode._(3, _omitEnumNames ? '' : 'THEME_MODE_LIGHT');

  static const $core.List<ThemeMode> values = <ThemeMode> [
    THEME_MODE_UNSPECIFIED,
    THEME_MODE_SYSTEM,
    THEME_MODE_DARK,
    THEME_MODE_LIGHT,
  ];

  static final $core.Map<$core.int, ThemeMode> _byValue = $pb.ProtobufEnum.initByValue(values);
  static ThemeMode? valueOf($core.int value) => _byValue[value];

  const ThemeMode._($core.int v, $core.String n) : super(v, n);
}


const _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
