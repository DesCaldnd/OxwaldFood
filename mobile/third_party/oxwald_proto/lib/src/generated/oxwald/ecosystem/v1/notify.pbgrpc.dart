//
//  Generated code. Do not modify.
//  source: oxwald/ecosystem/v1/notify.proto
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

import 'notify.pb.dart' as $2;

export 'notify.pb.dart';

@$pb.GrpcServiceName('oxwald.ecosystem.v1.NotifyService')
class NotifyServiceClient extends $grpc.Client {
  static final _$pushNotification = $grpc.ClientMethod<$2.PushNotificationRequest, $2.PushNotificationResponse>(
      '/oxwald.ecosystem.v1.NotifyService/PushNotification',
      ($2.PushNotificationRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.PushNotificationResponse.fromBuffer(value));
  static final _$subscribeNotifications = $grpc.ClientMethod<$2.SubscribeNotificationsRequest, $2.SubscribeNotificationsResponse>(
      '/oxwald.ecosystem.v1.NotifyService/SubscribeNotifications',
      ($2.SubscribeNotificationsRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.SubscribeNotificationsResponse.fromBuffer(value));
  static final _$markRead = $grpc.ClientMethod<$2.MarkReadRequest, $2.MarkReadResponse>(
      '/oxwald.ecosystem.v1.NotifyService/MarkRead',
      ($2.MarkReadRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.MarkReadResponse.fromBuffer(value));
  static final _$executeNotificationAction = $grpc.ClientMethod<$2.ExecuteNotificationActionRequest, $2.ExecuteNotificationActionResponse>(
      '/oxwald.ecosystem.v1.NotifyService/ExecuteNotificationAction',
      ($2.ExecuteNotificationActionRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.ExecuteNotificationActionResponse.fromBuffer(value));

  NotifyServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$2.PushNotificationResponse> pushNotification($2.PushNotificationRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$pushNotification, request, options: options);
  }

  $grpc.ResponseStream<$2.SubscribeNotificationsResponse> subscribeNotifications($2.SubscribeNotificationsRequest request, {$grpc.CallOptions? options}) {
    return $createStreamingCall(_$subscribeNotifications, $async.Stream.fromIterable([request]), options: options);
  }

  $grpc.ResponseFuture<$2.MarkReadResponse> markRead($2.MarkReadRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$markRead, request, options: options);
  }

  $grpc.ResponseFuture<$2.ExecuteNotificationActionResponse> executeNotificationAction($2.ExecuteNotificationActionRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$executeNotificationAction, request, options: options);
  }
}

@$pb.GrpcServiceName('oxwald.ecosystem.v1.NotifyService')
abstract class NotifyServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.ecosystem.v1.NotifyService';

  NotifyServiceBase() {
    $addMethod($grpc.ServiceMethod<$2.PushNotificationRequest, $2.PushNotificationResponse>(
        'PushNotification',
        pushNotification_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.PushNotificationRequest.fromBuffer(value),
        ($2.PushNotificationResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$2.SubscribeNotificationsRequest, $2.SubscribeNotificationsResponse>(
        'SubscribeNotifications',
        subscribeNotifications_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $2.SubscribeNotificationsRequest.fromBuffer(value),
        ($2.SubscribeNotificationsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$2.MarkReadRequest, $2.MarkReadResponse>(
        'MarkRead',
        markRead_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.MarkReadRequest.fromBuffer(value),
        ($2.MarkReadResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$2.ExecuteNotificationActionRequest, $2.ExecuteNotificationActionResponse>(
        'ExecuteNotificationAction',
        executeNotificationAction_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.ExecuteNotificationActionRequest.fromBuffer(value),
        ($2.ExecuteNotificationActionResponse value) => value.writeToBuffer()));
  }

  $async.Future<$2.PushNotificationResponse> pushNotification_Pre($grpc.ServiceCall call, $async.Future<$2.PushNotificationRequest> request) async {
    return pushNotification(call, await request);
  }

  $async.Stream<$2.SubscribeNotificationsResponse> subscribeNotifications_Pre($grpc.ServiceCall call, $async.Future<$2.SubscribeNotificationsRequest> request) async* {
    yield* subscribeNotifications(call, await request);
  }

  $async.Future<$2.MarkReadResponse> markRead_Pre($grpc.ServiceCall call, $async.Future<$2.MarkReadRequest> request) async {
    return markRead(call, await request);
  }

  $async.Future<$2.ExecuteNotificationActionResponse> executeNotificationAction_Pre($grpc.ServiceCall call, $async.Future<$2.ExecuteNotificationActionRequest> request) async {
    return executeNotificationAction(call, await request);
  }

  $async.Future<$2.PushNotificationResponse> pushNotification($grpc.ServiceCall call, $2.PushNotificationRequest request);
  $async.Stream<$2.SubscribeNotificationsResponse> subscribeNotifications($grpc.ServiceCall call, $2.SubscribeNotificationsRequest request);
  $async.Future<$2.MarkReadResponse> markRead($grpc.ServiceCall call, $2.MarkReadRequest request);
  $async.Future<$2.ExecuteNotificationActionResponse> executeNotificationAction($grpc.ServiceCall call, $2.ExecuteNotificationActionRequest request);
}
