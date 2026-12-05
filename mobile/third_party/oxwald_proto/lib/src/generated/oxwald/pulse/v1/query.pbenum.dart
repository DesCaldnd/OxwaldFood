//
//  Generated code. Do not modify.
//  source: oxwald/pulse/v1/query.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// Aggregation bucket granularity for time-series queries.
class TimeBucket extends $pb.ProtobufEnum {
  static const TimeBucket TIME_BUCKET_UNSPECIFIED = TimeBucket._(0, _omitEnumNames ? '' : 'TIME_BUCKET_UNSPECIFIED');
  static const TimeBucket TIME_BUCKET_HOUR = TimeBucket._(1, _omitEnumNames ? '' : 'TIME_BUCKET_HOUR');
  static const TimeBucket TIME_BUCKET_DAY = TimeBucket._(2, _omitEnumNames ? '' : 'TIME_BUCKET_DAY');
  static const TimeBucket TIME_BUCKET_WEEK = TimeBucket._(3, _omitEnumNames ? '' : 'TIME_BUCKET_WEEK');
  static const TimeBucket TIME_BUCKET_MONTH = TimeBucket._(4, _omitEnumNames ? '' : 'TIME_BUCKET_MONTH');

  static const $core.List<TimeBucket> values = <TimeBucket> [
    TIME_BUCKET_UNSPECIFIED,
    TIME_BUCKET_HOUR,
    TIME_BUCKET_DAY,
    TIME_BUCKET_WEEK,
    TIME_BUCKET_MONTH,
  ];

  static final $core.Map<$core.int, TimeBucket> _byValue = $pb.ProtobufEnum.initByValue(values);
  static TimeBucket? valueOf($core.int value) => _byValue[value];

  const TimeBucket._($core.int v, $core.String n) : super(v, n);
}


const _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
