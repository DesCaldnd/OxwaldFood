//
//  Generated code. Do not modify.
//  source: oxwald/ecosystem/v1/activity.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../../google/protobuf/timestamp.pb.dart' as $3;

/// Cross-device "Continue" handoff card displayed in the ecosystem hub.
class ActivityCard extends $pb.GeneratedMessage {
  factory ActivityCard({
    $core.String? cardId,
    $core.String? appId,
    $core.String? deviceId,
    $core.String? title,
    $core.String? subtitle,
    $core.double? progress,
    $core.String? deepLink,
    $core.String? thumbnailUrl,
    $3.Timestamp? updatedAt,
    $3.Timestamp? expiresAt,
  }) {
    final $result = create();
    if (cardId != null) {
      $result.cardId = cardId;
    }
    if (appId != null) {
      $result.appId = appId;
    }
    if (deviceId != null) {
      $result.deviceId = deviceId;
    }
    if (title != null) {
      $result.title = title;
    }
    if (subtitle != null) {
      $result.subtitle = subtitle;
    }
    if (progress != null) {
      $result.progress = progress;
    }
    if (deepLink != null) {
      $result.deepLink = deepLink;
    }
    if (thumbnailUrl != null) {
      $result.thumbnailUrl = thumbnailUrl;
    }
    if (updatedAt != null) {
      $result.updatedAt = updatedAt;
    }
    if (expiresAt != null) {
      $result.expiresAt = expiresAt;
    }
    return $result;
  }
  ActivityCard._() : super();
  factory ActivityCard.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ActivityCard.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ActivityCard', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'cardId')
    ..aOS(2, _omitFieldNames ? '' : 'appId')
    ..aOS(3, _omitFieldNames ? '' : 'deviceId')
    ..aOS(4, _omitFieldNames ? '' : 'title')
    ..aOS(5, _omitFieldNames ? '' : 'subtitle')
    ..a<$core.double>(6, _omitFieldNames ? '' : 'progress', $pb.PbFieldType.OF)
    ..aOS(7, _omitFieldNames ? '' : 'deepLink')
    ..aOS(8, _omitFieldNames ? '' : 'thumbnailUrl')
    ..aOM<$3.Timestamp>(9, _omitFieldNames ? '' : 'updatedAt', subBuilder: $3.Timestamp.create)
    ..aOM<$3.Timestamp>(10, _omitFieldNames ? '' : 'expiresAt', subBuilder: $3.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ActivityCard clone() => ActivityCard()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ActivityCard copyWith(void Function(ActivityCard) updates) => super.copyWith((message) => updates(message as ActivityCard)) as ActivityCard;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ActivityCard create() => ActivityCard._();
  ActivityCard createEmptyInstance() => create();
  static $pb.PbList<ActivityCard> createRepeated() => $pb.PbList<ActivityCard>();
  @$core.pragma('dart2js:noInline')
  static ActivityCard getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ActivityCard>(create);
  static ActivityCard? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get cardId => $_getSZ(0);
  @$pb.TagNumber(1)
  set cardId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasCardId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCardId() => clearField(1);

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

  @$pb.TagNumber(4)
  $core.String get title => $_getSZ(3);
  @$pb.TagNumber(4)
  set title($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasTitle() => $_has(3);
  @$pb.TagNumber(4)
  void clearTitle() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get subtitle => $_getSZ(4);
  @$pb.TagNumber(5)
  set subtitle($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasSubtitle() => $_has(4);
  @$pb.TagNumber(5)
  void clearSubtitle() => clearField(5);

  /// Normalized completion progress in the range [0.0, 1.0].
  @$pb.TagNumber(6)
  $core.double get progress => $_getN(5);
  @$pb.TagNumber(6)
  set progress($core.double v) { $_setFloat(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasProgress() => $_has(5);
  @$pb.TagNumber(6)
  void clearProgress() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get deepLink => $_getSZ(6);
  @$pb.TagNumber(7)
  set deepLink($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasDeepLink() => $_has(6);
  @$pb.TagNumber(7)
  void clearDeepLink() => clearField(7);

  @$pb.TagNumber(8)
  $core.String get thumbnailUrl => $_getSZ(7);
  @$pb.TagNumber(8)
  set thumbnailUrl($core.String v) { $_setString(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasThumbnailUrl() => $_has(7);
  @$pb.TagNumber(8)
  void clearThumbnailUrl() => clearField(8);

  @$pb.TagNumber(9)
  $3.Timestamp get updatedAt => $_getN(8);
  @$pb.TagNumber(9)
  set updatedAt($3.Timestamp v) { setField(9, v); }
  @$pb.TagNumber(9)
  $core.bool hasUpdatedAt() => $_has(8);
  @$pb.TagNumber(9)
  void clearUpdatedAt() => clearField(9);
  @$pb.TagNumber(9)
  $3.Timestamp ensureUpdatedAt() => $_ensure(8);

  @$pb.TagNumber(10)
  $3.Timestamp get expiresAt => $_getN(9);
  @$pb.TagNumber(10)
  set expiresAt($3.Timestamp v) { setField(10, v); }
  @$pb.TagNumber(10)
  $core.bool hasExpiresAt() => $_has(9);
  @$pb.TagNumber(10)
  void clearExpiresAt() => clearField(10);
  @$pb.TagNumber(10)
  $3.Timestamp ensureExpiresAt() => $_ensure(9);
}

class UpsertActivityCardRequest extends $pb.GeneratedMessage {
  factory UpsertActivityCardRequest({
    ActivityCard? card,
  }) {
    final $result = create();
    if (card != null) {
      $result.card = card;
    }
    return $result;
  }
  UpsertActivityCardRequest._() : super();
  factory UpsertActivityCardRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UpsertActivityCardRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UpsertActivityCardRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOM<ActivityCard>(1, _omitFieldNames ? '' : 'card', subBuilder: ActivityCard.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UpsertActivityCardRequest clone() => UpsertActivityCardRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UpsertActivityCardRequest copyWith(void Function(UpsertActivityCardRequest) updates) => super.copyWith((message) => updates(message as UpsertActivityCardRequest)) as UpsertActivityCardRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpsertActivityCardRequest create() => UpsertActivityCardRequest._();
  UpsertActivityCardRequest createEmptyInstance() => create();
  static $pb.PbList<UpsertActivityCardRequest> createRepeated() => $pb.PbList<UpsertActivityCardRequest>();
  @$core.pragma('dart2js:noInline')
  static UpsertActivityCardRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpsertActivityCardRequest>(create);
  static UpsertActivityCardRequest? _defaultInstance;

  @$pb.TagNumber(1)
  ActivityCard get card => $_getN(0);
  @$pb.TagNumber(1)
  set card(ActivityCard v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasCard() => $_has(0);
  @$pb.TagNumber(1)
  void clearCard() => clearField(1);
  @$pb.TagNumber(1)
  ActivityCard ensureCard() => $_ensure(0);
}

class UpsertActivityCardResponse extends $pb.GeneratedMessage {
  factory UpsertActivityCardResponse({
    ActivityCard? card,
  }) {
    final $result = create();
    if (card != null) {
      $result.card = card;
    }
    return $result;
  }
  UpsertActivityCardResponse._() : super();
  factory UpsertActivityCardResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UpsertActivityCardResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UpsertActivityCardResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOM<ActivityCard>(1, _omitFieldNames ? '' : 'card', subBuilder: ActivityCard.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UpsertActivityCardResponse clone() => UpsertActivityCardResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UpsertActivityCardResponse copyWith(void Function(UpsertActivityCardResponse) updates) => super.copyWith((message) => updates(message as UpsertActivityCardResponse)) as UpsertActivityCardResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpsertActivityCardResponse create() => UpsertActivityCardResponse._();
  UpsertActivityCardResponse createEmptyInstance() => create();
  static $pb.PbList<UpsertActivityCardResponse> createRepeated() => $pb.PbList<UpsertActivityCardResponse>();
  @$core.pragma('dart2js:noInline')
  static UpsertActivityCardResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpsertActivityCardResponse>(create);
  static UpsertActivityCardResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ActivityCard get card => $_getN(0);
  @$pb.TagNumber(1)
  set card(ActivityCard v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasCard() => $_has(0);
  @$pb.TagNumber(1)
  void clearCard() => clearField(1);
  @$pb.TagNumber(1)
  ActivityCard ensureCard() => $_ensure(0);
}

class ClearActivityCardRequest extends $pb.GeneratedMessage {
  factory ClearActivityCardRequest({
    $core.String? appId,
    $core.String? cardId,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    if (cardId != null) {
      $result.cardId = cardId;
    }
    return $result;
  }
  ClearActivityCardRequest._() : super();
  factory ClearActivityCardRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ClearActivityCardRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ClearActivityCardRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'cardId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ClearActivityCardRequest clone() => ClearActivityCardRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ClearActivityCardRequest copyWith(void Function(ClearActivityCardRequest) updates) => super.copyWith((message) => updates(message as ClearActivityCardRequest)) as ClearActivityCardRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ClearActivityCardRequest create() => ClearActivityCardRequest._();
  ClearActivityCardRequest createEmptyInstance() => create();
  static $pb.PbList<ClearActivityCardRequest> createRepeated() => $pb.PbList<ClearActivityCardRequest>();
  @$core.pragma('dart2js:noInline')
  static ClearActivityCardRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ClearActivityCardRequest>(create);
  static ClearActivityCardRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get cardId => $_getSZ(1);
  @$pb.TagNumber(2)
  set cardId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasCardId() => $_has(1);
  @$pb.TagNumber(2)
  void clearCardId() => clearField(2);
}

class ClearActivityCardResponse extends $pb.GeneratedMessage {
  factory ClearActivityCardResponse({
    $core.bool? cleared,
  }) {
    final $result = create();
    if (cleared != null) {
      $result.cleared = cleared;
    }
    return $result;
  }
  ClearActivityCardResponse._() : super();
  factory ClearActivityCardResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ClearActivityCardResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ClearActivityCardResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'cleared')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ClearActivityCardResponse clone() => ClearActivityCardResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ClearActivityCardResponse copyWith(void Function(ClearActivityCardResponse) updates) => super.copyWith((message) => updates(message as ClearActivityCardResponse)) as ClearActivityCardResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ClearActivityCardResponse create() => ClearActivityCardResponse._();
  ClearActivityCardResponse createEmptyInstance() => create();
  static $pb.PbList<ClearActivityCardResponse> createRepeated() => $pb.PbList<ClearActivityCardResponse>();
  @$core.pragma('dart2js:noInline')
  static ClearActivityCardResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ClearActivityCardResponse>(create);
  static ClearActivityCardResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get cleared => $_getBF(0);
  @$pb.TagNumber(1)
  set cleared($core.bool v) { $_setBool(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasCleared() => $_has(0);
  @$pb.TagNumber(1)
  void clearCleared() => clearField(1);
}

class ListActiveCardsRequest extends $pb.GeneratedMessage {
  factory ListActiveCardsRequest({
    $core.String? appId,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    return $result;
  }
  ListActiveCardsRequest._() : super();
  factory ListActiveCardsRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ListActiveCardsRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListActiveCardsRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ListActiveCardsRequest clone() => ListActiveCardsRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ListActiveCardsRequest copyWith(void Function(ListActiveCardsRequest) updates) => super.copyWith((message) => updates(message as ListActiveCardsRequest)) as ListActiveCardsRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListActiveCardsRequest create() => ListActiveCardsRequest._();
  ListActiveCardsRequest createEmptyInstance() => create();
  static $pb.PbList<ListActiveCardsRequest> createRepeated() => $pb.PbList<ListActiveCardsRequest>();
  @$core.pragma('dart2js:noInline')
  static ListActiveCardsRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListActiveCardsRequest>(create);
  static ListActiveCardsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);
}

class ListActiveCardsResponse extends $pb.GeneratedMessage {
  factory ListActiveCardsResponse({
    $core.Iterable<ActivityCard>? cards,
  }) {
    final $result = create();
    if (cards != null) {
      $result.cards.addAll(cards);
    }
    return $result;
  }
  ListActiveCardsResponse._() : super();
  factory ListActiveCardsResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ListActiveCardsResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListActiveCardsResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..pc<ActivityCard>(1, _omitFieldNames ? '' : 'cards', $pb.PbFieldType.PM, subBuilder: ActivityCard.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ListActiveCardsResponse clone() => ListActiveCardsResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ListActiveCardsResponse copyWith(void Function(ListActiveCardsResponse) updates) => super.copyWith((message) => updates(message as ListActiveCardsResponse)) as ListActiveCardsResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListActiveCardsResponse create() => ListActiveCardsResponse._();
  ListActiveCardsResponse createEmptyInstance() => create();
  static $pb.PbList<ListActiveCardsResponse> createRepeated() => $pb.PbList<ListActiveCardsResponse>();
  @$core.pragma('dart2js:noInline')
  static ListActiveCardsResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListActiveCardsResponse>(create);
  static ListActiveCardsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<ActivityCard> get cards => $_getList(0);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
