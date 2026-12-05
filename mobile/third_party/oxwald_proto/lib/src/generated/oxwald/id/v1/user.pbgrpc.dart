//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/user.proto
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

import 'user.pb.dart' as $4;

export 'user.pb.dart';

@$pb.GrpcServiceName('oxwald.id.v1.UserService')
class UserServiceClient extends $grpc.Client {
  static final _$getMyProfile = $grpc.ClientMethod<$4.GetMyProfileRequest, $4.GetMyProfileResponse>(
      '/oxwald.id.v1.UserService/GetMyProfile',
      ($4.GetMyProfileRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $4.GetMyProfileResponse.fromBuffer(value));
  static final _$updateMyProfile = $grpc.ClientMethod<$4.UpdateMyProfileRequest, $4.UpdateMyProfileResponse>(
      '/oxwald.id.v1.UserService/UpdateMyProfile',
      ($4.UpdateMyProfileRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $4.UpdateMyProfileResponse.fromBuffer(value));

  UserServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$4.GetMyProfileResponse> getMyProfile($4.GetMyProfileRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$getMyProfile, request, options: options);
  }

  $grpc.ResponseFuture<$4.UpdateMyProfileResponse> updateMyProfile($4.UpdateMyProfileRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$updateMyProfile, request, options: options);
  }
}

@$pb.GrpcServiceName('oxwald.id.v1.UserService')
abstract class UserServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.id.v1.UserService';

  UserServiceBase() {
    $addMethod($grpc.ServiceMethod<$4.GetMyProfileRequest, $4.GetMyProfileResponse>(
        'GetMyProfile',
        getMyProfile_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $4.GetMyProfileRequest.fromBuffer(value),
        ($4.GetMyProfileResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$4.UpdateMyProfileRequest, $4.UpdateMyProfileResponse>(
        'UpdateMyProfile',
        updateMyProfile_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $4.UpdateMyProfileRequest.fromBuffer(value),
        ($4.UpdateMyProfileResponse value) => value.writeToBuffer()));
  }

  $async.Future<$4.GetMyProfileResponse> getMyProfile_Pre($grpc.ServiceCall call, $async.Future<$4.GetMyProfileRequest> request) async {
    return getMyProfile(call, await request);
  }

  $async.Future<$4.UpdateMyProfileResponse> updateMyProfile_Pre($grpc.ServiceCall call, $async.Future<$4.UpdateMyProfileRequest> request) async {
    return updateMyProfile(call, await request);
  }

  $async.Future<$4.GetMyProfileResponse> getMyProfile($grpc.ServiceCall call, $4.GetMyProfileRequest request);
  $async.Future<$4.UpdateMyProfileResponse> updateMyProfile($grpc.ServiceCall call, $4.UpdateMyProfileRequest request);
}
