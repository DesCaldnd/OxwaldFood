//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/apps.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import '../../../google/protobuf/timestamp.pb.dart' as $6;
import 'auth.pbenum.dart' as $0;
import 'devices.pbenum.dart' as $2;

/// Supported file extension and MIME type handler declared by an application.
class FileHandler extends $pb.GeneratedMessage {
  factory FileHandler({
    $core.Iterable<$core.String>? extensions,
    $core.Iterable<$core.String>? mimeTypes,
    $core.String? actionId,
    $core.String? label,
  }) {
    final $result = create();
    if (extensions != null) {
      $result.extensions.addAll(extensions);
    }
    if (mimeTypes != null) {
      $result.mimeTypes.addAll(mimeTypes);
    }
    if (actionId != null) {
      $result.actionId = actionId;
    }
    if (label != null) {
      $result.label = label;
    }
    return $result;
  }
  FileHandler._() : super();
  factory FileHandler.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory FileHandler.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'FileHandler', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'extensions')
    ..pPS(2, _omitFieldNames ? '' : 'mimeTypes')
    ..aOS(3, _omitFieldNames ? '' : 'actionId')
    ..aOS(4, _omitFieldNames ? '' : 'label')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  FileHandler clone() => FileHandler()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  FileHandler copyWith(void Function(FileHandler) updates) => super.copyWith((message) => updates(message as FileHandler)) as FileHandler;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static FileHandler create() => FileHandler._();
  FileHandler createEmptyInstance() => create();
  static $pb.PbList<FileHandler> createRepeated() => $pb.PbList<FileHandler>();
  @$core.pragma('dart2js:noInline')
  static FileHandler getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FileHandler>(create);
  static FileHandler? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.String> get extensions => $_getList(0);

  @$pb.TagNumber(2)
  $core.List<$core.String> get mimeTypes => $_getList(1);

  @$pb.TagNumber(3)
  $core.String get actionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set actionId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasActionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearActionId() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get label => $_getSZ(3);
  @$pb.TagNumber(4)
  set label($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasLabel() => $_has(3);
  @$pb.TagNumber(4)
  void clearLabel() => clearField(4);
}

/// Outbound event type emitted by an application on the Event -> Action bus.
class EventDescriptor extends $pb.GeneratedMessage {
  factory EventDescriptor({
    $core.String? eventType,
    $core.String? description,
    $core.String? payloadSchemaJson,
  }) {
    final $result = create();
    if (eventType != null) {
      $result.eventType = eventType;
    }
    if (description != null) {
      $result.description = description;
    }
    if (payloadSchemaJson != null) {
      $result.payloadSchemaJson = payloadSchemaJson;
    }
    return $result;
  }
  EventDescriptor._() : super();
  factory EventDescriptor.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory EventDescriptor.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'EventDescriptor', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'eventType')
    ..aOS(2, _omitFieldNames ? '' : 'description')
    ..aOS(3, _omitFieldNames ? '' : 'payloadSchemaJson')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  EventDescriptor clone() => EventDescriptor()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  EventDescriptor copyWith(void Function(EventDescriptor) updates) => super.copyWith((message) => updates(message as EventDescriptor)) as EventDescriptor;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static EventDescriptor create() => EventDescriptor._();
  EventDescriptor createEmptyInstance() => create();
  static $pb.PbList<EventDescriptor> createRepeated() => $pb.PbList<EventDescriptor>();
  @$core.pragma('dart2js:noInline')
  static EventDescriptor getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EventDescriptor>(create);
  static EventDescriptor? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get eventType => $_getSZ(0);
  @$pb.TagNumber(1)
  set eventType($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasEventType() => $_has(0);
  @$pb.TagNumber(1)
  void clearEventType() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get description => $_getSZ(1);
  @$pb.TagNumber(2)
  set description($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasDescription() => $_has(1);
  @$pb.TagNumber(2)
  void clearDescription() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get payloadSchemaJson => $_getSZ(2);
  @$pb.TagNumber(3)
  set payloadSchemaJson($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasPayloadSchemaJson() => $_has(2);
  @$pb.TagNumber(3)
  void clearPayloadSchemaJson() => clearField(3);
}

/// Inbound action supported by an application.
class ActionDescriptor extends $pb.GeneratedMessage {
  factory ActionDescriptor({
    $core.String? actionId,
    $core.String? title,
    $core.String? description,
    $core.String? payloadSchemaJson,
  }) {
    final $result = create();
    if (actionId != null) {
      $result.actionId = actionId;
    }
    if (title != null) {
      $result.title = title;
    }
    if (description != null) {
      $result.description = description;
    }
    if (payloadSchemaJson != null) {
      $result.payloadSchemaJson = payloadSchemaJson;
    }
    return $result;
  }
  ActionDescriptor._() : super();
  factory ActionDescriptor.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ActionDescriptor.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ActionDescriptor', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'actionId')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..aOS(4, _omitFieldNames ? '' : 'payloadSchemaJson')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ActionDescriptor clone() => ActionDescriptor()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ActionDescriptor copyWith(void Function(ActionDescriptor) updates) => super.copyWith((message) => updates(message as ActionDescriptor)) as ActionDescriptor;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ActionDescriptor create() => ActionDescriptor._();
  ActionDescriptor createEmptyInstance() => create();
  static $pb.PbList<ActionDescriptor> createRepeated() => $pb.PbList<ActionDescriptor>();
  @$core.pragma('dart2js:noInline')
  static ActionDescriptor getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ActionDescriptor>(create);
  static ActionDescriptor? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get actionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set actionId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasActionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearActionId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(3)
  set description($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescription() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get payloadSchemaJson => $_getSZ(3);
  @$pb.TagNumber(4)
  set payloadSchemaJson($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasPayloadSchemaJson() => $_has(3);
  @$pb.TagNumber(4)
  void clearPayloadSchemaJson() => clearField(4);
}

/// Metric display descriptor for universal Pulse dashboard rendering.
class PulseMetricDisplay extends $pb.GeneratedMessage {
  factory PulseMetricDisplay({
    $core.String? metricKey,
    $core.String? title,
    $core.String? unit,
    $core.String? chartType,
  }) {
    final $result = create();
    if (metricKey != null) {
      $result.metricKey = metricKey;
    }
    if (title != null) {
      $result.title = title;
    }
    if (unit != null) {
      $result.unit = unit;
    }
    if (chartType != null) {
      $result.chartType = chartType;
    }
    return $result;
  }
  PulseMetricDisplay._() : super();
  factory PulseMetricDisplay.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PulseMetricDisplay.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PulseMetricDisplay', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'metricKey')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'unit')
    ..aOS(4, _omitFieldNames ? '' : 'chartType')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PulseMetricDisplay clone() => PulseMetricDisplay()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PulseMetricDisplay copyWith(void Function(PulseMetricDisplay) updates) => super.copyWith((message) => updates(message as PulseMetricDisplay)) as PulseMetricDisplay;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PulseMetricDisplay create() => PulseMetricDisplay._();
  PulseMetricDisplay createEmptyInstance() => create();
  static $pb.PbList<PulseMetricDisplay> createRepeated() => $pb.PbList<PulseMetricDisplay>();
  @$core.pragma('dart2js:noInline')
  static PulseMetricDisplay getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PulseMetricDisplay>(create);
  static PulseMetricDisplay? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get metricKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set metricKey($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasMetricKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearMetricKey() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get unit => $_getSZ(2);
  @$pb.TagNumber(3)
  set unit($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasUnit() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnit() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get chartType => $_getSZ(3);
  @$pb.TagNumber(4)
  set chartType($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasChartType() => $_has(3);
  @$pb.TagNumber(4)
  void clearChartType() => clearField(4);
}

/// Declarative Pulse summary specification for an application.
class PulseViewSpec extends $pb.GeneratedMessage {
  factory PulseViewSpec({
    $core.Iterable<PulseMetricDisplay>? primaryMetrics,
    $core.String? summaryTemplate,
  }) {
    final $result = create();
    if (primaryMetrics != null) {
      $result.primaryMetrics.addAll(primaryMetrics);
    }
    if (summaryTemplate != null) {
      $result.summaryTemplate = summaryTemplate;
    }
    return $result;
  }
  PulseViewSpec._() : super();
  factory PulseViewSpec.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PulseViewSpec.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PulseViewSpec', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..pc<PulseMetricDisplay>(1, _omitFieldNames ? '' : 'primaryMetrics', $pb.PbFieldType.PM, subBuilder: PulseMetricDisplay.create)
    ..aOS(2, _omitFieldNames ? '' : 'summaryTemplate')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PulseViewSpec clone() => PulseViewSpec()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PulseViewSpec copyWith(void Function(PulseViewSpec) updates) => super.copyWith((message) => updates(message as PulseViewSpec)) as PulseViewSpec;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PulseViewSpec create() => PulseViewSpec._();
  PulseViewSpec createEmptyInstance() => create();
  static $pb.PbList<PulseViewSpec> createRepeated() => $pb.PbList<PulseViewSpec>();
  @$core.pragma('dart2js:noInline')
  static PulseViewSpec getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PulseViewSpec>(create);
  static PulseViewSpec? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<PulseMetricDisplay> get primaryMetrics => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get summaryTemplate => $_getSZ(1);
  @$pb.TagNumber(2)
  set summaryTemplate($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasSummaryTemplate() => $_has(1);
  @$pb.TagNumber(2)
  void clearSummaryTemplate() => clearField(2);
}

/// Declarative application manifest used for launcher, routing, and Pulse display.
class AppManifest extends $pb.GeneratedMessage {
  factory AppManifest({
    $core.String? appId,
    $0.AppTier? tier,
    $core.String? name,
    $core.String? description,
    $core.String? accentHex,
    $core.String? iconUrl,
    $core.Iterable<$2.DevicePlatform>? platforms,
    $core.String? androidPackage,
    $core.String? uriScheme,
    $core.String? desktopEntryId,
    $core.Iterable<FileHandler>? fileHandlers,
    $core.Iterable<EventDescriptor>? emittedEvents,
    $core.Iterable<ActionDescriptor>? supportedActions,
    PulseViewSpec? pulseViewSpec,
    $6.Timestamp? updatedAt,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    if (tier != null) {
      $result.tier = tier;
    }
    if (name != null) {
      $result.name = name;
    }
    if (description != null) {
      $result.description = description;
    }
    if (accentHex != null) {
      $result.accentHex = accentHex;
    }
    if (iconUrl != null) {
      $result.iconUrl = iconUrl;
    }
    if (platforms != null) {
      $result.platforms.addAll(platforms);
    }
    if (androidPackage != null) {
      $result.androidPackage = androidPackage;
    }
    if (uriScheme != null) {
      $result.uriScheme = uriScheme;
    }
    if (desktopEntryId != null) {
      $result.desktopEntryId = desktopEntryId;
    }
    if (fileHandlers != null) {
      $result.fileHandlers.addAll(fileHandlers);
    }
    if (emittedEvents != null) {
      $result.emittedEvents.addAll(emittedEvents);
    }
    if (supportedActions != null) {
      $result.supportedActions.addAll(supportedActions);
    }
    if (pulseViewSpec != null) {
      $result.pulseViewSpec = pulseViewSpec;
    }
    if (updatedAt != null) {
      $result.updatedAt = updatedAt;
    }
    return $result;
  }
  AppManifest._() : super();
  factory AppManifest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AppManifest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AppManifest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..e<$0.AppTier>(2, _omitFieldNames ? '' : 'tier', $pb.PbFieldType.OE, defaultOrMaker: $0.AppTier.APP_TIER_UNSPECIFIED, valueOf: $0.AppTier.valueOf, enumValues: $0.AppTier.values)
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'description')
    ..aOS(5, _omitFieldNames ? '' : 'accentHex')
    ..aOS(6, _omitFieldNames ? '' : 'iconUrl')
    ..pc<$2.DevicePlatform>(7, _omitFieldNames ? '' : 'platforms', $pb.PbFieldType.KE, valueOf: $2.DevicePlatform.valueOf, enumValues: $2.DevicePlatform.values, defaultEnumValue: $2.DevicePlatform.DEVICE_PLATFORM_UNSPECIFIED)
    ..aOS(8, _omitFieldNames ? '' : 'androidPackage')
    ..aOS(9, _omitFieldNames ? '' : 'uriScheme')
    ..aOS(10, _omitFieldNames ? '' : 'desktopEntryId')
    ..pc<FileHandler>(11, _omitFieldNames ? '' : 'fileHandlers', $pb.PbFieldType.PM, subBuilder: FileHandler.create)
    ..pc<EventDescriptor>(12, _omitFieldNames ? '' : 'emittedEvents', $pb.PbFieldType.PM, subBuilder: EventDescriptor.create)
    ..pc<ActionDescriptor>(13, _omitFieldNames ? '' : 'supportedActions', $pb.PbFieldType.PM, subBuilder: ActionDescriptor.create)
    ..aOM<PulseViewSpec>(14, _omitFieldNames ? '' : 'pulseViewSpec', subBuilder: PulseViewSpec.create)
    ..aOM<$6.Timestamp>(15, _omitFieldNames ? '' : 'updatedAt', subBuilder: $6.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AppManifest clone() => AppManifest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AppManifest copyWith(void Function(AppManifest) updates) => super.copyWith((message) => updates(message as AppManifest)) as AppManifest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AppManifest create() => AppManifest._();
  AppManifest createEmptyInstance() => create();
  static $pb.PbList<AppManifest> createRepeated() => $pb.PbList<AppManifest>();
  @$core.pragma('dart2js:noInline')
  static AppManifest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AppManifest>(create);
  static AppManifest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);

  @$pb.TagNumber(2)
  $0.AppTier get tier => $_getN(1);
  @$pb.TagNumber(2)
  set tier($0.AppTier v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasTier() => $_has(1);
  @$pb.TagNumber(2)
  void clearTier() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(4)
  set description($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescription() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get accentHex => $_getSZ(4);
  @$pb.TagNumber(5)
  set accentHex($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasAccentHex() => $_has(4);
  @$pb.TagNumber(5)
  void clearAccentHex() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get iconUrl => $_getSZ(5);
  @$pb.TagNumber(6)
  set iconUrl($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasIconUrl() => $_has(5);
  @$pb.TagNumber(6)
  void clearIconUrl() => clearField(6);

  @$pb.TagNumber(7)
  $core.List<$2.DevicePlatform> get platforms => $_getList(6);

  @$pb.TagNumber(8)
  $core.String get androidPackage => $_getSZ(7);
  @$pb.TagNumber(8)
  set androidPackage($core.String v) { $_setString(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasAndroidPackage() => $_has(7);
  @$pb.TagNumber(8)
  void clearAndroidPackage() => clearField(8);

  @$pb.TagNumber(9)
  $core.String get uriScheme => $_getSZ(8);
  @$pb.TagNumber(9)
  set uriScheme($core.String v) { $_setString(8, v); }
  @$pb.TagNumber(9)
  $core.bool hasUriScheme() => $_has(8);
  @$pb.TagNumber(9)
  void clearUriScheme() => clearField(9);

  @$pb.TagNumber(10)
  $core.String get desktopEntryId => $_getSZ(9);
  @$pb.TagNumber(10)
  set desktopEntryId($core.String v) { $_setString(9, v); }
  @$pb.TagNumber(10)
  $core.bool hasDesktopEntryId() => $_has(9);
  @$pb.TagNumber(10)
  void clearDesktopEntryId() => clearField(10);

  @$pb.TagNumber(11)
  $core.List<FileHandler> get fileHandlers => $_getList(10);

  @$pb.TagNumber(12)
  $core.List<EventDescriptor> get emittedEvents => $_getList(11);

  @$pb.TagNumber(13)
  $core.List<ActionDescriptor> get supportedActions => $_getList(12);

  @$pb.TagNumber(14)
  PulseViewSpec get pulseViewSpec => $_getN(13);
  @$pb.TagNumber(14)
  set pulseViewSpec(PulseViewSpec v) { setField(14, v); }
  @$pb.TagNumber(14)
  $core.bool hasPulseViewSpec() => $_has(13);
  @$pb.TagNumber(14)
  void clearPulseViewSpec() => clearField(14);
  @$pb.TagNumber(14)
  PulseViewSpec ensurePulseViewSpec() => $_ensure(13);

  @$pb.TagNumber(15)
  $6.Timestamp get updatedAt => $_getN(14);
  @$pb.TagNumber(15)
  set updatedAt($6.Timestamp v) { setField(15, v); }
  @$pb.TagNumber(15)
  $core.bool hasUpdatedAt() => $_has(14);
  @$pb.TagNumber(15)
  void clearUpdatedAt() => clearField(15);
  @$pb.TagNumber(15)
  $6.Timestamp ensureUpdatedAt() => $_ensure(14);
}

/// Signed release artifact metadata for an application and platform.
class AppRelease extends $pb.GeneratedMessage {
  factory AppRelease({
    $core.String? appId,
    $2.DevicePlatform? platform,
    $core.String? version,
    $fixnum.Int64? buildNumber,
    $core.String? downloadUrl,
    $core.String? sha256,
    $core.List<$core.int>? signatureEd25519,
    $core.String? changelog,
    $6.Timestamp? publishedAt,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    if (platform != null) {
      $result.platform = platform;
    }
    if (version != null) {
      $result.version = version;
    }
    if (buildNumber != null) {
      $result.buildNumber = buildNumber;
    }
    if (downloadUrl != null) {
      $result.downloadUrl = downloadUrl;
    }
    if (sha256 != null) {
      $result.sha256 = sha256;
    }
    if (signatureEd25519 != null) {
      $result.signatureEd25519 = signatureEd25519;
    }
    if (changelog != null) {
      $result.changelog = changelog;
    }
    if (publishedAt != null) {
      $result.publishedAt = publishedAt;
    }
    return $result;
  }
  AppRelease._() : super();
  factory AppRelease.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AppRelease.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AppRelease', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..e<$2.DevicePlatform>(2, _omitFieldNames ? '' : 'platform', $pb.PbFieldType.OE, defaultOrMaker: $2.DevicePlatform.DEVICE_PLATFORM_UNSPECIFIED, valueOf: $2.DevicePlatform.valueOf, enumValues: $2.DevicePlatform.values)
    ..aOS(3, _omitFieldNames ? '' : 'version')
    ..aInt64(4, _omitFieldNames ? '' : 'buildNumber')
    ..aOS(5, _omitFieldNames ? '' : 'downloadUrl')
    ..aOS(6, _omitFieldNames ? '' : 'sha256')
    ..a<$core.List<$core.int>>(7, _omitFieldNames ? '' : 'signatureEd25519', $pb.PbFieldType.OY)
    ..aOS(8, _omitFieldNames ? '' : 'changelog')
    ..aOM<$6.Timestamp>(9, _omitFieldNames ? '' : 'publishedAt', subBuilder: $6.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AppRelease clone() => AppRelease()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AppRelease copyWith(void Function(AppRelease) updates) => super.copyWith((message) => updates(message as AppRelease)) as AppRelease;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AppRelease create() => AppRelease._();
  AppRelease createEmptyInstance() => create();
  static $pb.PbList<AppRelease> createRepeated() => $pb.PbList<AppRelease>();
  @$core.pragma('dart2js:noInline')
  static AppRelease getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AppRelease>(create);
  static AppRelease? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);

  @$pb.TagNumber(2)
  $2.DevicePlatform get platform => $_getN(1);
  @$pb.TagNumber(2)
  set platform($2.DevicePlatform v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasPlatform() => $_has(1);
  @$pb.TagNumber(2)
  void clearPlatform() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get version => $_getSZ(2);
  @$pb.TagNumber(3)
  set version($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearVersion() => clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get buildNumber => $_getI64(3);
  @$pb.TagNumber(4)
  set buildNumber($fixnum.Int64 v) { $_setInt64(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasBuildNumber() => $_has(3);
  @$pb.TagNumber(4)
  void clearBuildNumber() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get downloadUrl => $_getSZ(4);
  @$pb.TagNumber(5)
  set downloadUrl($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasDownloadUrl() => $_has(4);
  @$pb.TagNumber(5)
  void clearDownloadUrl() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get sha256 => $_getSZ(5);
  @$pb.TagNumber(6)
  set sha256($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasSha256() => $_has(5);
  @$pb.TagNumber(6)
  void clearSha256() => clearField(6);

  @$pb.TagNumber(7)
  $core.List<$core.int> get signatureEd25519 => $_getN(6);
  @$pb.TagNumber(7)
  set signatureEd25519($core.List<$core.int> v) { $_setBytes(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasSignatureEd25519() => $_has(6);
  @$pb.TagNumber(7)
  void clearSignatureEd25519() => clearField(7);

  @$pb.TagNumber(8)
  $core.String get changelog => $_getSZ(7);
  @$pb.TagNumber(8)
  set changelog($core.String v) { $_setString(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasChangelog() => $_has(7);
  @$pb.TagNumber(8)
  void clearChangelog() => clearField(8);

  @$pb.TagNumber(9)
  $6.Timestamp get publishedAt => $_getN(8);
  @$pb.TagNumber(9)
  set publishedAt($6.Timestamp v) { setField(9, v); }
  @$pb.TagNumber(9)
  $core.bool hasPublishedAt() => $_has(8);
  @$pb.TagNumber(9)
  void clearPublishedAt() => clearField(9);
  @$pb.TagNumber(9)
  $6.Timestamp ensurePublishedAt() => $_ensure(8);
}

class ListAppsRequest extends $pb.GeneratedMessage {
  factory ListAppsRequest({
    $0.AppTier? tierFilter,
    $2.DevicePlatform? platformFilter,
  }) {
    final $result = create();
    if (tierFilter != null) {
      $result.tierFilter = tierFilter;
    }
    if (platformFilter != null) {
      $result.platformFilter = platformFilter;
    }
    return $result;
  }
  ListAppsRequest._() : super();
  factory ListAppsRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ListAppsRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListAppsRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..e<$0.AppTier>(1, _omitFieldNames ? '' : 'tierFilter', $pb.PbFieldType.OE, defaultOrMaker: $0.AppTier.APP_TIER_UNSPECIFIED, valueOf: $0.AppTier.valueOf, enumValues: $0.AppTier.values)
    ..e<$2.DevicePlatform>(2, _omitFieldNames ? '' : 'platformFilter', $pb.PbFieldType.OE, defaultOrMaker: $2.DevicePlatform.DEVICE_PLATFORM_UNSPECIFIED, valueOf: $2.DevicePlatform.valueOf, enumValues: $2.DevicePlatform.values)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ListAppsRequest clone() => ListAppsRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ListAppsRequest copyWith(void Function(ListAppsRequest) updates) => super.copyWith((message) => updates(message as ListAppsRequest)) as ListAppsRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListAppsRequest create() => ListAppsRequest._();
  ListAppsRequest createEmptyInstance() => create();
  static $pb.PbList<ListAppsRequest> createRepeated() => $pb.PbList<ListAppsRequest>();
  @$core.pragma('dart2js:noInline')
  static ListAppsRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListAppsRequest>(create);
  static ListAppsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $0.AppTier get tierFilter => $_getN(0);
  @$pb.TagNumber(1)
  set tierFilter($0.AppTier v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasTierFilter() => $_has(0);
  @$pb.TagNumber(1)
  void clearTierFilter() => clearField(1);

  @$pb.TagNumber(2)
  $2.DevicePlatform get platformFilter => $_getN(1);
  @$pb.TagNumber(2)
  set platformFilter($2.DevicePlatform v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasPlatformFilter() => $_has(1);
  @$pb.TagNumber(2)
  void clearPlatformFilter() => clearField(2);
}

class ListAppsResponse extends $pb.GeneratedMessage {
  factory ListAppsResponse({
    $core.Iterable<AppManifest>? apps,
  }) {
    final $result = create();
    if (apps != null) {
      $result.apps.addAll(apps);
    }
    return $result;
  }
  ListAppsResponse._() : super();
  factory ListAppsResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ListAppsResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListAppsResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..pc<AppManifest>(1, _omitFieldNames ? '' : 'apps', $pb.PbFieldType.PM, subBuilder: AppManifest.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ListAppsResponse clone() => ListAppsResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ListAppsResponse copyWith(void Function(ListAppsResponse) updates) => super.copyWith((message) => updates(message as ListAppsResponse)) as ListAppsResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListAppsResponse create() => ListAppsResponse._();
  ListAppsResponse createEmptyInstance() => create();
  static $pb.PbList<ListAppsResponse> createRepeated() => $pb.PbList<ListAppsResponse>();
  @$core.pragma('dart2js:noInline')
  static ListAppsResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListAppsResponse>(create);
  static ListAppsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<AppManifest> get apps => $_getList(0);
}

class GetAppManifestRequest extends $pb.GeneratedMessage {
  factory GetAppManifestRequest({
    $core.String? appId,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    return $result;
  }
  GetAppManifestRequest._() : super();
  factory GetAppManifestRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory GetAppManifestRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GetAppManifestRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  GetAppManifestRequest clone() => GetAppManifestRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  GetAppManifestRequest copyWith(void Function(GetAppManifestRequest) updates) => super.copyWith((message) => updates(message as GetAppManifestRequest)) as GetAppManifestRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetAppManifestRequest create() => GetAppManifestRequest._();
  GetAppManifestRequest createEmptyInstance() => create();
  static $pb.PbList<GetAppManifestRequest> createRepeated() => $pb.PbList<GetAppManifestRequest>();
  @$core.pragma('dart2js:noInline')
  static GetAppManifestRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetAppManifestRequest>(create);
  static GetAppManifestRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);
}

class GetAppManifestResponse extends $pb.GeneratedMessage {
  factory GetAppManifestResponse({
    AppManifest? manifest,
  }) {
    final $result = create();
    if (manifest != null) {
      $result.manifest = manifest;
    }
    return $result;
  }
  GetAppManifestResponse._() : super();
  factory GetAppManifestResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory GetAppManifestResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GetAppManifestResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOM<AppManifest>(1, _omitFieldNames ? '' : 'manifest', subBuilder: AppManifest.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  GetAppManifestResponse clone() => GetAppManifestResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  GetAppManifestResponse copyWith(void Function(GetAppManifestResponse) updates) => super.copyWith((message) => updates(message as GetAppManifestResponse)) as GetAppManifestResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetAppManifestResponse create() => GetAppManifestResponse._();
  GetAppManifestResponse createEmptyInstance() => create();
  static $pb.PbList<GetAppManifestResponse> createRepeated() => $pb.PbList<GetAppManifestResponse>();
  @$core.pragma('dart2js:noInline')
  static GetAppManifestResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetAppManifestResponse>(create);
  static GetAppManifestResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AppManifest get manifest => $_getN(0);
  @$pb.TagNumber(1)
  set manifest(AppManifest v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasManifest() => $_has(0);
  @$pb.TagNumber(1)
  void clearManifest() => clearField(1);
  @$pb.TagNumber(1)
  AppManifest ensureManifest() => $_ensure(0);
}

class InstalledAppVersion extends $pb.GeneratedMessage {
  factory InstalledAppVersion({
    $core.String? appId,
    $2.DevicePlatform? platform,
    $fixnum.Int64? currentBuildNumber,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    if (platform != null) {
      $result.platform = platform;
    }
    if (currentBuildNumber != null) {
      $result.currentBuildNumber = currentBuildNumber;
    }
    return $result;
  }
  InstalledAppVersion._() : super();
  factory InstalledAppVersion.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory InstalledAppVersion.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'InstalledAppVersion', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..e<$2.DevicePlatform>(2, _omitFieldNames ? '' : 'platform', $pb.PbFieldType.OE, defaultOrMaker: $2.DevicePlatform.DEVICE_PLATFORM_UNSPECIFIED, valueOf: $2.DevicePlatform.valueOf, enumValues: $2.DevicePlatform.values)
    ..aInt64(3, _omitFieldNames ? '' : 'currentBuildNumber')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  InstalledAppVersion clone() => InstalledAppVersion()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  InstalledAppVersion copyWith(void Function(InstalledAppVersion) updates) => super.copyWith((message) => updates(message as InstalledAppVersion)) as InstalledAppVersion;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static InstalledAppVersion create() => InstalledAppVersion._();
  InstalledAppVersion createEmptyInstance() => create();
  static $pb.PbList<InstalledAppVersion> createRepeated() => $pb.PbList<InstalledAppVersion>();
  @$core.pragma('dart2js:noInline')
  static InstalledAppVersion getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<InstalledAppVersion>(create);
  static InstalledAppVersion? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);

  @$pb.TagNumber(2)
  $2.DevicePlatform get platform => $_getN(1);
  @$pb.TagNumber(2)
  set platform($2.DevicePlatform v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasPlatform() => $_has(1);
  @$pb.TagNumber(2)
  void clearPlatform() => clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get currentBuildNumber => $_getI64(2);
  @$pb.TagNumber(3)
  set currentBuildNumber($fixnum.Int64 v) { $_setInt64(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasCurrentBuildNumber() => $_has(2);
  @$pb.TagNumber(3)
  void clearCurrentBuildNumber() => clearField(3);
}

class CheckUpdatesRequest extends $pb.GeneratedMessage {
  factory CheckUpdatesRequest({
    $core.Iterable<InstalledAppVersion>? installed,
  }) {
    final $result = create();
    if (installed != null) {
      $result.installed.addAll(installed);
    }
    return $result;
  }
  CheckUpdatesRequest._() : super();
  factory CheckUpdatesRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory CheckUpdatesRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CheckUpdatesRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..pc<InstalledAppVersion>(1, _omitFieldNames ? '' : 'installed', $pb.PbFieldType.PM, subBuilder: InstalledAppVersion.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  CheckUpdatesRequest clone() => CheckUpdatesRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  CheckUpdatesRequest copyWith(void Function(CheckUpdatesRequest) updates) => super.copyWith((message) => updates(message as CheckUpdatesRequest)) as CheckUpdatesRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CheckUpdatesRequest create() => CheckUpdatesRequest._();
  CheckUpdatesRequest createEmptyInstance() => create();
  static $pb.PbList<CheckUpdatesRequest> createRepeated() => $pb.PbList<CheckUpdatesRequest>();
  @$core.pragma('dart2js:noInline')
  static CheckUpdatesRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CheckUpdatesRequest>(create);
  static CheckUpdatesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<InstalledAppVersion> get installed => $_getList(0);
}

class CheckUpdatesResponse extends $pb.GeneratedMessage {
  factory CheckUpdatesResponse({
    $core.Iterable<AppRelease>? availableUpdates,
  }) {
    final $result = create();
    if (availableUpdates != null) {
      $result.availableUpdates.addAll(availableUpdates);
    }
    return $result;
  }
  CheckUpdatesResponse._() : super();
  factory CheckUpdatesResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory CheckUpdatesResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CheckUpdatesResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..pc<AppRelease>(1, _omitFieldNames ? '' : 'availableUpdates', $pb.PbFieldType.PM, subBuilder: AppRelease.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  CheckUpdatesResponse clone() => CheckUpdatesResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  CheckUpdatesResponse copyWith(void Function(CheckUpdatesResponse) updates) => super.copyWith((message) => updates(message as CheckUpdatesResponse)) as CheckUpdatesResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CheckUpdatesResponse create() => CheckUpdatesResponse._();
  CheckUpdatesResponse createEmptyInstance() => create();
  static $pb.PbList<CheckUpdatesResponse> createRepeated() => $pb.PbList<CheckUpdatesResponse>();
  @$core.pragma('dart2js:noInline')
  static CheckUpdatesResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CheckUpdatesResponse>(create);
  static CheckUpdatesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<AppRelease> get availableUpdates => $_getList(0);
}

class PublishReleaseRequest extends $pb.GeneratedMessage {
  factory PublishReleaseRequest({
    AppRelease? release,
  }) {
    final $result = create();
    if (release != null) {
      $result.release = release;
    }
    return $result;
  }
  PublishReleaseRequest._() : super();
  factory PublishReleaseRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PublishReleaseRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PublishReleaseRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOM<AppRelease>(1, _omitFieldNames ? '' : 'release', subBuilder: AppRelease.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PublishReleaseRequest clone() => PublishReleaseRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PublishReleaseRequest copyWith(void Function(PublishReleaseRequest) updates) => super.copyWith((message) => updates(message as PublishReleaseRequest)) as PublishReleaseRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PublishReleaseRequest create() => PublishReleaseRequest._();
  PublishReleaseRequest createEmptyInstance() => create();
  static $pb.PbList<PublishReleaseRequest> createRepeated() => $pb.PbList<PublishReleaseRequest>();
  @$core.pragma('dart2js:noInline')
  static PublishReleaseRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PublishReleaseRequest>(create);
  static PublishReleaseRequest? _defaultInstance;

  @$pb.TagNumber(1)
  AppRelease get release => $_getN(0);
  @$pb.TagNumber(1)
  set release(AppRelease v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasRelease() => $_has(0);
  @$pb.TagNumber(1)
  void clearRelease() => clearField(1);
  @$pb.TagNumber(1)
  AppRelease ensureRelease() => $_ensure(0);
}

class PublishReleaseResponse extends $pb.GeneratedMessage {
  factory PublishReleaseResponse({
    AppRelease? release,
  }) {
    final $result = create();
    if (release != null) {
      $result.release = release;
    }
    return $result;
  }
  PublishReleaseResponse._() : super();
  factory PublishReleaseResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PublishReleaseResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PublishReleaseResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOM<AppRelease>(1, _omitFieldNames ? '' : 'release', subBuilder: AppRelease.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PublishReleaseResponse clone() => PublishReleaseResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PublishReleaseResponse copyWith(void Function(PublishReleaseResponse) updates) => super.copyWith((message) => updates(message as PublishReleaseResponse)) as PublishReleaseResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PublishReleaseResponse create() => PublishReleaseResponse._();
  PublishReleaseResponse createEmptyInstance() => create();
  static $pb.PbList<PublishReleaseResponse> createRepeated() => $pb.PbList<PublishReleaseResponse>();
  @$core.pragma('dart2js:noInline')
  static PublishReleaseResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PublishReleaseResponse>(create);
  static PublishReleaseResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AppRelease get release => $_getN(0);
  @$pb.TagNumber(1)
  set release(AppRelease v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasRelease() => $_has(0);
  @$pb.TagNumber(1)
  void clearRelease() => clearField(1);
  @$pb.TagNumber(1)
  AppRelease ensureRelease() => $_ensure(0);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
