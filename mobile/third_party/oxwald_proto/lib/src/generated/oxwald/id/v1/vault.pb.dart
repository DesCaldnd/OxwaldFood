//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/vault.proto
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

/// Metadata for an opaque end-to-end encrypted vault slot.
class VaultBlobMeta extends $pb.GeneratedMessage {
  factory VaultBlobMeta({
    $core.String? appId,
    $core.String? slotKey,
    $fixnum.Int64? version,
    $core.List<$core.int>? nonce,
    $core.List<$core.int>? kdfSalt,
    $fixnum.Int64? sizeBytes,
    $core.String? sha256,
    $6.Timestamp? updatedAt,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    if (slotKey != null) {
      $result.slotKey = slotKey;
    }
    if (version != null) {
      $result.version = version;
    }
    if (nonce != null) {
      $result.nonce = nonce;
    }
    if (kdfSalt != null) {
      $result.kdfSalt = kdfSalt;
    }
    if (sizeBytes != null) {
      $result.sizeBytes = sizeBytes;
    }
    if (sha256 != null) {
      $result.sha256 = sha256;
    }
    if (updatedAt != null) {
      $result.updatedAt = updatedAt;
    }
    return $result;
  }
  VaultBlobMeta._() : super();
  factory VaultBlobMeta.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory VaultBlobMeta.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'VaultBlobMeta', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'slotKey')
    ..aInt64(3, _omitFieldNames ? '' : 'version')
    ..a<$core.List<$core.int>>(4, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(5, _omitFieldNames ? '' : 'kdfSalt', $pb.PbFieldType.OY)
    ..aInt64(6, _omitFieldNames ? '' : 'sizeBytes')
    ..aOS(7, _omitFieldNames ? '' : 'sha256')
    ..aOM<$6.Timestamp>(8, _omitFieldNames ? '' : 'updatedAt', subBuilder: $6.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  VaultBlobMeta clone() => VaultBlobMeta()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  VaultBlobMeta copyWith(void Function(VaultBlobMeta) updates) => super.copyWith((message) => updates(message as VaultBlobMeta)) as VaultBlobMeta;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VaultBlobMeta create() => VaultBlobMeta._();
  VaultBlobMeta createEmptyInstance() => create();
  static $pb.PbList<VaultBlobMeta> createRepeated() => $pb.PbList<VaultBlobMeta>();
  @$core.pragma('dart2js:noInline')
  static VaultBlobMeta getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<VaultBlobMeta>(create);
  static VaultBlobMeta? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get slotKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set slotKey($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasSlotKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearSlotKey() => clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get version => $_getI64(2);
  @$pb.TagNumber(3)
  set version($fixnum.Int64 v) { $_setInt64(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearVersion() => clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get nonce => $_getN(3);
  @$pb.TagNumber(4)
  set nonce($core.List<$core.int> v) { $_setBytes(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasNonce() => $_has(3);
  @$pb.TagNumber(4)
  void clearNonce() => clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.int> get kdfSalt => $_getN(4);
  @$pb.TagNumber(5)
  set kdfSalt($core.List<$core.int> v) { $_setBytes(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasKdfSalt() => $_has(4);
  @$pb.TagNumber(5)
  void clearKdfSalt() => clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get sizeBytes => $_getI64(5);
  @$pb.TagNumber(6)
  set sizeBytes($fixnum.Int64 v) { $_setInt64(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasSizeBytes() => $_has(5);
  @$pb.TagNumber(6)
  void clearSizeBytes() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get sha256 => $_getSZ(6);
  @$pb.TagNumber(7)
  set sha256($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasSha256() => $_has(6);
  @$pb.TagNumber(7)
  void clearSha256() => clearField(7);

  @$pb.TagNumber(8)
  $6.Timestamp get updatedAt => $_getN(7);
  @$pb.TagNumber(8)
  set updatedAt($6.Timestamp v) { setField(8, v); }
  @$pb.TagNumber(8)
  $core.bool hasUpdatedAt() => $_has(7);
  @$pb.TagNumber(8)
  void clearUpdatedAt() => clearField(8);
  @$pb.TagNumber(8)
  $6.Timestamp ensureUpdatedAt() => $_ensure(7);
}

/// Chunk of an encrypted vault blob used for streaming upload and download.
class VaultBlobChunk extends $pb.GeneratedMessage {
  factory VaultBlobChunk({
    $core.String? appId,
    $core.String? slotKey,
    $fixnum.Int64? expectedVersion,
    $fixnum.Int64? version,
    $fixnum.Int64? chunkIndex,
    $core.bool? isFinal,
    $core.List<$core.int>? ciphertext,
    $core.List<$core.int>? nonce,
    $core.List<$core.int>? kdfSalt,
    $fixnum.Int64? sizeBytes,
    $6.Timestamp? updatedAt,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    if (slotKey != null) {
      $result.slotKey = slotKey;
    }
    if (expectedVersion != null) {
      $result.expectedVersion = expectedVersion;
    }
    if (version != null) {
      $result.version = version;
    }
    if (chunkIndex != null) {
      $result.chunkIndex = chunkIndex;
    }
    if (isFinal != null) {
      $result.isFinal = isFinal;
    }
    if (ciphertext != null) {
      $result.ciphertext = ciphertext;
    }
    if (nonce != null) {
      $result.nonce = nonce;
    }
    if (kdfSalt != null) {
      $result.kdfSalt = kdfSalt;
    }
    if (sizeBytes != null) {
      $result.sizeBytes = sizeBytes;
    }
    if (updatedAt != null) {
      $result.updatedAt = updatedAt;
    }
    return $result;
  }
  VaultBlobChunk._() : super();
  factory VaultBlobChunk.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory VaultBlobChunk.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'VaultBlobChunk', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'slotKey')
    ..aInt64(3, _omitFieldNames ? '' : 'expectedVersion')
    ..aInt64(4, _omitFieldNames ? '' : 'version')
    ..a<$fixnum.Int64>(5, _omitFieldNames ? '' : 'chunkIndex', $pb.PbFieldType.OU6, defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(6, _omitFieldNames ? '' : 'isFinal')
    ..a<$core.List<$core.int>>(7, _omitFieldNames ? '' : 'ciphertext', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(8, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(9, _omitFieldNames ? '' : 'kdfSalt', $pb.PbFieldType.OY)
    ..aInt64(10, _omitFieldNames ? '' : 'sizeBytes')
    ..aOM<$6.Timestamp>(11, _omitFieldNames ? '' : 'updatedAt', subBuilder: $6.Timestamp.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  VaultBlobChunk clone() => VaultBlobChunk()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  VaultBlobChunk copyWith(void Function(VaultBlobChunk) updates) => super.copyWith((message) => updates(message as VaultBlobChunk)) as VaultBlobChunk;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VaultBlobChunk create() => VaultBlobChunk._();
  VaultBlobChunk createEmptyInstance() => create();
  static $pb.PbList<VaultBlobChunk> createRepeated() => $pb.PbList<VaultBlobChunk>();
  @$core.pragma('dart2js:noInline')
  static VaultBlobChunk getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<VaultBlobChunk>(create);
  static VaultBlobChunk? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get slotKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set slotKey($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasSlotKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearSlotKey() => clearField(2);

  /// Optimistic locking version checked on upload (0 when creating a new slot).
  @$pb.TagNumber(3)
  $fixnum.Int64 get expectedVersion => $_getI64(2);
  @$pb.TagNumber(3)
  set expectedVersion($fixnum.Int64 v) { $_setInt64(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasExpectedVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearExpectedVersion() => clearField(3);

  /// Current server version returned on download.
  @$pb.TagNumber(4)
  $fixnum.Int64 get version => $_getI64(3);
  @$pb.TagNumber(4)
  set version($fixnum.Int64 v) { $_setInt64(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearVersion() => clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get chunkIndex => $_getI64(4);
  @$pb.TagNumber(5)
  set chunkIndex($fixnum.Int64 v) { $_setInt64(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasChunkIndex() => $_has(4);
  @$pb.TagNumber(5)
  void clearChunkIndex() => clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isFinal => $_getBF(5);
  @$pb.TagNumber(6)
  set isFinal($core.bool v) { $_setBool(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasIsFinal() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsFinal() => clearField(6);

  @$pb.TagNumber(7)
  $core.List<$core.int> get ciphertext => $_getN(6);
  @$pb.TagNumber(7)
  set ciphertext($core.List<$core.int> v) { $_setBytes(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasCiphertext() => $_has(6);
  @$pb.TagNumber(7)
  void clearCiphertext() => clearField(7);

  @$pb.TagNumber(8)
  $core.List<$core.int> get nonce => $_getN(7);
  @$pb.TagNumber(8)
  set nonce($core.List<$core.int> v) { $_setBytes(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasNonce() => $_has(7);
  @$pb.TagNumber(8)
  void clearNonce() => clearField(8);

  @$pb.TagNumber(9)
  $core.List<$core.int> get kdfSalt => $_getN(8);
  @$pb.TagNumber(9)
  set kdfSalt($core.List<$core.int> v) { $_setBytes(8, v); }
  @$pb.TagNumber(9)
  $core.bool hasKdfSalt() => $_has(8);
  @$pb.TagNumber(9)
  void clearKdfSalt() => clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get sizeBytes => $_getI64(9);
  @$pb.TagNumber(10)
  set sizeBytes($fixnum.Int64 v) { $_setInt64(9, v); }
  @$pb.TagNumber(10)
  $core.bool hasSizeBytes() => $_has(9);
  @$pb.TagNumber(10)
  void clearSizeBytes() => clearField(10);

  @$pb.TagNumber(11)
  $6.Timestamp get updatedAt => $_getN(10);
  @$pb.TagNumber(11)
  set updatedAt($6.Timestamp v) { setField(11, v); }
  @$pb.TagNumber(11)
  $core.bool hasUpdatedAt() => $_has(10);
  @$pb.TagNumber(11)
  void clearUpdatedAt() => clearField(11);
  @$pb.TagNumber(11)
  $6.Timestamp ensureUpdatedAt() => $_ensure(10);
}

class GetVaultMetaRequest extends $pb.GeneratedMessage {
  factory GetVaultMetaRequest({
    $core.String? appId,
    $core.String? slotKey,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    if (slotKey != null) {
      $result.slotKey = slotKey;
    }
    return $result;
  }
  GetVaultMetaRequest._() : super();
  factory GetVaultMetaRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory GetVaultMetaRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GetVaultMetaRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'slotKey')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  GetVaultMetaRequest clone() => GetVaultMetaRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  GetVaultMetaRequest copyWith(void Function(GetVaultMetaRequest) updates) => super.copyWith((message) => updates(message as GetVaultMetaRequest)) as GetVaultMetaRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetVaultMetaRequest create() => GetVaultMetaRequest._();
  GetVaultMetaRequest createEmptyInstance() => create();
  static $pb.PbList<GetVaultMetaRequest> createRepeated() => $pb.PbList<GetVaultMetaRequest>();
  @$core.pragma('dart2js:noInline')
  static GetVaultMetaRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetVaultMetaRequest>(create);
  static GetVaultMetaRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);

  /// Leave empty to list metadata for all slots belonging to app_id.
  @$pb.TagNumber(2)
  $core.String get slotKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set slotKey($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasSlotKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearSlotKey() => clearField(2);
}

class GetVaultMetaResponse extends $pb.GeneratedMessage {
  factory GetVaultMetaResponse({
    $core.Iterable<VaultBlobMeta>? blobs,
  }) {
    final $result = create();
    if (blobs != null) {
      $result.blobs.addAll(blobs);
    }
    return $result;
  }
  GetVaultMetaResponse._() : super();
  factory GetVaultMetaResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory GetVaultMetaResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GetVaultMetaResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..pc<VaultBlobMeta>(1, _omitFieldNames ? '' : 'blobs', $pb.PbFieldType.PM, subBuilder: VaultBlobMeta.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  GetVaultMetaResponse clone() => GetVaultMetaResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  GetVaultMetaResponse copyWith(void Function(GetVaultMetaResponse) updates) => super.copyWith((message) => updates(message as GetVaultMetaResponse)) as GetVaultMetaResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetVaultMetaResponse create() => GetVaultMetaResponse._();
  GetVaultMetaResponse createEmptyInstance() => create();
  static $pb.PbList<GetVaultMetaResponse> createRepeated() => $pb.PbList<GetVaultMetaResponse>();
  @$core.pragma('dart2js:noInline')
  static GetVaultMetaResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetVaultMetaResponse>(create);
  static GetVaultMetaResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<VaultBlobMeta> get blobs => $_getList(0);
}

class UploadBlobRequest extends $pb.GeneratedMessage {
  factory UploadBlobRequest({
    VaultBlobChunk? chunk,
  }) {
    final $result = create();
    if (chunk != null) {
      $result.chunk = chunk;
    }
    return $result;
  }
  UploadBlobRequest._() : super();
  factory UploadBlobRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UploadBlobRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UploadBlobRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOM<VaultBlobChunk>(1, _omitFieldNames ? '' : 'chunk', subBuilder: VaultBlobChunk.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UploadBlobRequest clone() => UploadBlobRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UploadBlobRequest copyWith(void Function(UploadBlobRequest) updates) => super.copyWith((message) => updates(message as UploadBlobRequest)) as UploadBlobRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UploadBlobRequest create() => UploadBlobRequest._();
  UploadBlobRequest createEmptyInstance() => create();
  static $pb.PbList<UploadBlobRequest> createRepeated() => $pb.PbList<UploadBlobRequest>();
  @$core.pragma('dart2js:noInline')
  static UploadBlobRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UploadBlobRequest>(create);
  static UploadBlobRequest? _defaultInstance;

  @$pb.TagNumber(1)
  VaultBlobChunk get chunk => $_getN(0);
  @$pb.TagNumber(1)
  set chunk(VaultBlobChunk v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasChunk() => $_has(0);
  @$pb.TagNumber(1)
  void clearChunk() => clearField(1);
  @$pb.TagNumber(1)
  VaultBlobChunk ensureChunk() => $_ensure(0);
}

class UploadBlobResponse extends $pb.GeneratedMessage {
  factory UploadBlobResponse({
    VaultBlobMeta? meta,
  }) {
    final $result = create();
    if (meta != null) {
      $result.meta = meta;
    }
    return $result;
  }
  UploadBlobResponse._() : super();
  factory UploadBlobResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UploadBlobResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UploadBlobResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOM<VaultBlobMeta>(1, _omitFieldNames ? '' : 'meta', subBuilder: VaultBlobMeta.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UploadBlobResponse clone() => UploadBlobResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UploadBlobResponse copyWith(void Function(UploadBlobResponse) updates) => super.copyWith((message) => updates(message as UploadBlobResponse)) as UploadBlobResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UploadBlobResponse create() => UploadBlobResponse._();
  UploadBlobResponse createEmptyInstance() => create();
  static $pb.PbList<UploadBlobResponse> createRepeated() => $pb.PbList<UploadBlobResponse>();
  @$core.pragma('dart2js:noInline')
  static UploadBlobResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UploadBlobResponse>(create);
  static UploadBlobResponse? _defaultInstance;

  @$pb.TagNumber(1)
  VaultBlobMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(VaultBlobMeta v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => clearField(1);
  @$pb.TagNumber(1)
  VaultBlobMeta ensureMeta() => $_ensure(0);
}

class DownloadBlobRequest extends $pb.GeneratedMessage {
  factory DownloadBlobRequest({
    $core.String? appId,
    $core.String? slotKey,
    $fixnum.Int64? ifVersionNe,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    if (slotKey != null) {
      $result.slotKey = slotKey;
    }
    if (ifVersionNe != null) {
      $result.ifVersionNe = ifVersionNe;
    }
    return $result;
  }
  DownloadBlobRequest._() : super();
  factory DownloadBlobRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory DownloadBlobRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DownloadBlobRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'slotKey')
    ..aInt64(3, _omitFieldNames ? '' : 'ifVersionNe')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  DownloadBlobRequest clone() => DownloadBlobRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  DownloadBlobRequest copyWith(void Function(DownloadBlobRequest) updates) => super.copyWith((message) => updates(message as DownloadBlobRequest)) as DownloadBlobRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DownloadBlobRequest create() => DownloadBlobRequest._();
  DownloadBlobRequest createEmptyInstance() => create();
  static $pb.PbList<DownloadBlobRequest> createRepeated() => $pb.PbList<DownloadBlobRequest>();
  @$core.pragma('dart2js:noInline')
  static DownloadBlobRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DownloadBlobRequest>(create);
  static DownloadBlobRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get slotKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set slotKey($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasSlotKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearSlotKey() => clearField(2);

  /// Optional version to skip download if unchanged.
  @$pb.TagNumber(3)
  $fixnum.Int64 get ifVersionNe => $_getI64(2);
  @$pb.TagNumber(3)
  set ifVersionNe($fixnum.Int64 v) { $_setInt64(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasIfVersionNe() => $_has(2);
  @$pb.TagNumber(3)
  void clearIfVersionNe() => clearField(3);
}

class DownloadBlobResponse extends $pb.GeneratedMessage {
  factory DownloadBlobResponse({
    VaultBlobChunk? chunk,
  }) {
    final $result = create();
    if (chunk != null) {
      $result.chunk = chunk;
    }
    return $result;
  }
  DownloadBlobResponse._() : super();
  factory DownloadBlobResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory DownloadBlobResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DownloadBlobResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOM<VaultBlobChunk>(1, _omitFieldNames ? '' : 'chunk', subBuilder: VaultBlobChunk.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  DownloadBlobResponse clone() => DownloadBlobResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  DownloadBlobResponse copyWith(void Function(DownloadBlobResponse) updates) => super.copyWith((message) => updates(message as DownloadBlobResponse)) as DownloadBlobResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DownloadBlobResponse create() => DownloadBlobResponse._();
  DownloadBlobResponse createEmptyInstance() => create();
  static $pb.PbList<DownloadBlobResponse> createRepeated() => $pb.PbList<DownloadBlobResponse>();
  @$core.pragma('dart2js:noInline')
  static DownloadBlobResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DownloadBlobResponse>(create);
  static DownloadBlobResponse? _defaultInstance;

  @$pb.TagNumber(1)
  VaultBlobChunk get chunk => $_getN(0);
  @$pb.TagNumber(1)
  set chunk(VaultBlobChunk v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasChunk() => $_has(0);
  @$pb.TagNumber(1)
  void clearChunk() => clearField(1);
  @$pb.TagNumber(1)
  VaultBlobChunk ensureChunk() => $_ensure(0);
}

class DeleteBlobRequest extends $pb.GeneratedMessage {
  factory DeleteBlobRequest({
    $core.String? appId,
    $core.String? slotKey,
    $fixnum.Int64? expectedVersion,
  }) {
    final $result = create();
    if (appId != null) {
      $result.appId = appId;
    }
    if (slotKey != null) {
      $result.slotKey = slotKey;
    }
    if (expectedVersion != null) {
      $result.expectedVersion = expectedVersion;
    }
    return $result;
  }
  DeleteBlobRequest._() : super();
  factory DeleteBlobRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory DeleteBlobRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DeleteBlobRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'slotKey')
    ..aInt64(3, _omitFieldNames ? '' : 'expectedVersion')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  DeleteBlobRequest clone() => DeleteBlobRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  DeleteBlobRequest copyWith(void Function(DeleteBlobRequest) updates) => super.copyWith((message) => updates(message as DeleteBlobRequest)) as DeleteBlobRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteBlobRequest create() => DeleteBlobRequest._();
  DeleteBlobRequest createEmptyInstance() => create();
  static $pb.PbList<DeleteBlobRequest> createRepeated() => $pb.PbList<DeleteBlobRequest>();
  @$core.pragma('dart2js:noInline')
  static DeleteBlobRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeleteBlobRequest>(create);
  static DeleteBlobRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get slotKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set slotKey($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasSlotKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearSlotKey() => clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get expectedVersion => $_getI64(2);
  @$pb.TagNumber(3)
  set expectedVersion($fixnum.Int64 v) { $_setInt64(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasExpectedVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearExpectedVersion() => clearField(3);
}

class DeleteBlobResponse extends $pb.GeneratedMessage {
  factory DeleteBlobResponse({
    $core.bool? deleted,
  }) {
    final $result = create();
    if (deleted != null) {
      $result.deleted = deleted;
    }
    return $result;
  }
  DeleteBlobResponse._() : super();
  factory DeleteBlobResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory DeleteBlobResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DeleteBlobResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'), createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'deleted')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  DeleteBlobResponse clone() => DeleteBlobResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  DeleteBlobResponse copyWith(void Function(DeleteBlobResponse) updates) => super.copyWith((message) => updates(message as DeleteBlobResponse)) as DeleteBlobResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteBlobResponse create() => DeleteBlobResponse._();
  DeleteBlobResponse createEmptyInstance() => create();
  static $pb.PbList<DeleteBlobResponse> createRepeated() => $pb.PbList<DeleteBlobResponse>();
  @$core.pragma('dart2js:noInline')
  static DeleteBlobResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeleteBlobResponse>(create);
  static DeleteBlobResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get deleted => $_getBF(0);
  @$pb.TagNumber(1)
  set deleted($core.bool v) { $_setBool(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasDeleted() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeleted() => clearField(1);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
