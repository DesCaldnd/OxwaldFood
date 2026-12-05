//
//  Generated code. Do not modify.
//  source: oxwald/ecosystem/v1/actions.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../../google/protobuf/timestamp.pb.dart' as $3;

/// User-configured rule binding an emitted application event to a target action.
class AutomationRule extends $pb.GeneratedMessage {
  factory AutomationRule({
    $core.String? ruleId,
    $core.String? name,
    $core.bool? enabled,
    $core.String? sourceAppId,
    $core.String? eventType,
    $core.String? filterExpr,
    $core.String? targetAppId,
    $core.String? actionId,
    $core.String? payloadTemplateJson,
    $3.Timestamp? updatedAt,
  }) {
    final $result = create();
    if (ruleId != null) {
      $result.ruleId = ruleId;
    }
    if (name != null) {
      $result.name = name;
    }
    if (enabled != null) {
      $result.enabled = enabled;
    }
    if (sourceAppId != null) {
      $result.sourceAppId = sourceAppId;
    }
    if (eventType != null) {
      $result.eventType = eventType;
    }
    if (filterExpr != null) {
      $result.filterExpr = filterExpr;
    }
    if (targetAppId != null) {
      $result.targetAppId = targetAppId;
    }
    if (actionId != null) {
      $result.actionId = actionId;
    }
    if (payloadTemplateJson != null) {
      $result.payloadTemplateJson = payloadTemplateJson;
    }
    if (updatedAt != null) {
      $result.updatedAt = updatedAt;
    }
    return $result;
  }
  AutomationRule._() : super();
  factory AutomationRule.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AutomationRule.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AutomationRule', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'ruleId')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOB(3, _omitFieldNames ? '' : 'enabled')
    ..aOS(4, _omitFieldNames ? '' : 'sourceAppId')
    ..aOS(5, _omitFieldNames ? '' : 'eventType')
    ..aOS(6, _omitFieldNames ? '' : 'filterExpr')
    ..aOS(7, _omitFieldNames ? '' : 'targetAppId')
    ..aOS(8, _omitFieldNames ? '' : 'actionId')
    ..aOS(9, _omitFieldNames ? '' : 'payloadTemplateJson')
    ..aOM<$3.Timestamp>(10, _omitFieldNames ? '' : 'updatedAt', subBuilder: $3.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AutomationRule clone() => AutomationRule()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AutomationRule copyWith(void Function(AutomationRule) updates) => super.copyWith((message) => updates(message as AutomationRule)) as AutomationRule;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AutomationRule create() => AutomationRule._();
  AutomationRule createEmptyInstance() => create();
  static $pb.PbList<AutomationRule> createRepeated() => $pb.PbList<AutomationRule>();
  @$core.pragma('dart2js:noInline')
  static AutomationRule getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AutomationRule>(create);
  static AutomationRule? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get ruleId => $_getSZ(0);
  @$pb.TagNumber(1)
  set ruleId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasRuleId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRuleId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => clearField(2);

  @$pb.TagNumber(3)
  $core.bool get enabled => $_getBF(2);
  @$pb.TagNumber(3)
  set enabled($core.bool v) { $_setBool(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasEnabled() => $_has(2);
  @$pb.TagNumber(3)
  void clearEnabled() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get sourceAppId => $_getSZ(3);
  @$pb.TagNumber(4)
  set sourceAppId($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasSourceAppId() => $_has(3);
  @$pb.TagNumber(4)
  void clearSourceAppId() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get eventType => $_getSZ(4);
  @$pb.TagNumber(5)
  set eventType($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasEventType() => $_has(4);
  @$pb.TagNumber(5)
  void clearEventType() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get filterExpr => $_getSZ(5);
  @$pb.TagNumber(6)
  set filterExpr($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasFilterExpr() => $_has(5);
  @$pb.TagNumber(6)
  void clearFilterExpr() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get targetAppId => $_getSZ(6);
  @$pb.TagNumber(7)
  set targetAppId($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasTargetAppId() => $_has(6);
  @$pb.TagNumber(7)
  void clearTargetAppId() => clearField(7);

  @$pb.TagNumber(8)
  $core.String get actionId => $_getSZ(7);
  @$pb.TagNumber(8)
  set actionId($core.String v) { $_setString(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasActionId() => $_has(7);
  @$pb.TagNumber(8)
  void clearActionId() => clearField(8);

  @$pb.TagNumber(9)
  $core.String get payloadTemplateJson => $_getSZ(8);
  @$pb.TagNumber(9)
  set payloadTemplateJson($core.String v) { $_setString(8, v); }
  @$pb.TagNumber(9)
  $core.bool hasPayloadTemplateJson() => $_has(8);
  @$pb.TagNumber(9)
  void clearPayloadTemplateJson() => clearField(9);

  @$pb.TagNumber(10)
  $3.Timestamp get updatedAt => $_getN(9);
  @$pb.TagNumber(10)
  set updatedAt($3.Timestamp v) { setField(10, v); }
  @$pb.TagNumber(10)
  $core.bool hasUpdatedAt() => $_has(9);
  @$pb.TagNumber(10)
  void clearUpdatedAt() => clearField(10);
  @$pb.TagNumber(10)
  $3.Timestamp ensureUpdatedAt() => $_ensure(9);
}

/// Resolved application handler capable of opening a given file or MIME type.
class ResolvedFileHandler extends $pb.GeneratedMessage {
  factory ResolvedFileHandler({
    $core.String? appId,
    $core.String? appName,
    $core.String? androidPackage,
    $core.String? uriScheme,
    $core.String? actionId,
    $core.String? label,
    $core.int? priority,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    if (appName != null) {
      $result.appName = appName;
    }
    if (androidPackage != null) {
      $result.androidPackage = androidPackage;
    }
    if (uriScheme != null) {
      $result.uriScheme = uriScheme;
    }
    if (actionId != null) {
      $result.actionId = actionId;
    }
    if (label != null) {
      $result.label = label;
    }
    if (priority != null) {
      $result.priority = priority;
    }
    return $result;
  }
  ResolvedFileHandler._() : super();
  factory ResolvedFileHandler.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ResolvedFileHandler.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ResolvedFileHandler', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'appName')
    ..aOS(3, _omitFieldNames ? '' : 'androidPackage')
    ..aOS(4, _omitFieldNames ? '' : 'uriScheme')
    ..aOS(5, _omitFieldNames ? '' : 'actionId')
    ..aOS(6, _omitFieldNames ? '' : 'label')
    ..a<$core.int>(7, _omitFieldNames ? '' : 'priority', $pb.PbFieldType.O3)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ResolvedFileHandler clone() => ResolvedFileHandler()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ResolvedFileHandler copyWith(void Function(ResolvedFileHandler) updates) => super.copyWith((message) => updates(message as ResolvedFileHandler)) as ResolvedFileHandler;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ResolvedFileHandler create() => ResolvedFileHandler._();
  ResolvedFileHandler createEmptyInstance() => create();
  static $pb.PbList<ResolvedFileHandler> createRepeated() => $pb.PbList<ResolvedFileHandler>();
  @$core.pragma('dart2js:noInline')
  static ResolvedFileHandler getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ResolvedFileHandler>(create);
  static ResolvedFileHandler? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get appName => $_getSZ(1);
  @$pb.TagNumber(2)
  set appName($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasAppName() => $_has(1);
  @$pb.TagNumber(2)
  void clearAppName() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get androidPackage => $_getSZ(2);
  @$pb.TagNumber(3)
  set androidPackage($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasAndroidPackage() => $_has(2);
  @$pb.TagNumber(3)
  void clearAndroidPackage() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get uriScheme => $_getSZ(3);
  @$pb.TagNumber(4)
  set uriScheme($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasUriScheme() => $_has(3);
  @$pb.TagNumber(4)
  void clearUriScheme() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get actionId => $_getSZ(4);
  @$pb.TagNumber(5)
  set actionId($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasActionId() => $_has(4);
  @$pb.TagNumber(5)
  void clearActionId() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get label => $_getSZ(5);
  @$pb.TagNumber(6)
  set label($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasLabel() => $_has(5);
  @$pb.TagNumber(6)
  void clearLabel() => clearField(6);

  @$pb.TagNumber(7)
  $core.int get priority => $_getIZ(6);
  @$pb.TagNumber(7)
  set priority($core.int v) { $_setSignedInt32(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasPriority() => $_has(6);
  @$pb.TagNumber(7)
  void clearPriority() => clearField(7);
}

class EmitEventRequest extends $pb.GeneratedMessage {
  factory EmitEventRequest({
    $core.String? appId,
    $core.String? eventType,
    $core.String? payloadJson,
    $core.String? userId,
    $core.String? groupId,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    if (eventType != null) {
      $result.eventType = eventType;
    }
    if (payloadJson != null) {
      $result.payloadJson = payloadJson;
    }
    if (userId != null) {
      $result.userId = userId;
    }
    if (groupId != null) {
      $result.groupId = groupId;
    }
    return $result;
  }
  EmitEventRequest._() : super();
  factory EmitEventRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory EmitEventRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'EmitEventRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'eventType')
    ..aOS(3, _omitFieldNames ? '' : 'payloadJson')
    ..aOS(4, _omitFieldNames ? '' : 'userId')
    ..aOS(5, _omitFieldNames ? '' : 'groupId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  EmitEventRequest clone() => EmitEventRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  EmitEventRequest copyWith(void Function(EmitEventRequest) updates) => super.copyWith((message) => updates(message as EmitEventRequest)) as EmitEventRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static EmitEventRequest create() => EmitEventRequest._();
  EmitEventRequest createEmptyInstance() => create();
  static $pb.PbList<EmitEventRequest> createRepeated() => $pb.PbList<EmitEventRequest>();
  @$core.pragma('dart2js:noInline')
  static EmitEventRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EmitEventRequest>(create);
  static EmitEventRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get eventType => $_getSZ(1);
  @$pb.TagNumber(2)
  set eventType($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasEventType() => $_has(1);
  @$pb.TagNumber(2)
  void clearEventType() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get payloadJson => $_getSZ(2);
  @$pb.TagNumber(3)
  set payloadJson($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasPayloadJson() => $_has(2);
  @$pb.TagNumber(3)
  void clearPayloadJson() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get userId => $_getSZ(3);
  @$pb.TagNumber(4)
  set userId($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasUserId() => $_has(3);
  @$pb.TagNumber(4)
  void clearUserId() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get groupId => $_getSZ(4);
  @$pb.TagNumber(5)
  set groupId($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasGroupId() => $_has(4);
  @$pb.TagNumber(5)
  void clearGroupId() => clearField(5);
}

class EmitEventResponse extends $pb.GeneratedMessage {
  factory EmitEventResponse({
    $core.String? eventId,
    $core.int? matchedRules,
  }) {
    final $result = create();
    if (eventId != null) {
      $result.eventId = eventId;
    }
    if (matchedRules != null) {
      $result.matchedRules = matchedRules;
    }
    return $result;
  }
  EmitEventResponse._() : super();
  factory EmitEventResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory EmitEventResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'EmitEventResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'eventId')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'matchedRules', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  EmitEventResponse clone() => EmitEventResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  EmitEventResponse copyWith(void Function(EmitEventResponse) updates) => super.copyWith((message) => updates(message as EmitEventResponse)) as EmitEventResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static EmitEventResponse create() => EmitEventResponse._();
  EmitEventResponse createEmptyInstance() => create();
  static $pb.PbList<EmitEventResponse> createRepeated() => $pb.PbList<EmitEventResponse>();
  @$core.pragma('dart2js:noInline')
  static EmitEventResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EmitEventResponse>(create);
  static EmitEventResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get eventId => $_getSZ(0);
  @$pb.TagNumber(1)
  set eventId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasEventId() => $_has(0);
  @$pb.TagNumber(1)
  void clearEventId() => clearField(1);

  @$pb.TagNumber(2)
  $core.int get matchedRules => $_getIZ(1);
  @$pb.TagNumber(2)
  set matchedRules($core.int v) { $_setUnsignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasMatchedRules() => $_has(1);
  @$pb.TagNumber(2)
  void clearMatchedRules() => clearField(2);
}

class ListMyRulesRequest extends $pb.GeneratedMessage {
  factory ListMyRulesRequest({
    $core.String? sourceAppId,
  }) {
    final $result = create();
    if (sourceAppId != null) {
      $result.sourceAppId = sourceAppId;
    }
    return $result;
  }
  ListMyRulesRequest._() : super();
  factory ListMyRulesRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ListMyRulesRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListMyRulesRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'sourceAppId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ListMyRulesRequest clone() => ListMyRulesRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ListMyRulesRequest copyWith(void Function(ListMyRulesRequest) updates) => super.copyWith((message) => updates(message as ListMyRulesRequest)) as ListMyRulesRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListMyRulesRequest create() => ListMyRulesRequest._();
  ListMyRulesRequest createEmptyInstance() => create();
  static $pb.PbList<ListMyRulesRequest> createRepeated() => $pb.PbList<ListMyRulesRequest>();
  @$core.pragma('dart2js:noInline')
  static ListMyRulesRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListMyRulesRequest>(create);
  static ListMyRulesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sourceAppId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sourceAppId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasSourceAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSourceAppId() => clearField(1);
}

class ListMyRulesResponse extends $pb.GeneratedMessage {
  factory ListMyRulesResponse({
    $core.Iterable<AutomationRule>? rules,
  }) {
    final $result = create();
    if (rules != null) {
      $result.rules.addAll(rules);
    }
    return $result;
  }
  ListMyRulesResponse._() : super();
  factory ListMyRulesResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ListMyRulesResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListMyRulesResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..pc<AutomationRule>(1, _omitFieldNames ? '' : 'rules', $pb.PbFieldType.PM, subBuilder: AutomationRule.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ListMyRulesResponse clone() => ListMyRulesResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ListMyRulesResponse copyWith(void Function(ListMyRulesResponse) updates) => super.copyWith((message) => updates(message as ListMyRulesResponse)) as ListMyRulesResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListMyRulesResponse create() => ListMyRulesResponse._();
  ListMyRulesResponse createEmptyInstance() => create();
  static $pb.PbList<ListMyRulesResponse> createRepeated() => $pb.PbList<ListMyRulesResponse>();
  @$core.pragma('dart2js:noInline')
  static ListMyRulesResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListMyRulesResponse>(create);
  static ListMyRulesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<AutomationRule> get rules => $_getList(0);
}

class UpsertRuleRequest extends $pb.GeneratedMessage {
  factory UpsertRuleRequest({
    AutomationRule? rule,
  }) {
    final $result = create();
    if (rule != null) {
      $result.rule = rule;
    }
    return $result;
  }
  UpsertRuleRequest._() : super();
  factory UpsertRuleRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UpsertRuleRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UpsertRuleRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOM<AutomationRule>(1, _omitFieldNames ? '' : 'rule', subBuilder: AutomationRule.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UpsertRuleRequest clone() => UpsertRuleRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UpsertRuleRequest copyWith(void Function(UpsertRuleRequest) updates) => super.copyWith((message) => updates(message as UpsertRuleRequest)) as UpsertRuleRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpsertRuleRequest create() => UpsertRuleRequest._();
  UpsertRuleRequest createEmptyInstance() => create();
  static $pb.PbList<UpsertRuleRequest> createRepeated() => $pb.PbList<UpsertRuleRequest>();
  @$core.pragma('dart2js:noInline')
  static UpsertRuleRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpsertRuleRequest>(create);
  static UpsertRuleRequest? _defaultInstance;

  @$pb.TagNumber(1)
  AutomationRule get rule => $_getN(0);
  @$pb.TagNumber(1)
  set rule(AutomationRule v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasRule() => $_has(0);
  @$pb.TagNumber(1)
  void clearRule() => clearField(1);
  @$pb.TagNumber(1)
  AutomationRule ensureRule() => $_ensure(0);
}

class UpsertRuleResponse extends $pb.GeneratedMessage {
  factory UpsertRuleResponse({
    AutomationRule? rule,
  }) {
    final $result = create();
    if (rule != null) {
      $result.rule = rule;
    }
    return $result;
  }
  UpsertRuleResponse._() : super();
  factory UpsertRuleResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UpsertRuleResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UpsertRuleResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOM<AutomationRule>(1, _omitFieldNames ? '' : 'rule', subBuilder: AutomationRule.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UpsertRuleResponse clone() => UpsertRuleResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UpsertRuleResponse copyWith(void Function(UpsertRuleResponse) updates) => super.copyWith((message) => updates(message as UpsertRuleResponse)) as UpsertRuleResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpsertRuleResponse create() => UpsertRuleResponse._();
  UpsertRuleResponse createEmptyInstance() => create();
  static $pb.PbList<UpsertRuleResponse> createRepeated() => $pb.PbList<UpsertRuleResponse>();
  @$core.pragma('dart2js:noInline')
  static UpsertRuleResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpsertRuleResponse>(create);
  static UpsertRuleResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AutomationRule get rule => $_getN(0);
  @$pb.TagNumber(1)
  set rule(AutomationRule v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasRule() => $_has(0);
  @$pb.TagNumber(1)
  void clearRule() => clearField(1);
  @$pb.TagNumber(1)
  AutomationRule ensureRule() => $_ensure(0);
}

class ResolveFileHandlerRequest extends $pb.GeneratedMessage {
  factory ResolveFileHandlerRequest({
    $core.String? filename,
    $core.String? mimeType,
  }) {
    final $result = create();
    if (filename != null) {
      $result.filename = filename;
    }
    if (mimeType != null) {
      $result.mimeType = mimeType;
    }
    return $result;
  }
  ResolveFileHandlerRequest._() : super();
  factory ResolveFileHandlerRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ResolveFileHandlerRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ResolveFileHandlerRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'filename')
    ..aOS(2, _omitFieldNames ? '' : 'mimeType')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ResolveFileHandlerRequest clone() => ResolveFileHandlerRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ResolveFileHandlerRequest copyWith(void Function(ResolveFileHandlerRequest) updates) => super.copyWith((message) => updates(message as ResolveFileHandlerRequest)) as ResolveFileHandlerRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ResolveFileHandlerRequest create() => ResolveFileHandlerRequest._();
  ResolveFileHandlerRequest createEmptyInstance() => create();
  static $pb.PbList<ResolveFileHandlerRequest> createRepeated() => $pb.PbList<ResolveFileHandlerRequest>();
  @$core.pragma('dart2js:noInline')
  static ResolveFileHandlerRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ResolveFileHandlerRequest>(create);
  static ResolveFileHandlerRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get filename => $_getSZ(0);
  @$pb.TagNumber(1)
  set filename($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasFilename() => $_has(0);
  @$pb.TagNumber(1)
  void clearFilename() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get mimeType => $_getSZ(1);
  @$pb.TagNumber(2)
  set mimeType($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasMimeType() => $_has(1);
  @$pb.TagNumber(2)
  void clearMimeType() => clearField(2);
}

class ResolveFileHandlerResponse extends $pb.GeneratedMessage {
  factory ResolveFileHandlerResponse({
    $core.Iterable<ResolvedFileHandler>? handlers,
  }) {
    final $result = create();
    if (handlers != null) {
      $result.handlers.addAll(handlers);
    }
    return $result;
  }
  ResolveFileHandlerResponse._() : super();
  factory ResolveFileHandlerResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ResolveFileHandlerResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ResolveFileHandlerResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..pc<ResolvedFileHandler>(1, _omitFieldNames ? '' : 'handlers', $pb.PbFieldType.PM, subBuilder: ResolvedFileHandler.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ResolveFileHandlerResponse clone() => ResolveFileHandlerResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ResolveFileHandlerResponse copyWith(void Function(ResolveFileHandlerResponse) updates) => super.copyWith((message) => updates(message as ResolveFileHandlerResponse)) as ResolveFileHandlerResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ResolveFileHandlerResponse create() => ResolveFileHandlerResponse._();
  ResolveFileHandlerResponse createEmptyInstance() => create();
  static $pb.PbList<ResolveFileHandlerResponse> createRepeated() => $pb.PbList<ResolveFileHandlerResponse>();
  @$core.pragma('dart2js:noInline')
  static ResolveFileHandlerResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ResolveFileHandlerResponse>(create);
  static ResolveFileHandlerResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<ResolvedFileHandler> get handlers => $_getList(0);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
