//
//  Generated code. Do not modify.
//  source: oxwald/pulse/v1/ingest.proto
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

import 'ingest.pb.dart' as $0;

export 'ingest.pb.dart';

@$pb.GrpcServiceName('oxwald.pulse.v1.PulseIngestService')
class PulseIngestServiceClient extends $grpc.Client {
  static final _$ingestBatch = $grpc.ClientMethod<$0.IngestBatchRequest, $0.IngestBatchResponse>(
      '/oxwald.pulse.v1.PulseIngestService/IngestBatch',
      ($0.IngestBatchRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.IngestBatchResponse.fromBuffer(value));

  PulseIngestServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$0.IngestBatchResponse> ingestBatch($0.IngestBatchRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$ingestBatch, request, options: options);
  }
}

@$pb.GrpcServiceName('oxwald.pulse.v1.PulseIngestService')
abstract class PulseIngestServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.pulse.v1.PulseIngestService';

  PulseIngestServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.IngestBatchRequest, $0.IngestBatchResponse>(
        'IngestBatch',
        ingestBatch_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.IngestBatchRequest.fromBuffer(value),
        ($0.IngestBatchResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.IngestBatchResponse> ingestBatch_Pre($grpc.ServiceCall call, $async.Future<$0.IngestBatchRequest> request) async {
    return ingestBatch(call, await request);
  }

  $async.Future<$0.IngestBatchResponse> ingestBatch($grpc.ServiceCall call, $0.IngestBatchRequest request);
}
