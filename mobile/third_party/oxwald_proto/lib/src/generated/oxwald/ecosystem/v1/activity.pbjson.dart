//
//  Generated code. Do not modify.
//  source: oxwald/ecosystem/v1/activity.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use activityCardDescriptor instead')
const ActivityCard$json = {
  '1': 'ActivityCard',
  '2': [
    {'1': 'card_id', '3': 1, '4': 1, '5': 9, '10': 'cardId'},
    {'1': 'app_id', '3': 2, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'device_id', '3': 3, '4': 1, '5': 9, '10': 'deviceId'},
    {'1': 'title', '3': 4, '4': 1, '5': 9, '10': 'title'},
    {'1': 'subtitle', '3': 5, '4': 1, '5': 9, '10': 'subtitle'},
    {'1': 'progress', '3': 6, '4': 1, '5': 2, '10': 'progress'},
    {'1': 'deep_link', '3': 7, '4': 1, '5': 9, '10': 'deepLink'},
    {'1': 'thumbnail_url', '3': 8, '4': 1, '5': 9, '10': 'thumbnailUrl'},
    {'1': 'updated_at', '3': 9, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'updatedAt'},
    {'1': 'expires_at', '3': 10, '4': 1, '5': 11, '6': '.google.protobuf.Timestamp', '10': 'expiresAt'},
  ],
};

/// Descriptor for `ActivityCard`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List activityCardDescriptor = $convert.base64Decode(
    'CgxBY3Rpdml0eUNhcmQSFwoHY2FyZF9pZBgBIAEoCVIGY2FyZElkEhUKBmFwcF9pZBgCIAEoCV'
    'IFYXBwSWQSGwoJZGV2aWNlX2lkGAMgASgJUghkZXZpY2VJZBIUCgV0aXRsZRgEIAEoCVIFdGl0'
    'bGUSGgoIc3VidGl0bGUYBSABKAlSCHN1YnRpdGxlEhoKCHByb2dyZXNzGAYgASgCUghwcm9ncm'
    'VzcxIbCglkZWVwX2xpbmsYByABKAlSCGRlZXBMaW5rEiMKDXRodW1ibmFpbF91cmwYCCABKAlS'
    'DHRodW1ibmFpbFVybBI5Cgp1cGRhdGVkX2F0GAkgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbW'
    'VzdGFtcFIJdXBkYXRlZEF0EjkKCmV4cGlyZXNfYXQYCiABKAsyGi5nb29nbGUucHJvdG9idWYu'
    'VGltZXN0YW1wUglleHBpcmVzQXQ=');

@$core.Deprecated('Use upsertActivityCardRequestDescriptor instead')
const UpsertActivityCardRequest$json = {
  '1': 'UpsertActivityCardRequest',
  '2': [
    {'1': 'card', '3': 1, '4': 1, '5': 11, '6': '.oxwald.ecosystem.v1.ActivityCard', '10': 'card'},
  ],
};

/// Descriptor for `UpsertActivityCardRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertActivityCardRequestDescriptor = $convert.base64Decode(
    'ChlVcHNlcnRBY3Rpdml0eUNhcmRSZXF1ZXN0EjUKBGNhcmQYASABKAsyIS5veHdhbGQuZWNvc3'
    'lzdGVtLnYxLkFjdGl2aXR5Q2FyZFIEY2FyZA==');

@$core.Deprecated('Use upsertActivityCardResponseDescriptor instead')
const UpsertActivityCardResponse$json = {
  '1': 'UpsertActivityCardResponse',
  '2': [
    {'1': 'card', '3': 1, '4': 1, '5': 11, '6': '.oxwald.ecosystem.v1.ActivityCard', '10': 'card'},
  ],
};

/// Descriptor for `UpsertActivityCardResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List upsertActivityCardResponseDescriptor = $convert.base64Decode(
    'ChpVcHNlcnRBY3Rpdml0eUNhcmRSZXNwb25zZRI1CgRjYXJkGAEgASgLMiEub3h3YWxkLmVjb3'
    'N5c3RlbS52MS5BY3Rpdml0eUNhcmRSBGNhcmQ=');

@$core.Deprecated('Use clearActivityCardRequestDescriptor instead')
const ClearActivityCardRequest$json = {
  '1': 'ClearActivityCardRequest',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
    {'1': 'card_id', '3': 2, '4': 1, '5': 9, '10': 'cardId'},
  ],
};

/// Descriptor for `ClearActivityCardRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clearActivityCardRequestDescriptor = $convert.base64Decode(
    'ChhDbGVhckFjdGl2aXR5Q2FyZFJlcXVlc3QSFQoGYXBwX2lkGAEgASgJUgVhcHBJZBIXCgdjYX'
    'JkX2lkGAIgASgJUgZjYXJkSWQ=');

@$core.Deprecated('Use clearActivityCardResponseDescriptor instead')
const ClearActivityCardResponse$json = {
  '1': 'ClearActivityCardResponse',
  '2': [
    {'1': 'cleared', '3': 1, '4': 1, '5': 8, '10': 'cleared'},
  ],
};

/// Descriptor for `ClearActivityCardResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clearActivityCardResponseDescriptor = $convert.base64Decode(
    'ChlDbGVhckFjdGl2aXR5Q2FyZFJlc3BvbnNlEhgKB2NsZWFyZWQYASABKAhSB2NsZWFyZWQ=');

@$core.Deprecated('Use listActiveCardsRequestDescriptor instead')
const ListActiveCardsRequest$json = {
  '1': 'ListActiveCardsRequest',
  '2': [
    {'1': 'app_id', '3': 1, '4': 1, '5': 9, '10': 'appId'},
  ],
};

/// Descriptor for `ListActiveCardsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listActiveCardsRequestDescriptor = $convert.base64Decode(
    'ChZMaXN0QWN0aXZlQ2FyZHNSZXF1ZXN0EhUKBmFwcF9pZBgBIAEoCVIFYXBwSWQ=');

@$core.Deprecated('Use listActiveCardsResponseDescriptor instead')
const ListActiveCardsResponse$json = {
  '1': 'ListActiveCardsResponse',
  '2': [
    {'1': 'cards', '3': 1, '4': 3, '5': 11, '6': '.oxwald.ecosystem.v1.ActivityCard', '10': 'cards'},
  ],
};

/// Descriptor for `ListActiveCardsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listActiveCardsResponseDescriptor = $convert.base64Decode(
    'ChdMaXN0QWN0aXZlQ2FyZHNSZXNwb25zZRI3CgVjYXJkcxgBIAMoCzIhLm94d2FsZC5lY29zeX'
    'N0ZW0udjEuQWN0aXZpdHlDYXJkUgVjYXJkcw==');
