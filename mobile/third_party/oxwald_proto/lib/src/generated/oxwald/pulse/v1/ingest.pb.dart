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

import '../../../google/protobuf/timestamp.pb.dart' as $2;
import 'ingest.pbenum.dart';

export 'ingest.pbenum.dart';

/// Single idempotent telemetry event reported by a client or backend.
class PulseEvent extends $pb.GeneratedMessage {
  factory PulseEvent({
    $core.String? eventId,
    $core.String? appId,
    $core.String? deviceId,
    $core.String? groupId,
    $core.String? metricKey,
    MetricKind? kind,
    $core.double? numValue,
    $core.String? strValue,
    $core.Map<$core.String, $core.String>? tags,
    $2.Timestamp? occurredAt,
  }) {
    final $result = create();
    if (eventId != null) {
      $result.eventId = eventId;
    }
    if (appId != null) {
      $result.appId = appId;
    }
    if (deviceId != null) {
      $result.deviceId = deviceId;
    }
    if (groupId != null) {
      $result.groupId = groupId;
    }
    if (metricKey != null) {
      $result.metricKey = metricKey;
    }
    if (kind != null) {
      $result.kind = kind;
    }
    if (numValue != null) {
      $result.numValue = numValue;
    }
    if (strValue != null) {
      $result.strValue = strValue;
    }
    if (tags != null) {
      $result.tags.addAll(tags);
    }
    if (occurredAt != null) {
      $result.occurredAt = occurredAt;
    }
    return $result;
  }
  PulseEvent._() : super();
  factory PulseEvent.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PulseEvent.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PulseEvent', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'eventId')
    ..aOS(2, _omitFieldNames ? '' : 'appId')
    ..aOS(3, _omitFieldNames ? '' : 'deviceId')
    ..aOS(4, _omitFieldNames ? '' : 'groupId')
    ..aOS(5, _omitFieldNames ? '' : 'metricKey')
    ..e<MetricKind>(6, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE, defaultOrMaker: MetricKind.METRIC_KIND_UNSPECIFIED, valueOf: MetricKind.valueOf, enumValues: MetricKind.values)
    ..a<$core.double>(7, _omitFieldNames ? '' : 'numValue', $pb.PbFieldType.OD)
    ..aOS(8, _omitFieldNames ? '' : 'strValue')
    ..m<$core.String, $core.String>(9, _omitFieldNames ? '' : 'tags', entryClassName: 'PulseEvent.TagsEntry', keyFieldType: $pb.PbFieldType.OS, valueFieldType: $pb.PbFieldType.OS, packageName: const $pb.PackageName('oxwald.pulse.v1'))
    ..aOM<$2.Timestamp>(10, _omitFieldNames ? '' : 'occurredAt', subBuilder: $2.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PulseEvent clone() => PulseEvent()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PulseEvent copyWith(void Function(PulseEvent) updates) => super.copyWith((message) => updates(message as PulseEvent)) as PulseEvent;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PulseEvent create() => PulseEvent._();
  PulseEvent createEmptyInstance() => create();
  static $pb.PbList<PulseEvent> createRepeated() => $pb.PbList<PulseEvent>();
  @$core.pragma('dart2js:noInline')
  static PulseEvent getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PulseEvent>(create);
  static PulseEvent? _defaultInstance;

  /// UUIDv7 identifier used for server-side deduplication.
  @$pb.TagNumber(1)
  $core.String get eventId => $_getSZ(0);
  @$pb.TagNumber(1)
  set eventId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasEventId() => $_has(0);
  @$pb.TagNumber(1)
  void clearEventId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get appId => $_getSZ(1);
  @$pb.TagNumber(2)
  set appId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasAppId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAppId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get deviceId => $_getSZ(2);
  @$pb.TagNumber(3)
  set deviceId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasDeviceId() => $_has(2);
  @$pb.TagNumber(3)
  void clearDeviceId() => clearField(3);

  /// Optional Family or Team identifier for group-scoped statistics.
  @$pb.TagNumber(4)
  $core.String get groupId => $_getSZ(3);
  @$pb.TagNumber(4)
  set groupId($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasGroupId() => $_has(3);
  @$pb.TagNumber(4)
  void clearGroupId() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get metricKey => $_getSZ(4);
  @$pb.TagNumber(5)
  set metricKey($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasMetricKey() => $_has(4);
  @$pb.TagNumber(5)
  void clearMetricKey() => clearField(5);

  @$pb.TagNumber(6)
  MetricKind get kind => $_getN(5);
  @$pb.TagNumber(6)
  set kind(MetricKind v) { setField(6, v); }
  @$pb.TagNumber(6)
  $core.bool hasKind() => $_has(5);
  @$pb.TagNumber(6)
  void clearKind() => clearField(6);

  @$pb.TagNumber(7)
  $core.double get numValue => $_getN(6);
  @$pb.TagNumber(7)
  set numValue($core.double v) { $_setDouble(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasNumValue() => $_has(6);
  @$pb.TagNumber(7)
  void clearNumValue() => clearField(7);

  @$pb.TagNumber(8)
  $core.String get strValue => $_getSZ(7);
  @$pb.TagNumber(8)
  set strValue($core.String v) { $_setString(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasStrValue() => $_has(7);
  @$pb.TagNumber(8)
  void clearStrValue() => clearField(8);

  /// Low-cardinality key-value tags (maximum 8 keys).
  @$pb.TagNumber(9)
  $core.Map<$core.String, $core.String> get tags => $_getMap(8);

  @$pb.TagNumber(10)
  $2.Timestamp get occurredAt => $_getN(9);
  @$pb.TagNumber(10)
  set occurredAt($2.Timestamp v) { setField(10, v); }
  @$pb.TagNumber(10)
  $core.bool hasOccurredAt() => $_has(9);
  @$pb.TagNumber(10)
  void clearOccurredAt() => clearField(10);
  @$pb.TagNumber(10)
  $2.Timestamp ensureOccurredAt() => $_ensure(9);
}

class IngestBatchRequest extends $pb.GeneratedMessage {
  factory IngestBatchRequest({
    $core.Iterable<PulseEvent>? events,
  }) {
    final $result = create();
    if (events != null) {
      $result.events.addAll(events);
    }
    return $result;
  }
  IngestBatchRequest._() : super();
  factory IngestBatchRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory IngestBatchRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'IngestBatchRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'), createEmptyInstance: create)
    ..pc<PulseEvent>(1, _omitFieldNames ? '' : 'events', $pb.PbFieldType.PM, subBuilder: PulseEvent.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  IngestBatchRequest clone() => IngestBatchRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  IngestBatchRequest copyWith(void Function(IngestBatchRequest) updates) => super.copyWith((message) => updates(message as IngestBatchRequest)) as IngestBatchRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static IngestBatchRequest create() => IngestBatchRequest._();
  IngestBatchRequest createEmptyInstance() => create();
  static $pb.PbList<IngestBatchRequest> createRepeated() => $pb.PbList<IngestBatchRequest>();
  @$core.pragma('dart2js:noInline')
  static IngestBatchRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<IngestBatchRequest>(create);
  static IngestBatchRequest? _defaultInstance;

  /// Up to 500 events per batch request.
  @$pb.TagNumber(1)
  $core.List<PulseEvent> get events => $_getList(0);
}

class IngestBatchResponse extends $pb.GeneratedMessage {
  factory IngestBatchResponse({
    $core.int? accepted,
    $core.int? deduplicated,
    $core.int? rejected,
    $core.int? retryAfterSec,
  }) {
    final $result = create();
    if (accepted != null) {
      $result.accepted = accepted;
    }
    if (deduplicated != null) {
      $result.deduplicated = deduplicated;
    }
    if (rejected != null) {
      $result.rejected = rejected;
    }
    if (retryAfterSec != null) {
      $result.retryAfterSec = retryAfterSec;
    }
    return $result;
  }
  IngestBatchResponse._() : super();
  factory IngestBatchResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory IngestBatchResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'IngestBatchResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'), createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'accepted', $pb.PbFieldType.OU3)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'deduplicated', $pb.PbFieldType.OU3)
    ..a<$core.int>(3, _omitFieldNames ? '' : 'rejected', $pb.PbFieldType.OU3)
    ..a<$core.int>(4, _omitFieldNames ? '' : 'retryAfterSec', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  IngestBatchResponse clone() => IngestBatchResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  IngestBatchResponse copyWith(void Function(IngestBatchResponse) updates) => super.copyWith((message) => updates(message as IngestBatchResponse)) as IngestBatchResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static IngestBatchResponse create() => IngestBatchResponse._();
  IngestBatchResponse createEmptyInstance() => create();
  static $pb.PbList<IngestBatchResponse> createRepeated() => $pb.PbList<IngestBatchResponse>();
  @$core.pragma('dart2js:noInline')
  static IngestBatchResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<IngestBatchResponse>(create);
  static IngestBatchResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get accepted => $_getIZ(0);
  @$pb.TagNumber(1)
  set accepted($core.int v) { $_setUnsignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAccepted() => $_has(0);
  @$pb.TagNumber(1)
  void clearAccepted() => clearField(1);

  @$pb.TagNumber(2)
  $core.int get deduplicated => $_getIZ(1);
  @$pb.TagNumber(2)
  set deduplicated($core.int v) { $_setUnsignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasDeduplicated() => $_has(1);
  @$pb.TagNumber(2)
  void clearDeduplicated() => clearField(2);

  @$pb.TagNumber(3)
  $core.int get rejected => $_getIZ(2);
  @$pb.TagNumber(3)
  set rejected($core.int v) { $_setUnsignedInt32(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasRejected() => $_has(2);
  @$pb.TagNumber(3)
  void clearRejected() => clearField(3);

  /// Backoff hint in seconds when the server is under load.
  @$pb.TagNumber(4)
  $core.int get retryAfterSec => $_getIZ(3);
  @$pb.TagNumber(4)
  set retryAfterSec($core.int v) { $_setUnsignedInt32(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasRetryAfterSec() => $_has(3);
  @$pb.TagNumber(4)
  void clearRetryAfterSec() => clearField(4);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
