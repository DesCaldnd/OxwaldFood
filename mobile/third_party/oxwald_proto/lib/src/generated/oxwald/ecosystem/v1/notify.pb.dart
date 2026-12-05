//
//  Generated code. Do not modify.
//  source: oxwald/ecosystem/v1/notify.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../../google/protobuf/timestamp.pb.dart' as $3;
import 'notify.pbenum.dart';

export 'notify.pbenum.dart';

/// Interactive action button attached to a notification.
class NotificationActionButton extends $pb.GeneratedMessage {
  factory NotificationActionButton({
    $core.String? id,
    $core.String? label,
    $core.String? targetAppId,
    $core.String? actionId,
    $core.String? payloadJson,
    $core.String? deepLink,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (label != null) {
      $result.label = label;
    }
    if (targetAppId != null) {
      $result.targetAppId = targetAppId;
    }
    if (actionId != null) {
      $result.actionId = actionId;
    }
    if (payloadJson != null) {
      $result.payloadJson = payloadJson;
    }
    if (deepLink != null) {
      $result.deepLink = deepLink;
    }
    return $result;
  }
  NotificationActionButton._() : super();
  factory NotificationActionButton.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory NotificationActionButton.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'NotificationActionButton', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'label')
    ..aOS(3, _omitFieldNames ? '' : 'targetAppId')
    ..aOS(4, _omitFieldNames ? '' : 'actionId')
    ..aOS(5, _omitFieldNames ? '' : 'payloadJson')
    ..aOS(6, _omitFieldNames ? '' : 'deepLink')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  NotificationActionButton clone() => NotificationActionButton()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  NotificationActionButton copyWith(void Function(NotificationActionButton) updates) => super.copyWith((message) => updates(message as NotificationActionButton)) as NotificationActionButton;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotificationActionButton create() => NotificationActionButton._();
  NotificationActionButton createEmptyInstance() => create();
  static $pb.PbList<NotificationActionButton> createRepeated() => $pb.PbList<NotificationActionButton>();
  @$core.pragma('dart2js:noInline')
  static NotificationActionButton getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<NotificationActionButton>(create);
  static NotificationActionButton? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get label => $_getSZ(1);
  @$pb.TagNumber(2)
  set label($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLabel() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get targetAppId => $_getSZ(2);
  @$pb.TagNumber(3)
  set targetAppId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasTargetAppId() => $_has(2);
  @$pb.TagNumber(3)
  void clearTargetAppId() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get actionId => $_getSZ(3);
  @$pb.TagNumber(4)
  set actionId($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasActionId() => $_has(3);
  @$pb.TagNumber(4)
  void clearActionId() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get payloadJson => $_getSZ(4);
  @$pb.TagNumber(5)
  set payloadJson($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasPayloadJson() => $_has(4);
  @$pb.TagNumber(5)
  void clearPayloadJson() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get deepLink => $_getSZ(5);
  @$pb.TagNumber(6)
  set deepLink($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasDeepLink() => $_has(5);
  @$pb.TagNumber(6)
  void clearDeepLink() => clearField(6);
}

/// Unified ecosystem notification record.
class Notification extends $pb.GeneratedMessage {
  factory Notification({
    $core.String? notificationId,
    $core.String? userId,
    $core.String? appId,
    $core.String? title,
    $core.String? body,
    NotificationPriority? priority,
    $core.Iterable<NotificationActionButton>? actionButtons,
    $core.String? collapseKey,
    $core.String? deepLink,
    $core.bool? read,
    $3.Timestamp? createdAt,
    $3.Timestamp? readAt,
  }) {
    final $result = create();
    if (notificationId != null) {
      $result.notificationId = notificationId;
    }
    if (userId != null) {
      $result.userId = userId;
    }
    if (appId != null) {
      $result.appId = appId;
    }
    if (title != null) {
      $result.title = title;
    }
    if (body != null) {
      $result.body = body;
    }
    if (priority != null) {
      $result.priority = priority;
    }
    if (actionButtons != null) {
      $result.actionButtons.addAll(actionButtons);
    }
    if (collapseKey != null) {
      $result.collapseKey = collapseKey;
    }
    if (deepLink != null) {
      $result.deepLink = deepLink;
    }
    if (read != null) {
      $result.read = read;
    }
    if (createdAt != null) {
      $result.createdAt = createdAt;
    }
    if (readAt != null) {
      $result.readAt = readAt;
    }
    return $result;
  }
  Notification._() : super();
  factory Notification.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Notification.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Notification', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'notificationId')
    ..aOS(2, _omitFieldNames ? '' : 'userId')
    ..aOS(3, _omitFieldNames ? '' : 'appId')
    ..aOS(4, _omitFieldNames ? '' : 'title')
    ..aOS(5, _omitFieldNames ? '' : 'body')
    ..e<NotificationPriority>(6, _omitFieldNames ? '' : 'priority', $pb.PbFieldType.OE, defaultOrMaker: NotificationPriority.NOTIFICATION_PRIORITY_UNSPECIFIED, valueOf: NotificationPriority.valueOf, enumValues: NotificationPriority.values)
    ..pc<NotificationActionButton>(7, _omitFieldNames ? '' : 'actionButtons', $pb.PbFieldType.PM, subBuilder: NotificationActionButton.create)
    ..aOS(8, _omitFieldNames ? '' : 'collapseKey')
    ..aOS(9, _omitFieldNames ? '' : 'deepLink')
    ..aOB(10, _omitFieldNames ? '' : 'read')
    ..aOM<$3.Timestamp>(11, _omitFieldNames ? '' : 'createdAt', subBuilder: $3.Timestamp.create)
    ..aOM<$3.Timestamp>(12, _omitFieldNames ? '' : 'readAt', subBuilder: $3.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Notification clone() => Notification()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Notification copyWith(void Function(Notification) updates) => super.copyWith((message) => updates(message as Notification)) as Notification;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Notification create() => Notification._();
  Notification createEmptyInstance() => create();
  static $pb.PbList<Notification> createRepeated() => $pb.PbList<Notification>();
  @$core.pragma('dart2js:noInline')
  static Notification getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Notification>(create);
  static Notification? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get notificationId => $_getSZ(0);
  @$pb.TagNumber(1)
  set notificationId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasNotificationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotificationId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get userId => $_getSZ(1);
  @$pb.TagNumber(2)
  set userId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get appId => $_getSZ(2);
  @$pb.TagNumber(3)
  set appId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasAppId() => $_has(2);
  @$pb.TagNumber(3)
  void clearAppId() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get title => $_getSZ(3);
  @$pb.TagNumber(4)
  set title($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasTitle() => $_has(3);
  @$pb.TagNumber(4)
  void clearTitle() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get body => $_getSZ(4);
  @$pb.TagNumber(5)
  set body($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasBody() => $_has(4);
  @$pb.TagNumber(5)
  void clearBody() => clearField(5);

  @$pb.TagNumber(6)
  NotificationPriority get priority => $_getN(5);
  @$pb.TagNumber(6)
  set priority(NotificationPriority v) { setField(6, v); }
  @$pb.TagNumber(6)
  $core.bool hasPriority() => $_has(5);
  @$pb.TagNumber(6)
  void clearPriority() => clearField(6);

  @$pb.TagNumber(7)
  $core.List<NotificationActionButton> get actionButtons => $_getList(6);

  @$pb.TagNumber(8)
  $core.String get collapseKey => $_getSZ(7);
  @$pb.TagNumber(8)
  set collapseKey($core.String v) { $_setString(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasCollapseKey() => $_has(7);
  @$pb.TagNumber(8)
  void clearCollapseKey() => clearField(8);

  @$pb.TagNumber(9)
  $core.String get deepLink => $_getSZ(8);
  @$pb.TagNumber(9)
  set deepLink($core.String v) { $_setString(8, v); }
  @$pb.TagNumber(9)
  $core.bool hasDeepLink() => $_has(8);
  @$pb.TagNumber(9)
  void clearDeepLink() => clearField(9);

  @$pb.TagNumber(10)
  $core.bool get read => $_getBF(9);
  @$pb.TagNumber(10)
  set read($core.bool v) { $_setBool(9, v); }
  @$pb.TagNumber(10)
  $core.bool hasRead() => $_has(9);
  @$pb.TagNumber(10)
  void clearRead() => clearField(10);

  @$pb.TagNumber(11)
  $3.Timestamp get createdAt => $_getN(10);
  @$pb.TagNumber(11)
  set createdAt($3.Timestamp v) { setField(11, v); }
  @$pb.TagNumber(11)
  $core.bool hasCreatedAt() => $_has(10);
  @$pb.TagNumber(11)
  void clearCreatedAt() => clearField(11);
  @$pb.TagNumber(11)
  $3.Timestamp ensureCreatedAt() => $_ensure(10);

  @$pb.TagNumber(12)
  $3.Timestamp get readAt => $_getN(11);
  @$pb.TagNumber(12)
  set readAt($3.Timestamp v) { setField(12, v); }
  @$pb.TagNumber(12)
  $core.bool hasReadAt() => $_has(11);
  @$pb.TagNumber(12)
  void clearReadAt() => clearField(12);
  @$pb.TagNumber(12)
  $3.Timestamp ensureReadAt() => $_ensure(11);
}

class PushNotificationRequest extends $pb.GeneratedMessage {
  factory PushNotificationRequest({
    $core.String? userId,
    $core.String? appId,
    $core.String? title,
    $core.String? body,
    NotificationPriority? priority,
    $core.Iterable<NotificationActionButton>? actionButtons,
    $core.String? collapseKey,
    $core.String? deepLink,
  }) {
    final $result = create();
    if (userId != null) {
      $result.userId = userId;
    }
    if (appId != null) {
      $result.appId = appId;
    }
    if (title != null) {
      $result.title = title;
    }
    if (body != null) {
      $result.body = body;
    }
    if (priority != null) {
      $result.priority = priority;
    }
    if (actionButtons != null) {
      $result.actionButtons.addAll(actionButtons);
    }
    if (collapseKey != null) {
      $result.collapseKey = collapseKey;
    }
    if (deepLink != null) {
      $result.deepLink = deepLink;
    }
    return $result;
  }
  PushNotificationRequest._() : super();
  factory PushNotificationRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PushNotificationRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PushNotificationRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'userId')
    ..aOS(2, _omitFieldNames ? '' : 'appId')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'body')
    ..e<NotificationPriority>(5, _omitFieldNames ? '' : 'priority', $pb.PbFieldType.OE, defaultOrMaker: NotificationPriority.NOTIFICATION_PRIORITY_UNSPECIFIED, valueOf: NotificationPriority.valueOf, enumValues: NotificationPriority.values)
    ..pc<NotificationActionButton>(6, _omitFieldNames ? '' : 'actionButtons', $pb.PbFieldType.PM, subBuilder: NotificationActionButton.create)
    ..aOS(7, _omitFieldNames ? '' : 'collapseKey')
    ..aOS(8, _omitFieldNames ? '' : 'deepLink')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PushNotificationRequest clone() => PushNotificationRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PushNotificationRequest copyWith(void Function(PushNotificationRequest) updates) => super.copyWith((message) => updates(message as PushNotificationRequest)) as PushNotificationRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PushNotificationRequest create() => PushNotificationRequest._();
  PushNotificationRequest createEmptyInstance() => create();
  static $pb.PbList<PushNotificationRequest> createRepeated() => $pb.PbList<PushNotificationRequest>();
  @$core.pragma('dart2js:noInline')
  static PushNotificationRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PushNotificationRequest>(create);
  static PushNotificationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(1)
  set userId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get appId => $_getSZ(1);
  @$pb.TagNumber(2)
  set appId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasAppId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAppId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get body => $_getSZ(3);
  @$pb.TagNumber(4)
  set body($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasBody() => $_has(3);
  @$pb.TagNumber(4)
  void clearBody() => clearField(4);

  @$pb.TagNumber(5)
  NotificationPriority get priority => $_getN(4);
  @$pb.TagNumber(5)
  set priority(NotificationPriority v) { setField(5, v); }
  @$pb.TagNumber(5)
  $core.bool hasPriority() => $_has(4);
  @$pb.TagNumber(5)
  void clearPriority() => clearField(5);

  @$pb.TagNumber(6)
  $core.List<NotificationActionButton> get actionButtons => $_getList(5);

  @$pb.TagNumber(7)
  $core.String get collapseKey => $_getSZ(6);
  @$pb.TagNumber(7)
  set collapseKey($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasCollapseKey() => $_has(6);
  @$pb.TagNumber(7)
  void clearCollapseKey() => clearField(7);

  @$pb.TagNumber(8)
  $core.String get deepLink => $_getSZ(7);
  @$pb.TagNumber(8)
  set deepLink($core.String v) { $_setString(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasDeepLink() => $_has(7);
  @$pb.TagNumber(8)
  void clearDeepLink() => clearField(8);
}

class PushNotificationResponse extends $pb.GeneratedMessage {
  factory PushNotificationResponse({
    Notification? notification,
  }) {
    final $result = create();
    if (notification != null) {
      $result.notification = notification;
    }
    return $result;
  }
  PushNotificationResponse._() : super();
  factory PushNotificationResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PushNotificationResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PushNotificationResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOM<Notification>(1, _omitFieldNames ? '' : 'notification', subBuilder: Notification.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PushNotificationResponse clone() => PushNotificationResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PushNotificationResponse copyWith(void Function(PushNotificationResponse) updates) => super.copyWith((message) => updates(message as PushNotificationResponse)) as PushNotificationResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PushNotificationResponse create() => PushNotificationResponse._();
  PushNotificationResponse createEmptyInstance() => create();
  static $pb.PbList<PushNotificationResponse> createRepeated() => $pb.PbList<PushNotificationResponse>();
  @$core.pragma('dart2js:noInline')
  static PushNotificationResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PushNotificationResponse>(create);
  static PushNotificationResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Notification get notification => $_getN(0);
  @$pb.TagNumber(1)
  set notification(Notification v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasNotification() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotification() => clearField(1);
  @$pb.TagNumber(1)
  Notification ensureNotification() => $_ensure(0);
}

class SubscribeNotificationsRequest extends $pb.GeneratedMessage {
  factory SubscribeNotificationsRequest({
    $3.Timestamp? since,
    $core.Iterable<$core.String>? appIds,
  }) {
    final $result = create();
    if (since != null) {
      $result.since = since;
    }
    if (appIds != null) {
      $result.appIds.addAll(appIds);
    }
    return $result;
  }
  SubscribeNotificationsRequest._() : super();
  factory SubscribeNotificationsRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SubscribeNotificationsRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SubscribeNotificationsRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOM<$3.Timestamp>(1, _omitFieldNames ? '' : 'since', subBuilder: $3.Timestamp.create)
    ..pPS(2, _omitFieldNames ? '' : 'appIds')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SubscribeNotificationsRequest clone() => SubscribeNotificationsRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SubscribeNotificationsRequest copyWith(void Function(SubscribeNotificationsRequest) updates) => super.copyWith((message) => updates(message as SubscribeNotificationsRequest)) as SubscribeNotificationsRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SubscribeNotificationsRequest create() => SubscribeNotificationsRequest._();
  SubscribeNotificationsRequest createEmptyInstance() => create();
  static $pb.PbList<SubscribeNotificationsRequest> createRepeated() => $pb.PbList<SubscribeNotificationsRequest>();
  @$core.pragma('dart2js:noInline')
  static SubscribeNotificationsRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SubscribeNotificationsRequest>(create);
  static SubscribeNotificationsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $3.Timestamp get since => $_getN(0);
  @$pb.TagNumber(1)
  set since($3.Timestamp v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasSince() => $_has(0);
  @$pb.TagNumber(1)
  void clearSince() => clearField(1);
  @$pb.TagNumber(1)
  $3.Timestamp ensureSince() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.List<$core.String> get appIds => $_getList(1);
}

class SubscribeNotificationsResponse extends $pb.GeneratedMessage {
  factory SubscribeNotificationsResponse({
    Notification? notification,
  }) {
    final $result = create();
    if (notification != null) {
      $result.notification = notification;
    }
    return $result;
  }
  SubscribeNotificationsResponse._() : super();
  factory SubscribeNotificationsResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SubscribeNotificationsResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SubscribeNotificationsResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOM<Notification>(1, _omitFieldNames ? '' : 'notification', subBuilder: Notification.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SubscribeNotificationsResponse clone() => SubscribeNotificationsResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SubscribeNotificationsResponse copyWith(void Function(SubscribeNotificationsResponse) updates) => super.copyWith((message) => updates(message as SubscribeNotificationsResponse)) as SubscribeNotificationsResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SubscribeNotificationsResponse create() => SubscribeNotificationsResponse._();
  SubscribeNotificationsResponse createEmptyInstance() => create();
  static $pb.PbList<SubscribeNotificationsResponse> createRepeated() => $pb.PbList<SubscribeNotificationsResponse>();
  @$core.pragma('dart2js:noInline')
  static SubscribeNotificationsResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SubscribeNotificationsResponse>(create);
  static SubscribeNotificationsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Notification get notification => $_getN(0);
  @$pb.TagNumber(1)
  set notification(Notification v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasNotification() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotification() => clearField(1);
  @$pb.TagNumber(1)
  Notification ensureNotification() => $_ensure(0);
}

class MarkReadRequest extends $pb.GeneratedMessage {
  factory MarkReadRequest({
    $core.Iterable<$core.String>? notificationIds,
  }) {
    final $result = create();
    if (notificationIds != null) {
      $result.notificationIds.addAll(notificationIds);
    }
    return $result;
  }
  MarkReadRequest._() : super();
  factory MarkReadRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory MarkReadRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MarkReadRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'notificationIds')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  MarkReadRequest clone() => MarkReadRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  MarkReadRequest copyWith(void Function(MarkReadRequest) updates) => super.copyWith((message) => updates(message as MarkReadRequest)) as MarkReadRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MarkReadRequest create() => MarkReadRequest._();
  MarkReadRequest createEmptyInstance() => create();
  static $pb.PbList<MarkReadRequest> createRepeated() => $pb.PbList<MarkReadRequest>();
  @$core.pragma('dart2js:noInline')
  static MarkReadRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MarkReadRequest>(create);
  static MarkReadRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.String> get notificationIds => $_getList(0);
}

class MarkReadResponse extends $pb.GeneratedMessage {
  factory MarkReadResponse({
    $core.int? markedCount,
  }) {
    final $result = create();
    if (markedCount != null) {
      $result.markedCount = markedCount;
    }
    return $result;
  }
  MarkReadResponse._() : super();
  factory MarkReadResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory MarkReadResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MarkReadResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'markedCount', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  MarkReadResponse clone() => MarkReadResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  MarkReadResponse copyWith(void Function(MarkReadResponse) updates) => super.copyWith((message) => updates(message as MarkReadResponse)) as MarkReadResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MarkReadResponse create() => MarkReadResponse._();
  MarkReadResponse createEmptyInstance() => create();
  static $pb.PbList<MarkReadResponse> createRepeated() => $pb.PbList<MarkReadResponse>();
  @$core.pragma('dart2js:noInline')
  static MarkReadResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MarkReadResponse>(create);
  static MarkReadResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get markedCount => $_getIZ(0);
  @$pb.TagNumber(1)
  set markedCount($core.int v) { $_setUnsignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasMarkedCount() => $_has(0);
  @$pb.TagNumber(1)
  void clearMarkedCount() => clearField(1);
}

class ExecuteNotificationActionRequest extends $pb.GeneratedMessage {
  factory ExecuteNotificationActionRequest({
    $core.String? notificationId,
    $core.String? buttonId,
  }) {
    final $result = create();
    if (notificationId != null) {
      $result.notificationId = notificationId;
    }
    if (buttonId != null) {
      $result.buttonId = buttonId;
    }
    return $result;
  }
  ExecuteNotificationActionRequest._() : super();
  factory ExecuteNotificationActionRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ExecuteNotificationActionRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ExecuteNotificationActionRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'notificationId')
    ..aOS(2, _omitFieldNames ? '' : 'buttonId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ExecuteNotificationActionRequest clone() => ExecuteNotificationActionRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ExecuteNotificationActionRequest copyWith(void Function(ExecuteNotificationActionRequest) updates) => super.copyWith((message) => updates(message as ExecuteNotificationActionRequest)) as ExecuteNotificationActionRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ExecuteNotificationActionRequest create() => ExecuteNotificationActionRequest._();
  ExecuteNotificationActionRequest createEmptyInstance() => create();
  static $pb.PbList<ExecuteNotificationActionRequest> createRepeated() => $pb.PbList<ExecuteNotificationActionRequest>();
  @$core.pragma('dart2js:noInline')
  static ExecuteNotificationActionRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ExecuteNotificationActionRequest>(create);
  static ExecuteNotificationActionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get notificationId => $_getSZ(0);
  @$pb.TagNumber(1)
  set notificationId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasNotificationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotificationId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get buttonId => $_getSZ(1);
  @$pb.TagNumber(2)
  set buttonId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasButtonId() => $_has(1);
  @$pb.TagNumber(2)
  void clearButtonId() => clearField(2);
}

class ExecuteNotificationActionResponse extends $pb.GeneratedMessage {
  factory ExecuteNotificationActionResponse({
    $core.bool? dispatched,
    $core.String? targetAppId,
    $core.String? actionId,
  }) {
    final $result = create();
    if (dispatched != null) {
      $result.dispatched = dispatched;
    }
    if (targetAppId != null) {
      $result.targetAppId = targetAppId;
    }
    if (actionId != null) {
      $result.actionId = actionId;
    }
    return $result;
  }
  ExecuteNotificationActionResponse._() : super();
  factory ExecuteNotificationActionResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ExecuteNotificationActionResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ExecuteNotificationActionResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'), createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'dispatched')
    ..aOS(2, _omitFieldNames ? '' : 'targetAppId')
    ..aOS(3, _omitFieldNames ? '' : 'actionId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ExecuteNotificationActionResponse clone() => ExecuteNotificationActionResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ExecuteNotificationActionResponse copyWith(void Function(ExecuteNotificationActionResponse) updates) => super.copyWith((message) => updates(message as ExecuteNotificationActionResponse)) as ExecuteNotificationActionResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ExecuteNotificationActionResponse create() => ExecuteNotificationActionResponse._();
  ExecuteNotificationActionResponse createEmptyInstance() => create();
  static $pb.PbList<ExecuteNotificationActionResponse> createRepeated() => $pb.PbList<ExecuteNotificationActionResponse>();
  @$core.pragma('dart2js:noInline')
  static ExecuteNotificationActionResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ExecuteNotificationActionResponse>(create);
  static ExecuteNotificationActionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get dispatched => $_getBF(0);
  @$pb.TagNumber(1)
  set dispatched($core.bool v) { $_setBool(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasDispatched() => $_has(0);
  @$pb.TagNumber(1)
  void clearDispatched() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetAppId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetAppId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTargetAppId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetAppId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get actionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set actionId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasActionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearActionId() => clearField(3);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
