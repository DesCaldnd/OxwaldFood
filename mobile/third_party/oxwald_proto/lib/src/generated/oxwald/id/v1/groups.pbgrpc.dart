//
//  Generated code. Do not modify.
//  source: oxwald/id/v1/groups.proto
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

import 'groups.pb.dart' as $1;

export 'groups.pb.dart';

@$pb.GrpcServiceName('oxwald.id.v1.GroupsService')
class GroupsServiceClient extends $grpc.Client {
  static final _$getMyGroups = $grpc.ClientMethod<$1.GetMyGroupsRequest, $1.GetMyGroupsResponse>(
      '/oxwald.id.v1.GroupsService/GetMyGroups',
      ($1.GetMyGroupsRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.GetMyGroupsResponse.fromBuffer(value));
  static final _$createFamily = $grpc.ClientMethod<$1.CreateFamilyRequest, $1.CreateFamilyResponse>(
      '/oxwald.id.v1.GroupsService/CreateFamily',
      ($1.CreateFamilyRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.CreateFamilyResponse.fromBuffer(value));
  static final _$createTeam = $grpc.ClientMethod<$1.CreateTeamRequest, $1.CreateTeamResponse>(
      '/oxwald.id.v1.GroupsService/CreateTeam',
      ($1.CreateTeamRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.CreateTeamResponse.fromBuffer(value));
  static final _$createInvite = $grpc.ClientMethod<$1.CreateInviteRequest, $1.CreateInviteResponse>(
      '/oxwald.id.v1.GroupsService/CreateInvite',
      ($1.CreateInviteRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.CreateInviteResponse.fromBuffer(value));
  static final _$acceptInvite = $grpc.ClientMethod<$1.AcceptInviteRequest, $1.AcceptInviteResponse>(
      '/oxwald.id.v1.GroupsService/AcceptInvite',
      ($1.AcceptInviteRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.AcceptInviteResponse.fromBuffer(value));
  static final _$updateMemberRole = $grpc.ClientMethod<$1.UpdateMemberRoleRequest, $1.UpdateMemberRoleResponse>(
      '/oxwald.id.v1.GroupsService/UpdateMemberRole',
      ($1.UpdateMemberRoleRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.UpdateMemberRoleResponse.fromBuffer(value));
  static final _$removeMember = $grpc.ClientMethod<$1.RemoveMemberRequest, $1.RemoveMemberResponse>(
      '/oxwald.id.v1.GroupsService/RemoveMember',
      ($1.RemoveMemberRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.RemoveMemberResponse.fromBuffer(value));
  static final _$leaveGroup = $grpc.ClientMethod<$1.LeaveGroupRequest, $1.LeaveGroupResponse>(
      '/oxwald.id.v1.GroupsService/LeaveGroup',
      ($1.LeaveGroupRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.LeaveGroupResponse.fromBuffer(value));

  GroupsServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$1.GetMyGroupsResponse> getMyGroups($1.GetMyGroupsRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$getMyGroups, request, options: options);
  }

  $grpc.ResponseFuture<$1.CreateFamilyResponse> createFamily($1.CreateFamilyRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$createFamily, request, options: options);
  }

  $grpc.ResponseFuture<$1.CreateTeamResponse> createTeam($1.CreateTeamRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$createTeam, request, options: options);
  }

  $grpc.ResponseFuture<$1.CreateInviteResponse> createInvite($1.CreateInviteRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$createInvite, request, options: options);
  }

  $grpc.ResponseFuture<$1.AcceptInviteResponse> acceptInvite($1.AcceptInviteRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$acceptInvite, request, options: options);
  }

  $grpc.ResponseFuture<$1.UpdateMemberRoleResponse> updateMemberRole($1.UpdateMemberRoleRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$updateMemberRole, request, options: options);
  }

  $grpc.ResponseFuture<$1.RemoveMemberResponse> removeMember($1.RemoveMemberRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$removeMember, request, options: options);
  }

  $grpc.ResponseFuture<$1.LeaveGroupResponse> leaveGroup($1.LeaveGroupRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$leaveGroup, request, options: options);
  }
}

@$pb.GrpcServiceName('oxwald.id.v1.GroupsService')
abstract class GroupsServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.id.v1.GroupsService';

  GroupsServiceBase() {
    $addMethod($grpc.ServiceMethod<$1.GetMyGroupsRequest, $1.GetMyGroupsResponse>(
        'GetMyGroups',
        getMyGroups_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.GetMyGroupsRequest.fromBuffer(value),
        ($1.GetMyGroupsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.CreateFamilyRequest, $1.CreateFamilyResponse>(
        'CreateFamily',
        createFamily_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.CreateFamilyRequest.fromBuffer(value),
        ($1.CreateFamilyResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.CreateTeamRequest, $1.CreateTeamResponse>(
        'CreateTeam',
        createTeam_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.CreateTeamRequest.fromBuffer(value),
        ($1.CreateTeamResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.CreateInviteRequest, $1.CreateInviteResponse>(
        'CreateInvite',
        createInvite_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.CreateInviteRequest.fromBuffer(value),
        ($1.CreateInviteResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.AcceptInviteRequest, $1.AcceptInviteResponse>(
        'AcceptInvite',
        acceptInvite_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.AcceptInviteRequest.fromBuffer(value),
        ($1.AcceptInviteResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.UpdateMemberRoleRequest, $1.UpdateMemberRoleResponse>(
        'UpdateMemberRole',
        updateMemberRole_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.UpdateMemberRoleRequest.fromBuffer(value),
        ($1.UpdateMemberRoleResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.RemoveMemberRequest, $1.RemoveMemberResponse>(
        'RemoveMember',
        removeMember_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.RemoveMemberRequest.fromBuffer(value),
        ($1.RemoveMemberResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.LeaveGroupRequest, $1.LeaveGroupResponse>(
        'LeaveGroup',
        leaveGroup_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.LeaveGroupRequest.fromBuffer(value),
        ($1.LeaveGroupResponse value) => value.writeToBuffer()));
  }

  $async.Future<$1.GetMyGroupsResponse> getMyGroups_Pre($grpc.ServiceCall call, $async.Future<$1.GetMyGroupsRequest> request) async {
    return getMyGroups(call, await request);
  }

  $async.Future<$1.CreateFamilyResponse> createFamily_Pre($grpc.ServiceCall call, $async.Future<$1.CreateFamilyRequest> request) async {
    return createFamily(call, await request);
  }

  $async.Future<$1.CreateTeamResponse> createTeam_Pre($grpc.ServiceCall call, $async.Future<$1.CreateTeamRequest> request) async {
    return createTeam(call, await request);
  }

  $async.Future<$1.CreateInviteResponse> createInvite_Pre($grpc.ServiceCall call, $async.Future<$1.CreateInviteRequest> request) async {
    return createInvite(call, await request);
  }

  $async.Future<$1.AcceptInviteResponse> acceptInvite_Pre($grpc.ServiceCall call, $async.Future<$1.AcceptInviteRequest> request) async {
    return acceptInvite(call, await request);
  }

  $async.Future<$1.UpdateMemberRoleResponse> updateMemberRole_Pre($grpc.ServiceCall call, $async.Future<$1.UpdateMemberRoleRequest> request) async {
    return updateMemberRole(call, await request);
  }

  $async.Future<$1.RemoveMemberResponse> removeMember_Pre($grpc.ServiceCall call, $async.Future<$1.RemoveMemberRequest> request) async {
    return removeMember(call, await request);
  }

  $async.Future<$1.LeaveGroupResponse> leaveGroup_Pre($grpc.ServiceCall call, $async.Future<$1.LeaveGroupRequest> request) async {
    return leaveGroup(call, await request);
  }

  $async.Future<$1.GetMyGroupsResponse> getMyGroups($grpc.ServiceCall call, $1.GetMyGroupsRequest request);
  $async.Future<$1.CreateFamilyResponse> createFamily($grpc.ServiceCall call, $1.CreateFamilyRequest request);
  $async.Future<$1.CreateTeamResponse> createTeam($grpc.ServiceCall call, $1.CreateTeamRequest request);
  $async.Future<$1.CreateInviteResponse> createInvite($grpc.ServiceCall call, $1.CreateInviteRequest request);
  $async.Future<$1.AcceptInviteResponse> acceptInvite($grpc.ServiceCall call, $1.AcceptInviteRequest request);
  $async.Future<$1.UpdateMemberRoleResponse> updateMemberRole($grpc.ServiceCall call, $1.UpdateMemberRoleRequest request);
  $async.Future<$1.RemoveMemberResponse> removeMember($grpc.ServiceCall call, $1.RemoveMemberRequest request);
  $async.Future<$1.LeaveGroupResponse> leaveGroup($grpc.ServiceCall call, $1.LeaveGroupRequest request);
}
