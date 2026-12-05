//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/devices.proto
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

import 'devices.pb.dart' as $2;

export 'devices.pb.dart';

@$pb.GrpcServiceName('oxwald.id.v1.DevicesService')
class DevicesServiceClient extends $grpc.Client {
  static final _$registerDevice = $grpc.ClientMethod<$2.RegisterDeviceRequest, $2.RegisterDeviceResponse>(
      '/oxwald.id.v1.DevicesService/RegisterDevice',
      ($2.RegisterDeviceRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.RegisterDeviceResponse.fromBuffer(value));
  static final _$updateDeviceHeartbeat = $grpc.ClientMethod<$2.UpdateDeviceHeartbeatRequest, $2.UpdateDeviceHeartbeatResponse>(
      '/oxwald.id.v1.DevicesService/UpdateDeviceHeartbeat',
      ($2.UpdateDeviceHeartbeatRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.UpdateDeviceHeartbeatResponse.fromBuffer(value));
  static final _$listMyDevices = $grpc.ClientMethod<$2.ListMyDevicesRequest, $2.ListMyDevicesResponse>(
      '/oxwald.id.v1.DevicesService/ListMyDevices',
      ($2.ListMyDevicesRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.ListMyDevicesResponse.fromBuffer(value));
  static final _$revokeDevice = $grpc.ClientMethod<$2.RevokeDeviceRequest, $2.RevokeDeviceResponse>(
      '/oxwald.id.v1.DevicesService/RevokeDevice',
      ($2.RevokeDeviceRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.RevokeDeviceResponse.fromBuffer(value));
  static final _$listGroupDeviceKeys = $grpc.ClientMethod<$2.ListGroupDeviceKeysRequest, $2.ListGroupDeviceKeysResponse>(
      '/oxwald.id.v1.DevicesService/ListGroupDeviceKeys',
      ($2.ListGroupDeviceKeysRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.ListGroupDeviceKeysResponse.fromBuffer(value));
  static final _$publishP2PEndpoint = $grpc.ClientMethod<$2.PublishP2PEndpointRequest, $2.PublishP2PEndpointResponse>(
      '/oxwald.id.v1.DevicesService/PublishP2PEndpoint',
      ($2.PublishP2PEndpointRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.PublishP2PEndpointResponse.fromBuffer(value));
  static final _$watchGroupPeers = $grpc.ClientMethod<$2.WatchGroupPeersRequest, $2.WatchGroupPeersResponse>(
      '/oxwald.id.v1.DevicesService/WatchGroupPeers',
      ($2.WatchGroupPeersRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.WatchGroupPeersResponse.fromBuffer(value));

  DevicesServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$2.RegisterDeviceResponse> registerDevice($2.RegisterDeviceRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$registerDevice, request, options: options);
  }

  $grpc.ResponseFuture<$2.UpdateDeviceHeartbeatResponse> updateDeviceHeartbeat($2.UpdateDeviceHeartbeatRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$updateDeviceHeartbeat, request, options: options);
  }

  $grpc.ResponseFuture<$2.ListMyDevicesResponse> listMyDevices($2.ListMyDevicesRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$listMyDevices, request, options: options);
  }

  $grpc.ResponseFuture<$2.RevokeDeviceResponse> revokeDevice($2.RevokeDeviceRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$revokeDevice, request, options: options);
  }

  $grpc.ResponseFuture<$2.ListGroupDeviceKeysResponse> listGroupDeviceKeys($2.ListGroupDeviceKeysRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$listGroupDeviceKeys, request, options: options);
  }

  $grpc.ResponseFuture<$2.PublishP2PEndpointResponse> publishP2PEndpoint($2.PublishP2PEndpointRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$publishP2PEndpoint, request, options: options);
  }

  $grpc.ResponseStream<$2.WatchGroupPeersResponse> watchGroupPeers($2.WatchGroupPeersRequest request, {$grpc.CallOptions? options}) {
    return $createStreamingCall(_$watchGroupPeers, $async.Stream.fromIterable([request]), options: options);
  }
}

@$pb.GrpcServiceName('oxwald.id.v1.DevicesService')
abstract class DevicesServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.id.v1.DevicesService';

  DevicesServiceBase() {
    $addMethod($grpc.ServiceMethod<$2.RegisterDeviceRequest, $2.RegisterDeviceResponse>(
        'RegisterDevice',
        registerDevice_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.RegisterDeviceRequest.fromBuffer(value),
        ($2.RegisterDeviceResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$2.UpdateDeviceHeartbeatRequest, $2.UpdateDeviceHeartbeatResponse>(
        'UpdateDeviceHeartbeat',
        updateDeviceHeartbeat_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.UpdateDeviceHeartbeatRequest.fromBuffer(value),
        ($2.UpdateDeviceHeartbeatResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$2.ListMyDevicesRequest, $2.ListMyDevicesResponse>(
        'ListMyDevices',
        listMyDevices_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.ListMyDevicesRequest.fromBuffer(value),
        ($2.ListMyDevicesResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$2.RevokeDeviceRequest, $2.RevokeDeviceResponse>(
        'RevokeDevice',
        revokeDevice_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.RevokeDeviceRequest.fromBuffer(value),
        ($2.RevokeDeviceResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$2.ListGroupDeviceKeysRequest, $2.ListGroupDeviceKeysResponse>(
        'ListGroupDeviceKeys',
        listGroupDeviceKeys_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.ListGroupDeviceKeysRequest.fromBuffer(value),
        ($2.ListGroupDeviceKeysResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$2.PublishP2PEndpointRequest, $2.PublishP2PEndpointResponse>(
        'PublishP2PEndpoint',
        publishP2PEndpoint_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.PublishP2PEndpointRequest.fromBuffer(value),
        ($2.PublishP2PEndpointResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$2.WatchGroupPeersRequest, $2.WatchGroupPeersResponse>(
        'WatchGroupPeers',
        watchGroupPeers_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $2.WatchGroupPeersRequest.fromBuffer(value),
        ($2.WatchGroupPeersResponse value) => value.writeToBuffer()));
  }

  $async.Future<$2.RegisterDeviceResponse> registerDevice_Pre($grpc.ServiceCall call, $async.Future<$2.RegisterDeviceRequest> request) async {
    return registerDevice(call, await request);
  }

  $async.Future<$2.UpdateDeviceHeartbeatResponse> updateDeviceHeartbeat_Pre($grpc.ServiceCall call, $async.Future<$2.UpdateDeviceHeartbeatRequest> request) async {
    return updateDeviceHeartbeat(call, await request);
  }

  $async.Future<$2.ListMyDevicesResponse> listMyDevices_Pre($grpc.ServiceCall call, $async.Future<$2.ListMyDevicesRequest> request) async {
    return listMyDevices(call, await request);
  }

  $async.Future<$2.RevokeDeviceResponse> revokeDevice_Pre($grpc.ServiceCall call, $async.Future<$2.RevokeDeviceRequest> request) async {
    return revokeDevice(call, await request);
  }

  $async.Future<$2.ListGroupDeviceKeysResponse> listGroupDeviceKeys_Pre($grpc.ServiceCall call, $async.Future<$2.ListGroupDeviceKeysRequest> request) async {
    return listGroupDeviceKeys(call, await request);
  }

  $async.Future<$2.PublishP2PEndpointResponse> publishP2PEndpoint_Pre($grpc.ServiceCall call, $async.Future<$2.PublishP2PEndpointRequest> request) async {
    return publishP2PEndpoint(call, await request);
  }

  $async.Stream<$2.WatchGroupPeersResponse> watchGroupPeers_Pre($grpc.ServiceCall call, $async.Future<$2.WatchGroupPeersRequest> request) async* {
    yield* watchGroupPeers(call, await request);
  }

  $async.Future<$2.RegisterDeviceResponse> registerDevice($grpc.ServiceCall call, $2.RegisterDeviceRequest request);
  $async.Future<$2.UpdateDeviceHeartbeatResponse> updateDeviceHeartbeat($grpc.ServiceCall call, $2.UpdateDeviceHeartbeatRequest request);
  $async.Future<$2.ListMyDevicesResponse> listMyDevices($grpc.ServiceCall call, $2.ListMyDevicesRequest request);
  $async.Future<$2.RevokeDeviceResponse> revokeDevice($grpc.ServiceCall call, $2.RevokeDeviceRequest request);
  $async.Future<$2.ListGroupDeviceKeysResponse> listGroupDeviceKeys($grpc.ServiceCall call, $2.ListGroupDeviceKeysRequest request);
  $async.Future<$2.PublishP2PEndpointResponse> publishP2PEndpoint($grpc.ServiceCall call, $2.PublishP2PEndpointRequest request);
  $async.Stream<$2.WatchGroupPeersResponse> watchGroupPeers($grpc.ServiceCall call, $2.WatchGroupPeersRequest request);
}
