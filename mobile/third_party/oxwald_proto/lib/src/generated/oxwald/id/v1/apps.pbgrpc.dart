//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/apps.proto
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

import 'apps.pb.dart' as $3;

export 'apps.pb.dart';

@$pb.GrpcServiceName('oxwald.id.v1.AppsService')
class AppsServiceClient extends $grpc.Client {
  static final _$listApps = $grpc.ClientMethod<$3.ListAppsRequest, $3.ListAppsResponse>(
      '/oxwald.id.v1.AppsService/ListApps',
      ($3.ListAppsRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $3.ListAppsResponse.fromBuffer(value));
  static final _$getAppManifest = $grpc.ClientMethod<$3.GetAppManifestRequest, $3.GetAppManifestResponse>(
      '/oxwald.id.v1.AppsService/GetAppManifest',
      ($3.GetAppManifestRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $3.GetAppManifestResponse.fromBuffer(value));
  static final _$checkUpdates = $grpc.ClientMethod<$3.CheckUpdatesRequest, $3.CheckUpdatesResponse>(
      '/oxwald.id.v1.AppsService/CheckUpdates',
      ($3.CheckUpdatesRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $3.CheckUpdatesResponse.fromBuffer(value));
  static final _$publishRelease = $grpc.ClientMethod<$3.PublishReleaseRequest, $3.PublishReleaseResponse>(
      '/oxwald.id.v1.AppsService/PublishRelease',
      ($3.PublishReleaseRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $3.PublishReleaseResponse.fromBuffer(value));

  AppsServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$3.ListAppsResponse> listApps($3.ListAppsRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$listApps, request, options: options);
  }

  $grpc.ResponseFuture<$3.GetAppManifestResponse> getAppManifest($3.GetAppManifestRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$getAppManifest, request, options: options);
  }

  $grpc.ResponseFuture<$3.CheckUpdatesResponse> checkUpdates($3.CheckUpdatesRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$checkUpdates, request, options: options);
  }

  $grpc.ResponseFuture<$3.PublishReleaseResponse> publishRelease($3.PublishReleaseRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$publishRelease, request, options: options);
  }
}

@$pb.GrpcServiceName('oxwald.id.v1.AppsService')
abstract class AppsServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.id.v1.AppsService';

  AppsServiceBase() {
    $addMethod($grpc.ServiceMethod<$3.ListAppsRequest, $3.ListAppsResponse>(
        'ListApps',
        listApps_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $3.ListAppsRequest.fromBuffer(value),
        ($3.ListAppsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$3.GetAppManifestRequest, $3.GetAppManifestResponse>(
        'GetAppManifest',
        getAppManifest_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $3.GetAppManifestRequest.fromBuffer(value),
        ($3.GetAppManifestResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$3.CheckUpdatesRequest, $3.CheckUpdatesResponse>(
        'CheckUpdates',
        checkUpdates_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $3.CheckUpdatesRequest.fromBuffer(value),
        ($3.CheckUpdatesResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$3.PublishReleaseRequest, $3.PublishReleaseResponse>(
        'PublishRelease',
        publishRelease_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $3.PublishReleaseRequest.fromBuffer(value),
        ($3.PublishReleaseResponse value) => value.writeToBuffer()));
  }

  $async.Future<$3.ListAppsResponse> listApps_Pre($grpc.ServiceCall call, $async.Future<$3.ListAppsRequest> request) async {
    return listApps(call, await request);
  }

  $async.Future<$3.GetAppManifestResponse> getAppManifest_Pre($grpc.ServiceCall call, $async.Future<$3.GetAppManifestRequest> request) async {
    return getAppManifest(call, await request);
  }

  $async.Future<$3.CheckUpdatesResponse> checkUpdates_Pre($grpc.ServiceCall call, $async.Future<$3.CheckUpdatesRequest> request) async {
    return checkUpdates(call, await request);
  }

  $async.Future<$3.PublishReleaseResponse> publishRelease_Pre($grpc.ServiceCall call, $async.Future<$3.PublishReleaseRequest> request) async {
    return publishRelease(call, await request);
  }

  $async.Future<$3.ListAppsResponse> listApps($grpc.ServiceCall call, $3.ListAppsRequest request);
  $async.Future<$3.GetAppManifestResponse> getAppManifest($grpc.ServiceCall call, $3.GetAppManifestRequest request);
  $async.Future<$3.CheckUpdatesResponse> checkUpdates($grpc.ServiceCall call, $3.CheckUpdatesRequest request);
  $async.Future<$3.PublishReleaseResponse> publishRelease($grpc.ServiceCall call, $3.PublishReleaseRequest request);
}
