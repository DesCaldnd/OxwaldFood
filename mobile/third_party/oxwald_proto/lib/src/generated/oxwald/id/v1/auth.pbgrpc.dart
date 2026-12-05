//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/auth.proto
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

import 'auth.pb.dart' as $0;

export 'auth.pb.dart';

@$pb.GrpcServiceName('oxwald.id.v1.AuthService')
class AuthServiceClient extends $grpc.Client {
  static final _$startQrLogin = $grpc.ClientMethod<$0.StartQrLoginRequest, $0.StartQrLoginResponse>(
      '/oxwald.id.v1.AuthService/StartQrLogin',
      ($0.StartQrLoginRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.StartQrLoginResponse.fromBuffer(value));
  static final _$pollQrLogin = $grpc.ClientMethod<$0.PollQrLoginRequest, $0.PollQrLoginResponse>(
      '/oxwald.id.v1.AuthService/PollQrLogin',
      ($0.PollQrLoginRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.PollQrLoginResponse.fromBuffer(value));
  static final _$approveQrLogin = $grpc.ClientMethod<$0.ApproveQrLoginRequest, $0.ApproveQrLoginResponse>(
      '/oxwald.id.v1.AuthService/ApproveQrLogin',
      ($0.ApproveQrLoginRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.ApproveQrLoginResponse.fromBuffer(value));
  static final _$issueOfflinePassport = $grpc.ClientMethod<$0.IssueOfflinePassportRequest, $0.IssueOfflinePassportResponse>(
      '/oxwald.id.v1.AuthService/IssueOfflinePassport',
      ($0.IssueOfflinePassportRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.IssueOfflinePassportResponse.fromBuffer(value));
  static final _$subscribeRevocations = $grpc.ClientMethod<$0.SubscribeRevocationsRequest, $0.SubscribeRevocationsResponse>(
      '/oxwald.id.v1.AuthService/SubscribeRevocations',
      ($0.SubscribeRevocationsRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.SubscribeRevocationsResponse.fromBuffer(value));

  AuthServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$0.StartQrLoginResponse> startQrLogin($0.StartQrLoginRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$startQrLogin, request, options: options);
  }

  $grpc.ResponseStream<$0.PollQrLoginResponse> pollQrLogin($0.PollQrLoginRequest request, {$grpc.CallOptions? options}) {
    return $createStreamingCall(_$pollQrLogin, $async.Stream.fromIterable([request]), options: options);
  }

  $grpc.ResponseFuture<$0.ApproveQrLoginResponse> approveQrLogin($0.ApproveQrLoginRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$approveQrLogin, request, options: options);
  }

  $grpc.ResponseFuture<$0.IssueOfflinePassportResponse> issueOfflinePassport($0.IssueOfflinePassportRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$issueOfflinePassport, request, options: options);
  }

  $grpc.ResponseStream<$0.SubscribeRevocationsResponse> subscribeRevocations($0.SubscribeRevocationsRequest request, {$grpc.CallOptions? options}) {
    return $createStreamingCall(_$subscribeRevocations, $async.Stream.fromIterable([request]), options: options);
  }
}

@$pb.GrpcServiceName('oxwald.id.v1.AuthService')
abstract class AuthServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.id.v1.AuthService';

  AuthServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.StartQrLoginRequest, $0.StartQrLoginResponse>(
        'StartQrLogin',
        startQrLogin_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.StartQrLoginRequest.fromBuffer(value),
        ($0.StartQrLoginResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.PollQrLoginRequest, $0.PollQrLoginResponse>(
        'PollQrLogin',
        pollQrLogin_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $0.PollQrLoginRequest.fromBuffer(value),
        ($0.PollQrLoginResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ApproveQrLoginRequest, $0.ApproveQrLoginResponse>(
        'ApproveQrLogin',
        approveQrLogin_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ApproveQrLoginRequest.fromBuffer(value),
        ($0.ApproveQrLoginResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.IssueOfflinePassportRequest, $0.IssueOfflinePassportResponse>(
        'IssueOfflinePassport',
        issueOfflinePassport_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.IssueOfflinePassportRequest.fromBuffer(value),
        ($0.IssueOfflinePassportResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SubscribeRevocationsRequest, $0.SubscribeRevocationsResponse>(
        'SubscribeRevocations',
        subscribeRevocations_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $0.SubscribeRevocationsRequest.fromBuffer(value),
        ($0.SubscribeRevocationsResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.StartQrLoginResponse> startQrLogin_Pre($grpc.ServiceCall call, $async.Future<$0.StartQrLoginRequest> request) async {
    return startQrLogin(call, await request);
  }

  $async.Stream<$0.PollQrLoginResponse> pollQrLogin_Pre($grpc.ServiceCall call, $async.Future<$0.PollQrLoginRequest> request) async* {
    yield* pollQrLogin(call, await request);
  }

  $async.Future<$0.ApproveQrLoginResponse> approveQrLogin_Pre($grpc.ServiceCall call, $async.Future<$0.ApproveQrLoginRequest> request) async {
    return approveQrLogin(call, await request);
  }

  $async.Future<$0.IssueOfflinePassportResponse> issueOfflinePassport_Pre($grpc.ServiceCall call, $async.Future<$0.IssueOfflinePassportRequest> request) async {
    return issueOfflinePassport(call, await request);
  }

  $async.Stream<$0.SubscribeRevocationsResponse> subscribeRevocations_Pre($grpc.ServiceCall call, $async.Future<$0.SubscribeRevocationsRequest> request) async* {
    yield* subscribeRevocations(call, await request);
  }

  $async.Future<$0.StartQrLoginResponse> startQrLogin($grpc.ServiceCall call, $0.StartQrLoginRequest request);
  $async.Stream<$0.PollQrLoginResponse> pollQrLogin($grpc.ServiceCall call, $0.PollQrLoginRequest request);
  $async.Future<$0.ApproveQrLoginResponse> approveQrLogin($grpc.ServiceCall call, $0.ApproveQrLoginRequest request);
  $async.Future<$0.IssueOfflinePassportResponse> issueOfflinePassport($grpc.ServiceCall call, $0.IssueOfflinePassportRequest request);
  $async.Stream<$0.SubscribeRevocationsResponse> subscribeRevocations($grpc.ServiceCall call, $0.SubscribeRevocationsRequest request);
}
