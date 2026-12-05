//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/auth.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../../google/protobuf/timestamp.pb.dart' as $6;
import 'auth.pbenum.dart';

export 'auth.pbenum.dart';

/// Status payload emitted during QR login polling.
class QrLoginStatus extends $pb.GeneratedMessage {
  factory QrLoginStatus({
    $core.String? challengeId,
    QrLoginState? state,
    $core.String? authorizationCode,
    $core.String? redirectUri,
    $6.Timestamp? updatedAt,
  }) {
    final $result = create();
    if (challengeId != null) {
      $result.challengeId = challengeId;
    }
    if (state != null) {
      $result.state = state;
    }
    if (authorizationCode != null) {
      $result.authorizationCode = authorizationCode;
    }
    if (redirectUri != null) {
      $result.redirectUri = redirectUri;
    }
    if (updatedAt != null) {
      $result.updatedAt = updatedAt;
    }
    return $result;
  }
  QrLoginStatus._() : super();
  factory QrLoginStatus.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory QrLoginStatus.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'QrLoginStatus', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'challengeId')
    ..e<QrLoginState>(2, _omitFieldNames ? '' : 'state', $pb.PbFieldType.OE, defaultOrMaker: QrLoginState.QR_LOGIN_STATE_UNSPECIFIED, valueOf: QrLoginState.valueOf, enumValues: QrLoginState.values)
    ..aOS(3, _omitFieldNames ? '' : 'authorizationCode')
    ..aOS(4, _omitFieldNames ? '' : 'redirectUri')
    ..aOM<$6.Timestamp>(5, _omitFieldNames ? '' : 'updatedAt', subBuilder: $6.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  QrLoginStatus clone() => QrLoginStatus()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  QrLoginStatus copyWith(void Function(QrLoginStatus) updates) => super.copyWith((message) => updates(message as QrLoginStatus)) as QrLoginStatus;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static QrLoginStatus create() => QrLoginStatus._();
  QrLoginStatus createEmptyInstance() => create();
  static $pb.PbList<QrLoginStatus> createRepeated() => $pb.PbList<QrLoginStatus>();
  @$core.pragma('dart2js:noInline')
  static QrLoginStatus getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<QrLoginStatus>(create);
  static QrLoginStatus? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get challengeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set challengeId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasChallengeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearChallengeId() => clearField(1);

  @$pb.TagNumber(2)
  QrLoginState get state => $_getN(1);
  @$pb.TagNumber(2)
  set state(QrLoginState v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasState() => $_has(1);
  @$pb.TagNumber(2)
  void clearState() => clearField(2);

  /// Populated when state is QR_LOGIN_STATE_APPROVED.
  @$pb.TagNumber(3)
  $core.String get authorizationCode => $_getSZ(2);
  @$pb.TagNumber(3)
  set authorizationCode($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasAuthorizationCode() => $_has(2);
  @$pb.TagNumber(3)
  void clearAuthorizationCode() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get redirectUri => $_getSZ(3);
  @$pb.TagNumber(4)
  set redirectUri($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasRedirectUri() => $_has(3);
  @$pb.TagNumber(4)
  void clearRedirectUri() => clearField(4);

  @$pb.TagNumber(5)
  $6.Timestamp get updatedAt => $_getN(4);
  @$pb.TagNumber(5)
  set updatedAt($6.Timestamp v) { setField(5, v); }
  @$pb.TagNumber(5)
  $core.bool hasUpdatedAt() => $_has(4);
  @$pb.TagNumber(5)
  void clearUpdatedAt() => clearField(5);
  @$pb.TagNumber(5)
  $6.Timestamp ensureUpdatedAt() => $_ensure(4);
}

/// Server-signed Ed25519 certificate enabling offline authentication on a bound device.
class OfflinePassport extends $pb.GeneratedMessage {
  factory OfflinePassport({
    $core.String? passportId,
    $core.String? userId,
    $core.String? deviceId,
    $core.String? email,
    $core.String? displayName,
    $core.String? familyId,
    $core.Iterable<$core.String>? teamIds,
    AppTier? appTier,
    $core.Iterable<$core.String>? scopes,
    $6.Timestamp? issuedAt,
    $6.Timestamp? expiresAt,
    $core.List<$core.int>? payload,
    $core.List<$core.int>? serverSignatureEd25519,
    $core.String? signingKeyId,
  }) {
    final $result = create();
    if (passportId != null) {
      $result.passportId = passportId;
    }
    if (userId != null) {
      $result.userId = userId;
    }
    if (deviceId != null) {
      $result.deviceId = deviceId;
    }
    if (email != null) {
      $result.email = email;
    }
    if (displayName != null) {
      $result.displayName = displayName;
    }
    if (familyId != null) {
      $result.familyId = familyId;
    }
    if (teamIds != null) {
      $result.teamIds.addAll(teamIds);
    }
    if (appTier != null) {
      $result.appTier = appTier;
    }
    if (scopes != null) {
      $result.scopes.addAll(scopes);
    }
    if (issuedAt != null) {
      $result.issuedAt = issuedAt;
    }
    if (expiresAt != null) {
      $result.expiresAt = expiresAt;
    }
    if (payload != null) {
      $result.payload = payload;
    }
    if (serverSignatureEd25519 != null) {
      $result.serverSignatureEd25519 = serverSignatureEd25519;
    }
    if (signingKeyId != null) {
      $result.signingKeyId = signingKeyId;
    }
    return $result;
  }
  OfflinePassport._() : super();
  factory OfflinePassport.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory OfflinePassport.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'OfflinePassport', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'passportId')
    ..aOS(2, _omitFieldNames ? '' : 'userId')
    ..aOS(3, _omitFieldNames ? '' : 'deviceId')
    ..aOS(4, _omitFieldNames ? '' : 'email')
    ..aOS(5, _omitFieldNames ? '' : 'displayName')
    ..aOS(6, _omitFieldNames ? '' : 'familyId')
    ..pPS(7, _omitFieldNames ? '' : 'teamIds')
    ..e<AppTier>(8, _omitFieldNames ? '' : 'appTier', $pb.PbFieldType.OE, defaultOrMaker: AppTier.APP_TIER_UNSPECIFIED, valueOf: AppTier.valueOf, enumValues: AppTier.values)
    ..pPS(9, _omitFieldNames ? '' : 'scopes')
    ..aOM<$6.Timestamp>(10, _omitFieldNames ? '' : 'issuedAt', subBuilder: $6.Timestamp.create)
    ..aOM<$6.Timestamp>(11, _omitFieldNames ? '' : 'expiresAt', subBuilder: $6.Timestamp.create)
    ..a<$core.List<$core.int>>(12, _omitFieldNames ? '' : 'payload', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(13, _omitFieldNames ? '' : 'serverSignatureEd25519', $pb.PbFieldType.OY)
    ..aOS(14, _omitFieldNames ? '' : 'signingKeyId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  OfflinePassport clone() => OfflinePassport()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  OfflinePassport copyWith(void Function(OfflinePassport) updates) => super.copyWith((message) => updates(message as OfflinePassport)) as OfflinePassport;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OfflinePassport create() => OfflinePassport._();
  OfflinePassport createEmptyInstance() => create();
  static $pb.PbList<OfflinePassport> createRepeated() => $pb.PbList<OfflinePassport>();
  @$core.pragma('dart2js:noInline')
  static OfflinePassport getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<OfflinePassport>(create);
  static OfflinePassport? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get passportId => $_getSZ(0);
  @$pb.TagNumber(1)
  set passportId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasPassportId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPassportId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get userId => $_getSZ(1);
  @$pb.TagNumber(2)
  set userId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get deviceId => $_getSZ(2);
  @$pb.TagNumber(3)
  set deviceId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasDeviceId() => $_has(2);
  @$pb.TagNumber(3)
  void clearDeviceId() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get email => $_getSZ(3);
  @$pb.TagNumber(4)
  set email($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasEmail() => $_has(3);
  @$pb.TagNumber(4)
  void clearEmail() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get displayName => $_getSZ(4);
  @$pb.TagNumber(5)
  set displayName($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasDisplayName() => $_has(4);
  @$pb.TagNumber(5)
  void clearDisplayName() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get familyId => $_getSZ(5);
  @$pb.TagNumber(6)
  set familyId($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasFamilyId() => $_has(5);
  @$pb.TagNumber(6)
  void clearFamilyId() => clearField(6);

  @$pb.TagNumber(7)
  $core.List<$core.String> get teamIds => $_getList(6);

  @$pb.TagNumber(8)
  AppTier get appTier => $_getN(7);
  @$pb.TagNumber(8)
  set appTier(AppTier v) { setField(8, v); }
  @$pb.TagNumber(8)
  $core.bool hasAppTier() => $_has(7);
  @$pb.TagNumber(8)
  void clearAppTier() => clearField(8);

  @$pb.TagNumber(9)
  $core.List<$core.String> get scopes => $_getList(8);

  @$pb.TagNumber(10)
  $6.Timestamp get issuedAt => $_getN(9);
  @$pb.TagNumber(10)
  set issuedAt($6.Timestamp v) { setField(10, v); }
  @$pb.TagNumber(10)
  $core.bool hasIssuedAt() => $_has(9);
  @$pb.TagNumber(10)
  void clearIssuedAt() => clearField(10);
  @$pb.TagNumber(10)
  $6.Timestamp ensureIssuedAt() => $_ensure(9);

  @$pb.TagNumber(11)
  $6.Timestamp get expiresAt => $_getN(10);
  @$pb.TagNumber(11)
  set expiresAt($6.Timestamp v) { setField(11, v); }
  @$pb.TagNumber(11)
  $core.bool hasExpiresAt() => $_has(10);
  @$pb.TagNumber(11)
  void clearExpiresAt() => clearField(11);
  @$pb.TagNumber(11)
  $6.Timestamp ensureExpiresAt() => $_ensure(10);

  /// Canonical serialized bytes signed by the identity server.
  @$pb.TagNumber(12)
  $core.List<$core.int> get payload => $_getN(11);
  @$pb.TagNumber(12)
  set payload($core.List<$core.int> v) { $_setBytes(11, v); }
  @$pb.TagNumber(12)
  $core.bool hasPayload() => $_has(11);
  @$pb.TagNumber(12)
  void clearPayload() => clearField(12);

  @$pb.TagNumber(13)
  $core.List<$core.int> get serverSignatureEd25519 => $_getN(12);
  @$pb.TagNumber(13)
  set serverSignatureEd25519($core.List<$core.int> v) { $_setBytes(12, v); }
  @$pb.TagNumber(13)
  $core.bool hasServerSignatureEd25519() => $_has(12);
  @$pb.TagNumber(13)
  void clearServerSignatureEd25519() => clearField(13);

  @$pb.TagNumber(14)
  $core.String get signingKeyId => $_getSZ(13);
  @$pb.TagNumber(14)
  set signingKeyId($core.String v) { $_setString(13, v); }
  @$pb.TagNumber(14)
  $core.bool hasSigningKeyId() => $_has(13);
  @$pb.TagNumber(14)
  void clearSigningKeyId() => clearField(14);
}

/// Real-time revocation notification for devices, sessions, or group memberships.
class RevocationEvent extends $pb.GeneratedMessage {
  factory RevocationEvent({
    $core.String? eventId,
    RevocationKind? kind,
    $core.String? userId,
    $core.String? deviceId,
    $core.String? sessionId,
    $core.String? groupId,
    $core.String? reason,
    $6.Timestamp? revokedAt,
  }) {
    final $result = create();
    if (eventId != null) {
      $result.eventId = eventId;
    }
    if (kind != null) {
      $result.kind = kind;
    }
    if (userId != null) {
      $result.userId = userId;
    }
    if (deviceId != null) {
      $result.deviceId = deviceId;
    }
    if (sessionId != null) {
      $result.sessionId = sessionId;
    }
    if (groupId != null) {
      $result.groupId = groupId;
    }
    if (reason != null) {
      $result.reason = reason;
    }
    if (revokedAt != null) {
      $result.revokedAt = revokedAt;
    }
    return $result;
  }
  RevocationEvent._() : super();
  factory RevocationEvent.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RevocationEvent.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RevocationEvent', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'eventId')
    ..e<RevocationKind>(2, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE, defaultOrMaker: RevocationKind.REVOCATION_KIND_UNSPECIFIED, valueOf: RevocationKind.valueOf, enumValues: RevocationKind.values)
    ..aOS(3, _omitFieldNames ? '' : 'userId')
    ..aOS(4, _omitFieldNames ? '' : 'deviceId')
    ..aOS(5, _omitFieldNames ? '' : 'sessionId')
    ..aOS(6, _omitFieldNames ? '' : 'groupId')
    ..aOS(7, _omitFieldNames ? '' : 'reason')
    ..aOM<$6.Timestamp>(8, _omitFieldNames ? '' : 'revokedAt', subBuilder: $6.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RevocationEvent clone() => RevocationEvent()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RevocationEvent copyWith(void Function(RevocationEvent) updates) => super.copyWith((message) => updates(message as RevocationEvent)) as RevocationEvent;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RevocationEvent create() => RevocationEvent._();
  RevocationEvent createEmptyInstance() => create();
  static $pb.PbList<RevocationEvent> createRepeated() => $pb.PbList<RevocationEvent>();
  @$core.pragma('dart2js:noInline')
  static RevocationEvent getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RevocationEvent>(create);
  static RevocationEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get eventId => $_getSZ(0);
  @$pb.TagNumber(1)
  set eventId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasEventId() => $_has(0);
  @$pb.TagNumber(1)
  void clearEventId() => clearField(1);

  @$pb.TagNumber(2)
  RevocationKind get kind => $_getN(1);
  @$pb.TagNumber(2)
  set kind(RevocationKind v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get userId => $_getSZ(2);
  @$pb.TagNumber(3)
  set userId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasUserId() => $_has(2);
  @$pb.TagNumber(3)
  void clearUserId() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get deviceId => $_getSZ(3);
  @$pb.TagNumber(4)
  set deviceId($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasDeviceId() => $_has(3);
  @$pb.TagNumber(4)
  void clearDeviceId() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get sessionId => $_getSZ(4);
  @$pb.TagNumber(5)
  set sessionId($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasSessionId() => $_has(4);
  @$pb.TagNumber(5)
  void clearSessionId() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get groupId => $_getSZ(5);
  @$pb.TagNumber(6)
  set groupId($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasGroupId() => $_has(5);
  @$pb.TagNumber(6)
  void clearGroupId() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get reason => $_getSZ(6);
  @$pb.TagNumber(7)
  set reason($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasReason() => $_has(6);
  @$pb.TagNumber(7)
  void clearReason() => clearField(7);

  @$pb.TagNumber(8)
  $6.Timestamp get revokedAt => $_getN(7);
  @$pb.TagNumber(8)
  set revokedAt($6.Timestamp v) { setField(8, v); }
  @$pb.TagNumber(8)
  $core.bool hasRevokedAt() => $_has(7);
  @$pb.TagNumber(8)
  void clearRevokedAt() => clearField(8);
  @$pb.TagNumber(8)
  $6.Timestamp ensureRevokedAt() => $_ensure(7);
}

class StartQrLoginRequest extends $pb.GeneratedMessage {
  factory StartQrLoginRequest({
    $core.String? clientId,
    $core.String? codeChallenge,
    $core.String? codeChallengeMethod,
    $core.Iterable<$core.String>? scopes,
    $core.String? deviceName,
  }) {
    final $result = create();
    if (clientId != null) {
      $result.clientId = clientId;
    }
    if (codeChallenge != null) {
      $result.codeChallenge = codeChallenge;
    }
    if (codeChallengeMethod != null) {
      $result.codeChallengeMethod = codeChallengeMethod;
    }
    if (scopes != null) {
      $result.scopes.addAll(scopes);
    }
    if (deviceName != null) {
      $result.deviceName = deviceName;
    }
    return $result;
  }
  StartQrLoginRequest._() : super();
  factory StartQrLoginRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory StartQrLoginRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StartQrLoginRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'clientId')
    ..aOS(2, _omitFieldNames ? '' : 'codeChallenge')
    ..aOS(3, _omitFieldNames ? '' : 'codeChallengeMethod')
    ..pPS(4, _omitFieldNames ? '' : 'scopes')
    ..aOS(5, _omitFieldNames ? '' : 'deviceName')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  StartQrLoginRequest clone() => StartQrLoginRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  StartQrLoginRequest copyWith(void Function(StartQrLoginRequest) updates) => super.copyWith((message) => updates(message as StartQrLoginRequest)) as StartQrLoginRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StartQrLoginRequest create() => StartQrLoginRequest._();
  StartQrLoginRequest createEmptyInstance() => create();
  static $pb.PbList<StartQrLoginRequest> createRepeated() => $pb.PbList<StartQrLoginRequest>();
  @$core.pragma('dart2js:noInline')
  static StartQrLoginRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StartQrLoginRequest>(create);
  static StartQrLoginRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get clientId => $_getSZ(0);
  @$pb.TagNumber(1)
  set clientId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasClientId() => $_has(0);
  @$pb.TagNumber(1)
  void clearClientId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get codeChallenge => $_getSZ(1);
  @$pb.TagNumber(2)
  set codeChallenge($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasCodeChallenge() => $_has(1);
  @$pb.TagNumber(2)
  void clearCodeChallenge() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get codeChallengeMethod => $_getSZ(2);
  @$pb.TagNumber(3)
  set codeChallengeMethod($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasCodeChallengeMethod() => $_has(2);
  @$pb.TagNumber(3)
  void clearCodeChallengeMethod() => clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.String> get scopes => $_getList(3);

  @$pb.TagNumber(5)
  $core.String get deviceName => $_getSZ(4);
  @$pb.TagNumber(5)
  set deviceName($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasDeviceName() => $_has(4);
  @$pb.TagNumber(5)
  void clearDeviceName() => clearField(5);
}

class StartQrLoginResponse extends $pb.GeneratedMessage {
  factory StartQrLoginResponse({
    $core.String? challengeId,
    $core.String? qrPayload,
    $core.Iterable<$core.int>? numberMatchingChoices,
    $core.int? expectedNumber,
    $6.Timestamp? expiresAt,
  }) {
    final $result = create();
    if (challengeId != null) {
      $result.challengeId = challengeId;
    }
    if (qrPayload != null) {
      $result.qrPayload = qrPayload;
    }
    if (numberMatchingChoices != null) {
      $result.numberMatchingChoices.addAll(numberMatchingChoices);
    }
    if (expectedNumber != null) {
      $result.expectedNumber = expectedNumber;
    }
    if (expiresAt != null) {
      $result.expiresAt = expiresAt;
    }
    return $result;
  }
  StartQrLoginResponse._() : super();
  factory StartQrLoginResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory StartQrLoginResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StartQrLoginResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'challengeId')
    ..aOS(2, _omitFieldNames ? '' : 'qrPayload')
    ..p<$core.int>(3, _omitFieldNames ? '' : 'numberMatchingChoices', $pb.PbFieldType.KU3)
    ..a<$core.int>(4, _omitFieldNames ? '' : 'expectedNumber', $pb.PbFieldType.OU3)
    ..aOM<$6.Timestamp>(5, _omitFieldNames ? '' : 'expiresAt', subBuilder: $6.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  StartQrLoginResponse clone() => StartQrLoginResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  StartQrLoginResponse copyWith(void Function(StartQrLoginResponse) updates) => super.copyWith((message) => updates(message as StartQrLoginResponse)) as StartQrLoginResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StartQrLoginResponse create() => StartQrLoginResponse._();
  StartQrLoginResponse createEmptyInstance() => create();
  static $pb.PbList<StartQrLoginResponse> createRepeated() => $pb.PbList<StartQrLoginResponse>();
  @$core.pragma('dart2js:noInline')
  static StartQrLoginResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StartQrLoginResponse>(create);
  static StartQrLoginResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get challengeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set challengeId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasChallengeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearChallengeId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get qrPayload => $_getSZ(1);
  @$pb.TagNumber(2)
  set qrPayload($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasQrPayload() => $_has(1);
  @$pb.TagNumber(2)
  void clearQrPayload() => clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get numberMatchingChoices => $_getList(2);

  @$pb.TagNumber(4)
  $core.int get expectedNumber => $_getIZ(3);
  @$pb.TagNumber(4)
  set expectedNumber($core.int v) { $_setUnsignedInt32(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasExpectedNumber() => $_has(3);
  @$pb.TagNumber(4)
  void clearExpectedNumber() => clearField(4);

  @$pb.TagNumber(5)
  $6.Timestamp get expiresAt => $_getN(4);
  @$pb.TagNumber(5)
  set expiresAt($6.Timestamp v) { setField(5, v); }
  @$pb.TagNumber(5)
  $core.bool hasExpiresAt() => $_has(4);
  @$pb.TagNumber(5)
  void clearExpiresAt() => clearField(5);
  @$pb.TagNumber(5)
  $6.Timestamp ensureExpiresAt() => $_ensure(4);
}

class PollQrLoginRequest extends $pb.GeneratedMessage {
  factory PollQrLoginRequest({
    $core.String? challengeId,
  }) {
    final $result = create();
    if (challengeId != null) {
      $result.challengeId = challengeId;
    }
    return $result;
  }
  PollQrLoginRequest._() : super();
  factory PollQrLoginRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PollQrLoginRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PollQrLoginRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'challengeId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PollQrLoginRequest clone() => PollQrLoginRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PollQrLoginRequest copyWith(void Function(PollQrLoginRequest) updates) => super.copyWith((message) => updates(message as PollQrLoginRequest)) as PollQrLoginRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PollQrLoginRequest create() => PollQrLoginRequest._();
  PollQrLoginRequest createEmptyInstance() => create();
  static $pb.PbList<PollQrLoginRequest> createRepeated() => $pb.PbList<PollQrLoginRequest>();
  @$core.pragma('dart2js:noInline')
  static PollQrLoginRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PollQrLoginRequest>(create);
  static PollQrLoginRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get challengeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set challengeId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasChallengeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearChallengeId() => clearField(1);
}

class PollQrLoginResponse extends $pb.GeneratedMessage {
  factory PollQrLoginResponse({
    QrLoginStatus? status,
  }) {
    final $result = create();
    if (status != null) {
      $result.status = status;
    }
    return $result;
  }
  PollQrLoginResponse._() : super();
  factory PollQrLoginResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PollQrLoginResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PollQrLoginResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOM<QrLoginStatus>(1, _omitFieldNames ? '' : 'status', subBuilder: QrLoginStatus.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PollQrLoginResponse clone() => PollQrLoginResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PollQrLoginResponse copyWith(void Function(PollQrLoginResponse) updates) => super.copyWith((message) => updates(message as PollQrLoginResponse)) as PollQrLoginResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PollQrLoginResponse create() => PollQrLoginResponse._();
  PollQrLoginResponse createEmptyInstance() => create();
  static $pb.PbList<PollQrLoginResponse> createRepeated() => $pb.PbList<PollQrLoginResponse>();
  @$core.pragma('dart2js:noInline')
  static PollQrLoginResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PollQrLoginResponse>(create);
  static PollQrLoginResponse? _defaultInstance;

  @$pb.TagNumber(1)
  QrLoginStatus get status => $_getN(0);
  @$pb.TagNumber(1)
  set status(QrLoginStatus v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => clearField(1);
  @$pb.TagNumber(1)
  QrLoginStatus ensureStatus() => $_ensure(0);
}

class ApproveQrLoginRequest extends $pb.GeneratedMessage {
  factory ApproveQrLoginRequest({
    $core.String? challengeId,
    $core.int? selectedNumber,
    $core.String? approverDeviceId,
    $core.List<$core.int>? deviceSignatureEd25519,
    $core.bool? approve,
  }) {
    final $result = create();
    if (challengeId != null) {
      $result.challengeId = challengeId;
    }
    if (selectedNumber != null) {
      $result.selectedNumber = selectedNumber;
    }
    if (approverDeviceId != null) {
      $result.approverDeviceId = approverDeviceId;
    }
    if (deviceSignatureEd25519 != null) {
      $result.deviceSignatureEd25519 = deviceSignatureEd25519;
    }
    if (approve != null) {
      $result.approve = approve;
    }
    return $result;
  }
  ApproveQrLoginRequest._() : super();
  factory ApproveQrLoginRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ApproveQrLoginRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ApproveQrLoginRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'challengeId')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'selectedNumber', $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'approverDeviceId')
    ..a<$core.List<$core.int>>(4, _omitFieldNames ? '' : 'deviceSignatureEd25519', $pb.PbFieldType.OY)
    ..aOB(5, _omitFieldNames ? '' : 'approve')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ApproveQrLoginRequest clone() => ApproveQrLoginRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ApproveQrLoginRequest copyWith(void Function(ApproveQrLoginRequest) updates) => super.copyWith((message) => updates(message as ApproveQrLoginRequest)) as ApproveQrLoginRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ApproveQrLoginRequest create() => ApproveQrLoginRequest._();
  ApproveQrLoginRequest createEmptyInstance() => create();
  static $pb.PbList<ApproveQrLoginRequest> createRepeated() => $pb.PbList<ApproveQrLoginRequest>();
  @$core.pragma('dart2js:noInline')
  static ApproveQrLoginRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ApproveQrLoginRequest>(create);
  static ApproveQrLoginRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get challengeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set challengeId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasChallengeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearChallengeId() => clearField(1);

  @$pb.TagNumber(2)
  $core.int get selectedNumber => $_getIZ(1);
  @$pb.TagNumber(2)
  set selectedNumber($core.int v) { $_setUnsignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasSelectedNumber() => $_has(1);
  @$pb.TagNumber(2)
  void clearSelectedNumber() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get approverDeviceId => $_getSZ(2);
  @$pb.TagNumber(3)
  set approverDeviceId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasApproverDeviceId() => $_has(2);
  @$pb.TagNumber(3)
  void clearApproverDeviceId() => clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get deviceSignatureEd25519 => $_getN(3);
  @$pb.TagNumber(4)
  set deviceSignatureEd25519($core.List<$core.int> v) { $_setBytes(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasDeviceSignatureEd25519() => $_has(3);
  @$pb.TagNumber(4)
  void clearDeviceSignatureEd25519() => clearField(4);

  @$pb.TagNumber(5)
  $core.bool get approve => $_getBF(4);
  @$pb.TagNumber(5)
  set approve($core.bool v) { $_setBool(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasApprove() => $_has(4);
  @$pb.TagNumber(5)
  void clearApprove() => clearField(5);
}

class ApproveQrLoginResponse extends $pb.GeneratedMessage {
  factory ApproveQrLoginResponse({
    $core.bool? approved,
  }) {
    final $result = create();
    if (approved != null) {
      $result.approved = approved;
    }
    return $result;
  }
  ApproveQrLoginResponse._() : super();
  factory ApproveQrLoginResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ApproveQrLoginResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ApproveQrLoginResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'approved')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ApproveQrLoginResponse clone() => ApproveQrLoginResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ApproveQrLoginResponse copyWith(void Function(ApproveQrLoginResponse) updates) => super.copyWith((message) => updates(message as ApproveQrLoginResponse)) as ApproveQrLoginResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ApproveQrLoginResponse create() => ApproveQrLoginResponse._();
  ApproveQrLoginResponse createEmptyInstance() => create();
  static $pb.PbList<ApproveQrLoginResponse> createRepeated() => $pb.PbList<ApproveQrLoginResponse>();
  @$core.pragma('dart2js:noInline')
  static ApproveQrLoginResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ApproveQrLoginResponse>(create);
  static ApproveQrLoginResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get approved => $_getBF(0);
  @$pb.TagNumber(1)
  set approved($core.bool v) { $_setBool(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasApproved() => $_has(0);
  @$pb.TagNumber(1)
  void clearApproved() => clearField(1);
}

class IssueOfflinePassportRequest extends $pb.GeneratedMessage {
  factory IssueOfflinePassportRequest({
    $core.String? deviceId,
    $core.String? appId,
  }) {
    final $result = create();
    if (deviceId != null) {
      $result.deviceId = deviceId;
    }
    if (appId != null) {
      $result.appId = appId;
    }
    return $result;
  }
  IssueOfflinePassportRequest._() : super();
  factory IssueOfflinePassportRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory IssueOfflinePassportRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'IssueOfflinePassportRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'deviceId')
    ..aOS(2, _omitFieldNames ? '' : 'appId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  IssueOfflinePassportRequest clone() => IssueOfflinePassportRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  IssueOfflinePassportRequest copyWith(void Function(IssueOfflinePassportRequest) updates) => super.copyWith((message) => updates(message as IssueOfflinePassportRequest)) as IssueOfflinePassportRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static IssueOfflinePassportRequest create() => IssueOfflinePassportRequest._();
  IssueOfflinePassportRequest createEmptyInstance() => create();
  static $pb.PbList<IssueOfflinePassportRequest> createRepeated() => $pb.PbList<IssueOfflinePassportRequest>();
  @$core.pragma('dart2js:noInline')
  static IssueOfflinePassportRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<IssueOfflinePassportRequest>(create);
  static IssueOfflinePassportRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get deviceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set deviceId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get appId => $_getSZ(1);
  @$pb.TagNumber(2)
  set appId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasAppId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAppId() => clearField(2);
}

class IssueOfflinePassportResponse extends $pb.GeneratedMessage {
  factory IssueOfflinePassportResponse({
    OfflinePassport? passport,
  }) {
    final $result = create();
    if (passport != null) {
      $result.passport = passport;
    }
    return $result;
  }
  IssueOfflinePassportResponse._() : super();
  factory IssueOfflinePassportResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory IssueOfflinePassportResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'IssueOfflinePassportResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOM<OfflinePassport>(1, _omitFieldNames ? '' : 'passport', subBuilder: OfflinePassport.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  IssueOfflinePassportResponse clone() => IssueOfflinePassportResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  IssueOfflinePassportResponse copyWith(void Function(IssueOfflinePassportResponse) updates) => super.copyWith((message) => updates(message as IssueOfflinePassportResponse)) as IssueOfflinePassportResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static IssueOfflinePassportResponse create() => IssueOfflinePassportResponse._();
  IssueOfflinePassportResponse createEmptyInstance() => create();
  static $pb.PbList<IssueOfflinePassportResponse> createRepeated() => $pb.PbList<IssueOfflinePassportResponse>();
  @$core.pragma('dart2js:noInline')
  static IssueOfflinePassportResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<IssueOfflinePassportResponse>(create);
  static IssueOfflinePassportResponse? _defaultInstance;

  @$pb.TagNumber(1)
  OfflinePassport get passport => $_getN(0);
  @$pb.TagNumber(1)
  set passport(OfflinePassport v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasPassport() => $_has(0);
  @$pb.TagNumber(1)
  void clearPassport() => clearField(1);
  @$pb.TagNumber(1)
  OfflinePassport ensurePassport() => $_ensure(0);
}

class SubscribeRevocationsRequest extends $pb.GeneratedMessage {
  factory SubscribeRevocationsRequest({
    $core.String? appId,
    $6.Timestamp? since,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    if (since != null) {
      $result.since = since;
    }
    return $result;
  }
  SubscribeRevocationsRequest._() : super();
  factory SubscribeRevocationsRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SubscribeRevocationsRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SubscribeRevocationsRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOM<$6.Timestamp>(2, _omitFieldNames ? '' : 'since', subBuilder: $6.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SubscribeRevocationsRequest clone() => SubscribeRevocationsRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SubscribeRevocationsRequest copyWith(void Function(SubscribeRevocationsRequest) updates) => super.copyWith((message) => updates(message as SubscribeRevocationsRequest)) as SubscribeRevocationsRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SubscribeRevocationsRequest create() => SubscribeRevocationsRequest._();
  SubscribeRevocationsRequest createEmptyInstance() => create();
  static $pb.PbList<SubscribeRevocationsRequest> createRepeated() => $pb.PbList<SubscribeRevocationsRequest>();
  @$core.pragma('dart2js:noInline')
  static SubscribeRevocationsRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SubscribeRevocationsRequest>(create);
  static SubscribeRevocationsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);

  @$pb.TagNumber(2)
  $6.Timestamp get since => $_getN(1);
  @$pb.TagNumber(2)
  set since($6.Timestamp v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasSince() => $_has(1);
  @$pb.TagNumber(2)
  void clearSince() => clearField(2);
  @$pb.TagNumber(2)
  $6.Timestamp ensureSince() => $_ensure(1);
}

class SubscribeRevocationsResponse extends $pb.GeneratedMessage {
  factory SubscribeRevocationsResponse({
    RevocationEvent? event,
  }) {
    final $result = create();
    if (event != null) {
      $result.event = event;
    }
    return $result;
  }
  SubscribeRevocationsResponse._() : super();
  factory SubscribeRevocationsResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SubscribeRevocationsResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SubscribeRevocationsResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOM<RevocationEvent>(1, _omitFieldNames ? '' : 'event', subBuilder: RevocationEvent.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SubscribeRevocationsResponse clone() => SubscribeRevocationsResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SubscribeRevocationsResponse copyWith(void Function(SubscribeRevocationsResponse) updates) => super.copyWith((message) => updates(message as SubscribeRevocationsResponse)) as SubscribeRevocationsResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SubscribeRevocationsResponse create() => SubscribeRevocationsResponse._();
  SubscribeRevocationsResponse createEmptyInstance() => create();
  static $pb.PbList<SubscribeRevocationsResponse> createRepeated() => $pb.PbList<SubscribeRevocationsResponse>();
  @$core.pragma('dart2js:noInline')
  static SubscribeRevocationsResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SubscribeRevocationsResponse>(create);
  static SubscribeRevocationsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  RevocationEvent get event => $_getN(0);
  @$pb.TagNumber(1)
  set event(RevocationEvent v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasEvent() => $_has(0);
  @$pb.TagNumber(1)
  void clearEvent() => clearField(1);
  @$pb.TagNumber(1)
  RevocationEvent ensureEvent() => $_ensure(0);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
