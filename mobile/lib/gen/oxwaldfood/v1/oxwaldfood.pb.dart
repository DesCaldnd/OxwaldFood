//
//  Generated code. Do not modify.
//  source: oxwaldfood/v1/oxwaldfood.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'oxwaldfood.pbenum.dart';

export 'oxwaldfood.pbenum.dart';

class EmptyResponse extends $pb.GeneratedMessage {
  factory EmptyResponse() => create();
  EmptyResponse._() : super();
  factory EmptyResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory EmptyResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'EmptyResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  EmptyResponse clone() => EmptyResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  EmptyResponse copyWith(void Function(EmptyResponse) updates) => super.copyWith((message) => updates(message as EmptyResponse)) as EmptyResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static EmptyResponse create() => EmptyResponse._();
  EmptyResponse createEmptyInstance() => create();
  static $pb.PbList<EmptyResponse> createRepeated() => $pb.PbList<EmptyResponse>();
  @$core.pragma('dart2js:noInline')
  static EmptyResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EmptyResponse>(create);
  static EmptyResponse? _defaultInstance;
}

class LoginWithPasswordRequest extends $pb.GeneratedMessage {
  factory LoginWithPasswordRequest({
    $core.String? password,
    $core.String? deviceName,
  }) {
    final $result = create();
    if (password != null) {
      $result.password = password;
    }
    if (deviceName != null) {
      $result.deviceName = deviceName;
    }
    return $result;
  }
  LoginWithPasswordRequest._() : super();
  factory LoginWithPasswordRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory LoginWithPasswordRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'LoginWithPasswordRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'password')
    ..aOS(2, _omitFieldNames ? '' : 'deviceName')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  LoginWithPasswordRequest clone() => LoginWithPasswordRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  LoginWithPasswordRequest copyWith(void Function(LoginWithPasswordRequest) updates) => super.copyWith((message) => updates(message as LoginWithPasswordRequest)) as LoginWithPasswordRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static LoginWithPasswordRequest create() => LoginWithPasswordRequest._();
  LoginWithPasswordRequest createEmptyInstance() => create();
  static $pb.PbList<LoginWithPasswordRequest> createRepeated() => $pb.PbList<LoginWithPasswordRequest>();
  @$core.pragma('dart2js:noInline')
  static LoginWithPasswordRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LoginWithPasswordRequest>(create);
  static LoginWithPasswordRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get password => $_getSZ(0);
  @$pb.TagNumber(1)
  set password($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasPassword() => $_has(0);
  @$pb.TagNumber(1)
  void clearPassword() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get deviceName => $_getSZ(1);
  @$pb.TagNumber(2)
  set deviceName($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasDeviceName() => $_has(1);
  @$pb.TagNumber(2)
  void clearDeviceName() => clearField(2);
}

class CreatePairingCodeRequest extends $pb.GeneratedMessage {
  factory CreatePairingCodeRequest() => create();
  CreatePairingCodeRequest._() : super();
  factory CreatePairingCodeRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory CreatePairingCodeRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CreatePairingCodeRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  CreatePairingCodeRequest clone() => CreatePairingCodeRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  CreatePairingCodeRequest copyWith(void Function(CreatePairingCodeRequest) updates) => super.copyWith((message) => updates(message as CreatePairingCodeRequest)) as CreatePairingCodeRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreatePairingCodeRequest create() => CreatePairingCodeRequest._();
  CreatePairingCodeRequest createEmptyInstance() => create();
  static $pb.PbList<CreatePairingCodeRequest> createRepeated() => $pb.PbList<CreatePairingCodeRequest>();
  @$core.pragma('dart2js:noInline')
  static CreatePairingCodeRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CreatePairingCodeRequest>(create);
  static CreatePairingCodeRequest? _defaultInstance;
}

class CreatePairingCodeResponse extends $pb.GeneratedMessage {
  factory CreatePairingCodeResponse({
    $core.String? pairingCode,
    $fixnum.Int64? expiresAtUnix,
  }) {
    final $result = create();
    if (pairingCode != null) {
      $result.pairingCode = pairingCode;
    }
    if (expiresAtUnix != null) {
      $result.expiresAtUnix = expiresAtUnix;
    }
    return $result;
  }
  CreatePairingCodeResponse._() : super();
  factory CreatePairingCodeResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory CreatePairingCodeResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CreatePairingCodeResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'pairingCode')
    ..aInt64(2, _omitFieldNames ? '' : 'expiresAtUnix')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  CreatePairingCodeResponse clone() => CreatePairingCodeResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  CreatePairingCodeResponse copyWith(void Function(CreatePairingCodeResponse) updates) => super.copyWith((message) => updates(message as CreatePairingCodeResponse)) as CreatePairingCodeResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreatePairingCodeResponse create() => CreatePairingCodeResponse._();
  CreatePairingCodeResponse createEmptyInstance() => create();
  static $pb.PbList<CreatePairingCodeResponse> createRepeated() => $pb.PbList<CreatePairingCodeResponse>();
  @$core.pragma('dart2js:noInline')
  static CreatePairingCodeResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CreatePairingCodeResponse>(create);
  static CreatePairingCodeResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pairingCode => $_getSZ(0);
  @$pb.TagNumber(1)
  set pairingCode($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasPairingCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearPairingCode() => clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get expiresAtUnix => $_getI64(1);
  @$pb.TagNumber(2)
  set expiresAtUnix($fixnum.Int64 v) { $_setInt64(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasExpiresAtUnix() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpiresAtUnix() => clearField(2);
}

class PairDeviceRequest extends $pb.GeneratedMessage {
  factory PairDeviceRequest({
    $core.String? pairingCode,
    $core.String? deviceName,
  }) {
    final $result = create();
    if (pairingCode != null) {
      $result.pairingCode = pairingCode;
    }
    if (deviceName != null) {
      $result.deviceName = deviceName;
    }
    return $result;
  }
  PairDeviceRequest._() : super();
  factory PairDeviceRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PairDeviceRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PairDeviceRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'pairingCode')
    ..aOS(2, _omitFieldNames ? '' : 'deviceName')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PairDeviceRequest clone() => PairDeviceRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PairDeviceRequest copyWith(void Function(PairDeviceRequest) updates) => super.copyWith((message) => updates(message as PairDeviceRequest)) as PairDeviceRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PairDeviceRequest create() => PairDeviceRequest._();
  PairDeviceRequest createEmptyInstance() => create();
  static $pb.PbList<PairDeviceRequest> createRepeated() => $pb.PbList<PairDeviceRequest>();
  @$core.pragma('dart2js:noInline')
  static PairDeviceRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PairDeviceRequest>(create);
  static PairDeviceRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pairingCode => $_getSZ(0);
  @$pb.TagNumber(1)
  set pairingCode($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasPairingCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearPairingCode() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get deviceName => $_getSZ(1);
  @$pb.TagNumber(2)
  set deviceName($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasDeviceName() => $_has(1);
  @$pb.TagNumber(2)
  void clearDeviceName() => clearField(2);
}

class RefreshTokenRequest extends $pb.GeneratedMessage {
  factory RefreshTokenRequest({
    $core.String? refreshToken,
  }) {
    final $result = create();
    if (refreshToken != null) {
      $result.refreshToken = refreshToken;
    }
    return $result;
  }
  RefreshTokenRequest._() : super();
  factory RefreshTokenRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RefreshTokenRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RefreshTokenRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'refreshToken')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RefreshTokenRequest clone() => RefreshTokenRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RefreshTokenRequest copyWith(void Function(RefreshTokenRequest) updates) => super.copyWith((message) => updates(message as RefreshTokenRequest)) as RefreshTokenRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RefreshTokenRequest create() => RefreshTokenRequest._();
  RefreshTokenRequest createEmptyInstance() => create();
  static $pb.PbList<RefreshTokenRequest> createRepeated() => $pb.PbList<RefreshTokenRequest>();
  @$core.pragma('dart2js:noInline')
  static RefreshTokenRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RefreshTokenRequest>(create);
  static RefreshTokenRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get refreshToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set refreshToken($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasRefreshToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearRefreshToken() => clearField(1);
}

class AuthTokenResponse extends $pb.GeneratedMessage {
  factory AuthTokenResponse({
    $core.String? accessToken,
    $core.String? refreshToken,
    $fixnum.Int64? accessExpiresAtUnix,
    $core.String? deviceId,
  }) {
    final $result = create();
    if (accessToken != null) {
      $result.accessToken = accessToken;
    }
    if (refreshToken != null) {
      $result.refreshToken = refreshToken;
    }
    if (accessExpiresAtUnix != null) {
      $result.accessExpiresAtUnix = accessExpiresAtUnix;
    }
    if (deviceId != null) {
      $result.deviceId = deviceId;
    }
    return $result;
  }
  AuthTokenResponse._() : super();
  factory AuthTokenResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AuthTokenResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AuthTokenResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'accessToken')
    ..aOS(2, _omitFieldNames ? '' : 'refreshToken')
    ..aInt64(3, _omitFieldNames ? '' : 'accessExpiresAtUnix')
    ..aOS(4, _omitFieldNames ? '' : 'deviceId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AuthTokenResponse clone() => AuthTokenResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AuthTokenResponse copyWith(void Function(AuthTokenResponse) updates) => super.copyWith((message) => updates(message as AuthTokenResponse)) as AuthTokenResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AuthTokenResponse create() => AuthTokenResponse._();
  AuthTokenResponse createEmptyInstance() => create();
  static $pb.PbList<AuthTokenResponse> createRepeated() => $pb.PbList<AuthTokenResponse>();
  @$core.pragma('dart2js:noInline')
  static AuthTokenResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AuthTokenResponse>(create);
  static AuthTokenResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get accessToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set accessToken($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAccessToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearAccessToken() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get refreshToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set refreshToken($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasRefreshToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearRefreshToken() => clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get accessExpiresAtUnix => $_getI64(2);
  @$pb.TagNumber(3)
  set accessExpiresAtUnix($fixnum.Int64 v) { $_setInt64(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasAccessExpiresAtUnix() => $_has(2);
  @$pb.TagNumber(3)
  void clearAccessExpiresAtUnix() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get deviceId => $_getSZ(3);
  @$pb.TagNumber(4)
  set deviceId($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasDeviceId() => $_has(3);
  @$pb.TagNumber(4)
  void clearDeviceId() => clearField(4);
}

class DeviceInfo extends $pb.GeneratedMessage {
  factory DeviceInfo({
    $core.String? id,
    $core.String? name,
    $fixnum.Int64? createdAtUnix,
    $fixnum.Int64? lastSeenAtUnix,
    $core.bool? isCurrent,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (name != null) {
      $result.name = name;
    }
    if (createdAtUnix != null) {
      $result.createdAtUnix = createdAtUnix;
    }
    if (lastSeenAtUnix != null) {
      $result.lastSeenAtUnix = lastSeenAtUnix;
    }
    if (isCurrent != null) {
      $result.isCurrent = isCurrent;
    }
    return $result;
  }
  DeviceInfo._() : super();
  factory DeviceInfo.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory DeviceInfo.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DeviceInfo', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aInt64(3, _omitFieldNames ? '' : 'createdAtUnix')
    ..aInt64(4, _omitFieldNames ? '' : 'lastSeenAtUnix')
    ..aOB(5, _omitFieldNames ? '' : 'isCurrent')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  DeviceInfo clone() => DeviceInfo()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  DeviceInfo copyWith(void Function(DeviceInfo) updates) => super.copyWith((message) => updates(message as DeviceInfo)) as DeviceInfo;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeviceInfo create() => DeviceInfo._();
  DeviceInfo createEmptyInstance() => create();
  static $pb.PbList<DeviceInfo> createRepeated() => $pb.PbList<DeviceInfo>();
  @$core.pragma('dart2js:noInline')
  static DeviceInfo getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeviceInfo>(create);
  static DeviceInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get createdAtUnix => $_getI64(2);
  @$pb.TagNumber(3)
  set createdAtUnix($fixnum.Int64 v) { $_setInt64(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasCreatedAtUnix() => $_has(2);
  @$pb.TagNumber(3)
  void clearCreatedAtUnix() => clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get lastSeenAtUnix => $_getI64(3);
  @$pb.TagNumber(4)
  set lastSeenAtUnix($fixnum.Int64 v) { $_setInt64(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasLastSeenAtUnix() => $_has(3);
  @$pb.TagNumber(4)
  void clearLastSeenAtUnix() => clearField(4);

  @$pb.TagNumber(5)
  $core.bool get isCurrent => $_getBF(4);
  @$pb.TagNumber(5)
  set isCurrent($core.bool v) { $_setBool(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasIsCurrent() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsCurrent() => clearField(5);
}

class ListDevicesRequest extends $pb.GeneratedMessage {
  factory ListDevicesRequest() => create();
  ListDevicesRequest._() : super();
  factory ListDevicesRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ListDevicesRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListDevicesRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ListDevicesRequest clone() => ListDevicesRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ListDevicesRequest copyWith(void Function(ListDevicesRequest) updates) => super.copyWith((message) => updates(message as ListDevicesRequest)) as ListDevicesRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListDevicesRequest create() => ListDevicesRequest._();
  ListDevicesRequest createEmptyInstance() => create();
  static $pb.PbList<ListDevicesRequest> createRepeated() => $pb.PbList<ListDevicesRequest>();
  @$core.pragma('dart2js:noInline')
  static ListDevicesRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListDevicesRequest>(create);
  static ListDevicesRequest? _defaultInstance;
}

class ListDevicesResponse extends $pb.GeneratedMessage {
  factory ListDevicesResponse({
    $core.Iterable<DeviceInfo>? devices,
  }) {
    final $result = create();
    if (devices != null) {
      $result.devices.addAll(devices);
    }
    return $result;
  }
  ListDevicesResponse._() : super();
  factory ListDevicesResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ListDevicesResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListDevicesResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..pc<DeviceInfo>(1, _omitFieldNames ? '' : 'devices', $pb.PbFieldType.PM, subBuilder: DeviceInfo.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ListDevicesResponse clone() => ListDevicesResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ListDevicesResponse copyWith(void Function(ListDevicesResponse) updates) => super.copyWith((message) => updates(message as ListDevicesResponse)) as ListDevicesResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListDevicesResponse create() => ListDevicesResponse._();
  ListDevicesResponse createEmptyInstance() => create();
  static $pb.PbList<ListDevicesResponse> createRepeated() => $pb.PbList<ListDevicesResponse>();
  @$core.pragma('dart2js:noInline')
  static ListDevicesResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListDevicesResponse>(create);
  static ListDevicesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<DeviceInfo> get devices => $_getList(0);
}

class RevokeDeviceRequest extends $pb.GeneratedMessage {
  factory RevokeDeviceRequest({
    $core.String? deviceId,
  }) {
    final $result = create();
    if (deviceId != null) {
      $result.deviceId = deviceId;
    }
    return $result;
  }
  RevokeDeviceRequest._() : super();
  factory RevokeDeviceRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RevokeDeviceRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RevokeDeviceRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'deviceId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RevokeDeviceRequest clone() => RevokeDeviceRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RevokeDeviceRequest copyWith(void Function(RevokeDeviceRequest) updates) => super.copyWith((message) => updates(message as RevokeDeviceRequest)) as RevokeDeviceRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RevokeDeviceRequest create() => RevokeDeviceRequest._();
  RevokeDeviceRequest createEmptyInstance() => create();
  static $pb.PbList<RevokeDeviceRequest> createRepeated() => $pb.PbList<RevokeDeviceRequest>();
  @$core.pragma('dart2js:noInline')
  static RevokeDeviceRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RevokeDeviceRequest>(create);
  static RevokeDeviceRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get deviceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set deviceId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => clearField(1);
}

class Category extends $pb.GeneratedMessage {
  factory Category({
    $core.String? id,
    $core.String? slug,
    $core.String? titleRu,
    $core.bool? requiresChestnyZnak,
    ExpiryPolicy? expiryPolicy,
    FreezePolicy? freezePolicy,
    $core.String? freezeNoteRu,
    $core.int? shelfDaysFridge,
    $core.int? shelfDaysPantry,
    $core.int? shelfDaysFreezer,
    $core.int? afterOpenHours,
    $core.String? iconKey,
    StorageZone? defaultZone,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (slug != null) {
      $result.slug = slug;
    }
    if (titleRu != null) {
      $result.titleRu = titleRu;
    }
    if (requiresChestnyZnak != null) {
      $result.requiresChestnyZnak = requiresChestnyZnak;
    }
    if (expiryPolicy != null) {
      $result.expiryPolicy = expiryPolicy;
    }
    if (freezePolicy != null) {
      $result.freezePolicy = freezePolicy;
    }
    if (freezeNoteRu != null) {
      $result.freezeNoteRu = freezeNoteRu;
    }
    if (shelfDaysFridge != null) {
      $result.shelfDaysFridge = shelfDaysFridge;
    }
    if (shelfDaysPantry != null) {
      $result.shelfDaysPantry = shelfDaysPantry;
    }
    if (shelfDaysFreezer != null) {
      $result.shelfDaysFreezer = shelfDaysFreezer;
    }
    if (afterOpenHours != null) {
      $result.afterOpenHours = afterOpenHours;
    }
    if (iconKey != null) {
      $result.iconKey = iconKey;
    }
    if (defaultZone != null) {
      $result.defaultZone = defaultZone;
    }
    return $result;
  }
  Category._() : super();
  factory Category.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Category.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Category', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'slug')
    ..aOS(3, _omitFieldNames ? '' : 'titleRu')
    ..aOB(4, _omitFieldNames ? '' : 'requiresChestnyZnak')
    ..e<ExpiryPolicy>(5, _omitFieldNames ? '' : 'expiryPolicy', $pb.PbFieldType.OE, defaultOrMaker: ExpiryPolicy.EXPIRY_POLICY_UNSPECIFIED, valueOf: ExpiryPolicy.valueOf, enumValues: ExpiryPolicy.values)
    ..e<FreezePolicy>(6, _omitFieldNames ? '' : 'freezePolicy', $pb.PbFieldType.OE, defaultOrMaker: FreezePolicy.FREEZE_POLICY_UNSPECIFIED, valueOf: FreezePolicy.valueOf, enumValues: FreezePolicy.values)
    ..aOS(7, _omitFieldNames ? '' : 'freezeNoteRu')
    ..a<$core.int>(8, _omitFieldNames ? '' : 'shelfDaysFridge', $pb.PbFieldType.O3)
    ..a<$core.int>(9, _omitFieldNames ? '' : 'shelfDaysPantry', $pb.PbFieldType.O3)
    ..a<$core.int>(10, _omitFieldNames ? '' : 'shelfDaysFreezer', $pb.PbFieldType.O3)
    ..a<$core.int>(11, _omitFieldNames ? '' : 'afterOpenHours', $pb.PbFieldType.O3)
    ..aOS(12, _omitFieldNames ? '' : 'iconKey')
    ..e<StorageZone>(13, _omitFieldNames ? '' : 'defaultZone', $pb.PbFieldType.OE, defaultOrMaker: StorageZone.STORAGE_ZONE_UNSPECIFIED, valueOf: StorageZone.valueOf, enumValues: StorageZone.values)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Category clone() => Category()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Category copyWith(void Function(Category) updates) => super.copyWith((message) => updates(message as Category)) as Category;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Category create() => Category._();
  Category createEmptyInstance() => create();
  static $pb.PbList<Category> createRepeated() => $pb.PbList<Category>();
  @$core.pragma('dart2js:noInline')
  static Category getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Category>(create);
  static Category? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get slug => $_getSZ(1);
  @$pb.TagNumber(2)
  set slug($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasSlug() => $_has(1);
  @$pb.TagNumber(2)
  void clearSlug() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get titleRu => $_getSZ(2);
  @$pb.TagNumber(3)
  set titleRu($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasTitleRu() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitleRu() => clearField(3);

  @$pb.TagNumber(4)
  $core.bool get requiresChestnyZnak => $_getBF(3);
  @$pb.TagNumber(4)
  set requiresChestnyZnak($core.bool v) { $_setBool(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasRequiresChestnyZnak() => $_has(3);
  @$pb.TagNumber(4)
  void clearRequiresChestnyZnak() => clearField(4);

  @$pb.TagNumber(5)
  ExpiryPolicy get expiryPolicy => $_getN(4);
  @$pb.TagNumber(5)
  set expiryPolicy(ExpiryPolicy v) { setField(5, v); }
  @$pb.TagNumber(5)
  $core.bool hasExpiryPolicy() => $_has(4);
  @$pb.TagNumber(5)
  void clearExpiryPolicy() => clearField(5);

  @$pb.TagNumber(6)
  FreezePolicy get freezePolicy => $_getN(5);
  @$pb.TagNumber(6)
  set freezePolicy(FreezePolicy v) { setField(6, v); }
  @$pb.TagNumber(6)
  $core.bool hasFreezePolicy() => $_has(5);
  @$pb.TagNumber(6)
  void clearFreezePolicy() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get freezeNoteRu => $_getSZ(6);
  @$pb.TagNumber(7)
  set freezeNoteRu($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasFreezeNoteRu() => $_has(6);
  @$pb.TagNumber(7)
  void clearFreezeNoteRu() => clearField(7);

  @$pb.TagNumber(8)
  $core.int get shelfDaysFridge => $_getIZ(7);
  @$pb.TagNumber(8)
  set shelfDaysFridge($core.int v) { $_setSignedInt32(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasShelfDaysFridge() => $_has(7);
  @$pb.TagNumber(8)
  void clearShelfDaysFridge() => clearField(8);

  @$pb.TagNumber(9)
  $core.int get shelfDaysPantry => $_getIZ(8);
  @$pb.TagNumber(9)
  set shelfDaysPantry($core.int v) { $_setSignedInt32(8, v); }
  @$pb.TagNumber(9)
  $core.bool hasShelfDaysPantry() => $_has(8);
  @$pb.TagNumber(9)
  void clearShelfDaysPantry() => clearField(9);

  @$pb.TagNumber(10)
  $core.int get shelfDaysFreezer => $_getIZ(9);
  @$pb.TagNumber(10)
  set shelfDaysFreezer($core.int v) { $_setSignedInt32(9, v); }
  @$pb.TagNumber(10)
  $core.bool hasShelfDaysFreezer() => $_has(9);
  @$pb.TagNumber(10)
  void clearShelfDaysFreezer() => clearField(10);

  @$pb.TagNumber(11)
  $core.int get afterOpenHours => $_getIZ(10);
  @$pb.TagNumber(11)
  set afterOpenHours($core.int v) { $_setSignedInt32(10, v); }
  @$pb.TagNumber(11)
  $core.bool hasAfterOpenHours() => $_has(10);
  @$pb.TagNumber(11)
  void clearAfterOpenHours() => clearField(11);

  @$pb.TagNumber(12)
  $core.String get iconKey => $_getSZ(11);
  @$pb.TagNumber(12)
  set iconKey($core.String v) { $_setString(11, v); }
  @$pb.TagNumber(12)
  $core.bool hasIconKey() => $_has(11);
  @$pb.TagNumber(12)
  void clearIconKey() => clearField(12);

  @$pb.TagNumber(13)
  StorageZone get defaultZone => $_getN(12);
  @$pb.TagNumber(13)
  set defaultZone(StorageZone v) { setField(13, v); }
  @$pb.TagNumber(13)
  $core.bool hasDefaultZone() => $_has(12);
  @$pb.TagNumber(13)
  void clearDefaultZone() => clearField(13);
}

class CatalogProduct extends $pb.GeneratedMessage {
  factory CatalogProduct({
    $core.String? id,
    $core.String? gtin,
    $core.bool? isWeighted,
    $core.String? title,
    $core.String? variety,
    $core.String? brand,
    $core.String? categoryId,
    $core.String? categoryTitleRu,
    $core.String? imageUrl,
    $core.double? kcal100g,
    $core.double? proteins100g,
    $core.double? fats100g,
    $core.double? carbs100g,
    $core.String? nutriscore,
    $core.bool? requiresChestnyZnak,
    ExpiryPolicy? expiryPolicy,
    FreezePolicy? freezePolicy,
    $core.String? freezeNoteRu,
    $core.int? shelfDaysFridge,
    $core.int? shelfDaysPantry,
    $core.int? shelfDaysFreezer,
    $core.int? afterOpenHours,
    $core.String? iconKey,
    StorageZone? defaultZone,
    $core.String? source,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (gtin != null) {
      $result.gtin = gtin;
    }
    if (isWeighted != null) {
      $result.isWeighted = isWeighted;
    }
    if (title != null) {
      $result.title = title;
    }
    if (variety != null) {
      $result.variety = variety;
    }
    if (brand != null) {
      $result.brand = brand;
    }
    if (categoryId != null) {
      $result.categoryId = categoryId;
    }
    if (categoryTitleRu != null) {
      $result.categoryTitleRu = categoryTitleRu;
    }
    if (imageUrl != null) {
      $result.imageUrl = imageUrl;
    }
    if (kcal100g != null) {
      $result.kcal100g = kcal100g;
    }
    if (proteins100g != null) {
      $result.proteins100g = proteins100g;
    }
    if (fats100g != null) {
      $result.fats100g = fats100g;
    }
    if (carbs100g != null) {
      $result.carbs100g = carbs100g;
    }
    if (nutriscore != null) {
      $result.nutriscore = nutriscore;
    }
    if (requiresChestnyZnak != null) {
      $result.requiresChestnyZnak = requiresChestnyZnak;
    }
    if (expiryPolicy != null) {
      $result.expiryPolicy = expiryPolicy;
    }
    if (freezePolicy != null) {
      $result.freezePolicy = freezePolicy;
    }
    if (freezeNoteRu != null) {
      $result.freezeNoteRu = freezeNoteRu;
    }
    if (shelfDaysFridge != null) {
      $result.shelfDaysFridge = shelfDaysFridge;
    }
    if (shelfDaysPantry != null) {
      $result.shelfDaysPantry = shelfDaysPantry;
    }
    if (shelfDaysFreezer != null) {
      $result.shelfDaysFreezer = shelfDaysFreezer;
    }
    if (afterOpenHours != null) {
      $result.afterOpenHours = afterOpenHours;
    }
    if (iconKey != null) {
      $result.iconKey = iconKey;
    }
    if (defaultZone != null) {
      $result.defaultZone = defaultZone;
    }
    if (source != null) {
      $result.source = source;
    }
    return $result;
  }
  CatalogProduct._() : super();
  factory CatalogProduct.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory CatalogProduct.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CatalogProduct', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'gtin')
    ..aOB(3, _omitFieldNames ? '' : 'isWeighted')
    ..aOS(4, _omitFieldNames ? '' : 'title')
    ..aOS(5, _omitFieldNames ? '' : 'variety')
    ..aOS(6, _omitFieldNames ? '' : 'brand')
    ..aOS(7, _omitFieldNames ? '' : 'categoryId')
    ..aOS(8, _omitFieldNames ? '' : 'categoryTitleRu')
    ..aOS(9, _omitFieldNames ? '' : 'imageUrl')
    ..a<$core.double>(10, _omitFieldNames ? '' : 'kcal100g', $pb.PbFieldType.OD, protoName: 'kcal_100g')
    ..a<$core.double>(11, _omitFieldNames ? '' : 'proteins100g', $pb.PbFieldType.OD, protoName: 'proteins_100g')
    ..a<$core.double>(12, _omitFieldNames ? '' : 'fats100g', $pb.PbFieldType.OD, protoName: 'fats_100g')
    ..a<$core.double>(13, _omitFieldNames ? '' : 'carbs100g', $pb.PbFieldType.OD, protoName: 'carbs_100g')
    ..aOS(14, _omitFieldNames ? '' : 'nutriscore')
    ..aOB(15, _omitFieldNames ? '' : 'requiresChestnyZnak')
    ..e<ExpiryPolicy>(16, _omitFieldNames ? '' : 'expiryPolicy', $pb.PbFieldType.OE, defaultOrMaker: ExpiryPolicy.EXPIRY_POLICY_UNSPECIFIED, valueOf: ExpiryPolicy.valueOf, enumValues: ExpiryPolicy.values)
    ..e<FreezePolicy>(17, _omitFieldNames ? '' : 'freezePolicy', $pb.PbFieldType.OE, defaultOrMaker: FreezePolicy.FREEZE_POLICY_UNSPECIFIED, valueOf: FreezePolicy.valueOf, enumValues: FreezePolicy.values)
    ..aOS(18, _omitFieldNames ? '' : 'freezeNoteRu')
    ..a<$core.int>(19, _omitFieldNames ? '' : 'shelfDaysFridge', $pb.PbFieldType.O3)
    ..a<$core.int>(20, _omitFieldNames ? '' : 'shelfDaysPantry', $pb.PbFieldType.O3)
    ..a<$core.int>(21, _omitFieldNames ? '' : 'shelfDaysFreezer', $pb.PbFieldType.O3)
    ..a<$core.int>(22, _omitFieldNames ? '' : 'afterOpenHours', $pb.PbFieldType.O3)
    ..aOS(23, _omitFieldNames ? '' : 'iconKey')
    ..e<StorageZone>(24, _omitFieldNames ? '' : 'defaultZone', $pb.PbFieldType.OE, defaultOrMaker: StorageZone.STORAGE_ZONE_UNSPECIFIED, valueOf: StorageZone.valueOf, enumValues: StorageZone.values)
    ..aOS(25, _omitFieldNames ? '' : 'source')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  CatalogProduct clone() => CatalogProduct()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  CatalogProduct copyWith(void Function(CatalogProduct) updates) => super.copyWith((message) => updates(message as CatalogProduct)) as CatalogProduct;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CatalogProduct create() => CatalogProduct._();
  CatalogProduct createEmptyInstance() => create();
  static $pb.PbList<CatalogProduct> createRepeated() => $pb.PbList<CatalogProduct>();
  @$core.pragma('dart2js:noInline')
  static CatalogProduct getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CatalogProduct>(create);
  static CatalogProduct? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get gtin => $_getSZ(1);
  @$pb.TagNumber(2)
  set gtin($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasGtin() => $_has(1);
  @$pb.TagNumber(2)
  void clearGtin() => clearField(2);

  @$pb.TagNumber(3)
  $core.bool get isWeighted => $_getBF(2);
  @$pb.TagNumber(3)
  set isWeighted($core.bool v) { $_setBool(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasIsWeighted() => $_has(2);
  @$pb.TagNumber(3)
  void clearIsWeighted() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get title => $_getSZ(3);
  @$pb.TagNumber(4)
  set title($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasTitle() => $_has(3);
  @$pb.TagNumber(4)
  void clearTitle() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get variety => $_getSZ(4);
  @$pb.TagNumber(5)
  set variety($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasVariety() => $_has(4);
  @$pb.TagNumber(5)
  void clearVariety() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get brand => $_getSZ(5);
  @$pb.TagNumber(6)
  set brand($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasBrand() => $_has(5);
  @$pb.TagNumber(6)
  void clearBrand() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get categoryId => $_getSZ(6);
  @$pb.TagNumber(7)
  set categoryId($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasCategoryId() => $_has(6);
  @$pb.TagNumber(7)
  void clearCategoryId() => clearField(7);

  @$pb.TagNumber(8)
  $core.String get categoryTitleRu => $_getSZ(7);
  @$pb.TagNumber(8)
  set categoryTitleRu($core.String v) { $_setString(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasCategoryTitleRu() => $_has(7);
  @$pb.TagNumber(8)
  void clearCategoryTitleRu() => clearField(8);

  @$pb.TagNumber(9)
  $core.String get imageUrl => $_getSZ(8);
  @$pb.TagNumber(9)
  set imageUrl($core.String v) { $_setString(8, v); }
  @$pb.TagNumber(9)
  $core.bool hasImageUrl() => $_has(8);
  @$pb.TagNumber(9)
  void clearImageUrl() => clearField(9);

  @$pb.TagNumber(10)
  $core.double get kcal100g => $_getN(9);
  @$pb.TagNumber(10)
  set kcal100g($core.double v) { $_setDouble(9, v); }
  @$pb.TagNumber(10)
  $core.bool hasKcal100g() => $_has(9);
  @$pb.TagNumber(10)
  void clearKcal100g() => clearField(10);

  @$pb.TagNumber(11)
  $core.double get proteins100g => $_getN(10);
  @$pb.TagNumber(11)
  set proteins100g($core.double v) { $_setDouble(10, v); }
  @$pb.TagNumber(11)
  $core.bool hasProteins100g() => $_has(10);
  @$pb.TagNumber(11)
  void clearProteins100g() => clearField(11);

  @$pb.TagNumber(12)
  $core.double get fats100g => $_getN(11);
  @$pb.TagNumber(12)
  set fats100g($core.double v) { $_setDouble(11, v); }
  @$pb.TagNumber(12)
  $core.bool hasFats100g() => $_has(11);
  @$pb.TagNumber(12)
  void clearFats100g() => clearField(12);

  @$pb.TagNumber(13)
  $core.double get carbs100g => $_getN(12);
  @$pb.TagNumber(13)
  set carbs100g($core.double v) { $_setDouble(12, v); }
  @$pb.TagNumber(13)
  $core.bool hasCarbs100g() => $_has(12);
  @$pb.TagNumber(13)
  void clearCarbs100g() => clearField(13);

  @$pb.TagNumber(14)
  $core.String get nutriscore => $_getSZ(13);
  @$pb.TagNumber(14)
  set nutriscore($core.String v) { $_setString(13, v); }
  @$pb.TagNumber(14)
  $core.bool hasNutriscore() => $_has(13);
  @$pb.TagNumber(14)
  void clearNutriscore() => clearField(14);

  @$pb.TagNumber(15)
  $core.bool get requiresChestnyZnak => $_getBF(14);
  @$pb.TagNumber(15)
  set requiresChestnyZnak($core.bool v) { $_setBool(14, v); }
  @$pb.TagNumber(15)
  $core.bool hasRequiresChestnyZnak() => $_has(14);
  @$pb.TagNumber(15)
  void clearRequiresChestnyZnak() => clearField(15);

  @$pb.TagNumber(16)
  ExpiryPolicy get expiryPolicy => $_getN(15);
  @$pb.TagNumber(16)
  set expiryPolicy(ExpiryPolicy v) { setField(16, v); }
  @$pb.TagNumber(16)
  $core.bool hasExpiryPolicy() => $_has(15);
  @$pb.TagNumber(16)
  void clearExpiryPolicy() => clearField(16);

  @$pb.TagNumber(17)
  FreezePolicy get freezePolicy => $_getN(16);
  @$pb.TagNumber(17)
  set freezePolicy(FreezePolicy v) { setField(17, v); }
  @$pb.TagNumber(17)
  $core.bool hasFreezePolicy() => $_has(16);
  @$pb.TagNumber(17)
  void clearFreezePolicy() => clearField(17);

  @$pb.TagNumber(18)
  $core.String get freezeNoteRu => $_getSZ(17);
  @$pb.TagNumber(18)
  set freezeNoteRu($core.String v) { $_setString(17, v); }
  @$pb.TagNumber(18)
  $core.bool hasFreezeNoteRu() => $_has(17);
  @$pb.TagNumber(18)
  void clearFreezeNoteRu() => clearField(18);

  @$pb.TagNumber(19)
  $core.int get shelfDaysFridge => $_getIZ(18);
  @$pb.TagNumber(19)
  set shelfDaysFridge($core.int v) { $_setSignedInt32(18, v); }
  @$pb.TagNumber(19)
  $core.bool hasShelfDaysFridge() => $_has(18);
  @$pb.TagNumber(19)
  void clearShelfDaysFridge() => clearField(19);

  @$pb.TagNumber(20)
  $core.int get shelfDaysPantry => $_getIZ(19);
  @$pb.TagNumber(20)
  set shelfDaysPantry($core.int v) { $_setSignedInt32(19, v); }
  @$pb.TagNumber(20)
  $core.bool hasShelfDaysPantry() => $_has(19);
  @$pb.TagNumber(20)
  void clearShelfDaysPantry() => clearField(20);

  @$pb.TagNumber(21)
  $core.int get shelfDaysFreezer => $_getIZ(20);
  @$pb.TagNumber(21)
  set shelfDaysFreezer($core.int v) { $_setSignedInt32(20, v); }
  @$pb.TagNumber(21)
  $core.bool hasShelfDaysFreezer() => $_has(20);
  @$pb.TagNumber(21)
  void clearShelfDaysFreezer() => clearField(21);

  @$pb.TagNumber(22)
  $core.int get afterOpenHours => $_getIZ(21);
  @$pb.TagNumber(22)
  set afterOpenHours($core.int v) { $_setSignedInt32(21, v); }
  @$pb.TagNumber(22)
  $core.bool hasAfterOpenHours() => $_has(21);
  @$pb.TagNumber(22)
  void clearAfterOpenHours() => clearField(22);

  @$pb.TagNumber(23)
  $core.String get iconKey => $_getSZ(22);
  @$pb.TagNumber(23)
  set iconKey($core.String v) { $_setString(22, v); }
  @$pb.TagNumber(23)
  $core.bool hasIconKey() => $_has(22);
  @$pb.TagNumber(23)
  void clearIconKey() => clearField(23);

  @$pb.TagNumber(24)
  StorageZone get defaultZone => $_getN(23);
  @$pb.TagNumber(24)
  set defaultZone(StorageZone v) { setField(24, v); }
  @$pb.TagNumber(24)
  $core.bool hasDefaultZone() => $_has(23);
  @$pb.TagNumber(24)
  void clearDefaultZone() => clearField(24);

  @$pb.TagNumber(25)
  $core.String get source => $_getSZ(24);
  @$pb.TagNumber(25)
  set source($core.String v) { $_setString(24, v); }
  @$pb.TagNumber(25)
  $core.bool hasSource() => $_has(24);
  @$pb.TagNumber(25)
  void clearSource() => clearField(25);
}

class ResolveScanRequest extends $pb.GeneratedMessage {
  factory ResolveScanRequest({
    $core.String? rawCode,
    ScanCodeType? codeTypeHint,
    $core.String? expectedGtin,
  }) {
    final $result = create();
    if (rawCode != null) {
      $result.rawCode = rawCode;
    }
    if (codeTypeHint != null) {
      $result.codeTypeHint = codeTypeHint;
    }
    if (expectedGtin != null) {
      $result.expectedGtin = expectedGtin;
    }
    return $result;
  }
  ResolveScanRequest._() : super();
  factory ResolveScanRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ResolveScanRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ResolveScanRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'rawCode')
    ..e<ScanCodeType>(2, _omitFieldNames ? '' : 'codeTypeHint', $pb.PbFieldType.OE, defaultOrMaker: ScanCodeType.SCAN_CODE_TYPE_UNSPECIFIED, valueOf: ScanCodeType.valueOf, enumValues: ScanCodeType.values)
    ..aOS(3, _omitFieldNames ? '' : 'expectedGtin')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ResolveScanRequest clone() => ResolveScanRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ResolveScanRequest copyWith(void Function(ResolveScanRequest) updates) => super.copyWith((message) => updates(message as ResolveScanRequest)) as ResolveScanRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ResolveScanRequest create() => ResolveScanRequest._();
  ResolveScanRequest createEmptyInstance() => create();
  static $pb.PbList<ResolveScanRequest> createRepeated() => $pb.PbList<ResolveScanRequest>();
  @$core.pragma('dart2js:noInline')
  static ResolveScanRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ResolveScanRequest>(create);
  static ResolveScanRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get rawCode => $_getSZ(0);
  @$pb.TagNumber(1)
  set rawCode($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasRawCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearRawCode() => clearField(1);

  @$pb.TagNumber(2)
  ScanCodeType get codeTypeHint => $_getN(1);
  @$pb.TagNumber(2)
  set codeTypeHint(ScanCodeType v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasCodeTypeHint() => $_has(1);
  @$pb.TagNumber(2)
  void clearCodeTypeHint() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get expectedGtin => $_getSZ(2);
  @$pb.TagNumber(3)
  set expectedGtin($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasExpectedGtin() => $_has(2);
  @$pb.TagNumber(3)
  void clearExpectedGtin() => clearField(3);
}

class ResolveScanResponse extends $pb.GeneratedMessage {
  factory ResolveScanResponse({
    ScanCodeType? detectedType,
    $core.bool? foundInCatalog,
    CatalogProduct? product,
    $core.bool? needsChestnyZnak,
    $core.bool? chestnyZnakVerified,
    $core.String? extractedGtin,
    $core.String? serialCode,
    $core.int? weightGrams,
    $core.String? weightedPluPrefix,
    $core.bool? needsManualExpiry,
    $fixnum.Int64? suggestedExpiresAtUnix,
    $core.String? expirySource,
    StorageZone? suggestedZone,
    $core.String? warningMessage,
  }) {
    final $result = create();
    if (detectedType != null) {
      $result.detectedType = detectedType;
    }
    if (foundInCatalog != null) {
      $result.foundInCatalog = foundInCatalog;
    }
    if (product != null) {
      $result.product = product;
    }
    if (needsChestnyZnak != null) {
      $result.needsChestnyZnak = needsChestnyZnak;
    }
    if (chestnyZnakVerified != null) {
      $result.chestnyZnakVerified = chestnyZnakVerified;
    }
    if (extractedGtin != null) {
      $result.extractedGtin = extractedGtin;
    }
    if (serialCode != null) {
      $result.serialCode = serialCode;
    }
    if (weightGrams != null) {
      $result.weightGrams = weightGrams;
    }
    if (weightedPluPrefix != null) {
      $result.weightedPluPrefix = weightedPluPrefix;
    }
    if (needsManualExpiry != null) {
      $result.needsManualExpiry = needsManualExpiry;
    }
    if (suggestedExpiresAtUnix != null) {
      $result.suggestedExpiresAtUnix = suggestedExpiresAtUnix;
    }
    if (expirySource != null) {
      $result.expirySource = expirySource;
    }
    if (suggestedZone != null) {
      $result.suggestedZone = suggestedZone;
    }
    if (warningMessage != null) {
      $result.warningMessage = warningMessage;
    }
    return $result;
  }
  ResolveScanResponse._() : super();
  factory ResolveScanResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ResolveScanResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ResolveScanResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..e<ScanCodeType>(1, _omitFieldNames ? '' : 'detectedType', $pb.PbFieldType.OE, defaultOrMaker: ScanCodeType.SCAN_CODE_TYPE_UNSPECIFIED, valueOf: ScanCodeType.valueOf, enumValues: ScanCodeType.values)
    ..aOB(2, _omitFieldNames ? '' : 'foundInCatalog')
    ..aOM<CatalogProduct>(3, _omitFieldNames ? '' : 'product', subBuilder: CatalogProduct.create)
    ..aOB(4, _omitFieldNames ? '' : 'needsChestnyZnak')
    ..aOB(5, _omitFieldNames ? '' : 'chestnyZnakVerified')
    ..aOS(6, _omitFieldNames ? '' : 'extractedGtin')
    ..aOS(7, _omitFieldNames ? '' : 'serialCode')
    ..a<$core.int>(8, _omitFieldNames ? '' : 'weightGrams', $pb.PbFieldType.O3)
    ..aOS(9, _omitFieldNames ? '' : 'weightedPluPrefix')
    ..aOB(10, _omitFieldNames ? '' : 'needsManualExpiry')
    ..aInt64(11, _omitFieldNames ? '' : 'suggestedExpiresAtUnix')
    ..aOS(12, _omitFieldNames ? '' : 'expirySource')
    ..e<StorageZone>(13, _omitFieldNames ? '' : 'suggestedZone', $pb.PbFieldType.OE, defaultOrMaker: StorageZone.STORAGE_ZONE_UNSPECIFIED, valueOf: StorageZone.valueOf, enumValues: StorageZone.values)
    ..aOS(14, _omitFieldNames ? '' : 'warningMessage')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ResolveScanResponse clone() => ResolveScanResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ResolveScanResponse copyWith(void Function(ResolveScanResponse) updates) => super.copyWith((message) => updates(message as ResolveScanResponse)) as ResolveScanResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ResolveScanResponse create() => ResolveScanResponse._();
  ResolveScanResponse createEmptyInstance() => create();
  static $pb.PbList<ResolveScanResponse> createRepeated() => $pb.PbList<ResolveScanResponse>();
  @$core.pragma('dart2js:noInline')
  static ResolveScanResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ResolveScanResponse>(create);
  static ResolveScanResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ScanCodeType get detectedType => $_getN(0);
  @$pb.TagNumber(1)
  set detectedType(ScanCodeType v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasDetectedType() => $_has(0);
  @$pb.TagNumber(1)
  void clearDetectedType() => clearField(1);

  @$pb.TagNumber(2)
  $core.bool get foundInCatalog => $_getBF(1);
  @$pb.TagNumber(2)
  set foundInCatalog($core.bool v) { $_setBool(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasFoundInCatalog() => $_has(1);
  @$pb.TagNumber(2)
  void clearFoundInCatalog() => clearField(2);

  @$pb.TagNumber(3)
  CatalogProduct get product => $_getN(2);
  @$pb.TagNumber(3)
  set product(CatalogProduct v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasProduct() => $_has(2);
  @$pb.TagNumber(3)
  void clearProduct() => clearField(3);
  @$pb.TagNumber(3)
  CatalogProduct ensureProduct() => $_ensure(2);

  /// Chestny Znak control
  @$pb.TagNumber(4)
  $core.bool get needsChestnyZnak => $_getBF(3);
  @$pb.TagNumber(4)
  set needsChestnyZnak($core.bool v) { $_setBool(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasNeedsChestnyZnak() => $_has(3);
  @$pb.TagNumber(4)
  void clearNeedsChestnyZnak() => clearField(4);

  @$pb.TagNumber(5)
  $core.bool get chestnyZnakVerified => $_getBF(4);
  @$pb.TagNumber(5)
  set chestnyZnakVerified($core.bool v) { $_setBool(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasChestnyZnakVerified() => $_has(4);
  @$pb.TagNumber(5)
  void clearChestnyZnakVerified() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get extractedGtin => $_getSZ(5);
  @$pb.TagNumber(6)
  set extractedGtin($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasExtractedGtin() => $_has(5);
  @$pb.TagNumber(6)
  void clearExtractedGtin() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get serialCode => $_getSZ(6);
  @$pb.TagNumber(7)
  set serialCode($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasSerialCode() => $_has(6);
  @$pb.TagNumber(7)
  void clearSerialCode() => clearField(7);

  @$pb.TagNumber(8)
  $core.int get weightGrams => $_getIZ(7);
  @$pb.TagNumber(8)
  set weightGrams($core.int v) { $_setSignedInt32(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasWeightGrams() => $_has(7);
  @$pb.TagNumber(8)
  void clearWeightGrams() => clearField(8);

  @$pb.TagNumber(9)
  $core.String get weightedPluPrefix => $_getSZ(8);
  @$pb.TagNumber(9)
  set weightedPluPrefix($core.String v) { $_setString(8, v); }
  @$pb.TagNumber(9)
  $core.bool hasWeightedPluPrefix() => $_has(8);
  @$pb.TagNumber(9)
  void clearWeightedPluPrefix() => clearField(9);

  /// Expiry calculation
  @$pb.TagNumber(10)
  $core.bool get needsManualExpiry => $_getBF(9);
  @$pb.TagNumber(10)
  set needsManualExpiry($core.bool v) { $_setBool(9, v); }
  @$pb.TagNumber(10)
  $core.bool hasNeedsManualExpiry() => $_has(9);
  @$pb.TagNumber(10)
  void clearNeedsManualExpiry() => clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get suggestedExpiresAtUnix => $_getI64(10);
  @$pb.TagNumber(11)
  set suggestedExpiresAtUnix($fixnum.Int64 v) { $_setInt64(10, v); }
  @$pb.TagNumber(11)
  $core.bool hasSuggestedExpiresAtUnix() => $_has(10);
  @$pb.TagNumber(11)
  void clearSuggestedExpiresAtUnix() => clearField(11);

  @$pb.TagNumber(12)
  $core.String get expirySource => $_getSZ(11);
  @$pb.TagNumber(12)
  set expirySource($core.String v) { $_setString(11, v); }
  @$pb.TagNumber(12)
  $core.bool hasExpirySource() => $_has(11);
  @$pb.TagNumber(12)
  void clearExpirySource() => clearField(12);

  @$pb.TagNumber(13)
  StorageZone get suggestedZone => $_getN(12);
  @$pb.TagNumber(13)
  set suggestedZone(StorageZone v) { setField(13, v); }
  @$pb.TagNumber(13)
  $core.bool hasSuggestedZone() => $_has(12);
  @$pb.TagNumber(13)
  void clearSuggestedZone() => clearField(13);

  @$pb.TagNumber(14)
  $core.String get warningMessage => $_getSZ(13);
  @$pb.TagNumber(14)
  set warningMessage($core.String v) { $_setString(13, v); }
  @$pb.TagNumber(14)
  $core.bool hasWarningMessage() => $_has(13);
  @$pb.TagNumber(14)
  void clearWarningMessage() => clearField(14);
}

class BindWeightedCodeRequest extends $pb.GeneratedMessage {
  factory BindWeightedCodeRequest({
    $core.String? pluPrefix,
    $core.String? productId,
    $core.String? storeHint,
  }) {
    final $result = create();
    if (pluPrefix != null) {
      $result.pluPrefix = pluPrefix;
    }
    if (productId != null) {
      $result.productId = productId;
    }
    if (storeHint != null) {
      $result.storeHint = storeHint;
    }
    return $result;
  }
  BindWeightedCodeRequest._() : super();
  factory BindWeightedCodeRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory BindWeightedCodeRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'BindWeightedCodeRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'pluPrefix')
    ..aOS(2, _omitFieldNames ? '' : 'productId')
    ..aOS(3, _omitFieldNames ? '' : 'storeHint')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  BindWeightedCodeRequest clone() => BindWeightedCodeRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  BindWeightedCodeRequest copyWith(void Function(BindWeightedCodeRequest) updates) => super.copyWith((message) => updates(message as BindWeightedCodeRequest)) as BindWeightedCodeRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BindWeightedCodeRequest create() => BindWeightedCodeRequest._();
  BindWeightedCodeRequest createEmptyInstance() => create();
  static $pb.PbList<BindWeightedCodeRequest> createRepeated() => $pb.PbList<BindWeightedCodeRequest>();
  @$core.pragma('dart2js:noInline')
  static BindWeightedCodeRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BindWeightedCodeRequest>(create);
  static BindWeightedCodeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluPrefix => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluPrefix($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasPluPrefix() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluPrefix() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get productId => $_getSZ(1);
  @$pb.TagNumber(2)
  set productId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasProductId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProductId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get storeHint => $_getSZ(2);
  @$pb.TagNumber(3)
  set storeHint($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasStoreHint() => $_has(2);
  @$pb.TagNumber(3)
  void clearStoreHint() => clearField(3);
}

class SearchCatalogRequest extends $pb.GeneratedMessage {
  factory SearchCatalogRequest({
    $core.String? query,
    $core.bool? weightedOnly,
    $core.int? limit,
  }) {
    final $result = create();
    if (query != null) {
      $result.query = query;
    }
    if (weightedOnly != null) {
      $result.weightedOnly = weightedOnly;
    }
    if (limit != null) {
      $result.limit = limit;
    }
    return $result;
  }
  SearchCatalogRequest._() : super();
  factory SearchCatalogRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SearchCatalogRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SearchCatalogRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'query')
    ..aOB(2, _omitFieldNames ? '' : 'weightedOnly')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'limit', $pb.PbFieldType.O3)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SearchCatalogRequest clone() => SearchCatalogRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SearchCatalogRequest copyWith(void Function(SearchCatalogRequest) updates) => super.copyWith((message) => updates(message as SearchCatalogRequest)) as SearchCatalogRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SearchCatalogRequest create() => SearchCatalogRequest._();
  SearchCatalogRequest createEmptyInstance() => create();
  static $pb.PbList<SearchCatalogRequest> createRepeated() => $pb.PbList<SearchCatalogRequest>();
  @$core.pragma('dart2js:noInline')
  static SearchCatalogRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SearchCatalogRequest>(create);
  static SearchCatalogRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get query => $_getSZ(0);
  @$pb.TagNumber(1)
  set query($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasQuery() => $_has(0);
  @$pb.TagNumber(1)
  void clearQuery() => clearField(1);

  @$pb.TagNumber(2)
  $core.bool get weightedOnly => $_getBF(1);
  @$pb.TagNumber(2)
  set weightedOnly($core.bool v) { $_setBool(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasWeightedOnly() => $_has(1);
  @$pb.TagNumber(2)
  void clearWeightedOnly() => clearField(2);

  @$pb.TagNumber(3)
  $core.int get limit => $_getIZ(2);
  @$pb.TagNumber(3)
  set limit($core.int v) { $_setSignedInt32(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasLimit() => $_has(2);
  @$pb.TagNumber(3)
  void clearLimit() => clearField(3);
}

class SearchCatalogResponse extends $pb.GeneratedMessage {
  factory SearchCatalogResponse({
    $core.Iterable<CatalogProduct>? products,
  }) {
    final $result = create();
    if (products != null) {
      $result.products.addAll(products);
    }
    return $result;
  }
  SearchCatalogResponse._() : super();
  factory SearchCatalogResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SearchCatalogResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SearchCatalogResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..pc<CatalogProduct>(1, _omitFieldNames ? '' : 'products', $pb.PbFieldType.PM, subBuilder: CatalogProduct.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SearchCatalogResponse clone() => SearchCatalogResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SearchCatalogResponse copyWith(void Function(SearchCatalogResponse) updates) => super.copyWith((message) => updates(message as SearchCatalogResponse)) as SearchCatalogResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SearchCatalogResponse create() => SearchCatalogResponse._();
  SearchCatalogResponse createEmptyInstance() => create();
  static $pb.PbList<SearchCatalogResponse> createRepeated() => $pb.PbList<SearchCatalogResponse>();
  @$core.pragma('dart2js:noInline')
  static SearchCatalogResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SearchCatalogResponse>(create);
  static SearchCatalogResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<CatalogProduct> get products => $_getList(0);
}

class UpsertCatalogProductRequest extends $pb.GeneratedMessage {
  factory UpsertCatalogProductRequest({
    $core.String? gtin,
    $core.bool? isWeighted,
    $core.String? title,
    $core.String? variety,
    $core.String? brand,
    $core.String? categoryId,
    $core.int? customAfterOpenHours,
    $core.double? kcal100g,
    $core.double? proteins100g,
    $core.double? fats100g,
    $core.double? carbs100g,
  }) {
    final $result = create();
    if (gtin != null) {
      $result.gtin = gtin;
    }
    if (isWeighted != null) {
      $result.isWeighted = isWeighted;
    }
    if (title != null) {
      $result.title = title;
    }
    if (variety != null) {
      $result.variety = variety;
    }
    if (brand != null) {
      $result.brand = brand;
    }
    if (categoryId != null) {
      $result.categoryId = categoryId;
    }
    if (customAfterOpenHours != null) {
      $result.customAfterOpenHours = customAfterOpenHours;
    }
    if (kcal100g != null) {
      $result.kcal100g = kcal100g;
    }
    if (proteins100g != null) {
      $result.proteins100g = proteins100g;
    }
    if (fats100g != null) {
      $result.fats100g = fats100g;
    }
    if (carbs100g != null) {
      $result.carbs100g = carbs100g;
    }
    return $result;
  }
  UpsertCatalogProductRequest._() : super();
  factory UpsertCatalogProductRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UpsertCatalogProductRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UpsertCatalogProductRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'gtin')
    ..aOB(2, _omitFieldNames ? '' : 'isWeighted')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'variety')
    ..aOS(5, _omitFieldNames ? '' : 'brand')
    ..aOS(6, _omitFieldNames ? '' : 'categoryId')
    ..a<$core.int>(7, _omitFieldNames ? '' : 'customAfterOpenHours', $pb.PbFieldType.O3)
    ..a<$core.double>(8, _omitFieldNames ? '' : 'kcal100g', $pb.PbFieldType.OD, protoName: 'kcal_100g')
    ..a<$core.double>(9, _omitFieldNames ? '' : 'proteins100g', $pb.PbFieldType.OD, protoName: 'proteins_100g')
    ..a<$core.double>(10, _omitFieldNames ? '' : 'fats100g', $pb.PbFieldType.OD, protoName: 'fats_100g')
    ..a<$core.double>(11, _omitFieldNames ? '' : 'carbs100g', $pb.PbFieldType.OD, protoName: 'carbs_100g')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UpsertCatalogProductRequest clone() => UpsertCatalogProductRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UpsertCatalogProductRequest copyWith(void Function(UpsertCatalogProductRequest) updates) => super.copyWith((message) => updates(message as UpsertCatalogProductRequest)) as UpsertCatalogProductRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpsertCatalogProductRequest create() => UpsertCatalogProductRequest._();
  UpsertCatalogProductRequest createEmptyInstance() => create();
  static $pb.PbList<UpsertCatalogProductRequest> createRepeated() => $pb.PbList<UpsertCatalogProductRequest>();
  @$core.pragma('dart2js:noInline')
  static UpsertCatalogProductRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpsertCatalogProductRequest>(create);
  static UpsertCatalogProductRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get gtin => $_getSZ(0);
  @$pb.TagNumber(1)
  set gtin($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasGtin() => $_has(0);
  @$pb.TagNumber(1)
  void clearGtin() => clearField(1);

  @$pb.TagNumber(2)
  $core.bool get isWeighted => $_getBF(1);
  @$pb.TagNumber(2)
  set isWeighted($core.bool v) { $_setBool(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasIsWeighted() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsWeighted() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get variety => $_getSZ(3);
  @$pb.TagNumber(4)
  set variety($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasVariety() => $_has(3);
  @$pb.TagNumber(4)
  void clearVariety() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get brand => $_getSZ(4);
  @$pb.TagNumber(5)
  set brand($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasBrand() => $_has(4);
  @$pb.TagNumber(5)
  void clearBrand() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get categoryId => $_getSZ(5);
  @$pb.TagNumber(6)
  set categoryId($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasCategoryId() => $_has(5);
  @$pb.TagNumber(6)
  void clearCategoryId() => clearField(6);

  @$pb.TagNumber(7)
  $core.int get customAfterOpenHours => $_getIZ(6);
  @$pb.TagNumber(7)
  set customAfterOpenHours($core.int v) { $_setSignedInt32(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasCustomAfterOpenHours() => $_has(6);
  @$pb.TagNumber(7)
  void clearCustomAfterOpenHours() => clearField(7);

  @$pb.TagNumber(8)
  $core.double get kcal100g => $_getN(7);
  @$pb.TagNumber(8)
  set kcal100g($core.double v) { $_setDouble(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasKcal100g() => $_has(7);
  @$pb.TagNumber(8)
  void clearKcal100g() => clearField(8);

  @$pb.TagNumber(9)
  $core.double get proteins100g => $_getN(8);
  @$pb.TagNumber(9)
  set proteins100g($core.double v) { $_setDouble(8, v); }
  @$pb.TagNumber(9)
  $core.bool hasProteins100g() => $_has(8);
  @$pb.TagNumber(9)
  void clearProteins100g() => clearField(9);

  @$pb.TagNumber(10)
  $core.double get fats100g => $_getN(9);
  @$pb.TagNumber(10)
  set fats100g($core.double v) { $_setDouble(9, v); }
  @$pb.TagNumber(10)
  $core.bool hasFats100g() => $_has(9);
  @$pb.TagNumber(10)
  void clearFats100g() => clearField(10);

  @$pb.TagNumber(11)
  $core.double get carbs100g => $_getN(10);
  @$pb.TagNumber(11)
  set carbs100g($core.double v) { $_setDouble(10, v); }
  @$pb.TagNumber(11)
  $core.bool hasCarbs100g() => $_has(10);
  @$pb.TagNumber(11)
  void clearCarbs100g() => clearField(11);
}

class ListCategoriesRequest extends $pb.GeneratedMessage {
  factory ListCategoriesRequest() => create();
  ListCategoriesRequest._() : super();
  factory ListCategoriesRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ListCategoriesRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListCategoriesRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ListCategoriesRequest clone() => ListCategoriesRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ListCategoriesRequest copyWith(void Function(ListCategoriesRequest) updates) => super.copyWith((message) => updates(message as ListCategoriesRequest)) as ListCategoriesRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListCategoriesRequest create() => ListCategoriesRequest._();
  ListCategoriesRequest createEmptyInstance() => create();
  static $pb.PbList<ListCategoriesRequest> createRepeated() => $pb.PbList<ListCategoriesRequest>();
  @$core.pragma('dart2js:noInline')
  static ListCategoriesRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListCategoriesRequest>(create);
  static ListCategoriesRequest? _defaultInstance;
}

class ListCategoriesResponse extends $pb.GeneratedMessage {
  factory ListCategoriesResponse({
    $core.Iterable<Category>? categories,
  }) {
    final $result = create();
    if (categories != null) {
      $result.categories.addAll(categories);
    }
    return $result;
  }
  ListCategoriesResponse._() : super();
  factory ListCategoriesResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ListCategoriesResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListCategoriesResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..pc<Category>(1, _omitFieldNames ? '' : 'categories', $pb.PbFieldType.PM, subBuilder: Category.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ListCategoriesResponse clone() => ListCategoriesResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ListCategoriesResponse copyWith(void Function(ListCategoriesResponse) updates) => super.copyWith((message) => updates(message as ListCategoriesResponse)) as ListCategoriesResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListCategoriesResponse create() => ListCategoriesResponse._();
  ListCategoriesResponse createEmptyInstance() => create();
  static $pb.PbList<ListCategoriesResponse> createRepeated() => $pb.PbList<ListCategoriesResponse>();
  @$core.pragma('dart2js:noInline')
  static ListCategoriesResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListCategoriesResponse>(create);
  static ListCategoriesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<Category> get categories => $_getList(0);
}

class InventoryUnit extends $pb.GeneratedMessage {
  factory InventoryUnit({
    $core.String? id,
    $core.String? productId,
    CatalogProduct? product,
    StorageZone? storageZone,
    $core.int? weightGrams,
    $core.String? quantityLabel,
    $core.String? serialCode,
    $core.bool? hasChestnyZnak,
    $fixnum.Int64? addedAtUnix,
    $fixnum.Int64? sealedExpiresAtUnix,
    $core.bool? isOpened,
    $fixnum.Int64? openedAtUnix,
    $core.int? afterOpenHours,
    $fixnum.Int64? effectiveExpiresAtUnix,
    UnitStatus? status,
    $fixnum.Int64? closedAtUnix,
    $fixnum.Int64? updatedAtUnix,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (productId != null) {
      $result.productId = productId;
    }
    if (product != null) {
      $result.product = product;
    }
    if (storageZone != null) {
      $result.storageZone = storageZone;
    }
    if (weightGrams != null) {
      $result.weightGrams = weightGrams;
    }
    if (quantityLabel != null) {
      $result.quantityLabel = quantityLabel;
    }
    if (serialCode != null) {
      $result.serialCode = serialCode;
    }
    if (hasChestnyZnak != null) {
      $result.hasChestnyZnak = hasChestnyZnak;
    }
    if (addedAtUnix != null) {
      $result.addedAtUnix = addedAtUnix;
    }
    if (sealedExpiresAtUnix != null) {
      $result.sealedExpiresAtUnix = sealedExpiresAtUnix;
    }
    if (isOpened != null) {
      $result.isOpened = isOpened;
    }
    if (openedAtUnix != null) {
      $result.openedAtUnix = openedAtUnix;
    }
    if (afterOpenHours != null) {
      $result.afterOpenHours = afterOpenHours;
    }
    if (effectiveExpiresAtUnix != null) {
      $result.effectiveExpiresAtUnix = effectiveExpiresAtUnix;
    }
    if (status != null) {
      $result.status = status;
    }
    if (closedAtUnix != null) {
      $result.closedAtUnix = closedAtUnix;
    }
    if (updatedAtUnix != null) {
      $result.updatedAtUnix = updatedAtUnix;
    }
    return $result;
  }
  InventoryUnit._() : super();
  factory InventoryUnit.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory InventoryUnit.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'InventoryUnit', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'productId')
    ..aOM<CatalogProduct>(3, _omitFieldNames ? '' : 'product', subBuilder: CatalogProduct.create)
    ..e<StorageZone>(4, _omitFieldNames ? '' : 'storageZone', $pb.PbFieldType.OE, defaultOrMaker: StorageZone.STORAGE_ZONE_UNSPECIFIED, valueOf: StorageZone.valueOf, enumValues: StorageZone.values)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'weightGrams', $pb.PbFieldType.O3)
    ..aOS(6, _omitFieldNames ? '' : 'quantityLabel')
    ..aOS(7, _omitFieldNames ? '' : 'serialCode')
    ..aOB(8, _omitFieldNames ? '' : 'hasChestnyZnak')
    ..aInt64(9, _omitFieldNames ? '' : 'addedAtUnix')
    ..aInt64(10, _omitFieldNames ? '' : 'sealedExpiresAtUnix')
    ..aOB(11, _omitFieldNames ? '' : 'isOpened')
    ..aInt64(12, _omitFieldNames ? '' : 'openedAtUnix')
    ..a<$core.int>(13, _omitFieldNames ? '' : 'afterOpenHours', $pb.PbFieldType.O3)
    ..aInt64(14, _omitFieldNames ? '' : 'effectiveExpiresAtUnix')
    ..e<UnitStatus>(15, _omitFieldNames ? '' : 'status', $pb.PbFieldType.OE, defaultOrMaker: UnitStatus.UNIT_STATUS_UNSPECIFIED, valueOf: UnitStatus.valueOf, enumValues: UnitStatus.values)
    ..aInt64(16, _omitFieldNames ? '' : 'closedAtUnix')
    ..aInt64(17, _omitFieldNames ? '' : 'updatedAtUnix')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  InventoryUnit clone() => InventoryUnit()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  InventoryUnit copyWith(void Function(InventoryUnit) updates) => super.copyWith((message) => updates(message as InventoryUnit)) as InventoryUnit;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static InventoryUnit create() => InventoryUnit._();
  InventoryUnit createEmptyInstance() => create();
  static $pb.PbList<InventoryUnit> createRepeated() => $pb.PbList<InventoryUnit>();
  @$core.pragma('dart2js:noInline')
  static InventoryUnit getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<InventoryUnit>(create);
  static InventoryUnit? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get productId => $_getSZ(1);
  @$pb.TagNumber(2)
  set productId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasProductId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProductId() => clearField(2);

  @$pb.TagNumber(3)
  CatalogProduct get product => $_getN(2);
  @$pb.TagNumber(3)
  set product(CatalogProduct v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasProduct() => $_has(2);
  @$pb.TagNumber(3)
  void clearProduct() => clearField(3);
  @$pb.TagNumber(3)
  CatalogProduct ensureProduct() => $_ensure(2);

  @$pb.TagNumber(4)
  StorageZone get storageZone => $_getN(3);
  @$pb.TagNumber(4)
  set storageZone(StorageZone v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasStorageZone() => $_has(3);
  @$pb.TagNumber(4)
  void clearStorageZone() => clearField(4);

  @$pb.TagNumber(5)
  $core.int get weightGrams => $_getIZ(4);
  @$pb.TagNumber(5)
  set weightGrams($core.int v) { $_setSignedInt32(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasWeightGrams() => $_has(4);
  @$pb.TagNumber(5)
  void clearWeightGrams() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get quantityLabel => $_getSZ(5);
  @$pb.TagNumber(6)
  set quantityLabel($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasQuantityLabel() => $_has(5);
  @$pb.TagNumber(6)
  void clearQuantityLabel() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get serialCode => $_getSZ(6);
  @$pb.TagNumber(7)
  set serialCode($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasSerialCode() => $_has(6);
  @$pb.TagNumber(7)
  void clearSerialCode() => clearField(7);

  @$pb.TagNumber(8)
  $core.bool get hasChestnyZnak => $_getBF(7);
  @$pb.TagNumber(8)
  set hasChestnyZnak($core.bool v) { $_setBool(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasHasChestnyZnak() => $_has(7);
  @$pb.TagNumber(8)
  void clearHasChestnyZnak() => clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get addedAtUnix => $_getI64(8);
  @$pb.TagNumber(9)
  set addedAtUnix($fixnum.Int64 v) { $_setInt64(8, v); }
  @$pb.TagNumber(9)
  $core.bool hasAddedAtUnix() => $_has(8);
  @$pb.TagNumber(9)
  void clearAddedAtUnix() => clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get sealedExpiresAtUnix => $_getI64(9);
  @$pb.TagNumber(10)
  set sealedExpiresAtUnix($fixnum.Int64 v) { $_setInt64(9, v); }
  @$pb.TagNumber(10)
  $core.bool hasSealedExpiresAtUnix() => $_has(9);
  @$pb.TagNumber(10)
  void clearSealedExpiresAtUnix() => clearField(10);

  @$pb.TagNumber(11)
  $core.bool get isOpened => $_getBF(10);
  @$pb.TagNumber(11)
  set isOpened($core.bool v) { $_setBool(10, v); }
  @$pb.TagNumber(11)
  $core.bool hasIsOpened() => $_has(10);
  @$pb.TagNumber(11)
  void clearIsOpened() => clearField(11);

  @$pb.TagNumber(12)
  $fixnum.Int64 get openedAtUnix => $_getI64(11);
  @$pb.TagNumber(12)
  set openedAtUnix($fixnum.Int64 v) { $_setInt64(11, v); }
  @$pb.TagNumber(12)
  $core.bool hasOpenedAtUnix() => $_has(11);
  @$pb.TagNumber(12)
  void clearOpenedAtUnix() => clearField(12);

  @$pb.TagNumber(13)
  $core.int get afterOpenHours => $_getIZ(12);
  @$pb.TagNumber(13)
  set afterOpenHours($core.int v) { $_setSignedInt32(12, v); }
  @$pb.TagNumber(13)
  $core.bool hasAfterOpenHours() => $_has(12);
  @$pb.TagNumber(13)
  void clearAfterOpenHours() => clearField(13);

  @$pb.TagNumber(14)
  $fixnum.Int64 get effectiveExpiresAtUnix => $_getI64(13);
  @$pb.TagNumber(14)
  set effectiveExpiresAtUnix($fixnum.Int64 v) { $_setInt64(13, v); }
  @$pb.TagNumber(14)
  $core.bool hasEffectiveExpiresAtUnix() => $_has(13);
  @$pb.TagNumber(14)
  void clearEffectiveExpiresAtUnix() => clearField(14);

  @$pb.TagNumber(15)
  UnitStatus get status => $_getN(14);
  @$pb.TagNumber(15)
  set status(UnitStatus v) { setField(15, v); }
  @$pb.TagNumber(15)
  $core.bool hasStatus() => $_has(14);
  @$pb.TagNumber(15)
  void clearStatus() => clearField(15);

  @$pb.TagNumber(16)
  $fixnum.Int64 get closedAtUnix => $_getI64(15);
  @$pb.TagNumber(16)
  set closedAtUnix($fixnum.Int64 v) { $_setInt64(15, v); }
  @$pb.TagNumber(16)
  $core.bool hasClosedAtUnix() => $_has(15);
  @$pb.TagNumber(16)
  void clearClosedAtUnix() => clearField(16);

  @$pb.TagNumber(17)
  $fixnum.Int64 get updatedAtUnix => $_getI64(16);
  @$pb.TagNumber(17)
  set updatedAtUnix($fixnum.Int64 v) { $_setInt64(16, v); }
  @$pb.TagNumber(17)
  $core.bool hasUpdatedAtUnix() => $_has(16);
  @$pb.TagNumber(17)
  void clearUpdatedAtUnix() => clearField(17);
}

class AddUnitInput extends $pb.GeneratedMessage {
  factory AddUnitInput({
    $core.String? clientUnitId,
    $core.String? productId,
    StorageZone? storageZone,
    $core.int? weightGrams,
    $core.String? quantityLabel,
    $core.String? serialCode,
    $core.bool? hasChestnyZnak,
    $fixnum.Int64? sealedExpiresAtUnix,
    $core.int? afterOpenHours,
  }) {
    final $result = create();
    if (clientUnitId != null) {
      $result.clientUnitId = clientUnitId;
    }
    if (productId != null) {
      $result.productId = productId;
    }
    if (storageZone != null) {
      $result.storageZone = storageZone;
    }
    if (weightGrams != null) {
      $result.weightGrams = weightGrams;
    }
    if (quantityLabel != null) {
      $result.quantityLabel = quantityLabel;
    }
    if (serialCode != null) {
      $result.serialCode = serialCode;
    }
    if (hasChestnyZnak != null) {
      $result.hasChestnyZnak = hasChestnyZnak;
    }
    if (sealedExpiresAtUnix != null) {
      $result.sealedExpiresAtUnix = sealedExpiresAtUnix;
    }
    if (afterOpenHours != null) {
      $result.afterOpenHours = afterOpenHours;
    }
    return $result;
  }
  AddUnitInput._() : super();
  factory AddUnitInput.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AddUnitInput.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AddUnitInput', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'clientUnitId')
    ..aOS(2, _omitFieldNames ? '' : 'productId')
    ..e<StorageZone>(3, _omitFieldNames ? '' : 'storageZone', $pb.PbFieldType.OE, defaultOrMaker: StorageZone.STORAGE_ZONE_UNSPECIFIED, valueOf: StorageZone.valueOf, enumValues: StorageZone.values)
    ..a<$core.int>(4, _omitFieldNames ? '' : 'weightGrams', $pb.PbFieldType.O3)
    ..aOS(5, _omitFieldNames ? '' : 'quantityLabel')
    ..aOS(6, _omitFieldNames ? '' : 'serialCode')
    ..aOB(7, _omitFieldNames ? '' : 'hasChestnyZnak')
    ..aInt64(8, _omitFieldNames ? '' : 'sealedExpiresAtUnix')
    ..a<$core.int>(9, _omitFieldNames ? '' : 'afterOpenHours', $pb.PbFieldType.O3)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AddUnitInput clone() => AddUnitInput()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AddUnitInput copyWith(void Function(AddUnitInput) updates) => super.copyWith((message) => updates(message as AddUnitInput)) as AddUnitInput;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AddUnitInput create() => AddUnitInput._();
  AddUnitInput createEmptyInstance() => create();
  static $pb.PbList<AddUnitInput> createRepeated() => $pb.PbList<AddUnitInput>();
  @$core.pragma('dart2js:noInline')
  static AddUnitInput getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AddUnitInput>(create);
  static AddUnitInput? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get clientUnitId => $_getSZ(0);
  @$pb.TagNumber(1)
  set clientUnitId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasClientUnitId() => $_has(0);
  @$pb.TagNumber(1)
  void clearClientUnitId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get productId => $_getSZ(1);
  @$pb.TagNumber(2)
  set productId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasProductId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProductId() => clearField(2);

  @$pb.TagNumber(3)
  StorageZone get storageZone => $_getN(2);
  @$pb.TagNumber(3)
  set storageZone(StorageZone v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasStorageZone() => $_has(2);
  @$pb.TagNumber(3)
  void clearStorageZone() => clearField(3);

  @$pb.TagNumber(4)
  $core.int get weightGrams => $_getIZ(3);
  @$pb.TagNumber(4)
  set weightGrams($core.int v) { $_setSignedInt32(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasWeightGrams() => $_has(3);
  @$pb.TagNumber(4)
  void clearWeightGrams() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get quantityLabel => $_getSZ(4);
  @$pb.TagNumber(5)
  set quantityLabel($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasQuantityLabel() => $_has(4);
  @$pb.TagNumber(5)
  void clearQuantityLabel() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get serialCode => $_getSZ(5);
  @$pb.TagNumber(6)
  set serialCode($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasSerialCode() => $_has(5);
  @$pb.TagNumber(6)
  void clearSerialCode() => clearField(6);

  @$pb.TagNumber(7)
  $core.bool get hasChestnyZnak => $_getBF(6);
  @$pb.TagNumber(7)
  set hasChestnyZnak($core.bool v) { $_setBool(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasHasChestnyZnak() => $_has(6);
  @$pb.TagNumber(7)
  void clearHasChestnyZnak() => clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get sealedExpiresAtUnix => $_getI64(7);
  @$pb.TagNumber(8)
  set sealedExpiresAtUnix($fixnum.Int64 v) { $_setInt64(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasSealedExpiresAtUnix() => $_has(7);
  @$pb.TagNumber(8)
  void clearSealedExpiresAtUnix() => clearField(8);

  @$pb.TagNumber(9)
  $core.int get afterOpenHours => $_getIZ(8);
  @$pb.TagNumber(9)
  set afterOpenHours($core.int v) { $_setSignedInt32(8, v); }
  @$pb.TagNumber(9)
  $core.bool hasAfterOpenHours() => $_has(8);
  @$pb.TagNumber(9)
  void clearAfterOpenHours() => clearField(9);
}

class AddUnitsRequest extends $pb.GeneratedMessage {
  factory AddUnitsRequest({
    $core.Iterable<AddUnitInput>? units,
  }) {
    final $result = create();
    if (units != null) {
      $result.units.addAll(units);
    }
    return $result;
  }
  AddUnitsRequest._() : super();
  factory AddUnitsRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AddUnitsRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AddUnitsRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..pc<AddUnitInput>(1, _omitFieldNames ? '' : 'units', $pb.PbFieldType.PM, subBuilder: AddUnitInput.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AddUnitsRequest clone() => AddUnitsRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AddUnitsRequest copyWith(void Function(AddUnitsRequest) updates) => super.copyWith((message) => updates(message as AddUnitsRequest)) as AddUnitsRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AddUnitsRequest create() => AddUnitsRequest._();
  AddUnitsRequest createEmptyInstance() => create();
  static $pb.PbList<AddUnitsRequest> createRepeated() => $pb.PbList<AddUnitsRequest>();
  @$core.pragma('dart2js:noInline')
  static AddUnitsRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AddUnitsRequest>(create);
  static AddUnitsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<AddUnitInput> get units => $_getList(0);
}

class AddUnitsResponse extends $pb.GeneratedMessage {
  factory AddUnitsResponse({
    $core.Iterable<InventoryUnit>? units,
  }) {
    final $result = create();
    if (units != null) {
      $result.units.addAll(units);
    }
    return $result;
  }
  AddUnitsResponse._() : super();
  factory AddUnitsResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AddUnitsResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AddUnitsResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..pc<InventoryUnit>(1, _omitFieldNames ? '' : 'units', $pb.PbFieldType.PM, subBuilder: InventoryUnit.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AddUnitsResponse clone() => AddUnitsResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AddUnitsResponse copyWith(void Function(AddUnitsResponse) updates) => super.copyWith((message) => updates(message as AddUnitsResponse)) as AddUnitsResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AddUnitsResponse create() => AddUnitsResponse._();
  AddUnitsResponse createEmptyInstance() => create();
  static $pb.PbList<AddUnitsResponse> createRepeated() => $pb.PbList<AddUnitsResponse>();
  @$core.pragma('dart2js:noInline')
  static AddUnitsResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AddUnitsResponse>(create);
  static AddUnitsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<InventoryUnit> get units => $_getList(0);
}

class ListUnitsRequest extends $pb.GeneratedMessage {
  factory ListUnitsRequest({
    StorageZone? zoneFilter,
    $core.bool? includeClosed,
  }) {
    final $result = create();
    if (zoneFilter != null) {
      $result.zoneFilter = zoneFilter;
    }
    if (includeClosed != null) {
      $result.includeClosed = includeClosed;
    }
    return $result;
  }
  ListUnitsRequest._() : super();
  factory ListUnitsRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ListUnitsRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListUnitsRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..e<StorageZone>(1, _omitFieldNames ? '' : 'zoneFilter', $pb.PbFieldType.OE, defaultOrMaker: StorageZone.STORAGE_ZONE_UNSPECIFIED, valueOf: StorageZone.valueOf, enumValues: StorageZone.values)
    ..aOB(2, _omitFieldNames ? '' : 'includeClosed')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ListUnitsRequest clone() => ListUnitsRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ListUnitsRequest copyWith(void Function(ListUnitsRequest) updates) => super.copyWith((message) => updates(message as ListUnitsRequest)) as ListUnitsRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListUnitsRequest create() => ListUnitsRequest._();
  ListUnitsRequest createEmptyInstance() => create();
  static $pb.PbList<ListUnitsRequest> createRepeated() => $pb.PbList<ListUnitsRequest>();
  @$core.pragma('dart2js:noInline')
  static ListUnitsRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListUnitsRequest>(create);
  static ListUnitsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  StorageZone get zoneFilter => $_getN(0);
  @$pb.TagNumber(1)
  set zoneFilter(StorageZone v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasZoneFilter() => $_has(0);
  @$pb.TagNumber(1)
  void clearZoneFilter() => clearField(1);

  @$pb.TagNumber(2)
  $core.bool get includeClosed => $_getBF(1);
  @$pb.TagNumber(2)
  set includeClosed($core.bool v) { $_setBool(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasIncludeClosed() => $_has(1);
  @$pb.TagNumber(2)
  void clearIncludeClosed() => clearField(2);
}

class ListUnitsResponse extends $pb.GeneratedMessage {
  factory ListUnitsResponse({
    $core.Iterable<InventoryUnit>? units,
    $fixnum.Int64? serverTimeUnix,
  }) {
    final $result = create();
    if (units != null) {
      $result.units.addAll(units);
    }
    if (serverTimeUnix != null) {
      $result.serverTimeUnix = serverTimeUnix;
    }
    return $result;
  }
  ListUnitsResponse._() : super();
  factory ListUnitsResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ListUnitsResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListUnitsResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..pc<InventoryUnit>(1, _omitFieldNames ? '' : 'units', $pb.PbFieldType.PM, subBuilder: InventoryUnit.create)
    ..aInt64(2, _omitFieldNames ? '' : 'serverTimeUnix')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ListUnitsResponse clone() => ListUnitsResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ListUnitsResponse copyWith(void Function(ListUnitsResponse) updates) => super.copyWith((message) => updates(message as ListUnitsResponse)) as ListUnitsResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListUnitsResponse create() => ListUnitsResponse._();
  ListUnitsResponse createEmptyInstance() => create();
  static $pb.PbList<ListUnitsResponse> createRepeated() => $pb.PbList<ListUnitsResponse>();
  @$core.pragma('dart2js:noInline')
  static ListUnitsResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListUnitsResponse>(create);
  static ListUnitsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<InventoryUnit> get units => $_getList(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get serverTimeUnix => $_getI64(1);
  @$pb.TagNumber(2)
  set serverTimeUnix($fixnum.Int64 v) { $_setInt64(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasServerTimeUnix() => $_has(1);
  @$pb.TagNumber(2)
  void clearServerTimeUnix() => clearField(2);
}

class OpenUnitRequest extends $pb.GeneratedMessage {
  factory OpenUnitRequest({
    $core.String? unitId,
    $core.String? productId,
    StorageZone? storageZone,
    $core.int? overrideAfterOpenHours,
  }) {
    final $result = create();
    if (unitId != null) {
      $result.unitId = unitId;
    }
    if (productId != null) {
      $result.productId = productId;
    }
    if (storageZone != null) {
      $result.storageZone = storageZone;
    }
    if (overrideAfterOpenHours != null) {
      $result.overrideAfterOpenHours = overrideAfterOpenHours;
    }
    return $result;
  }
  OpenUnitRequest._() : super();
  factory OpenUnitRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory OpenUnitRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'OpenUnitRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'unitId')
    ..aOS(2, _omitFieldNames ? '' : 'productId')
    ..e<StorageZone>(3, _omitFieldNames ? '' : 'storageZone', $pb.PbFieldType.OE, defaultOrMaker: StorageZone.STORAGE_ZONE_UNSPECIFIED, valueOf: StorageZone.valueOf, enumValues: StorageZone.values)
    ..a<$core.int>(4, _omitFieldNames ? '' : 'overrideAfterOpenHours', $pb.PbFieldType.O3)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  OpenUnitRequest clone() => OpenUnitRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  OpenUnitRequest copyWith(void Function(OpenUnitRequest) updates) => super.copyWith((message) => updates(message as OpenUnitRequest)) as OpenUnitRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OpenUnitRequest create() => OpenUnitRequest._();
  OpenUnitRequest createEmptyInstance() => create();
  static $pb.PbList<OpenUnitRequest> createRepeated() => $pb.PbList<OpenUnitRequest>();
  @$core.pragma('dart2js:noInline')
  static OpenUnitRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<OpenUnitRequest>(create);
  static OpenUnitRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get unitId => $_getSZ(0);
  @$pb.TagNumber(1)
  set unitId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUnitId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnitId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get productId => $_getSZ(1);
  @$pb.TagNumber(2)
  set productId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasProductId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProductId() => clearField(2);

  @$pb.TagNumber(3)
  StorageZone get storageZone => $_getN(2);
  @$pb.TagNumber(3)
  set storageZone(StorageZone v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasStorageZone() => $_has(2);
  @$pb.TagNumber(3)
  void clearStorageZone() => clearField(3);

  @$pb.TagNumber(4)
  $core.int get overrideAfterOpenHours => $_getIZ(3);
  @$pb.TagNumber(4)
  set overrideAfterOpenHours($core.int v) { $_setSignedInt32(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasOverrideAfterOpenHours() => $_has(3);
  @$pb.TagNumber(4)
  void clearOverrideAfterOpenHours() => clearField(4);
}

class UnopenUnitRequest extends $pb.GeneratedMessage {
  factory UnopenUnitRequest({
    $core.String? unitId,
  }) {
    final $result = create();
    if (unitId != null) {
      $result.unitId = unitId;
    }
    return $result;
  }
  UnopenUnitRequest._() : super();
  factory UnopenUnitRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UnopenUnitRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UnopenUnitRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'unitId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UnopenUnitRequest clone() => UnopenUnitRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UnopenUnitRequest copyWith(void Function(UnopenUnitRequest) updates) => super.copyWith((message) => updates(message as UnopenUnitRequest)) as UnopenUnitRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UnopenUnitRequest create() => UnopenUnitRequest._();
  UnopenUnitRequest createEmptyInstance() => create();
  static $pb.PbList<UnopenUnitRequest> createRepeated() => $pb.PbList<UnopenUnitRequest>();
  @$core.pragma('dart2js:noInline')
  static UnopenUnitRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UnopenUnitRequest>(create);
  static UnopenUnitRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get unitId => $_getSZ(0);
  @$pb.TagNumber(1)
  set unitId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUnitId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnitId() => clearField(1);
}

class CompleteUnitRequest extends $pb.GeneratedMessage {
  factory CompleteUnitRequest({
    $core.String? unitId,
    $core.String? productId,
    StorageZone? storageZone,
    UnitStatus? targetStatus,
  }) {
    final $result = create();
    if (unitId != null) {
      $result.unitId = unitId;
    }
    if (productId != null) {
      $result.productId = productId;
    }
    if (storageZone != null) {
      $result.storageZone = storageZone;
    }
    if (targetStatus != null) {
      $result.targetStatus = targetStatus;
    }
    return $result;
  }
  CompleteUnitRequest._() : super();
  factory CompleteUnitRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory CompleteUnitRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CompleteUnitRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'unitId')
    ..aOS(2, _omitFieldNames ? '' : 'productId')
    ..e<StorageZone>(3, _omitFieldNames ? '' : 'storageZone', $pb.PbFieldType.OE, defaultOrMaker: StorageZone.STORAGE_ZONE_UNSPECIFIED, valueOf: StorageZone.valueOf, enumValues: StorageZone.values)
    ..e<UnitStatus>(4, _omitFieldNames ? '' : 'targetStatus', $pb.PbFieldType.OE, defaultOrMaker: UnitStatus.UNIT_STATUS_UNSPECIFIED, valueOf: UnitStatus.valueOf, enumValues: UnitStatus.values)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  CompleteUnitRequest clone() => CompleteUnitRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  CompleteUnitRequest copyWith(void Function(CompleteUnitRequest) updates) => super.copyWith((message) => updates(message as CompleteUnitRequest)) as CompleteUnitRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CompleteUnitRequest create() => CompleteUnitRequest._();
  CompleteUnitRequest createEmptyInstance() => create();
  static $pb.PbList<CompleteUnitRequest> createRepeated() => $pb.PbList<CompleteUnitRequest>();
  @$core.pragma('dart2js:noInline')
  static CompleteUnitRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CompleteUnitRequest>(create);
  static CompleteUnitRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get unitId => $_getSZ(0);
  @$pb.TagNumber(1)
  set unitId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUnitId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnitId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get productId => $_getSZ(1);
  @$pb.TagNumber(2)
  set productId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasProductId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProductId() => clearField(2);

  @$pb.TagNumber(3)
  StorageZone get storageZone => $_getN(2);
  @$pb.TagNumber(3)
  set storageZone(StorageZone v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasStorageZone() => $_has(2);
  @$pb.TagNumber(3)
  void clearStorageZone() => clearField(3);

  @$pb.TagNumber(4)
  UnitStatus get targetStatus => $_getN(3);
  @$pb.TagNumber(4)
  set targetStatus(UnitStatus v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasTargetStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearTargetStatus() => clearField(4);
}

class RestoreUnitRequest extends $pb.GeneratedMessage {
  factory RestoreUnitRequest({
    $core.String? unitId,
  }) {
    final $result = create();
    if (unitId != null) {
      $result.unitId = unitId;
    }
    return $result;
  }
  RestoreUnitRequest._() : super();
  factory RestoreUnitRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RestoreUnitRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RestoreUnitRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'unitId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RestoreUnitRequest clone() => RestoreUnitRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RestoreUnitRequest copyWith(void Function(RestoreUnitRequest) updates) => super.copyWith((message) => updates(message as RestoreUnitRequest)) as RestoreUnitRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RestoreUnitRequest create() => RestoreUnitRequest._();
  RestoreUnitRequest createEmptyInstance() => create();
  static $pb.PbList<RestoreUnitRequest> createRepeated() => $pb.PbList<RestoreUnitRequest>();
  @$core.pragma('dart2js:noInline')
  static RestoreUnitRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RestoreUnitRequest>(create);
  static RestoreUnitRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get unitId => $_getSZ(0);
  @$pb.TagNumber(1)
  set unitId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUnitId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnitId() => clearField(1);
}

class MoveToZoneRequest extends $pb.GeneratedMessage {
  factory MoveToZoneRequest({
    $core.String? unitId,
    $core.String? productId,
    StorageZone? fromZone,
    StorageZone? targetZone,
    $core.bool? forceFreeze,
  }) {
    final $result = create();
    if (unitId != null) {
      $result.unitId = unitId;
    }
    if (productId != null) {
      $result.productId = productId;
    }
    if (fromZone != null) {
      $result.fromZone = fromZone;
    }
    if (targetZone != null) {
      $result.targetZone = targetZone;
    }
    if (forceFreeze != null) {
      $result.forceFreeze = forceFreeze;
    }
    return $result;
  }
  MoveToZoneRequest._() : super();
  factory MoveToZoneRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory MoveToZoneRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MoveToZoneRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'unitId')
    ..aOS(2, _omitFieldNames ? '' : 'productId')
    ..e<StorageZone>(3, _omitFieldNames ? '' : 'fromZone', $pb.PbFieldType.OE, defaultOrMaker: StorageZone.STORAGE_ZONE_UNSPECIFIED, valueOf: StorageZone.valueOf, enumValues: StorageZone.values)
    ..e<StorageZone>(4, _omitFieldNames ? '' : 'targetZone', $pb.PbFieldType.OE, defaultOrMaker: StorageZone.STORAGE_ZONE_UNSPECIFIED, valueOf: StorageZone.valueOf, enumValues: StorageZone.values)
    ..aOB(5, _omitFieldNames ? '' : 'forceFreeze')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  MoveToZoneRequest clone() => MoveToZoneRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  MoveToZoneRequest copyWith(void Function(MoveToZoneRequest) updates) => super.copyWith((message) => updates(message as MoveToZoneRequest)) as MoveToZoneRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MoveToZoneRequest create() => MoveToZoneRequest._();
  MoveToZoneRequest createEmptyInstance() => create();
  static $pb.PbList<MoveToZoneRequest> createRepeated() => $pb.PbList<MoveToZoneRequest>();
  @$core.pragma('dart2js:noInline')
  static MoveToZoneRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MoveToZoneRequest>(create);
  static MoveToZoneRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get unitId => $_getSZ(0);
  @$pb.TagNumber(1)
  set unitId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUnitId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnitId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get productId => $_getSZ(1);
  @$pb.TagNumber(2)
  set productId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasProductId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProductId() => clearField(2);

  @$pb.TagNumber(3)
  StorageZone get fromZone => $_getN(2);
  @$pb.TagNumber(3)
  set fromZone(StorageZone v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasFromZone() => $_has(2);
  @$pb.TagNumber(3)
  void clearFromZone() => clearField(3);

  @$pb.TagNumber(4)
  StorageZone get targetZone => $_getN(3);
  @$pb.TagNumber(4)
  set targetZone(StorageZone v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasTargetZone() => $_has(3);
  @$pb.TagNumber(4)
  void clearTargetZone() => clearField(4);

  @$pb.TagNumber(5)
  $core.bool get forceFreeze => $_getBF(4);
  @$pb.TagNumber(5)
  set forceFreeze($core.bool v) { $_setBool(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasForceFreeze() => $_has(4);
  @$pb.TagNumber(5)
  void clearForceFreeze() => clearField(5);
}

class MoveToZoneResponse extends $pb.GeneratedMessage {
  factory MoveToZoneResponse({
    $core.bool? moved,
    FreezePolicy? freezePolicy,
    $core.String? warningMessage,
    InventoryUnit? unit,
  }) {
    final $result = create();
    if (moved != null) {
      $result.moved = moved;
    }
    if (freezePolicy != null) {
      $result.freezePolicy = freezePolicy;
    }
    if (warningMessage != null) {
      $result.warningMessage = warningMessage;
    }
    if (unit != null) {
      $result.unit = unit;
    }
    return $result;
  }
  MoveToZoneResponse._() : super();
  factory MoveToZoneResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory MoveToZoneResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MoveToZoneResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'moved')
    ..e<FreezePolicy>(2, _omitFieldNames ? '' : 'freezePolicy', $pb.PbFieldType.OE, defaultOrMaker: FreezePolicy.FREEZE_POLICY_UNSPECIFIED, valueOf: FreezePolicy.valueOf, enumValues: FreezePolicy.values)
    ..aOS(3, _omitFieldNames ? '' : 'warningMessage')
    ..aOM<InventoryUnit>(4, _omitFieldNames ? '' : 'unit', subBuilder: InventoryUnit.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  MoveToZoneResponse clone() => MoveToZoneResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  MoveToZoneResponse copyWith(void Function(MoveToZoneResponse) updates) => super.copyWith((message) => updates(message as MoveToZoneResponse)) as MoveToZoneResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MoveToZoneResponse create() => MoveToZoneResponse._();
  MoveToZoneResponse createEmptyInstance() => create();
  static $pb.PbList<MoveToZoneResponse> createRepeated() => $pb.PbList<MoveToZoneResponse>();
  @$core.pragma('dart2js:noInline')
  static MoveToZoneResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MoveToZoneResponse>(create);
  static MoveToZoneResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get moved => $_getBF(0);
  @$pb.TagNumber(1)
  set moved($core.bool v) { $_setBool(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasMoved() => $_has(0);
  @$pb.TagNumber(1)
  void clearMoved() => clearField(1);

  @$pb.TagNumber(2)
  FreezePolicy get freezePolicy => $_getN(1);
  @$pb.TagNumber(2)
  set freezePolicy(FreezePolicy v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasFreezePolicy() => $_has(1);
  @$pb.TagNumber(2)
  void clearFreezePolicy() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get warningMessage => $_getSZ(2);
  @$pb.TagNumber(3)
  set warningMessage($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasWarningMessage() => $_has(2);
  @$pb.TagNumber(3)
  void clearWarningMessage() => clearField(3);

  @$pb.TagNumber(4)
  InventoryUnit get unit => $_getN(3);
  @$pb.TagNumber(4)
  set unit(InventoryUnit v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasUnit() => $_has(3);
  @$pb.TagNumber(4)
  void clearUnit() => clearField(4);
  @$pb.TagNumber(4)
  InventoryUnit ensureUnit() => $_ensure(3);
}

class UpdateUnitRequest extends $pb.GeneratedMessage {
  factory UpdateUnitRequest({
    $core.String? unitId,
    $fixnum.Int64? sealedExpiresAtUnix,
    $core.String? quantityLabel,
  }) {
    final $result = create();
    if (unitId != null) {
      $result.unitId = unitId;
    }
    if (sealedExpiresAtUnix != null) {
      $result.sealedExpiresAtUnix = sealedExpiresAtUnix;
    }
    if (quantityLabel != null) {
      $result.quantityLabel = quantityLabel;
    }
    return $result;
  }
  UpdateUnitRequest._() : super();
  factory UpdateUnitRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UpdateUnitRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UpdateUnitRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'unitId')
    ..aInt64(2, _omitFieldNames ? '' : 'sealedExpiresAtUnix')
    ..aOS(3, _omitFieldNames ? '' : 'quantityLabel')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UpdateUnitRequest clone() => UpdateUnitRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UpdateUnitRequest copyWith(void Function(UpdateUnitRequest) updates) => super.copyWith((message) => updates(message as UpdateUnitRequest)) as UpdateUnitRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateUnitRequest create() => UpdateUnitRequest._();
  UpdateUnitRequest createEmptyInstance() => create();
  static $pb.PbList<UpdateUnitRequest> createRepeated() => $pb.PbList<UpdateUnitRequest>();
  @$core.pragma('dart2js:noInline')
  static UpdateUnitRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdateUnitRequest>(create);
  static UpdateUnitRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get unitId => $_getSZ(0);
  @$pb.TagNumber(1)
  set unitId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUnitId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnitId() => clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get sealedExpiresAtUnix => $_getI64(1);
  @$pb.TagNumber(2)
  set sealedExpiresAtUnix($fixnum.Int64 v) { $_setInt64(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasSealedExpiresAtUnix() => $_has(1);
  @$pb.TagNumber(2)
  void clearSealedExpiresAtUnix() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get quantityLabel => $_getSZ(2);
  @$pb.TagNumber(3)
  set quantityLabel($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasQuantityLabel() => $_has(2);
  @$pb.TagNumber(3)
  void clearQuantityLabel() => clearField(3);
}

class SyncSnapshotRequest extends $pb.GeneratedMessage {
  factory SyncSnapshotRequest({
    $fixnum.Int64? sinceUnix,
  }) {
    final $result = create();
    if (sinceUnix != null) {
      $result.sinceUnix = sinceUnix;
    }
    return $result;
  }
  SyncSnapshotRequest._() : super();
  factory SyncSnapshotRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SyncSnapshotRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SyncSnapshotRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'sinceUnix')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SyncSnapshotRequest clone() => SyncSnapshotRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SyncSnapshotRequest copyWith(void Function(SyncSnapshotRequest) updates) => super.copyWith((message) => updates(message as SyncSnapshotRequest)) as SyncSnapshotRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SyncSnapshotRequest create() => SyncSnapshotRequest._();
  SyncSnapshotRequest createEmptyInstance() => create();
  static $pb.PbList<SyncSnapshotRequest> createRepeated() => $pb.PbList<SyncSnapshotRequest>();
  @$core.pragma('dart2js:noInline')
  static SyncSnapshotRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SyncSnapshotRequest>(create);
  static SyncSnapshotRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get sinceUnix => $_getI64(0);
  @$pb.TagNumber(1)
  set sinceUnix($fixnum.Int64 v) { $_setInt64(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasSinceUnix() => $_has(0);
  @$pb.TagNumber(1)
  void clearSinceUnix() => clearField(1);
}

class SyncSnapshotResponse extends $pb.GeneratedMessage {
  factory SyncSnapshotResponse({
    $core.Iterable<InventoryUnit>? units,
    $core.Iterable<CatalogProduct>? catalogProducts,
    $core.Iterable<Category>? categories,
    $core.Iterable<ShoppingList>? shoppingLists,
    $fixnum.Int64? serverTimeUnix,
  }) {
    final $result = create();
    if (units != null) {
      $result.units.addAll(units);
    }
    if (catalogProducts != null) {
      $result.catalogProducts.addAll(catalogProducts);
    }
    if (categories != null) {
      $result.categories.addAll(categories);
    }
    if (shoppingLists != null) {
      $result.shoppingLists.addAll(shoppingLists);
    }
    if (serverTimeUnix != null) {
      $result.serverTimeUnix = serverTimeUnix;
    }
    return $result;
  }
  SyncSnapshotResponse._() : super();
  factory SyncSnapshotResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SyncSnapshotResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SyncSnapshotResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..pc<InventoryUnit>(1, _omitFieldNames ? '' : 'units', $pb.PbFieldType.PM, subBuilder: InventoryUnit.create)
    ..pc<CatalogProduct>(2, _omitFieldNames ? '' : 'catalogProducts', $pb.PbFieldType.PM, subBuilder: CatalogProduct.create)
    ..pc<Category>(3, _omitFieldNames ? '' : 'categories', $pb.PbFieldType.PM, subBuilder: Category.create)
    ..pc<ShoppingList>(4, _omitFieldNames ? '' : 'shoppingLists', $pb.PbFieldType.PM, subBuilder: ShoppingList.create)
    ..aInt64(5, _omitFieldNames ? '' : 'serverTimeUnix')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SyncSnapshotResponse clone() => SyncSnapshotResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SyncSnapshotResponse copyWith(void Function(SyncSnapshotResponse) updates) => super.copyWith((message) => updates(message as SyncSnapshotResponse)) as SyncSnapshotResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SyncSnapshotResponse create() => SyncSnapshotResponse._();
  SyncSnapshotResponse createEmptyInstance() => create();
  static $pb.PbList<SyncSnapshotResponse> createRepeated() => $pb.PbList<SyncSnapshotResponse>();
  @$core.pragma('dart2js:noInline')
  static SyncSnapshotResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SyncSnapshotResponse>(create);
  static SyncSnapshotResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<InventoryUnit> get units => $_getList(0);

  @$pb.TagNumber(2)
  $core.List<CatalogProduct> get catalogProducts => $_getList(1);

  @$pb.TagNumber(3)
  $core.List<Category> get categories => $_getList(2);

  @$pb.TagNumber(4)
  $core.List<ShoppingList> get shoppingLists => $_getList(3);

  @$pb.TagNumber(5)
  $fixnum.Int64 get serverTimeUnix => $_getI64(4);
  @$pb.TagNumber(5)
  set serverTimeUnix($fixnum.Int64 v) { $_setInt64(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasServerTimeUnix() => $_has(4);
  @$pb.TagNumber(5)
  void clearServerTimeUnix() => clearField(5);
}

class ShoppingListItem extends $pb.GeneratedMessage {
  factory ShoppingListItem({
    $core.String? id,
    $core.String? listId,
    $core.String? title,
    $core.String? quantityLabel,
    $core.bool? isChecked,
    $core.int? sortOrder,
    $fixnum.Int64? updatedAtUnix,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (listId != null) {
      $result.listId = listId;
    }
    if (title != null) {
      $result.title = title;
    }
    if (quantityLabel != null) {
      $result.quantityLabel = quantityLabel;
    }
    if (isChecked != null) {
      $result.isChecked = isChecked;
    }
    if (sortOrder != null) {
      $result.sortOrder = sortOrder;
    }
    if (updatedAtUnix != null) {
      $result.updatedAtUnix = updatedAtUnix;
    }
    return $result;
  }
  ShoppingListItem._() : super();
  factory ShoppingListItem.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ShoppingListItem.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ShoppingListItem', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'listId')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'quantityLabel')
    ..aOB(5, _omitFieldNames ? '' : 'isChecked')
    ..a<$core.int>(6, _omitFieldNames ? '' : 'sortOrder', $pb.PbFieldType.O3)
    ..aInt64(7, _omitFieldNames ? '' : 'updatedAtUnix')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ShoppingListItem clone() => ShoppingListItem()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ShoppingListItem copyWith(void Function(ShoppingListItem) updates) => super.copyWith((message) => updates(message as ShoppingListItem)) as ShoppingListItem;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ShoppingListItem create() => ShoppingListItem._();
  ShoppingListItem createEmptyInstance() => create();
  static $pb.PbList<ShoppingListItem> createRepeated() => $pb.PbList<ShoppingListItem>();
  @$core.pragma('dart2js:noInline')
  static ShoppingListItem getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ShoppingListItem>(create);
  static ShoppingListItem? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get listId => $_getSZ(1);
  @$pb.TagNumber(2)
  set listId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasListId() => $_has(1);
  @$pb.TagNumber(2)
  void clearListId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get quantityLabel => $_getSZ(3);
  @$pb.TagNumber(4)
  set quantityLabel($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasQuantityLabel() => $_has(3);
  @$pb.TagNumber(4)
  void clearQuantityLabel() => clearField(4);

  @$pb.TagNumber(5)
  $core.bool get isChecked => $_getBF(4);
  @$pb.TagNumber(5)
  set isChecked($core.bool v) { $_setBool(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasIsChecked() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsChecked() => clearField(5);

  @$pb.TagNumber(6)
  $core.int get sortOrder => $_getIZ(5);
  @$pb.TagNumber(6)
  set sortOrder($core.int v) { $_setSignedInt32(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasSortOrder() => $_has(5);
  @$pb.TagNumber(6)
  void clearSortOrder() => clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get updatedAtUnix => $_getI64(6);
  @$pb.TagNumber(7)
  set updatedAtUnix($fixnum.Int64 v) { $_setInt64(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasUpdatedAtUnix() => $_has(6);
  @$pb.TagNumber(7)
  void clearUpdatedAtUnix() => clearField(7);
}

class ShoppingList extends $pb.GeneratedMessage {
  factory ShoppingList({
    $core.String? id,
    $core.String? title,
    $core.String? shareToken,
    $core.String? shareUrl,
    $core.bool? shareEditable,
    $core.int? reminderDaysMask,
    $core.String? reminderTime,
    $core.Iterable<ShoppingListItem>? items,
    $fixnum.Int64? updatedAtUnix,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (title != null) {
      $result.title = title;
    }
    if (shareToken != null) {
      $result.shareToken = shareToken;
    }
    if (shareUrl != null) {
      $result.shareUrl = shareUrl;
    }
    if (shareEditable != null) {
      $result.shareEditable = shareEditable;
    }
    if (reminderDaysMask != null) {
      $result.reminderDaysMask = reminderDaysMask;
    }
    if (reminderTime != null) {
      $result.reminderTime = reminderTime;
    }
    if (items != null) {
      $result.items.addAll(items);
    }
    if (updatedAtUnix != null) {
      $result.updatedAtUnix = updatedAtUnix;
    }
    return $result;
  }
  ShoppingList._() : super();
  factory ShoppingList.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ShoppingList.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ShoppingList', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'shareToken')
    ..aOS(4, _omitFieldNames ? '' : 'shareUrl')
    ..aOB(5, _omitFieldNames ? '' : 'shareEditable')
    ..a<$core.int>(6, _omitFieldNames ? '' : 'reminderDaysMask', $pb.PbFieldType.O3)
    ..aOS(7, _omitFieldNames ? '' : 'reminderTime')
    ..pc<ShoppingListItem>(8, _omitFieldNames ? '' : 'items', $pb.PbFieldType.PM, subBuilder: ShoppingListItem.create)
    ..aInt64(9, _omitFieldNames ? '' : 'updatedAtUnix')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ShoppingList clone() => ShoppingList()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ShoppingList copyWith(void Function(ShoppingList) updates) => super.copyWith((message) => updates(message as ShoppingList)) as ShoppingList;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ShoppingList create() => ShoppingList._();
  ShoppingList createEmptyInstance() => create();
  static $pb.PbList<ShoppingList> createRepeated() => $pb.PbList<ShoppingList>();
  @$core.pragma('dart2js:noInline')
  static ShoppingList getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ShoppingList>(create);
  static ShoppingList? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get shareToken => $_getSZ(2);
  @$pb.TagNumber(3)
  set shareToken($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasShareToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearShareToken() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get shareUrl => $_getSZ(3);
  @$pb.TagNumber(4)
  set shareUrl($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasShareUrl() => $_has(3);
  @$pb.TagNumber(4)
  void clearShareUrl() => clearField(4);

  @$pb.TagNumber(5)
  $core.bool get shareEditable => $_getBF(4);
  @$pb.TagNumber(5)
  set shareEditable($core.bool v) { $_setBool(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasShareEditable() => $_has(4);
  @$pb.TagNumber(5)
  void clearShareEditable() => clearField(5);

  @$pb.TagNumber(6)
  $core.int get reminderDaysMask => $_getIZ(5);
  @$pb.TagNumber(6)
  set reminderDaysMask($core.int v) { $_setSignedInt32(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasReminderDaysMask() => $_has(5);
  @$pb.TagNumber(6)
  void clearReminderDaysMask() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get reminderTime => $_getSZ(6);
  @$pb.TagNumber(7)
  set reminderTime($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasReminderTime() => $_has(6);
  @$pb.TagNumber(7)
  void clearReminderTime() => clearField(7);

  @$pb.TagNumber(8)
  $core.List<ShoppingListItem> get items => $_getList(7);

  @$pb.TagNumber(9)
  $fixnum.Int64 get updatedAtUnix => $_getI64(8);
  @$pb.TagNumber(9)
  set updatedAtUnix($fixnum.Int64 v) { $_setInt64(8, v); }
  @$pb.TagNumber(9)
  $core.bool hasUpdatedAtUnix() => $_has(8);
  @$pb.TagNumber(9)
  void clearUpdatedAtUnix() => clearField(9);
}

class ListShoppingListsRequest extends $pb.GeneratedMessage {
  factory ListShoppingListsRequest() => create();
  ListShoppingListsRequest._() : super();
  factory ListShoppingListsRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ListShoppingListsRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListShoppingListsRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ListShoppingListsRequest clone() => ListShoppingListsRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ListShoppingListsRequest copyWith(void Function(ListShoppingListsRequest) updates) => super.copyWith((message) => updates(message as ListShoppingListsRequest)) as ListShoppingListsRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListShoppingListsRequest create() => ListShoppingListsRequest._();
  ListShoppingListsRequest createEmptyInstance() => create();
  static $pb.PbList<ListShoppingListsRequest> createRepeated() => $pb.PbList<ListShoppingListsRequest>();
  @$core.pragma('dart2js:noInline')
  static ListShoppingListsRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListShoppingListsRequest>(create);
  static ListShoppingListsRequest? _defaultInstance;
}

class ListShoppingListsResponse extends $pb.GeneratedMessage {
  factory ListShoppingListsResponse({
    $core.Iterable<ShoppingList>? lists,
  }) {
    final $result = create();
    if (lists != null) {
      $result.lists.addAll(lists);
    }
    return $result;
  }
  ListShoppingListsResponse._() : super();
  factory ListShoppingListsResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ListShoppingListsResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ListShoppingListsResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..pc<ShoppingList>(1, _omitFieldNames ? '' : 'lists', $pb.PbFieldType.PM, subBuilder: ShoppingList.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ListShoppingListsResponse clone() => ListShoppingListsResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ListShoppingListsResponse copyWith(void Function(ListShoppingListsResponse) updates) => super.copyWith((message) => updates(message as ListShoppingListsResponse)) as ListShoppingListsResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListShoppingListsResponse create() => ListShoppingListsResponse._();
  ListShoppingListsResponse createEmptyInstance() => create();
  static $pb.PbList<ListShoppingListsResponse> createRepeated() => $pb.PbList<ListShoppingListsResponse>();
  @$core.pragma('dart2js:noInline')
  static ListShoppingListsResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListShoppingListsResponse>(create);
  static ListShoppingListsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<ShoppingList> get lists => $_getList(0);
}

class UpsertShoppingListRequest extends $pb.GeneratedMessage {
  factory UpsertShoppingListRequest({
    $core.String? id,
    $core.String? title,
    $core.int? reminderDaysMask,
    $core.String? reminderTime,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (title != null) {
      $result.title = title;
    }
    if (reminderDaysMask != null) {
      $result.reminderDaysMask = reminderDaysMask;
    }
    if (reminderTime != null) {
      $result.reminderTime = reminderTime;
    }
    return $result;
  }
  UpsertShoppingListRequest._() : super();
  factory UpsertShoppingListRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UpsertShoppingListRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UpsertShoppingListRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'reminderDaysMask', $pb.PbFieldType.O3)
    ..aOS(4, _omitFieldNames ? '' : 'reminderTime')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UpsertShoppingListRequest clone() => UpsertShoppingListRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UpsertShoppingListRequest copyWith(void Function(UpsertShoppingListRequest) updates) => super.copyWith((message) => updates(message as UpsertShoppingListRequest)) as UpsertShoppingListRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpsertShoppingListRequest create() => UpsertShoppingListRequest._();
  UpsertShoppingListRequest createEmptyInstance() => create();
  static $pb.PbList<UpsertShoppingListRequest> createRepeated() => $pb.PbList<UpsertShoppingListRequest>();
  @$core.pragma('dart2js:noInline')
  static UpsertShoppingListRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpsertShoppingListRequest>(create);
  static UpsertShoppingListRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => clearField(2);

  @$pb.TagNumber(3)
  $core.int get reminderDaysMask => $_getIZ(2);
  @$pb.TagNumber(3)
  set reminderDaysMask($core.int v) { $_setSignedInt32(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasReminderDaysMask() => $_has(2);
  @$pb.TagNumber(3)
  void clearReminderDaysMask() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get reminderTime => $_getSZ(3);
  @$pb.TagNumber(4)
  set reminderTime($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasReminderTime() => $_has(3);
  @$pb.TagNumber(4)
  void clearReminderTime() => clearField(4);
}

class DeleteShoppingListRequest extends $pb.GeneratedMessage {
  factory DeleteShoppingListRequest({
    $core.String? id,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  DeleteShoppingListRequest._() : super();
  factory DeleteShoppingListRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory DeleteShoppingListRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DeleteShoppingListRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  DeleteShoppingListRequest clone() => DeleteShoppingListRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  DeleteShoppingListRequest copyWith(void Function(DeleteShoppingListRequest) updates) => super.copyWith((message) => updates(message as DeleteShoppingListRequest)) as DeleteShoppingListRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteShoppingListRequest create() => DeleteShoppingListRequest._();
  DeleteShoppingListRequest createEmptyInstance() => create();
  static $pb.PbList<DeleteShoppingListRequest> createRepeated() => $pb.PbList<DeleteShoppingListRequest>();
  @$core.pragma('dart2js:noInline')
  static DeleteShoppingListRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeleteShoppingListRequest>(create);
  static DeleteShoppingListRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);
}

class UpsertShoppingItemRequest extends $pb.GeneratedMessage {
  factory UpsertShoppingItemRequest({
    $core.String? id,
    $core.String? listId,
    $core.String? title,
    $core.String? quantityLabel,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (listId != null) {
      $result.listId = listId;
    }
    if (title != null) {
      $result.title = title;
    }
    if (quantityLabel != null) {
      $result.quantityLabel = quantityLabel;
    }
    return $result;
  }
  UpsertShoppingItemRequest._() : super();
  factory UpsertShoppingItemRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UpsertShoppingItemRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UpsertShoppingItemRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'listId')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'quantityLabel')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UpsertShoppingItemRequest clone() => UpsertShoppingItemRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UpsertShoppingItemRequest copyWith(void Function(UpsertShoppingItemRequest) updates) => super.copyWith((message) => updates(message as UpsertShoppingItemRequest)) as UpsertShoppingItemRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpsertShoppingItemRequest create() => UpsertShoppingItemRequest._();
  UpsertShoppingItemRequest createEmptyInstance() => create();
  static $pb.PbList<UpsertShoppingItemRequest> createRepeated() => $pb.PbList<UpsertShoppingItemRequest>();
  @$core.pragma('dart2js:noInline')
  static UpsertShoppingItemRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpsertShoppingItemRequest>(create);
  static UpsertShoppingItemRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get listId => $_getSZ(1);
  @$pb.TagNumber(2)
  set listId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasListId() => $_has(1);
  @$pb.TagNumber(2)
  void clearListId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get quantityLabel => $_getSZ(3);
  @$pb.TagNumber(4)
  set quantityLabel($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasQuantityLabel() => $_has(3);
  @$pb.TagNumber(4)
  void clearQuantityLabel() => clearField(4);
}

class ToggleShoppingItemRequest extends $pb.GeneratedMessage {
  factory ToggleShoppingItemRequest({
    $core.String? itemId,
    $core.bool? isChecked,
  }) {
    final $result = create();
    if (itemId != null) {
      $result.itemId = itemId;
    }
    if (isChecked != null) {
      $result.isChecked = isChecked;
    }
    return $result;
  }
  ToggleShoppingItemRequest._() : super();
  factory ToggleShoppingItemRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ToggleShoppingItemRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ToggleShoppingItemRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'itemId')
    ..aOB(2, _omitFieldNames ? '' : 'isChecked')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ToggleShoppingItemRequest clone() => ToggleShoppingItemRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ToggleShoppingItemRequest copyWith(void Function(ToggleShoppingItemRequest) updates) => super.copyWith((message) => updates(message as ToggleShoppingItemRequest)) as ToggleShoppingItemRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ToggleShoppingItemRequest create() => ToggleShoppingItemRequest._();
  ToggleShoppingItemRequest createEmptyInstance() => create();
  static $pb.PbList<ToggleShoppingItemRequest> createRepeated() => $pb.PbList<ToggleShoppingItemRequest>();
  @$core.pragma('dart2js:noInline')
  static ToggleShoppingItemRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ToggleShoppingItemRequest>(create);
  static ToggleShoppingItemRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get itemId => $_getSZ(0);
  @$pb.TagNumber(1)
  set itemId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasItemId() => $_has(0);
  @$pb.TagNumber(1)
  void clearItemId() => clearField(1);

  @$pb.TagNumber(2)
  $core.bool get isChecked => $_getBF(1);
  @$pb.TagNumber(2)
  set isChecked($core.bool v) { $_setBool(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasIsChecked() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsChecked() => clearField(2);
}

class DeleteShoppingItemRequest extends $pb.GeneratedMessage {
  factory DeleteShoppingItemRequest({
    $core.String? itemId,
  }) {
    final $result = create();
    if (itemId != null) {
      $result.itemId = itemId;
    }
    return $result;
  }
  DeleteShoppingItemRequest._() : super();
  factory DeleteShoppingItemRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory DeleteShoppingItemRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DeleteShoppingItemRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'itemId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  DeleteShoppingItemRequest clone() => DeleteShoppingItemRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  DeleteShoppingItemRequest copyWith(void Function(DeleteShoppingItemRequest) updates) => super.copyWith((message) => updates(message as DeleteShoppingItemRequest)) as DeleteShoppingItemRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteShoppingItemRequest create() => DeleteShoppingItemRequest._();
  DeleteShoppingItemRequest createEmptyInstance() => create();
  static $pb.PbList<DeleteShoppingItemRequest> createRepeated() => $pb.PbList<DeleteShoppingItemRequest>();
  @$core.pragma('dart2js:noInline')
  static DeleteShoppingItemRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeleteShoppingItemRequest>(create);
  static DeleteShoppingItemRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get itemId => $_getSZ(0);
  @$pb.TagNumber(1)
  set itemId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasItemId() => $_has(0);
  @$pb.TagNumber(1)
  void clearItemId() => clearField(1);
}

class UncheckAllItemsRequest extends $pb.GeneratedMessage {
  factory UncheckAllItemsRequest({
    $core.String? listId,
  }) {
    final $result = create();
    if (listId != null) {
      $result.listId = listId;
    }
    return $result;
  }
  UncheckAllItemsRequest._() : super();
  factory UncheckAllItemsRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UncheckAllItemsRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UncheckAllItemsRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'listId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UncheckAllItemsRequest clone() => UncheckAllItemsRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UncheckAllItemsRequest copyWith(void Function(UncheckAllItemsRequest) updates) => super.copyWith((message) => updates(message as UncheckAllItemsRequest)) as UncheckAllItemsRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UncheckAllItemsRequest create() => UncheckAllItemsRequest._();
  UncheckAllItemsRequest createEmptyInstance() => create();
  static $pb.PbList<UncheckAllItemsRequest> createRepeated() => $pb.PbList<UncheckAllItemsRequest>();
  @$core.pragma('dart2js:noInline')
  static UncheckAllItemsRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UncheckAllItemsRequest>(create);
  static UncheckAllItemsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get listId => $_getSZ(0);
  @$pb.TagNumber(1)
  set listId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasListId() => $_has(0);
  @$pb.TagNumber(1)
  void clearListId() => clearField(1);
}

class EnableShareLinkRequest extends $pb.GeneratedMessage {
  factory EnableShareLinkRequest({
    $core.String? listId,
    $core.bool? editable,
    $core.bool? regenerate,
  }) {
    final $result = create();
    if (listId != null) {
      $result.listId = listId;
    }
    if (editable != null) {
      $result.editable = editable;
    }
    if (regenerate != null) {
      $result.regenerate = regenerate;
    }
    return $result;
  }
  EnableShareLinkRequest._() : super();
  factory EnableShareLinkRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory EnableShareLinkRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'EnableShareLinkRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'listId')
    ..aOB(2, _omitFieldNames ? '' : 'editable')
    ..aOB(3, _omitFieldNames ? '' : 'regenerate')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  EnableShareLinkRequest clone() => EnableShareLinkRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  EnableShareLinkRequest copyWith(void Function(EnableShareLinkRequest) updates) => super.copyWith((message) => updates(message as EnableShareLinkRequest)) as EnableShareLinkRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static EnableShareLinkRequest create() => EnableShareLinkRequest._();
  EnableShareLinkRequest createEmptyInstance() => create();
  static $pb.PbList<EnableShareLinkRequest> createRepeated() => $pb.PbList<EnableShareLinkRequest>();
  @$core.pragma('dart2js:noInline')
  static EnableShareLinkRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EnableShareLinkRequest>(create);
  static EnableShareLinkRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get listId => $_getSZ(0);
  @$pb.TagNumber(1)
  set listId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasListId() => $_has(0);
  @$pb.TagNumber(1)
  void clearListId() => clearField(1);

  @$pb.TagNumber(2)
  $core.bool get editable => $_getBF(1);
  @$pb.TagNumber(2)
  set editable($core.bool v) { $_setBool(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasEditable() => $_has(1);
  @$pb.TagNumber(2)
  void clearEditable() => clearField(2);

  @$pb.TagNumber(3)
  $core.bool get regenerate => $_getBF(2);
  @$pb.TagNumber(3)
  set regenerate($core.bool v) { $_setBool(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasRegenerate() => $_has(2);
  @$pb.TagNumber(3)
  void clearRegenerate() => clearField(3);
}

class ShareLinkResponse extends $pb.GeneratedMessage {
  factory ShareLinkResponse({
    $core.String? shareToken,
    $core.String? shareUrl,
    $core.bool? editable,
  }) {
    final $result = create();
    if (shareToken != null) {
      $result.shareToken = shareToken;
    }
    if (shareUrl != null) {
      $result.shareUrl = shareUrl;
    }
    if (editable != null) {
      $result.editable = editable;
    }
    return $result;
  }
  ShareLinkResponse._() : super();
  factory ShareLinkResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ShareLinkResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ShareLinkResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'shareToken')
    ..aOS(2, _omitFieldNames ? '' : 'shareUrl')
    ..aOB(3, _omitFieldNames ? '' : 'editable')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ShareLinkResponse clone() => ShareLinkResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ShareLinkResponse copyWith(void Function(ShareLinkResponse) updates) => super.copyWith((message) => updates(message as ShareLinkResponse)) as ShareLinkResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ShareLinkResponse create() => ShareLinkResponse._();
  ShareLinkResponse createEmptyInstance() => create();
  static $pb.PbList<ShareLinkResponse> createRepeated() => $pb.PbList<ShareLinkResponse>();
  @$core.pragma('dart2js:noInline')
  static ShareLinkResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ShareLinkResponse>(create);
  static ShareLinkResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get shareToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set shareToken($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasShareToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearShareToken() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get shareUrl => $_getSZ(1);
  @$pb.TagNumber(2)
  set shareUrl($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasShareUrl() => $_has(1);
  @$pb.TagNumber(2)
  void clearShareUrl() => clearField(2);

  @$pb.TagNumber(3)
  $core.bool get editable => $_getBF(2);
  @$pb.TagNumber(3)
  set editable($core.bool v) { $_setBool(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasEditable() => $_has(2);
  @$pb.TagNumber(3)
  void clearEditable() => clearField(3);
}

class RevokeShareLinkRequest extends $pb.GeneratedMessage {
  factory RevokeShareLinkRequest({
    $core.String? listId,
  }) {
    final $result = create();
    if (listId != null) {
      $result.listId = listId;
    }
    return $result;
  }
  RevokeShareLinkRequest._() : super();
  factory RevokeShareLinkRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RevokeShareLinkRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RevokeShareLinkRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'listId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RevokeShareLinkRequest clone() => RevokeShareLinkRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RevokeShareLinkRequest copyWith(void Function(RevokeShareLinkRequest) updates) => super.copyWith((message) => updates(message as RevokeShareLinkRequest)) as RevokeShareLinkRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RevokeShareLinkRequest create() => RevokeShareLinkRequest._();
  RevokeShareLinkRequest createEmptyInstance() => create();
  static $pb.PbList<RevokeShareLinkRequest> createRepeated() => $pb.PbList<RevokeShareLinkRequest>();
  @$core.pragma('dart2js:noInline')
  static RevokeShareLinkRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RevokeShareLinkRequest>(create);
  static RevokeShareLinkRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get listId => $_getSZ(0);
  @$pb.TagNumber(1)
  set listId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasListId() => $_has(0);
  @$pb.TagNumber(1)
  void clearListId() => clearField(1);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
