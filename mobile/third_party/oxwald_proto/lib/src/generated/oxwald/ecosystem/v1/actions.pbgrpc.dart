//
//  Generated code. Do not modify.
//  source: oxwald/ecosystem/v1/actions.proto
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

import 'actions.pb.dart' as $0;

export 'actions.pb.dart';

@$pb.GrpcServiceName('oxwald.ecosystem.v1.ActionService')
class ActionServiceClient extends $grpc.Client {
  static final _$emitEvent = $grpc.ClientMethod<$0.EmitEventRequest, $0.EmitEventResponse>(
      '/oxwald.ecosystem.v1.ActionService/EmitEvent',
      ($0.EmitEventRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.EmitEventResponse.fromBuffer(value));
  static final _$listMyRules = $grpc.ClientMethod<$0.ListMyRulesRequest, $0.ListMyRulesResponse>(
      '/oxwald.ecosystem.v1.ActionService/ListMyRules',
      ($0.ListMyRulesRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.ListMyRulesResponse.fromBuffer(value));
  static final _$upsertRule = $grpc.ClientMethod<$0.UpsertRuleRequest, $0.UpsertRuleResponse>(
      '/oxwald.ecosystem.v1.ActionService/UpsertRule',
      ($0.UpsertRuleRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.UpsertRuleResponse.fromBuffer(value));
  static final _$resolveFileHandler = $grpc.ClientMethod<$0.ResolveFileHandlerRequest, $0.ResolveFileHandlerResponse>(
      '/oxwald.ecosystem.v1.ActionService/ResolveFileHandler',
      ($0.ResolveFileHandlerRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.ResolveFileHandlerResponse.fromBuffer(value));

  ActionServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$0.EmitEventResponse> emitEvent($0.EmitEventRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$emitEvent, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListMyRulesResponse> listMyRules($0.ListMyRulesRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$listMyRules, request, options: options);
  }

  $grpc.ResponseFuture<$0.UpsertRuleResponse> upsertRule($0.UpsertRuleRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$upsertRule, request, options: options);
  }

  $grpc.ResponseFuture<$0.ResolveFileHandlerResponse> resolveFileHandler($0.ResolveFileHandlerRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$resolveFileHandler, request, options: options);
  }
}

@$pb.GrpcServiceName('oxwald.ecosystem.v1.ActionService')
abstract class ActionServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.ecosystem.v1.ActionService';

  ActionServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.EmitEventRequest, $0.EmitEventResponse>(
        'EmitEvent',
        emitEvent_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmitEventRequest.fromBuffer(value),
        ($0.EmitEventResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListMyRulesRequest, $0.ListMyRulesResponse>(
        'ListMyRules',
        listMyRules_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ListMyRulesRequest.fromBuffer(value),
        ($0.ListMyRulesResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpsertRuleRequest, $0.UpsertRuleResponse>(
        'UpsertRule',
        upsertRule_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UpsertRuleRequest.fromBuffer(value),
        ($0.UpsertRuleResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ResolveFileHandlerRequest, $0.ResolveFileHandlerResponse>(
        'ResolveFileHandler',
        resolveFileHandler_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ResolveFileHandlerRequest.fromBuffer(value),
        ($0.ResolveFileHandlerResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.EmitEventResponse> emitEvent_Pre($grpc.ServiceCall call, $async.Future<$0.EmitEventRequest> request) async {
    return emitEvent(call, await request);
  }

  $async.Future<$0.ListMyRulesResponse> listMyRules_Pre($grpc.ServiceCall call, $async.Future<$0.ListMyRulesRequest> request) async {
    return listMyRules(call, await request);
  }

  $async.Future<$0.UpsertRuleResponse> upsertRule_Pre($grpc.ServiceCall call, $async.Future<$0.UpsertRuleRequest> request) async {
    return upsertRule(call, await request);
  }

  $async.Future<$0.ResolveFileHandlerResponse> resolveFileHandler_Pre($grpc.ServiceCall call, $async.Future<$0.ResolveFileHandlerRequest> request) async {
    return resolveFileHandler(call, await request);
  }

  $async.Future<$0.EmitEventResponse> emitEvent($grpc.ServiceCall call, $0.EmitEventRequest request);
  $async.Future<$0.ListMyRulesResponse> listMyRules($grpc.ServiceCall call, $0.ListMyRulesRequest request);
  $async.Future<$0.UpsertRuleResponse> upsertRule($grpc.ServiceCall call, $0.UpsertRuleRequest request);
  $async.Future<$0.ResolveFileHandlerResponse> resolveFileHandler($grpc.ServiceCall call, $0.ResolveFileHandlerRequest request);
}
