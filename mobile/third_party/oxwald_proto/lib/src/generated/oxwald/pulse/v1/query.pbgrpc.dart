//
//  Generated code. Do not modify.
//  source: oxwald/pulse/v1/query.proto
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

import 'query.pb.dart' as $1;

export 'query.pb.dart';

@$pb.GrpcServiceName('oxwald.pulse.v1.PulseQueryService')
class PulseQueryServiceClient extends $grpc.Client {
  static final _$querySummary = $grpc.ClientMethod<$1.QuerySummaryRequest, $1.QuerySummaryResponse>(
      '/oxwald.pulse.v1.PulseQueryService/QuerySummary',
      ($1.QuerySummaryRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.QuerySummaryResponse.fromBuffer(value));
  static final _$queryTimeSeries = $grpc.ClientMethod<$1.QueryTimeSeriesRequest, $1.QueryTimeSeriesResponse>(
      '/oxwald.pulse.v1.PulseQueryService/QueryTimeSeries',
      ($1.QueryTimeSeriesRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.QueryTimeSeriesResponse.fromBuffer(value));
  static final _$queryAppBreakdown = $grpc.ClientMethod<$1.QueryAppBreakdownRequest, $1.QueryAppBreakdownResponse>(
      '/oxwald.pulse.v1.PulseQueryService/QueryAppBreakdown',
      ($1.QueryAppBreakdownRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.QueryAppBreakdownResponse.fromBuffer(value));
  static final _$queryWrapped = $grpc.ClientMethod<$1.QueryWrappedRequest, $1.QueryWrappedResponse>(
      '/oxwald.pulse.v1.PulseQueryService/QueryWrapped',
      ($1.QueryWrappedRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.QueryWrappedResponse.fromBuffer(value));
  static final _$getStorageUsage = $grpc.ClientMethod<$1.GetStorageUsageRequest, $1.GetStorageUsageResponse>(
      '/oxwald.pulse.v1.PulseQueryService/GetStorageUsage',
      ($1.GetStorageUsageRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.GetStorageUsageResponse.fromBuffer(value));

  PulseQueryServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$1.QuerySummaryResponse> querySummary($1.QuerySummaryRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$querySummary, request, options: options);
  }

  $grpc.ResponseFuture<$1.QueryTimeSeriesResponse> queryTimeSeries($1.QueryTimeSeriesRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$queryTimeSeries, request, options: options);
  }

  $grpc.ResponseFuture<$1.QueryAppBreakdownResponse> queryAppBreakdown($1.QueryAppBreakdownRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$queryAppBreakdown, request, options: options);
  }

  $grpc.ResponseFuture<$1.QueryWrappedResponse> queryWrapped($1.QueryWrappedRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$queryWrapped, request, options: options);
  }

  $grpc.ResponseFuture<$1.GetStorageUsageResponse> getStorageUsage($1.GetStorageUsageRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$getStorageUsage, request, options: options);
  }
}

@$pb.GrpcServiceName('oxwald.pulse.v1.PulseQueryService')
abstract class PulseQueryServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.pulse.v1.PulseQueryService';

  PulseQueryServiceBase() {
    $addMethod($grpc.ServiceMethod<$1.QuerySummaryRequest, $1.QuerySummaryResponse>(
        'QuerySummary',
        querySummary_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.QuerySummaryRequest.fromBuffer(value),
        ($1.QuerySummaryResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.QueryTimeSeriesRequest, $1.QueryTimeSeriesResponse>(
        'QueryTimeSeries',
        queryTimeSeries_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.QueryTimeSeriesRequest.fromBuffer(value),
        ($1.QueryTimeSeriesResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.QueryAppBreakdownRequest, $1.QueryAppBreakdownResponse>(
        'QueryAppBreakdown',
        queryAppBreakdown_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.QueryAppBreakdownRequest.fromBuffer(value),
        ($1.QueryAppBreakdownResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.QueryWrappedRequest, $1.QueryWrappedResponse>(
        'QueryWrapped',
        queryWrapped_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.QueryWrappedRequest.fromBuffer(value),
        ($1.QueryWrappedResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.GetStorageUsageRequest, $1.GetStorageUsageResponse>(
        'GetStorageUsage',
        getStorageUsage_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.GetStorageUsageRequest.fromBuffer(value),
        ($1.GetStorageUsageResponse value) => value.writeToBuffer()));
  }

  $async.Future<$1.QuerySummaryResponse> querySummary_Pre($grpc.ServiceCall call, $async.Future<$1.QuerySummaryRequest> request) async {
    return querySummary(call, await request);
  }

  $async.Future<$1.QueryTimeSeriesResponse> queryTimeSeries_Pre($grpc.ServiceCall call, $async.Future<$1.QueryTimeSeriesRequest> request) async {
    return queryTimeSeries(call, await request);
  }

  $async.Future<$1.QueryAppBreakdownResponse> queryAppBreakdown_Pre($grpc.ServiceCall call, $async.Future<$1.QueryAppBreakdownRequest> request) async {
    return queryAppBreakdown(call, await request);
  }

  $async.Future<$1.QueryWrappedResponse> queryWrapped_Pre($grpc.ServiceCall call, $async.Future<$1.QueryWrappedRequest> request) async {
    return queryWrapped(call, await request);
  }

  $async.Future<$1.GetStorageUsageResponse> getStorageUsage_Pre($grpc.ServiceCall call, $async.Future<$1.GetStorageUsageRequest> request) async {
    return getStorageUsage(call, await request);
  }

  $async.Future<$1.QuerySummaryResponse> querySummary($grpc.ServiceCall call, $1.QuerySummaryRequest request);
  $async.Future<$1.QueryTimeSeriesResponse> queryTimeSeries($grpc.ServiceCall call, $1.QueryTimeSeriesRequest request);
  $async.Future<$1.QueryAppBreakdownResponse> queryAppBreakdown($grpc.ServiceCall call, $1.QueryAppBreakdownRequest request);
  $async.Future<$1.QueryWrappedResponse> queryWrapped($grpc.ServiceCall call, $1.QueryWrappedRequest request);
  $async.Future<$1.GetStorageUsageResponse> getStorageUsage($grpc.ServiceCall call, $1.GetStorageUsageRequest request);
}
