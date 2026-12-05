//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/vault.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use vaultBlobMetaDescriptor instead')
const VaultBlobMeta$json = {
  '1': 'VaultBlobMeta',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'slot_key', '3': 2, '4': 1, '5': 9, '10': 'slotKey'},
    {'1': 'version', '3': 3, '4': 1, '5': 3, '10': 'version'},
    {'1': 'nonce', '3': 4, '4': 1, '5': 12, '10': 'nonce'},
    {'1': 'kdf_salt', '3': 5, '4': 1, '5': 12, '10': 'kdfSalt'},
    {'1': 'size_bytes', '3': 6, '4': 1, '5': 3, '10': 'sizeBytes'},
    {'1': 'sha256', '3': 7, '4': 1, '5': 9, '10': 'sha256'},
    {'1': 'updated_at', '3': 8, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'updatedAt'},
  ],
};

/// Descriptor for `VaultBlobMeta`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List vaultBlobMetaDescriptor = $convert.base64Decode(
    'Cg1WYXVsdEJsb2JNZXRhEhUKBmFwcF9pZBgBIAEoCVIFYXBwSWQSGQoIc2xvdF9rZXkYAiABKA'
    'lSB3Nsb3RLZXkSGAoHdmVyc2lvbhgDIAEoA1IHdmVyc2lvbhIUCgVub25jZRgEIAEoDFIFbm9u'
    'Y2USGQoIa2RmX3NhbHQYBSABKAxSB2tkZlNhbHQSHQoKc2l6ZV9ieXRlcxgGIAEoA1IJc2l6ZU'
    'J5dGVzEhYKBnNoYTI1NhgHIAEoCVIGc2hhMjU2EjkKCnVwZGF0ZWRfYXQYCCABKAsyGi5nb29n'
    'bGUucHJvdG9idWYuVGltZXN0YW1wUgl1cGRhdGVkQXQ=');

@$core.Deprecated('Use vaultBlobChunkDescriptor instead')
const VaultBlobChunk$json = {
  '1': 'VaultBlobChunk',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'slot_key', '3': 2, '4': 1, '5': 9, '10': 'slotKey'},
    {'1': 'expected_version', '3': 3, '4': 1, '5': 3, '10': 'expectedVersion'},
    {'1': 'version', '3': 4, '4': 1, '5': 3, '10': 'version'},
    {'1': 'chunk_index', '3': 5, '4': 1, '5': 4, '10': 'chunkIndex'},
    {'1': 'is_final', '3': 6, '4': 1, '5': 8, '10': 'isFinal'},
    {'1': 'ciphertext', '3': 7, '4': 1, '5': 12, '10': 'ciphertext'},
    {'1': 'nonce', '3': 8, '4': 1, '5': 12, '10': 'nonce'},
    {'1': 'kdf_salt', '3': 9, '4': 1, '5': 12, '10': 'kdfSalt'},
    {'1': 'size_bytes', '3': 10, '4': 1, '5': 3, '10': 'sizeBytes'},
    {'1': 'updated_at', '3': 11, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'updatedAt'},
  ],
};

/// Descriptor for `VaultBlobChunk`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List vaultBlobChunkDescriptor = $convert.base64Decode(
    'Cg5WYXVsdEJsb2JDaHVuaxIVCgZhcHBfaWQYASABKAlSBWFwcElkEhkKCHNsb3Rfa2V5GAIgAS'
    'gJUgdzbG90S2V5EikKEGV4cGVjdGVkX3ZlcnNpb24YAyABKANSD2V4cGVjdGVkVmVyc2lvbhIY'
    'Cgd2ZXJzaW9uGAQgASgDUgd2ZXJzaW9uEh8KC2NodW5rX2luZGV4GAUgASgEUgpjaHVua0luZG'
    'V4EhkKCGlzX2ZpbmFsGAYgASgIUgdpc0ZpbmFsEh4KCmNpcGhlcnRleHQYByABKAxSCmNpcGhl'
    'cnRleHQSFAoFbm9uY2UYCCABKAxSBW5vbmNlEhkKCGtkZl9zYWx0GAkgASgMUgdrZGZTYWx0Eh'
    '0KCnNpemVfYnl0ZXMYCiABKANSCXNpemVCeXRlcxI5Cgp1cGRhdGVkX2F0GAsgASgLMhouZ29v'
    'Z2xlLnByb3RvYnVmLlRpbWVzdGFtcFIJdXBkYXRlZEF0');

@$core.Deprecated('Use getVaultMetaRequestDescriptor instead')
const GetVaultMetaRequest$json = {
  '1': 'GetVaultMetaRequest',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'slot_key', '3': 2, '4': 1, '5': 9, '10': 'slotKey'},
  ],
};

/// Descriptor for `GetVaultMetaRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getVaultMetaRequestDescriptor = $convert.base64Decode(
    'ChNHZXRWYXVsdE1ldGFSZXF1ZXN0EhUKBmFwcF9pZBgBIAEoCVIFYXBwSWQSGQoIc2xvdF9rZX'
    'kYAiABKAlSB3Nsb3RLZXk=');

@$core.Deprecated('Use getVaultMetaResponseDescriptor instead')
const GetVaultMetaResponse$json = {
  '1': 'GetVaultMetaResponse',
  '2': [
    {'1': 'blobs', '3': 1, '4': 3, '5': 11, '6': '.oxwald.id.v1.VaultBlobMeta', '10': 'blobs'},
  ],
};

/// Descriptor for `GetVaultMetaResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getVaultMetaResponseDescriptor = $convert.base64Decode(
    'ChRHZXRWYXVsdE1ldGFSZXNwb25zZRIxCgVibG9icxgBIAMoCzIbLm94d2FsZC5pZC52MS5WYX'
    'VsdEJsb2JNZXRhUgVibG9icw==');

@$core.Deprecated('Use uploadBlobRequestDescriptor instead')
const UploadBlobRequest$json = {
  '1': 'UploadBlobRequest',
  '2': [
    {'1': 'chunk', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.VaultBlobChunk', '10': 'chunk'},
  ],
};

/// Descriptor for `UploadBlobRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List uploadBlobRequestDescriptor = $convert.base64Decode(
    'ChFVcGxvYWRCbG9iUmVxdWVzdBIyCgVjaHVuaxgBIAEoCzIcLm94d2FsZC5pZC52MS5WYXVsdE'
    'Jsb2JDaHVua1IFY2h1bms=');

@$core.Deprecated('Use uploadBlobResponseDescriptor instead')
const UploadBlobResponse$json = {
  '1': 'UploadBlobResponse',
  '2': [
    {'1': 'meta', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.VaultBlobMeta', '10': 'meta'},
  ],
};

/// Descriptor for `UploadBlobResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List uploadBlobResponseDescriptor = $convert.base64Decode(
    'ChJVcGxvYWRCbG9iUmVzcG9uc2USLwoEbWV0YRgBIAEoCzIbLm94d2FsZC5pZC52MS5WYXVsdE'
    'Jsb2JNZXRhUgRtZXRh');

@$core.Deprecated('Use downloadBlobRequestDescriptor instead')
const DownloadBlobRequest$json = {
  '1': 'DownloadBlobRequest',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'slot_key', '3': 2, '4': 1, '5': 9, '10': 'slotKey'},
    {'1': 'if_version_ne', '3': 3, '4': 1, '5': 3, '10': 'ifVersionNe'},
  ],
};

/// Descriptor for `DownloadBlobRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List downloadBlobRequestDescriptor = $convert.base64Decode(
    'ChNEb3dubG9hZEJsb2JSZXF1ZXN0EhUKBmFwcF9pZBgBIAEoCVIFYXBwSWQSGQoIc2xvdF9rZX'
    'kYAiABKAlSB3Nsb3RLZXkSIgoNaWZfdmVyc2lvbl9uZRgDIAEoA1ILaWZWZXJzaW9uTmU=');

@$core.Deprecated('Use downloadBlobResponseDescriptor instead')
const DownloadBlobResponse$json = {
  '1': 'DownloadBlobResponse',
  '2': [
    {'1': 'chunk', '3': 1, '4': 1, '5': 11, '6': '.oxwald.id.v1.VaultBlobChunk', '10': 'chunk'},
  ],
};

/// Descriptor for `DownloadBlobResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List downloadBlobResponseDescriptor = $convert.base64Decode(
    'ChREb3dubG9hZEJsb2JSZXNwb25zZRIyCgVjaHVuaxgBIAEoCzIcLm94d2FsZC5pZC52MS5WYX'
    'VsdEJsb2JDaHVua1IFY2h1bms=');

@$core.Deprecated('Use deleteBlobRequestDescriptor instead')
const DeleteBlobRequest$json = {
  '1': 'DeleteBlobRequest',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'slot_key', '3': 2, '4': 1, '5': 9, '10': 'slotKey'},
    {'1': 'expected_version', '3': 3, '4': 1, '5': 3, '10': 'expectedVersion'},
  ],
};

/// Descriptor for `DeleteBlobRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteBlobRequestDescriptor = $convert.base64Decode(
    'ChFEZWxldGVCbG9iUmVxdWVzdBIVCgZhcHBfaWQYASABKAlSBWFwcElkEhkKCHNsb3Rfa2V5GA'
    'IgASgJUgdzbG90S2V5EikKEGV4cGVjdGVkX3ZlcnNpb24YAyABKANSD2V4cGVjdGVkVmVyc2lv'
    'bg==');

@$core.Deprecated('Use deleteBlobResponseDescriptor instead')
const DeleteBlobResponse$json = {
  '1': 'DeleteBlobResponse',
  '2': [
    {'1': 'deleted', '3': 1, '4': 1, '5': 8, '10': 'deleted'},
  ],
};

/// Descriptor for `DeleteBlobResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteBlobResponseDescriptor = $convert.base64Decode(
    'ChJEZWxldGVCbG9iUmVzcG9uc2USGAoHZGVsZXRlZBgBIAEoCFIHZGVsZXRlZA==');
