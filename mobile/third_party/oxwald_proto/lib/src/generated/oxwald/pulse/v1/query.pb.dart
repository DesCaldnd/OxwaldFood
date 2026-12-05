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

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import '../../../google/protobuf/timestamp.pb.dart' as $2;
import 'ingest.pbenum.dart' as $0;
import 'query.pbenum.dart';

export 'query.pbenum.dart';

/// Aggregated statistics for a single metric key.
class MetricAggregate extends $pb.GeneratedMessage {
  factory MetricAggregate({
    $core.String? appId,
    $core.String? metricKey,
    $0.MetricKind? kind,
    $core.double? sum,
    $core.double? avg,
    $core.double? min,
    $core.double? max,
    $fixnum.Int64? count,
    $core.String? topLabel,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    if (metricKey != null) {
      $result.metricKey = metricKey;
    }
    if (kind != null) {
      $result.kind = kind;
    }
    if (sum != null) {
      $result.sum = sum;
    }
    if (avg != null) {
      $result.avg = avg;
    }
    if (min != null) {
      $result.min = min;
    }
    if (max != null) {
      $result.max = max;
    }
    if (count != null) {
      $result.count = count;
    }
    if (topLabel != null) {
      $result.topLabel = topLabel;
    }
    return $result;
  }
  MetricAggregate._() : super();
  factory MetricAggregate.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory MetricAggregate.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MetricAggregate', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'metricKey')
    ..e<$0.MetricKind>(3, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE, defaultOrMaker: $0.MetricKind.METRIC_KIND_UNSPECIFIED, valueOf: $0.MetricKind.valueOf, enumValues: $0.MetricKind.values)
    ..a<$core.double>(4, _omitFieldNames ? '' : 'sum', $pb.PbFieldType.OD)
    ..a<$core.double>(5, _omitFieldNames ? '' : 'avg', $pb.PbFieldType.OD)
    ..a<$core.double>(6, _omitFieldNames ? '' : 'min', $pb.PbFieldType.OD)
    ..a<$core.double>(7, _omitFieldNames ? '' : 'max', $pb.PbFieldType.OD)
    ..a<$fixnum.Int64>(8, _omitFieldNames ? '' : 'count', $pb.PbFieldType.OU6, defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(9, _omitFieldNames ? '' : 'topLabel')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  MetricAggregate clone() => MetricAggregate()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  MetricAggregate copyWith(void Function(MetricAggregate) updates) => super.copyWith((message) => updates(message as MetricAggregate)) as MetricAggregate;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MetricAggregate create() => MetricAggregate._();
  MetricAggregate createEmptyInstance() => create();
  static $pb.PbList<MetricAggregate> createRepeated() => $pb.PbList<MetricAggregate>();
  @$core.pragma('dart2js:noInline')
  static MetricAggregate getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MetricAggregate>(create);
  static MetricAggregate? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get metricKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set metricKey($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasMetricKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearMetricKey() => clearField(2);

  @$pb.TagNumber(3)
  $0.MetricKind get kind => $_getN(2);
  @$pb.TagNumber(3)
  set kind($0.MetricKind v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearKind() => clearField(3);

  @$pb.TagNumber(4)
  $core.double get sum => $_getN(3);
  @$pb.TagNumber(4)
  set sum($core.double v) { $_setDouble(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasSum() => $_has(3);
  @$pb.TagNumber(4)
  void clearSum() => clearField(4);

  @$pb.TagNumber(5)
  $core.double get avg => $_getN(4);
  @$pb.TagNumber(5)
  set avg($core.double v) { $_setDouble(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasAvg() => $_has(4);
  @$pb.TagNumber(5)
  void clearAvg() => clearField(5);

  @$pb.TagNumber(6)
  $core.double get min => $_getN(5);
  @$pb.TagNumber(6)
  set min($core.double v) { $_setDouble(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasMin() => $_has(5);
  @$pb.TagNumber(6)
  void clearMin() => clearField(6);

  @$pb.TagNumber(7)
  $core.double get max => $_getN(6);
  @$pb.TagNumber(7)
  set max($core.double v) { $_setDouble(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasMax() => $_has(6);
  @$pb.TagNumber(7)
  void clearMax() => clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get count => $_getI64(7);
  @$pb.TagNumber(8)
  set count($fixnum.Int64 v) { $_setInt64(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasCount() => $_has(7);
  @$pb.TagNumber(8)
  void clearCount() => clearField(8);

  @$pb.TagNumber(9)
  $core.String get topLabel => $_getSZ(8);
  @$pb.TagNumber(9)
  set topLabel($core.String v) { $_setString(8, v); }
  @$pb.TagNumber(9)
  $core.bool hasTopLabel() => $_has(8);
  @$pb.TagNumber(9)
  void clearTopLabel() => clearField(9);
}

/// Single data point in a bucketed time series.
class TimeSeriesPoint extends $pb.GeneratedMessage {
  factory TimeSeriesPoint({
    $2.Timestamp? bucketStart,
    $core.double? value,
    $fixnum.Int64? count,
  }) {
    final $result = create();
    if (bucketStart != null) {
      $result.bucketStart = bucketStart;
    }
    if (value != null) {
      $result.value = value;
    }
    if (count != null) {
      $result.count = count;
    }
    return $result;
  }
  TimeSeriesPoint._() : super();
  factory TimeSeriesPoint.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TimeSeriesPoint.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TimeSeriesPoint', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'), createEmptyInstance: create)
    ..aOM<$2.Timestamp>(1, _omitFieldNames ? '' : 'bucketStart', subBuilder: $2.Timestamp.create)
    ..a<$core.double>(2, _omitFieldNames ? '' : 'value', $pb.PbFieldType.OD)
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'count', $pb.PbFieldType.OU6, defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TimeSeriesPoint clone() => TimeSeriesPoint()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TimeSeriesPoint copyWith(void Function(TimeSeriesPoint) updates) => super.copyWith((message) => updates(message as TimeSeriesPoint)) as TimeSeriesPoint;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TimeSeriesPoint create() => TimeSeriesPoint._();
  TimeSeriesPoint createEmptyInstance() => create();
  static $pb.PbList<TimeSeriesPoint> createRepeated() => $pb.PbList<TimeSeriesPoint>();
  @$core.pragma('dart2js:noInline')
  static TimeSeriesPoint getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TimeSeriesPoint>(create);
  static TimeSeriesPoint? _defaultInstance;

  @$pb.TagNumber(1)
  $2.Timestamp get bucketStart => $_getN(0);
  @$pb.TagNumber(1)
  set bucketStart($2.Timestamp v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasBucketStart() => $_has(0);
  @$pb.TagNumber(1)
  void clearBucketStart() => clearField(1);
  @$pb.TagNumber(1)
  $2.Timestamp ensureBucketStart() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.double get value => $_getN(1);
  @$pb.TagNumber(2)
  set value($core.double v) { $_setDouble(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get count => $_getI64(2);
  @$pb.TagNumber(3)
  set count($fixnum.Int64 v) { $_setInt64(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearCount() => clearField(3);
}

/// Per-application usage summary.
class AppUsageBreakdown extends $pb.GeneratedMessage {
  factory AppUsageBreakdown({
    $core.String? appId,
    $fixnum.Int64? totalEvents,
    $core.double? totalDurationSec,
    $core.Iterable<MetricAggregate>? metrics,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    if (totalEvents != null) {
      $result.totalEvents = totalEvents;
    }
    if (totalDurationSec != null) {
      $result.totalDurationSec = totalDurationSec;
    }
    if (metrics != null) {
      $result.metrics.addAll(metrics);
    }
    return $result;
  }
  AppUsageBreakdown._() : super();
  factory AppUsageBreakdown.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AppUsageBreakdown.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AppUsageBreakdown', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'totalEvents', $pb.PbFieldType.OU6, defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$core.double>(3, _omitFieldNames ? '' : 'totalDurationSec', $pb.PbFieldType.OD)
    ..pc<MetricAggregate>(4, _omitFieldNames ? '' : 'metrics', $pb.PbFieldType.PM, subBuilder: MetricAggregate.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AppUsageBreakdown clone() => AppUsageBreakdown()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AppUsageBreakdown copyWith(void Function(AppUsageBreakdown) updates) => super.copyWith((message) => updates(message as AppUsageBreakdown)) as AppUsageBreakdown;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AppUsageBreakdown create() => AppUsageBreakdown._();
  AppUsageBreakdown createEmptyInstance() => create();
  static $pb.PbList<AppUsageBreakdown> createRepeated() => $pb.PbList<AppUsageBreakdown>();
  @$core.pragma('dart2js:noInline')
  static AppUsageBreakdown getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AppUsageBreakdown>(create);
  static AppUsageBreakdown? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get totalEvents => $_getI64(1);
  @$pb.TagNumber(2)
  set totalEvents($fixnum.Int64 v) { $_setInt64(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTotalEvents() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotalEvents() => clearField(2);

  @$pb.TagNumber(3)
  $core.double get totalDurationSec => $_getN(2);
  @$pb.TagNumber(3)
  set totalDurationSec($core.double v) { $_setDouble(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasTotalDurationSec() => $_has(2);
  @$pb.TagNumber(3)
  void clearTotalDurationSec() => clearField(3);

  @$pb.TagNumber(4)
  $core.List<MetricAggregate> get metrics => $_getList(3);
}

/// Highlight card for periodic "Wrapped" digests.
class WrappedHighlight extends $pb.GeneratedMessage {
  factory WrappedHighlight({
    $core.String? appId,
    $core.String? title,
    $core.String? subtitle,
    $core.String? metricKey,
    $core.double? value,
    $core.String? label,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    if (title != null) {
      $result.title = title;
    }
    if (subtitle != null) {
      $result.subtitle = subtitle;
    }
    if (metricKey != null) {
      $result.metricKey = metricKey;
    }
    if (value != null) {
      $result.value = value;
    }
    if (label != null) {
      $result.label = label;
    }
    return $result;
  }
  WrappedHighlight._() : super();
  factory WrappedHighlight.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory WrappedHighlight.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WrappedHighlight', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'subtitle')
    ..aOS(4, _omitFieldNames ? '' : 'metricKey')
    ..a<$core.double>(5, _omitFieldNames ? '' : 'value', $pb.PbFieldType.OD)
    ..aOS(6, _omitFieldNames ? '' : 'label')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  WrappedHighlight clone() => WrappedHighlight()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  WrappedHighlight copyWith(void Function(WrappedHighlight) updates) => super.copyWith((message) => updates(message as WrappedHighlight)) as WrappedHighlight;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static WrappedHighlight create() => WrappedHighlight._();
  WrappedHighlight createEmptyInstance() => create();
  static $pb.PbList<WrappedHighlight> createRepeated() => $pb.PbList<WrappedHighlight>();
  @$core.pragma('dart2js:noInline')
  static WrappedHighlight getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WrappedHighlight>(create);
  static WrappedHighlight? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get subtitle => $_getSZ(2);
  @$pb.TagNumber(3)
  set subtitle($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasSubtitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearSubtitle() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get metricKey => $_getSZ(3);
  @$pb.TagNumber(4)
  set metricKey($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasMetricKey() => $_has(3);
  @$pb.TagNumber(4)
  void clearMetricKey() => clearField(4);

  @$pb.TagNumber(5)
  $core.double get value => $_getN(4);
  @$pb.TagNumber(5)
  set value($core.double v) { $_setDouble(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasValue() => $_has(4);
  @$pb.TagNumber(5)
  void clearValue() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get label => $_getSZ(5);
  @$pb.TagNumber(6)
  set label($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasLabel() => $_has(5);
  @$pb.TagNumber(6)
  void clearLabel() => clearField(6);
}

/// Storage quota utilization for a scope (global, per-app, or per-user).
class StorageQuota extends $pb.GeneratedMessage {
  factory StorageQuota({
    $core.String? scopeId,
    $fixnum.Int64? usedBytes,
    $fixnum.Int64? limitBytes,
    $core.double? usageRatio,
  }) {
    final $result = create();
    if (scopeId != null) {
      $result.scopeId = scopeId;
    }
    if (usedBytes != null) {
      $result.usedBytes = usedBytes;
    }
    if (limitBytes != null) {
      $result.limitBytes = limitBytes;
    }
    if (usageRatio != null) {
      $result.usageRatio = usageRatio;
    }
    return $result;
  }
  StorageQuota._() : super();
  factory StorageQuota.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory StorageQuota.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StorageQuota', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'scopeId')
    ..aInt64(2, _omitFieldNames ? '' : 'usedBytes')
    ..aInt64(3, _omitFieldNames ? '' : 'limitBytes')
    ..a<$core.double>(4, _omitFieldNames ? '' : 'usageRatio', $pb.PbFieldType.OD)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  StorageQuota clone() => StorageQuota()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  StorageQuota copyWith(void Function(StorageQuota) updates) => super.copyWith((message) => updates(message as StorageQuota)) as StorageQuota;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StorageQuota create() => StorageQuota._();
  StorageQuota createEmptyInstance() => create();
  static $pb.PbList<StorageQuota> createRepeated() => $pb.PbList<StorageQuota>();
  @$core.pragma('dart2js:noInline')
  static StorageQuota getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StorageQuota>(create);
  static StorageQuota? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get scopeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set scopeId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasScopeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearScopeId() => clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get usedBytes => $_getI64(1);
  @$pb.TagNumber(2)
  set usedBytes($fixnum.Int64 v) { $_setInt64(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasUsedBytes() => $_has(1);
  @$pb.TagNumber(2)
  void clearUsedBytes() => clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get limitBytes => $_getI64(2);
  @$pb.TagNumber(3)
  set limitBytes($fixnum.Int64 v) { $_setInt64(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasLimitBytes() => $_has(2);
  @$pb.TagNumber(3)
  void clearLimitBytes() => clearField(3);

  @$pb.TagNumber(4)
  $core.double get usageRatio => $_getN(3);
  @$pb.TagNumber(4)
  set usageRatio($core.double v) { $_setDouble(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasUsageRatio() => $_has(3);
  @$pb.TagNumber(4)
  void clearUsageRatio() => clearField(4);
}

class QuerySummaryRequest extends $pb.GeneratedMessage {
  factory QuerySummaryRequest({
    $core.String? appId,
    $core.String? groupId,
    $2.Timestamp? from,
    $2.Timestamp? to,
    $core.Iterable<$core.String>? metricKeys,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    if (groupId != null) {
      $result.groupId = groupId;
    }
    if (from != null) {
      $result.from = from;
    }
    if (to != null) {
      $result.to = to;
    }
    if (metricKeys != null) {
      $result.metricKeys.addAll(metricKeys);
    }
    return $result;
  }
  QuerySummaryRequest._() : super();
  factory QuerySummaryRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory QuerySummaryRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'QuerySummaryRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'groupId')
    ..aOM<$2.Timestamp>(3, _omitFieldNames ? '' : 'from', subBuilder: $2.Timestamp.create)
    ..aOM<$2.Timestamp>(4, _omitFieldNames ? '' : 'to', subBuilder: $2.Timestamp.create)
    ..pPS(5, _omitFieldNames ? '' : 'metricKeys')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  QuerySummaryRequest clone() => QuerySummaryRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  QuerySummaryRequest copyWith(void Function(QuerySummaryRequest) updates) => super.copyWith((message) => updates(message as QuerySummaryRequest)) as QuerySummaryRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static QuerySummaryRequest create() => QuerySummaryRequest._();
  QuerySummaryRequest createEmptyInstance() => create();
  static $pb.PbList<QuerySummaryRequest> createRepeated() => $pb.PbList<QuerySummaryRequest>();
  @$core.pragma('dart2js:noInline')
  static QuerySummaryRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<QuerySummaryRequest>(create);
  static QuerySummaryRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get groupId => $_getSZ(1);
  @$pb.TagNumber(2)
  set groupId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasGroupId() => $_has(1);
  @$pb.TagNumber(2)
  void clearGroupId() => clearField(2);

  @$pb.TagNumber(3)
  $2.Timestamp get from => $_getN(2);
  @$pb.TagNumber(3)
  set from($2.Timestamp v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasFrom() => $_has(2);
  @$pb.TagNumber(3)
  void clearFrom() => clearField(3);
  @$pb.TagNumber(3)
  $2.Timestamp ensureFrom() => $_ensure(2);

  @$pb.TagNumber(4)
  $2.Timestamp get to => $_getN(3);
  @$pb.TagNumber(4)
  set to($2.Timestamp v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasTo() => $_has(3);
  @$pb.TagNumber(4)
  void clearTo() => clearField(4);
  @$pb.TagNumber(4)
  $2.Timestamp ensureTo() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.List<$core.String> get metricKeys => $_getList(4);
}

class QuerySummaryResponse extends $pb.GeneratedMessage {
  factory QuerySummaryResponse({
    $core.Iterable<MetricAggregate>? aggregates,
  }) {
    final $result = create();
    if (aggregates != null) {
      $result.aggregates.addAll(aggregates);
    }
    return $result;
  }
  QuerySummaryResponse._() : super();
  factory QuerySummaryResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory QuerySummaryResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'QuerySummaryResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'), createEmptyInstance: create)
    ..pc<MetricAggregate>(1, _omitFieldNames ? '' : 'aggregates', $pb.PbFieldType.PM, subBuilder: MetricAggregate.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  QuerySummaryResponse clone() => QuerySummaryResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  QuerySummaryResponse copyWith(void Function(QuerySummaryResponse) updates) => super.copyWith((message) => updates(message as QuerySummaryResponse)) as QuerySummaryResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static QuerySummaryResponse create() => QuerySummaryResponse._();
  QuerySummaryResponse createEmptyInstance() => create();
  static $pb.PbList<QuerySummaryResponse> createRepeated() => $pb.PbList<QuerySummaryResponse>();
  @$core.pragma('dart2js:noInline')
  static QuerySummaryResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<QuerySummaryResponse>(create);
  static QuerySummaryResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<MetricAggregate> get aggregates => $_getList(0);
}

class QueryTimeSeriesRequest extends $pb.GeneratedMessage {
  factory QueryTimeSeriesRequest({
    $core.String? appId,
    $core.String? groupId,
    $core.String? metricKey,
    TimeBucket? bucket,
    $2.Timestamp? from,
    $2.Timestamp? to,
    $core.Map<$core.String, $core.String>? tagFilters,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    if (groupId != null) {
      $result.groupId = groupId;
    }
    if (metricKey != null) {
      $result.metricKey = metricKey;
    }
    if (bucket != null) {
      $result.bucket = bucket;
    }
    if (from != null) {
      $result.from = from;
    }
    if (to != null) {
      $result.to = to;
    }
    if (tagFilters != null) {
      $result.tagFilters.addAll(tagFilters);
    }
    return $result;
  }
  QueryTimeSeriesRequest._() : super();
  factory QueryTimeSeriesRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory QueryTimeSeriesRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'QueryTimeSeriesRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'groupId')
    ..aOS(3, _omitFieldNames ? '' : 'metricKey')
    ..e<TimeBucket>(4, _omitFieldNames ? '' : 'bucket', $pb.PbFieldType.OE, defaultOrMaker: TimeBucket.TIME_BUCKET_UNSPECIFIED, valueOf: TimeBucket.valueOf, enumValues: TimeBucket.values)
    ..aOM<$2.Timestamp>(5, _omitFieldNames ? '' : 'from', subBuilder: $2.Timestamp.create)
    ..aOM<$2.Timestamp>(6, _omitFieldNames ? '' : 'to', subBuilder: $2.Timestamp.create)
    ..m<$core.String, $core.String>(7, _omitFieldNames ? '' : 'tagFilters', entryClassName: 'QueryTimeSeriesRequest.TagFiltersEntry', keyFieldType: $pb.PbFieldType.OS, valueFieldType: $pb.PbFieldType.OS, packageName: const $pb.PackageName('oxwald.pulse.v1'))
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  QueryTimeSeriesRequest clone() => QueryTimeSeriesRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  QueryTimeSeriesRequest copyWith(void Function(QueryTimeSeriesRequest) updates) => super.copyWith((message) => updates(message as QueryTimeSeriesRequest)) as QueryTimeSeriesRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static QueryTimeSeriesRequest create() => QueryTimeSeriesRequest._();
  QueryTimeSeriesRequest createEmptyInstance() => create();
  static $pb.PbList<QueryTimeSeriesRequest> createRepeated() => $pb.PbList<QueryTimeSeriesRequest>();
  @$core.pragma('dart2js:noInline')
  static QueryTimeSeriesRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<QueryTimeSeriesRequest>(create);
  static QueryTimeSeriesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get groupId => $_getSZ(1);
  @$pb.TagNumber(2)
  set groupId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasGroupId() => $_has(1);
  @$pb.TagNumber(2)
  void clearGroupId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get metricKey => $_getSZ(2);
  @$pb.TagNumber(3)
  set metricKey($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasMetricKey() => $_has(2);
  @$pb.TagNumber(3)
  void clearMetricKey() => clearField(3);

  @$pb.TagNumber(4)
  TimeBucket get bucket => $_getN(3);
  @$pb.TagNumber(4)
  set bucket(TimeBucket v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasBucket() => $_has(3);
  @$pb.TagNumber(4)
  void clearBucket() => clearField(4);

  @$pb.TagNumber(5)
  $2.Timestamp get from => $_getN(4);
  @$pb.TagNumber(5)
  set from($2.Timestamp v) { setField(5, v); }
  @$pb.TagNumber(5)
  $core.bool hasFrom() => $_has(4);
  @$pb.TagNumber(5)
  void clearFrom() => clearField(5);
  @$pb.TagNumber(5)
  $2.Timestamp ensureFrom() => $_ensure(4);

  @$pb.TagNumber(6)
  $2.Timestamp get to => $_getN(5);
  @$pb.TagNumber(6)
  set to($2.Timestamp v) { setField(6, v); }
  @$pb.TagNumber(6)
  $core.bool hasTo() => $_has(5);
  @$pb.TagNumber(6)
  void clearTo() => clearField(6);
  @$pb.TagNumber(6)
  $2.Timestamp ensureTo() => $_ensure(5);

  @$pb.TagNumber(7)
  $core.Map<$core.String, $core.String> get tagFilters => $_getMap(6);
}

class QueryTimeSeriesResponse extends $pb.GeneratedMessage {
  factory QueryTimeSeriesResponse({
    $core.String? metricKey,
    $0.MetricKind? kind,
    $core.Iterable<TimeSeriesPoint>? points,
  }) {
    final $result = create();
    if (metricKey != null) {
      $result.metricKey = metricKey;
    }
    if (kind != null) {
      $result.kind = kind;
    }
    if (points != null) {
      $result.points.addAll(points);
    }
    return $result;
  }
  QueryTimeSeriesResponse._() : super();
  factory QueryTimeSeriesResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory QueryTimeSeriesResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'QueryTimeSeriesResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'metricKey')
    ..e<$0.MetricKind>(2, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE, defaultOrMaker: $0.MetricKind.METRIC_KIND_UNSPECIFIED, valueOf: $0.MetricKind.valueOf, enumValues: $0.MetricKind.values)
    ..pc<TimeSeriesPoint>(3, _omitFieldNames ? '' : 'points', $pb.PbFieldType.PM, subBuilder: TimeSeriesPoint.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  QueryTimeSeriesResponse clone() => QueryTimeSeriesResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  QueryTimeSeriesResponse copyWith(void Function(QueryTimeSeriesResponse) updates) => super.copyWith((message) => updates(message as QueryTimeSeriesResponse)) as QueryTimeSeriesResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static QueryTimeSeriesResponse create() => QueryTimeSeriesResponse._();
  QueryTimeSeriesResponse createEmptyInstance() => create();
  static $pb.PbList<QueryTimeSeriesResponse> createRepeated() => $pb.PbList<QueryTimeSeriesResponse>();
  @$core.pragma('dart2js:noInline')
  static QueryTimeSeriesResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<QueryTimeSeriesResponse>(create);
  static QueryTimeSeriesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get metricKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set metricKey($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasMetricKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearMetricKey() => clearField(1);

  @$pb.TagNumber(2)
  $0.MetricKind get kind => $_getN(1);
  @$pb.TagNumber(2)
  set kind($0.MetricKind v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => clearField(2);

  @$pb.TagNumber(3)
  $core.List<TimeSeriesPoint> get points => $_getList(2);
}

class QueryAppBreakdownRequest extends $pb.GeneratedMessage {
  factory QueryAppBreakdownRequest({
    $core.String? groupId,
    $2.Timestamp? from,
    $2.Timestamp? to,
  }) {
    final $result = create();
    if (groupId != null) {
      $result.groupId = groupId;
    }
    if (from != null) {
      $result.from = from;
    }
    if (to != null) {
      $result.to = to;
    }
    return $result;
  }
  QueryAppBreakdownRequest._() : super();
  factory QueryAppBreakdownRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory QueryAppBreakdownRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'QueryAppBreakdownRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'groupId')
    ..aOM<$2.Timestamp>(2, _omitFieldNames ? '' : 'from', subBuilder: $2.Timestamp.create)
    ..aOM<$2.Timestamp>(3, _omitFieldNames ? '' : 'to', subBuilder: $2.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  QueryAppBreakdownRequest clone() => QueryAppBreakdownRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  QueryAppBreakdownRequest copyWith(void Function(QueryAppBreakdownRequest) updates) => super.copyWith((message) => updates(message as QueryAppBreakdownRequest)) as QueryAppBreakdownRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static QueryAppBreakdownRequest create() => QueryAppBreakdownRequest._();
  QueryAppBreakdownRequest createEmptyInstance() => create();
  static $pb.PbList<QueryAppBreakdownRequest> createRepeated() => $pb.PbList<QueryAppBreakdownRequest>();
  @$core.pragma('dart2js:noInline')
  static QueryAppBreakdownRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<QueryAppBreakdownRequest>(create);
  static QueryAppBreakdownRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get groupId => $_getSZ(0);
  @$pb.TagNumber(1)
  set groupId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasGroupId() => $_has(0);
  @$pb.TagNumber(1)
  void clearGroupId() => clearField(1);

  @$pb.TagNumber(2)
  $2.Timestamp get from => $_getN(1);
  @$pb.TagNumber(2)
  set from($2.Timestamp v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasFrom() => $_has(1);
  @$pb.TagNumber(2)
  void clearFrom() => clearField(2);
  @$pb.TagNumber(2)
  $2.Timestamp ensureFrom() => $_ensure(1);

  @$pb.TagNumber(3)
  $2.Timestamp get to => $_getN(2);
  @$pb.TagNumber(3)
  set to($2.Timestamp v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasTo() => $_has(2);
  @$pb.TagNumber(3)
  void clearTo() => clearField(3);
  @$pb.TagNumber(3)
  $2.Timestamp ensureTo() => $_ensure(2);
}

class QueryAppBreakdownResponse extends $pb.GeneratedMessage {
  factory QueryAppBreakdownResponse({
    $core.Iterable<AppUsageBreakdown>? apps,
  }) {
    final $result = create();
    if (apps != null) {
      $result.apps.addAll(apps);
    }
    return $result;
  }
  QueryAppBreakdownResponse._() : super();
  factory QueryAppBreakdownResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory QueryAppBreakdownResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'QueryAppBreakdownResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'), createEmptyInstance: create)
    ..pc<AppUsageBreakdown>(1, _omitFieldNames ? '' : 'apps', $pb.PbFieldType.PM, subBuilder: AppUsageBreakdown.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  QueryAppBreakdownResponse clone() => QueryAppBreakdownResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  QueryAppBreakdownResponse copyWith(void Function(QueryAppBreakdownResponse) updates) => super.copyWith((message) => updates(message as QueryAppBreakdownResponse)) as QueryAppBreakdownResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static QueryAppBreakdownResponse create() => QueryAppBreakdownResponse._();
  QueryAppBreakdownResponse createEmptyInstance() => create();
  static $pb.PbList<QueryAppBreakdownResponse> createRepeated() => $pb.PbList<QueryAppBreakdownResponse>();
  @$core.pragma('dart2js:noInline')
  static QueryAppBreakdownResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<QueryAppBreakdownResponse>(create);
  static QueryAppBreakdownResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<AppUsageBreakdown> get apps => $_getList(0);
}

class QueryWrappedRequest extends $pb.GeneratedMessage {
  factory QueryWrappedRequest({
    $core.int? year,
    $core.int? month,
    $core.String? groupId,
  }) {
    final $result = create();
    if (year != null) {
      $result.year = year;
    }
    if (month != null) {
      $result.month = month;
    }
    if (groupId != null) {
      $result.groupId = groupId;
    }
    return $result;
  }
  QueryWrappedRequest._() : super();
  factory QueryWrappedRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory QueryWrappedRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'QueryWrappedRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'), createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'year', $pb.PbFieldType.O3)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'month', $pb.PbFieldType.O3)
    ..aOS(3, _omitFieldNames ? '' : 'groupId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  QueryWrappedRequest clone() => QueryWrappedRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  QueryWrappedRequest copyWith(void Function(QueryWrappedRequest) updates) => super.copyWith((message) => updates(message as QueryWrappedRequest)) as QueryWrappedRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static QueryWrappedRequest create() => QueryWrappedRequest._();
  QueryWrappedRequest createEmptyInstance() => create();
  static $pb.PbList<QueryWrappedRequest> createRepeated() => $pb.PbList<QueryWrappedRequest>();
  @$core.pragma('dart2js:noInline')
  static QueryWrappedRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<QueryWrappedRequest>(create);
  static QueryWrappedRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get year => $_getIZ(0);
  @$pb.TagNumber(1)
  set year($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasYear() => $_has(0);
  @$pb.TagNumber(1)
  void clearYear() => clearField(1);

  @$pb.TagNumber(2)
  $core.int get month => $_getIZ(1);
  @$pb.TagNumber(2)
  set month($core.int v) { $_setSignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasMonth() => $_has(1);
  @$pb.TagNumber(2)
  void clearMonth() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get groupId => $_getSZ(2);
  @$pb.TagNumber(3)
  set groupId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasGroupId() => $_has(2);
  @$pb.TagNumber(3)
  void clearGroupId() => clearField(3);
}

class QueryWrappedResponse extends $pb.GeneratedMessage {
  factory QueryWrappedResponse({
    $core.int? year,
    $core.int? month,
    $core.Iterable<WrappedHighlight>? highlights,
    $core.Iterable<AppUsageBreakdown>? topApps,
  }) {
    final $result = create();
    if (year != null) {
      $result.year = year;
    }
    if (month != null) {
      $result.month = month;
    }
    if (highlights != null) {
      $result.highlights.addAll(highlights);
    }
    if (topApps != null) {
      $result.topApps.addAll(topApps);
    }
    return $result;
  }
  QueryWrappedResponse._() : super();
  factory QueryWrappedResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory QueryWrappedResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'QueryWrappedResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'), createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'year', $pb.PbFieldType.O3)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'month', $pb.PbFieldType.O3)
    ..pc<WrappedHighlight>(3, _omitFieldNames ? '' : 'highlights', $pb.PbFieldType.PM, subBuilder: WrappedHighlight.create)
    ..pc<AppUsageBreakdown>(4, _omitFieldNames ? '' : 'topApps', $pb.PbFieldType.PM, subBuilder: AppUsageBreakdown.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  QueryWrappedResponse clone() => QueryWrappedResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  QueryWrappedResponse copyWith(void Function(QueryWrappedResponse) updates) => super.copyWith((message) => updates(message as QueryWrappedResponse)) as QueryWrappedResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static QueryWrappedResponse create() => QueryWrappedResponse._();
  QueryWrappedResponse createEmptyInstance() => create();
  static $pb.PbList<QueryWrappedResponse> createRepeated() => $pb.PbList<QueryWrappedResponse>();
  @$core.pragma('dart2js:noInline')
  static QueryWrappedResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<QueryWrappedResponse>(create);
  static QueryWrappedResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get year => $_getIZ(0);
  @$pb.TagNumber(1)
  set year($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasYear() => $_has(0);
  @$pb.TagNumber(1)
  void clearYear() => clearField(1);

  @$pb.TagNumber(2)
  $core.int get month => $_getIZ(1);
  @$pb.TagNumber(2)
  set month($core.int v) { $_setSignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasMonth() => $_has(1);
  @$pb.TagNumber(2)
  void clearMonth() => clearField(2);

  @$pb.TagNumber(3)
  $core.List<WrappedHighlight> get highlights => $_getList(2);

  @$pb.TagNumber(4)
  $core.List<AppUsageBreakdown> get topApps => $_getList(3);
}

class GetStorageUsageRequest extends $pb.GeneratedMessage {
  factory GetStorageUsageRequest({
    $core.String? appId,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    return $result;
  }
  GetStorageUsageRequest._() : super();
  factory GetStorageUsageRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory GetStorageUsageRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GetStorageUsageRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  GetStorageUsageRequest clone() => GetStorageUsageRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  GetStorageUsageRequest copyWith(void Function(GetStorageUsageRequest) updates) => super.copyWith((message) => updates(message as GetStorageUsageRequest)) as GetStorageUsageRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetStorageUsageRequest create() => GetStorageUsageRequest._();
  GetStorageUsageRequest createEmptyInstance() => create();
  static $pb.PbList<GetStorageUsageRequest> createRepeated() => $pb.PbList<GetStorageUsageRequest>();
  @$core.pragma('dart2js:noInline')
  static GetStorageUsageRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetStorageUsageRequest>(create);
  static GetStorageUsageRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);
}

class GetStorageUsageResponse extends $pb.GeneratedMessage {
  factory GetStorageUsageResponse({
    StorageQuota? global,
    $core.Iterable<StorageQuota>? perApp,
    StorageQuota? perUser,
  }) {
    final $result = create();
    if (global != null) {
      $result.global = global;
    }
    if (perApp != null) {
      $result.perApp.addAll(perApp);
    }
    if (perUser != null) {
      $result.perUser = perUser;
    }
    return $result;
  }
  GetStorageUsageResponse._() : super();
  factory GetStorageUsageResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory GetStorageUsageResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GetStorageUsageResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'), createEmptyInstance: create)
    ..aOM<StorageQuota>(1, _omitFieldNames ? '' : 'global', subBuilder: StorageQuota.create)
    ..pc<StorageQuota>(2, _omitFieldNames ? '' : 'perApp', $pb.PbFieldType.PM, subBuilder: StorageQuota.create)
    ..aOM<StorageQuota>(3, _omitFieldNames ? '' : 'perUser', subBuilder: StorageQuota.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  GetStorageUsageResponse clone() => GetStorageUsageResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  GetStorageUsageResponse copyWith(void Function(GetStorageUsageResponse) updates) => super.copyWith((message) => updates(message as GetStorageUsageResponse)) as GetStorageUsageResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetStorageUsageResponse create() => GetStorageUsageResponse._();
  GetStorageUsageResponse createEmptyInstance() => create();
  static $pb.PbList<GetStorageUsageResponse> createRepeated() => $pb.PbList<GetStorageUsageResponse>();
  @$core.pragma('dart2js:noInline')
  static GetStorageUsageResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetStorageUsageResponse>(create);
  static GetStorageUsageResponse? _defaultInstance;

  @$pb.TagNumber(1)
  StorageQuota get global => $_getN(0);
  @$pb.TagNumber(1)
  set global(StorageQuota v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasGlobal() => $_has(0);
  @$pb.TagNumber(1)
  void clearGlobal() => clearField(1);
  @$pb.TagNumber(1)
  StorageQuota ensureGlobal() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.List<StorageQuota> get perApp => $_getList(1);

  @$pb.TagNumber(3)
  StorageQuota get perUser => $_getN(2);
  @$pb.TagNumber(3)
  set perUser(StorageQuota v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasPerUser() => $_has(2);
  @$pb.TagNumber(3)
  void clearPerUser() => clearField(3);
  @$pb.TagNumber(3)
  StorageQuota ensurePerUser() => $_ensure(2);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
