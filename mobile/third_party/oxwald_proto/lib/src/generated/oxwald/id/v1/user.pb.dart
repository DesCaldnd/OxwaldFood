//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/user.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../../google/protobuf/timestamp.pb.dart' as $6;
import 'user.pbenum.dart';

export 'user.pbenum.dart';

/// User appearance preferences synchronized across ecosystem apps.
class UserThemePreferences extends $pb.GeneratedMessage {
  factory UserThemePreferences({
    $core.String? accentHex,
    ThemeMode? themeMode,
    $core.bool? highContrast,
    $core.bool? reducedMotion,
  }) {
    final $result = create();
    if (accentHex != null) {
      $result.accentHex = accentHex;
    }
    if (themeMode != null) {
      $result.themeMode = themeMode;
    }
    if (highContrast != null) {
      $result.highContrast = highContrast;
    }
    if (reducedMotion != null) {
      $result.reducedMotion = reducedMotion;
    }
    return $result;
  }
  UserThemePreferences._() : super();
  factory UserThemePreferences.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UserThemePreferences.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UserThemePreferences', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'accentHex')
    ..e<ThemeMode>(2, _omitFieldNames ? '' : 'themeMode', $pb.PbFieldType.OE, defaultOrMaker: ThemeMode.THEME_MODE_UNSPECIFIED, valueOf: ThemeMode.valueOf, enumValues: ThemeMode.values)
    ..aOB(3, _omitFieldNames ? '' : 'highContrast')
    ..aOB(4, _omitFieldNames ? '' : 'reducedMotion')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UserThemePreferences clone() => UserThemePreferences()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UserThemePreferences copyWith(void Function(UserThemePreferences) updates) => super.copyWith((message) => updates(message as UserThemePreferences)) as UserThemePreferences;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UserThemePreferences create() => UserThemePreferences._();
  UserThemePreferences createEmptyInstance() => create();
  static $pb.PbList<UserThemePreferences> createRepeated() => $pb.PbList<UserThemePreferences>();
  @$core.pragma('dart2js:noInline')
  static UserThemePreferences getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UserThemePreferences>(create);
  static UserThemePreferences? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get accentHex => $_getSZ(0);
  @$pb.TagNumber(1)
  set accentHex($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAccentHex() => $_has(0);
  @$pb.TagNumber(1)
  void clearAccentHex() => clearField(1);

  @$pb.TagNumber(2)
  ThemeMode get themeMode => $_getN(1);
  @$pb.TagNumber(2)
  set themeMode(ThemeMode v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasThemeMode() => $_has(1);
  @$pb.TagNumber(2)
  void clearThemeMode() => clearField(2);

  @$pb.TagNumber(3)
  $core.bool get highContrast => $_getBF(2);
  @$pb.TagNumber(3)
  set highContrast($core.bool v) { $_setBool(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasHighContrast() => $_has(2);
  @$pb.TagNumber(3)
  void clearHighContrast() => clearField(3);

  @$pb.TagNumber(4)
  $core.bool get reducedMotion => $_getBF(3);
  @$pb.TagNumber(4)
  set reducedMotion($core.bool v) { $_setBool(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasReducedMotion() => $_has(3);
  @$pb.TagNumber(4)
  void clearReducedMotion() => clearField(4);
}

/// Authenticated user profile.
class UserProfile extends $pb.GeneratedMessage {
  factory UserProfile({
    $core.String? userId,
    $core.String? email,
    $core.bool? emailVerified,
    $core.String? displayName,
    $core.String? avatarUrl,
    $core.String? locale,
    UserThemePreferences? theme,
    $6.Timestamp? createdAt,
    $6.Timestamp? updatedAt,
  }) {
    final $result = create();
    if (userId != null) {
      $result.userId = userId;
    }
    if (email != null) {
      $result.email = email;
    }
    if (emailVerified != null) {
      $result.emailVerified = emailVerified;
    }
    if (displayName != null) {
      $result.displayName = displayName;
    }
    if (avatarUrl != null) {
      $result.avatarUrl = avatarUrl;
    }
    if (locale != null) {
      $result.locale = locale;
    }
    if (theme != null) {
      $result.theme = theme;
    }
    if (createdAt != null) {
      $result.createdAt = createdAt;
    }
    if (updatedAt != null) {
      $result.updatedAt = updatedAt;
    }
    return $result;
  }
  UserProfile._() : super();
  factory UserProfile.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UserProfile.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UserProfile', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'userId')
    ..aOS(2, _omitFieldNames ? '' : 'email')
    ..aOB(3, _omitFieldNames ? '' : 'emailVerified')
    ..aOS(4, _omitFieldNames ? '' : 'displayName')
    ..aOS(5, _omitFieldNames ? '' : 'avatarUrl')
    ..aOS(6, _omitFieldNames ? '' : 'locale')
    ..aOM<UserThemePreferences>(7, _omitFieldNames ? '' : 'theme', subBuilder: UserThemePreferences.create)
    ..aOM<$6.Timestamp>(8, _omitFieldNames ? '' : 'createdAt', subBuilder: $6.Timestamp.create)
    ..aOM<$6.Timestamp>(9, _omitFieldNames ? '' : 'updatedAt', subBuilder: $6.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UserProfile clone() => UserProfile()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UserProfile copyWith(void Function(UserProfile) updates) => super.copyWith((message) => updates(message as UserProfile)) as UserProfile;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UserProfile create() => UserProfile._();
  UserProfile createEmptyInstance() => create();
  static $pb.PbList<UserProfile> createRepeated() => $pb.PbList<UserProfile>();
  @$core.pragma('dart2js:noInline')
  static UserProfile getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UserProfile>(create);
  static UserProfile? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(1)
  set userId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get email => $_getSZ(1);
  @$pb.TagNumber(2)
  set email($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasEmail() => $_has(1);
  @$pb.TagNumber(2)
  void clearEmail() => clearField(2);

  @$pb.TagNumber(3)
  $core.bool get emailVerified => $_getBF(2);
  @$pb.TagNumber(3)
  set emailVerified($core.bool v) { $_setBool(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasEmailVerified() => $_has(2);
  @$pb.TagNumber(3)
  void clearEmailVerified() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get displayName => $_getSZ(3);
  @$pb.TagNumber(4)
  set displayName($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasDisplayName() => $_has(3);
  @$pb.TagNumber(4)
  void clearDisplayName() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get avatarUrl => $_getSZ(4);
  @$pb.TagNumber(5)
  set avatarUrl($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasAvatarUrl() => $_has(4);
  @$pb.TagNumber(5)
  void clearAvatarUrl() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get locale => $_getSZ(5);
  @$pb.TagNumber(6)
  set locale($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasLocale() => $_has(5);
  @$pb.TagNumber(6)
  void clearLocale() => clearField(6);

  @$pb.TagNumber(7)
  UserThemePreferences get theme => $_getN(6);
  @$pb.TagNumber(7)
  set theme(UserThemePreferences v) { setField(7, v); }
  @$pb.TagNumber(7)
  $core.bool hasTheme() => $_has(6);
  @$pb.TagNumber(7)
  void clearTheme() => clearField(7);
  @$pb.TagNumber(7)
  UserThemePreferences ensureTheme() => $_ensure(6);

  @$pb.TagNumber(8)
  $6.Timestamp get createdAt => $_getN(7);
  @$pb.TagNumber(8)
  set createdAt($6.Timestamp v) { setField(8, v); }
  @$pb.TagNumber(8)
  $core.bool hasCreatedAt() => $_has(7);
  @$pb.TagNumber(8)
  void clearCreatedAt() => clearField(8);
  @$pb.TagNumber(8)
  $6.Timestamp ensureCreatedAt() => $_ensure(7);

  @$pb.TagNumber(9)
  $6.Timestamp get updatedAt => $_getN(8);
  @$pb.TagNumber(9)
  set updatedAt($6.Timestamp v) { setField(9, v); }
  @$pb.TagNumber(9)
  $core.bool hasUpdatedAt() => $_has(8);
  @$pb.TagNumber(9)
  void clearUpdatedAt() => clearField(9);
  @$pb.TagNumber(9)
  $6.Timestamp ensureUpdatedAt() => $_ensure(8);
}

class GetMyProfileRequest extends $pb.GeneratedMessage {
  factory GetMyProfileRequest() => create();
  GetMyProfileRequest._() : super();
  factory GetMyProfileRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory GetMyProfileRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GetMyProfileRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  GetMyProfileRequest clone() => GetMyProfileRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  GetMyProfileRequest copyWith(void Function(GetMyProfileRequest) updates) => super.copyWith((message) => updates(message as GetMyProfileRequest)) as GetMyProfileRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetMyProfileRequest create() => GetMyProfileRequest._();
  GetMyProfileRequest createEmptyInstance() => create();
  static $pb.PbList<GetMyProfileRequest> createRepeated() => $pb.PbList<GetMyProfileRequest>();
  @$core.pragma('dart2js:noInline')
  static GetMyProfileRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetMyProfileRequest>(create);
  static GetMyProfileRequest? _defaultInstance;
}

class GetMyProfileResponse extends $pb.GeneratedMessage {
  factory GetMyProfileResponse({
    UserProfile? profile,
  }) {
    final $result = create();
    if (profile != null) {
      $result.profile = profile;
    }
    return $result;
  }
  GetMyProfileResponse._() : super();
  factory GetMyProfileResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory GetMyProfileResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GetMyProfileResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOM<UserProfile>(1, _omitFieldNames ? '' : 'profile', subBuilder: UserProfile.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  GetMyProfileResponse clone() => GetMyProfileResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  GetMyProfileResponse copyWith(void Function(GetMyProfileResponse) updates) => super.copyWith((message) => updates(message as GetMyProfileResponse)) as GetMyProfileResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetMyProfileResponse create() => GetMyProfileResponse._();
  GetMyProfileResponse createEmptyInstance() => create();
  static $pb.PbList<GetMyProfileResponse> createRepeated() => $pb.PbList<GetMyProfileResponse>();
  @$core.pragma('dart2js:noInline')
  static GetMyProfileResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetMyProfileResponse>(create);
  static GetMyProfileResponse? _defaultInstance;

  @$pb.TagNumber(1)
  UserProfile get profile => $_getN(0);
  @$pb.TagNumber(1)
  set profile(UserProfile v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasProfile() => $_has(0);
  @$pb.TagNumber(1)
  void clearProfile() => clearField(1);
  @$pb.TagNumber(1)
  UserProfile ensureProfile() => $_ensure(0);
}

class UpdateMyProfileRequest extends $pb.GeneratedMessage {
  factory UpdateMyProfileRequest({
    $core.String? displayName,
    $core.String? avatarUrl,
    $core.String? locale,
    UserThemePreferences? theme,
  }) {
    final $result = create();
    if (displayName != null) {
      $result.displayName = displayName;
    }
    if (avatarUrl != null) {
      $result.avatarUrl = avatarUrl;
    }
    if (locale != null) {
      $result.locale = locale;
    }
    if (theme != null) {
      $result.theme = theme;
    }
    return $result;
  }
  UpdateMyProfileRequest._() : super();
  factory UpdateMyProfileRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UpdateMyProfileRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UpdateMyProfileRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'displayName')
    ..aOS(2, _omitFieldNames ? '' : 'avatarUrl')
    ..aOS(3, _omitFieldNames ? '' : 'locale')
    ..aOM<UserThemePreferences>(4, _omitFieldNames ? '' : 'theme', subBuilder: UserThemePreferences.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UpdateMyProfileRequest clone() => UpdateMyProfileRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UpdateMyProfileRequest copyWith(void Function(UpdateMyProfileRequest) updates) => super.copyWith((message) => updates(message as UpdateMyProfileRequest)) as UpdateMyProfileRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateMyProfileRequest create() => UpdateMyProfileRequest._();
  UpdateMyProfileRequest createEmptyInstance() => create();
  static $pb.PbList<UpdateMyProfileRequest> createRepeated() => $pb.PbList<UpdateMyProfileRequest>();
  @$core.pragma('dart2js:noInline')
  static UpdateMyProfileRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdateMyProfileRequest>(create);
  static UpdateMyProfileRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get displayName => $_getSZ(0);
  @$pb.TagNumber(1)
  set displayName($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasDisplayName() => $_has(0);
  @$pb.TagNumber(1)
  void clearDisplayName() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get avatarUrl => $_getSZ(1);
  @$pb.TagNumber(2)
  set avatarUrl($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasAvatarUrl() => $_has(1);
  @$pb.TagNumber(2)
  void clearAvatarUrl() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get locale => $_getSZ(2);
  @$pb.TagNumber(3)
  set locale($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasLocale() => $_has(2);
  @$pb.TagNumber(3)
  void clearLocale() => clearField(3);

  @$pb.TagNumber(4)
  UserThemePreferences get theme => $_getN(3);
  @$pb.TagNumber(4)
  set theme(UserThemePreferences v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasTheme() => $_has(3);
  @$pb.TagNumber(4)
  void clearTheme() => clearField(4);
  @$pb.TagNumber(4)
  UserThemePreferences ensureTheme() => $_ensure(3);
}

class UpdateMyProfileResponse extends $pb.GeneratedMessage {
  factory UpdateMyProfileResponse({
    UserProfile? profile,
  }) {
    final $result = create();
    if (profile != null) {
      $result.profile = profile;
    }
    return $result;
  }
  UpdateMyProfileResponse._() : super();
  factory UpdateMyProfileResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UpdateMyProfileResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UpdateMyProfileResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOM<UserProfile>(1, _omitFieldNames ? '' : 'profile', subBuilder: UserProfile.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UpdateMyProfileResponse clone() => UpdateMyProfileResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UpdateMyProfileResponse copyWith(void Function(UpdateMyProfileResponse) updates) => super.copyWith((message) => updates(message as UpdateMyProfileResponse)) as UpdateMyProfileResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateMyProfileResponse create() => UpdateMyProfileResponse._();
  UpdateMyProfileResponse createEmptyInstance() => create();
  static $pb.PbList<UpdateMyProfileResponse> createRepeated() => $pb.PbList<UpdateMyProfileResponse>();
  @$core.pragma('dart2js:noInline')
  static UpdateMyProfileResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdateMyProfileResponse>(create);
  static UpdateMyProfileResponse? _defaultInstance;

  @$pb.TagNumber(1)
  UserProfile get profile => $_getN(0);
  @$pb.TagNumber(1)
  set profile(UserProfile v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasProfile() => $_has(0);
  @$pb.TagNumber(1)
  void clearProfile() => clearField(1);
  @$pb.TagNumber(1)
  UserProfile ensureProfile() => $_ensure(0);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
