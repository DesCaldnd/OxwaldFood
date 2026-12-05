//
//  Generated code. Do not modify.
//  source: oxwald/ecosystem/v1/activity.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'activity.pb.dart' as $1;

export 'activity.pb.dart';

@$pb.GrpcServiceName('oxwald.ecosystem.v1.ActivityService')
class ActivityServiceClient extends $grpc.Client {
  static final _$upsertActivityCard = $grpc.ClientMethod<$1.UpsertActivityCardRequest, $1.UpsertActivityCardResponse>(
      '/oxwald.ecosystem.v1.ActivityService/UpsertActivityCard',
      ($1.UpsertActivityCardRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.UpsertActivityCardResponse.fromBuffer(value));
  static final _$clearActivityCard = $grpc.ClientMethod<$1.ClearActivityCardRequest, $1.ClearActivityCardResponse>(
      '/oxwald.ecosystem.v1.ActivityService/ClearActivityCard',
      ($1.ClearActivityCardRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.ClearActivityCardResponse.fromBuffer(value));
  static final _$listActiveCards = $grpc.ClientMethod<$1.ListActiveCardsRequest, $1.ListActiveCardsResponse>(
      '/oxwald.ecosystem.v1.ActivityService/ListActiveCards',
      ($1.ListActiveCardsRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.ListActiveCardsResponse.fromBuffer(value));

  ActivityServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$1.UpsertActivityCardResponse> upsertActivityCard($1.UpsertActivityCardRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$upsertActivityCard, request, options: options);
  }

  $grpc.ResponseFuture<$1.ClearActivityCardResponse> clearActivityCard($1.ClearActivityCardRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$clearActivityCard, request, options: options);
  }

  $grpc.ResponseFuture<$1.ListActiveCardsResponse> listActiveCards($1.ListActiveCardsRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$listActiveCards, request, options: options);
  }
}

@$pb.GrpcServiceName('oxwald.ecosystem.v1.ActivityService')
abstract class ActivityServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.ecosystem.v1.ActivityService';

  ActivityServiceBase() {
    $addMethod($grpc.ServiceMethod<$1.UpsertActivityCardRequest, $1.UpsertActivityCardResponse>(
        'UpsertActivityCard',
        upsertActivityCard_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.UpsertActivityCardRequest.fromBuffer(value),
        ($1.UpsertActivityCardResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.ClearActivityCardRequest, $1.ClearActivityCardResponse>(
        'ClearActivityCard',
        clearActivityCard_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.ClearActivityCardRequest.fromBuffer(value),
        ($1.ClearActivityCardResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.ListActiveCardsRequest, $1.ListActiveCardsResponse>(
        'ListActiveCards',
        listActiveCards_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.ListActiveCardsRequest.fromBuffer(value),
        ($1.ListActiveCardsResponse value) => value.writeToBuffer()));
  }

  $async.Future<$1.UpsertActivityCardResponse> upsertActivityCard_Pre($grpc.ServiceCall call, $async.Future<$1.UpsertActivityCardRequest> request) async {
    return upsertActivityCard(call, await request);
  }

  $async.Future<$1.ClearActivityCardResponse> clearActivityCard_Pre($grpc.ServiceCall call, $async.Future<$1.ClearActivityCardRequest> request) async {
    return clearActivityCard(call, await request);
  }

  $async.Future<$1.ListActiveCardsResponse> listActiveCards_Pre($grpc.ServiceCall call, $async.Future<$1.ListActiveCardsRequest> request) async {
    return listActiveCards(call, await request);
  }

  $async.Future<$1.UpsertActivityCardResponse> upsertActivityCard($grpc.ServiceCall call, $1.UpsertActivityCardRequest request);
  $async.Future<$1.ClearActivityCardResponse> clearActivityCard($grpc.ServiceCall call, $1.ClearActivityCardRequest request);
  $async.Future<$1.ListActiveCardsResponse> listActiveCards($grpc.ServiceCall call, $1.ListActiveCardsRequest request);
}
