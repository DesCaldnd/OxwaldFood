//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/vault.proto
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

import 'vault.pb.dart' as $5;

export 'vault.pb.dart';

@$pb.GrpcServiceName('oxwald.id.v1.VaultService')
class VaultServiceClient extends $grpc.Client {
  static final _$getVaultMeta = $grpc.ClientMethod<$5.GetVaultMetaRequest, $5.GetVaultMetaResponse>(
      '/oxwald.id.v1.VaultService/GetVaultMeta',
      ($5.GetVaultMetaRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $5.GetVaultMetaResponse.fromBuffer(value));
  static final _$uploadBlob = $grpc.ClientMethod<$5.UploadBlobRequest, $5.UploadBlobResponse>(
      '/oxwald.id.v1.VaultService/UploadBlob',
      ($5.UploadBlobRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $5.UploadBlobResponse.fromBuffer(value));
  static final _$downloadBlob = $grpc.ClientMethod<$5.DownloadBlobRequest, $5.DownloadBlobResponse>(
      '/oxwald.id.v1.VaultService/DownloadBlob',
      ($5.DownloadBlobRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $5.DownloadBlobResponse.fromBuffer(value));
  static final _$deleteBlob = $grpc.ClientMethod<$5.DeleteBlobRequest, $5.DeleteBlobResponse>(
      '/oxwald.id.v1.VaultService/DeleteBlob',
      ($5.DeleteBlobRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $5.DeleteBlobResponse.fromBuffer(value));

  VaultServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$5.GetVaultMetaResponse> getVaultMeta($5.GetVaultMetaRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$getVaultMeta, request, options: options);
  }

  $grpc.ResponseFuture<$5.UploadBlobResponse> uploadBlob($async.Stream<$5.UploadBlobRequest> request, {$grpc.CallOptions? options}) {
    return $createStreamingCall(_$uploadBlob, request, options: options).single;
  }

  $grpc.ResponseStream<$5.DownloadBlobResponse> downloadBlob($5.DownloadBlobRequest request, {$grpc.CallOptions? options}) {
    return $createStreamingCall(_$downloadBlob, $async.Stream.fromIterable([request]), options: options);
  }

  $grpc.ResponseFuture<$5.DeleteBlobResponse> deleteBlob($5.DeleteBlobRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$deleteBlob, request, options: options);
  }
}

@$pb.GrpcServiceName('oxwald.id.v1.VaultService')
abstract class VaultServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.id.v1.VaultService';

  VaultServiceBase() {
    $addMethod($grpc.ServiceMethod<$5.GetVaultMetaRequest, $5.GetVaultMetaResponse>(
        'GetVaultMeta',
        getVaultMeta_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $5.GetVaultMetaRequest.fromBuffer(value),
        ($5.GetVaultMetaResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$5.UploadBlobRequest, $5.UploadBlobResponse>(
        'UploadBlob',
        uploadBlob,
        true,
        false,
        ($core.List<$core.int> value) => $5.UploadBlobRequest.fromBuffer(value),
        ($5.UploadBlobResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$5.DownloadBlobRequest, $5.DownloadBlobResponse>(
        'DownloadBlob',
        downloadBlob_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $5.DownloadBlobRequest.fromBuffer(value),
        ($5.DownloadBlobResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$5.DeleteBlobRequest, $5.DeleteBlobResponse>(
        'DeleteBlob',
        deleteBlob_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $5.DeleteBlobRequest.fromBuffer(value),
        ($5.DeleteBlobResponse value) => value.writeToBuffer()));
  }

  $async.Future<$5.GetVaultMetaResponse> getVaultMeta_Pre($grpc.ServiceCall call, $async.Future<$5.GetVaultMetaRequest> request) async {
    return getVaultMeta(call, await request);
  }

  $async.Stream<$5.DownloadBlobResponse> downloadBlob_Pre($grpc.ServiceCall call, $async.Future<$5.DownloadBlobRequest> request) async* {
    yield* downloadBlob(call, await request);
  }

  $async.Future<$5.DeleteBlobResponse> deleteBlob_Pre($grpc.ServiceCall call, $async.Future<$5.DeleteBlobRequest> request) async {
    return deleteBlob(call, await request);
  }

  $async.Future<$5.GetVaultMetaResponse> getVaultMeta($grpc.ServiceCall call, $5.GetVaultMetaRequest request);
  $async.Future<$5.UploadBlobResponse> uploadBlob($grpc.ServiceCall call, $async.Stream<$5.UploadBlobRequest> request);
  $async.Stream<$5.DownloadBlobResponse> downloadBlob($grpc.ServiceCall call, $5.DownloadBlobRequest request);
  $async.Future<$5.DeleteBlobResponse> deleteBlob($grpc.ServiceCall call, $5.DeleteBlobRequest request);
}
