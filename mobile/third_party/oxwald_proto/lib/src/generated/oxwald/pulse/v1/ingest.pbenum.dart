//
//  Generated code. Do not modify.
//  source: oxwald/pulse/v1/ingest.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// Classification of a Pulse telemetry metric value.
class MetricKind extends $pb.ProtobufEnum {
  static const MetricKind METRIC_KIND_UNSPECIFIED = MetricKind._(0, _omitEnumNames ? '' : 'METRIC_KIND_UNSPECIFIED');
  static const MetricKind METRIC_KIND_DURATION_SEC = MetricKind._(1, _omitEnumNames ? '' : 'METRIC_KIND_DURATION_SEC');
  static const MetricKind METRIC_KIND_COUNT = MetricKind._(2, _omitEnumNames ? '' : 'METRIC_KIND_COUNT');
  static const MetricKind METRIC_KIND_BYTES = MetricKind._(3, _omitEnumNames ? '' : 'METRIC_KIND_BYTES');
  static const MetricKind METRIC_KIND_RATIO = MetricKind._(4, _omitEnumNames ? '' : 'METRIC_KIND_RATIO');
  static const MetricKind METRIC_KIND_LABEL = MetricKind._(5, _omitEnumNames ? '' : 'METRIC_KIND_LABEL');

  static const $core.List<MetricKind> values = <MetricKind> [
    METRIC_KIND_UNSPECIFIED,
    METRIC_KIND_DURATION_SEC,
    METRIC_KIND_COUNT,
    METRIC_KIND_BYTES,
    METRIC_KIND_RATIO,
    METRIC_KIND_LABEL,
  ];

  static final $core.Map<$core.int, MetricKind> _byValue = $pb.ProtobufEnum.initByValue(values);
  static MetricKind? valueOf($core.int value) => _byValue[value];

  const MetricKind._($core.int v, $core.String n) : super(v, n);
}


const _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
