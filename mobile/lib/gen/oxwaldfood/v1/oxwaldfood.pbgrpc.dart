//
//  Generated code. Do not modify.
//  source: oxwaldfood/v1/oxwaldfood.proto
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

import 'oxwaldfood.pb.dart' as $0;

export 'oxwaldfood.pb.dart';

@$pb.GrpcServiceName('oxwaldfood.v1.AuthService')
class AuthServiceClient extends $grpc.Client {
  static final _$loginWithPassword = $grpc.ClientMethod<$0.LoginWithPasswordRequest, $0.AuthTokenResponse>(
      '/oxwaldfood.v1.AuthService/LoginWithPassword',
      ($0.LoginWithPasswordRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.AuthTokenResponse.fromBuffer(value));
  static final _$createPairingCode = $grpc.ClientMethod<$0.CreatePairingCodeRequest, $0.CreatePairingCodeResponse>(
      '/oxwaldfood.v1.AuthService/CreatePairingCode',
      ($0.CreatePairingCodeRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.CreatePairingCodeResponse.fromBuffer(value));
  static final _$pairDevice = $grpc.ClientMethod<$0.PairDeviceRequest, $0.AuthTokenResponse>(
      '/oxwaldfood.v1.AuthService/PairDevice',
      ($0.PairDeviceRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.AuthTokenResponse.fromBuffer(value));
  static final _$refreshToken = $grpc.ClientMethod<$0.RefreshTokenRequest, $0.AuthTokenResponse>(
      '/oxwaldfood.v1.AuthService/RefreshToken',
      ($0.RefreshTokenRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.AuthTokenResponse.fromBuffer(value));
  static final _$listDevices = $grpc.ClientMethod<$0.ListDevicesRequest, $0.ListDevicesResponse>(
      '/oxwaldfood.v1.AuthService/ListDevices',
      ($0.ListDevicesRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.ListDevicesResponse.fromBuffer(value));
  static final _$revokeDevice = $grpc.ClientMethod<$0.RevokeDeviceRequest, $0.EmptyResponse>(
      '/oxwaldfood.v1.AuthService/RevokeDevice',
      ($0.RevokeDeviceRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.EmptyResponse.fromBuffer(value));

  AuthServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$0.AuthTokenResponse> loginWithPassword($0.LoginWithPasswordRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$loginWithPassword, request, options: options);
  }

  $grpc.ResponseFuture<$0.CreatePairingCodeResponse> createPairingCode($0.CreatePairingCodeRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$createPairingCode, request, options: options);
  }

  $grpc.ResponseFuture<$0.AuthTokenResponse> pairDevice($0.PairDeviceRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$pairDevice, request, options: options);
  }

  $grpc.ResponseFuture<$0.AuthTokenResponse> refreshToken($0.RefreshTokenRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$refreshToken, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListDevicesResponse> listDevices($0.ListDevicesRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$listDevices, request, options: options);
  }

  $grpc.ResponseFuture<$0.EmptyResponse> revokeDevice($0.RevokeDeviceRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$revokeDevice, request, options: options);
  }
}

@$pb.GrpcServiceName('oxwaldfood.v1.AuthService')
abstract class AuthServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwaldfood.v1.AuthService';

  AuthServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.LoginWithPasswordRequest, $0.AuthTokenResponse>(
        'LoginWithPassword',
        loginWithPassword_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.LoginWithPasswordRequest.fromBuffer(value),
        ($0.AuthTokenResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CreatePairingCodeRequest, $0.CreatePairingCodeResponse>(
        'CreatePairingCode',
        createPairingCode_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.CreatePairingCodeRequest.fromBuffer(value),
        ($0.CreatePairingCodeResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.PairDeviceRequest, $0.AuthTokenResponse>(
        'PairDevice',
        pairDevice_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.PairDeviceRequest.fromBuffer(value),
        ($0.AuthTokenResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RefreshTokenRequest, $0.AuthTokenResponse>(
        'RefreshToken',
        refreshToken_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.RefreshTokenRequest.fromBuffer(value),
        ($0.AuthTokenResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListDevicesRequest, $0.ListDevicesResponse>(
        'ListDevices',
        listDevices_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ListDevicesRequest.fromBuffer(value),
        ($0.ListDevicesResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RevokeDeviceRequest, $0.EmptyResponse>(
        'RevokeDevice',
        revokeDevice_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.RevokeDeviceRequest.fromBuffer(value),
        ($0.EmptyResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.AuthTokenResponse> loginWithPassword_Pre($grpc.ServiceCall call, $async.Future<$0.LoginWithPasswordRequest> request) async {
    return loginWithPassword(call, await request);
  }

  $async.Future<$0.CreatePairingCodeResponse> createPairingCode_Pre($grpc.ServiceCall call, $async.Future<$0.CreatePairingCodeRequest> request) async {
    return createPairingCode(call, await request);
  }

  $async.Future<$0.AuthTokenResponse> pairDevice_Pre($grpc.ServiceCall call, $async.Future<$0.PairDeviceRequest> request) async {
    return pairDevice(call, await request);
  }

  $async.Future<$0.AuthTokenResponse> refreshToken_Pre($grpc.ServiceCall call, $async.Future<$0.RefreshTokenRequest> request) async {
    return refreshToken(call, await request);
  }

  $async.Future<$0.ListDevicesResponse> listDevices_Pre($grpc.ServiceCall call, $async.Future<$0.ListDevicesRequest> request) async {
    return listDevices(call, await request);
  }

  $async.Future<$0.EmptyResponse> revokeDevice_Pre($grpc.ServiceCall call, $async.Future<$0.RevokeDeviceRequest> request) async {
    return revokeDevice(call, await request);
  }

  $async.Future<$0.AuthTokenResponse> loginWithPassword($grpc.ServiceCall call, $0.LoginWithPasswordRequest request);
  $async.Future<$0.CreatePairingCodeResponse> createPairingCode($grpc.ServiceCall call, $0.CreatePairingCodeRequest request);
  $async.Future<$0.AuthTokenResponse> pairDevice($grpc.ServiceCall call, $0.PairDeviceRequest request);
  $async.Future<$0.AuthTokenResponse> refreshToken($grpc.ServiceCall call, $0.RefreshTokenRequest request);
  $async.Future<$0.ListDevicesResponse> listDevices($grpc.ServiceCall call, $0.ListDevicesRequest request);
  $async.Future<$0.EmptyResponse> revokeDevice($grpc.ServiceCall call, $0.RevokeDeviceRequest request);
}
@$pb.GrpcServiceName('oxwaldfood.v1.CatalogService')
class CatalogServiceClient extends $grpc.Client {
  static final _$resolveScan = $grpc.ClientMethod<$0.ResolveScanRequest, $0.ResolveScanResponse>(
      '/oxwaldfood.v1.CatalogService/ResolveScan',
      ($0.ResolveScanRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.ResolveScanResponse.fromBuffer(value));
  static final _$bindWeightedCode = $grpc.ClientMethod<$0.BindWeightedCodeRequest, $0.CatalogProduct>(
      '/oxwaldfood.v1.CatalogService/BindWeightedCode',
      ($0.BindWeightedCodeRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.CatalogProduct.fromBuffer(value));
  static final _$searchCatalog = $grpc.ClientMethod<$0.SearchCatalogRequest, $0.SearchCatalogResponse>(
      '/oxwaldfood.v1.CatalogService/SearchCatalog',
      ($0.SearchCatalogRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.SearchCatalogResponse.fromBuffer(value));
  static final _$upsertCatalogProduct = $grpc.ClientMethod<$0.UpsertCatalogProductRequest, $0.CatalogProduct>(
      '/oxwaldfood.v1.CatalogService/UpsertCatalogProduct',
      ($0.UpsertCatalogProductRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.CatalogProduct.fromBuffer(value));
  static final _$listCategories = $grpc.ClientMethod<$0.ListCategoriesRequest, $0.ListCategoriesResponse>(
      '/oxwaldfood.v1.CatalogService/ListCategories',
      ($0.ListCategoriesRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.ListCategoriesResponse.fromBuffer(value));

  CatalogServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$0.ResolveScanResponse> resolveScan($0.ResolveScanRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$resolveScan, request, options: options);
  }

  $grpc.ResponseFuture<$0.CatalogProduct> bindWeightedCode($0.BindWeightedCodeRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$bindWeightedCode, request, options: options);
  }

  $grpc.ResponseFuture<$0.SearchCatalogResponse> searchCatalog($0.SearchCatalogRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$searchCatalog, request, options: options);
  }

  $grpc.ResponseFuture<$0.CatalogProduct> upsertCatalogProduct($0.UpsertCatalogProductRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$upsertCatalogProduct, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListCategoriesResponse> listCategories($0.ListCategoriesRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$listCategories, request, options: options);
  }
}

@$pb.GrpcServiceName('oxwaldfood.v1.CatalogService')
abstract class CatalogServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwaldfood.v1.CatalogService';

  CatalogServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.ResolveScanRequest, $0.ResolveScanResponse>(
        'ResolveScan',
        resolveScan_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ResolveScanRequest.fromBuffer(value),
        ($0.ResolveScanResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.BindWeightedCodeRequest, $0.CatalogProduct>(
        'BindWeightedCode',
        bindWeightedCode_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.BindWeightedCodeRequest.fromBuffer(value),
        ($0.CatalogProduct value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SearchCatalogRequest, $0.SearchCatalogResponse>(
        'SearchCatalog',
        searchCatalog_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.SearchCatalogRequest.fromBuffer(value),
        ($0.SearchCatalogResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpsertCatalogProductRequest, $0.CatalogProduct>(
        'UpsertCatalogProduct',
        upsertCatalogProduct_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UpsertCatalogProductRequest.fromBuffer(value),
        ($0.CatalogProduct value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListCategoriesRequest, $0.ListCategoriesResponse>(
        'ListCategories',
        listCategories_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ListCategoriesRequest.fromBuffer(value),
        ($0.ListCategoriesResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.ResolveScanResponse> resolveScan_Pre($grpc.ServiceCall call, $async.Future<$0.ResolveScanRequest> request) async {
    return resolveScan(call, await request);
  }

  $async.Future<$0.CatalogProduct> bindWeightedCode_Pre($grpc.ServiceCall call, $async.Future<$0.BindWeightedCodeRequest> request) async {
    return bindWeightedCode(call, await request);
  }

  $async.Future<$0.SearchCatalogResponse> searchCatalog_Pre($grpc.ServiceCall call, $async.Future<$0.SearchCatalogRequest> request) async {
    return searchCatalog(call, await request);
  }

  $async.Future<$0.CatalogProduct> upsertCatalogProduct_Pre($grpc.ServiceCall call, $async.Future<$0.UpsertCatalogProductRequest> request) async {
    return upsertCatalogProduct(call, await request);
  }

  $async.Future<$0.ListCategoriesResponse> listCategories_Pre($grpc.ServiceCall call, $async.Future<$0.ListCategoriesRequest> request) async {
    return listCategories(call, await request);
  }

  $async.Future<$0.ResolveScanResponse> resolveScan($grpc.ServiceCall call, $0.ResolveScanRequest request);
  $async.Future<$0.CatalogProduct> bindWeightedCode($grpc.ServiceCall call, $0.BindWeightedCodeRequest request);
  $async.Future<$0.SearchCatalogResponse> searchCatalog($grpc.ServiceCall call, $0.SearchCatalogRequest request);
  $async.Future<$0.CatalogProduct> upsertCatalogProduct($grpc.ServiceCall call, $0.UpsertCatalogProductRequest request);
  $async.Future<$0.ListCategoriesResponse> listCategories($grpc.ServiceCall call, $0.ListCategoriesRequest request);
}
@$pb.GrpcServiceName('oxwaldfood.v1.InventoryService')
class InventoryServiceClient extends $grpc.Client {
  static final _$addUnits = $grpc.ClientMethod<$0.AddUnitsRequest, $0.AddUnitsResponse>(
      '/oxwaldfood.v1.InventoryService/AddUnits',
      ($0.AddUnitsRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.AddUnitsResponse.fromBuffer(value));
  static final _$listUnits = $grpc.ClientMethod<$0.ListUnitsRequest, $0.ListUnitsResponse>(
      '/oxwaldfood.v1.InventoryService/ListUnits',
      ($0.ListUnitsRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.ListUnitsResponse.fromBuffer(value));
  static final _$openUnit = $grpc.ClientMethod<$0.OpenUnitRequest, $0.InventoryUnit>(
      '/oxwaldfood.v1.InventoryService/OpenUnit',
      ($0.OpenUnitRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.InventoryUnit.fromBuffer(value));
  static final _$unopenUnit = $grpc.ClientMethod<$0.UnopenUnitRequest, $0.InventoryUnit>(
      '/oxwaldfood.v1.InventoryService/UnopenUnit',
      ($0.UnopenUnitRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.InventoryUnit.fromBuffer(value));
  static final _$completeUnit = $grpc.ClientMethod<$0.CompleteUnitRequest, $0.InventoryUnit>(
      '/oxwaldfood.v1.InventoryService/CompleteUnit',
      ($0.CompleteUnitRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.InventoryUnit.fromBuffer(value));
  static final _$restoreUnit = $grpc.ClientMethod<$0.RestoreUnitRequest, $0.InventoryUnit>(
      '/oxwaldfood.v1.InventoryService/RestoreUnit',
      ($0.RestoreUnitRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.InventoryUnit.fromBuffer(value));
  static final _$moveToZone = $grpc.ClientMethod<$0.MoveToZoneRequest, $0.MoveToZoneResponse>(
      '/oxwaldfood.v1.InventoryService/MoveToZone',
      ($0.MoveToZoneRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.MoveToZoneResponse.fromBuffer(value));
  static final _$updateUnit = $grpc.ClientMethod<$0.UpdateUnitRequest, $0.InventoryUnit>(
      '/oxwaldfood.v1.InventoryService/UpdateUnit',
      ($0.UpdateUnitRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.InventoryUnit.fromBuffer(value));
  static final _$syncSnapshot = $grpc.ClientMethod<$0.SyncSnapshotRequest, $0.SyncSnapshotResponse>(
      '/oxwaldfood.v1.InventoryService/SyncSnapshot',
      ($0.SyncSnapshotRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.SyncSnapshotResponse.fromBuffer(value));

  InventoryServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$0.AddUnitsResponse> addUnits($0.AddUnitsRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$addUnits, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListUnitsResponse> listUnits($0.ListUnitsRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$listUnits, request, options: options);
  }

  $grpc.ResponseFuture<$0.InventoryUnit> openUnit($0.OpenUnitRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$openUnit, request, options: options);
  }

  $grpc.ResponseFuture<$0.InventoryUnit> unopenUnit($0.UnopenUnitRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$unopenUnit, request, options: options);
  }

  $grpc.ResponseFuture<$0.InventoryUnit> completeUnit($0.CompleteUnitRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$completeUnit, request, options: options);
  }

  $grpc.ResponseFuture<$0.InventoryUnit> restoreUnit($0.RestoreUnitRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$restoreUnit, request, options: options);
  }

  $grpc.ResponseFuture<$0.MoveToZoneResponse> moveToZone($0.MoveToZoneRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$moveToZone, request, options: options);
  }

  $grpc.ResponseFuture<$0.InventoryUnit> updateUnit($0.UpdateUnitRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$updateUnit, request, options: options);
  }

  $grpc.ResponseFuture<$0.SyncSnapshotResponse> syncSnapshot($0.SyncSnapshotRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$syncSnapshot, request, options: options);
  }
}

@$pb.GrpcServiceName('oxwaldfood.v1.InventoryService')
abstract class InventoryServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwaldfood.v1.InventoryService';

  InventoryServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.AddUnitsRequest, $0.AddUnitsResponse>(
        'AddUnits',
        addUnits_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.AddUnitsRequest.fromBuffer(value),
        ($0.AddUnitsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListUnitsRequest, $0.ListUnitsResponse>(
        'ListUnits',
        listUnits_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ListUnitsRequest.fromBuffer(value),
        ($0.ListUnitsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.OpenUnitRequest, $0.InventoryUnit>(
        'OpenUnit',
        openUnit_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.OpenUnitRequest.fromBuffer(value),
        ($0.InventoryUnit value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UnopenUnitRequest, $0.InventoryUnit>(
        'UnopenUnit',
        unopenUnit_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UnopenUnitRequest.fromBuffer(value),
        ($0.InventoryUnit value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CompleteUnitRequest, $0.InventoryUnit>(
        'CompleteUnit',
        completeUnit_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.CompleteUnitRequest.fromBuffer(value),
        ($0.InventoryUnit value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RestoreUnitRequest, $0.InventoryUnit>(
        'RestoreUnit',
        restoreUnit_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.RestoreUnitRequest.fromBuffer(value),
        ($0.InventoryUnit value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.MoveToZoneRequest, $0.MoveToZoneResponse>(
        'MoveToZone',
        moveToZone_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.MoveToZoneRequest.fromBuffer(value),
        ($0.MoveToZoneResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateUnitRequest, $0.InventoryUnit>(
        'UpdateUnit',
        updateUnit_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UpdateUnitRequest.fromBuffer(value),
        ($0.InventoryUnit value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SyncSnapshotRequest, $0.SyncSnapshotResponse>(
        'SyncSnapshot',
        syncSnapshot_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.SyncSnapshotRequest.fromBuffer(value),
        ($0.SyncSnapshotResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.AddUnitsResponse> addUnits_Pre($grpc.ServiceCall call, $async.Future<$0.AddUnitsRequest> request) async {
    return addUnits(call, await request);
  }

  $async.Future<$0.ListUnitsResponse> listUnits_Pre($grpc.ServiceCall call, $async.Future<$0.ListUnitsRequest> request) async {
    return listUnits(call, await request);
  }

  $async.Future<$0.InventoryUnit> openUnit_Pre($grpc.ServiceCall call, $async.Future<$0.OpenUnitRequest> request) async {
    return openUnit(call, await request);
  }

  $async.Future<$0.InventoryUnit> unopenUnit_Pre($grpc.ServiceCall call, $async.Future<$0.UnopenUnitRequest> request) async {
    return unopenUnit(call, await request);
  }

  $async.Future<$0.InventoryUnit> completeUnit_Pre($grpc.ServiceCall call, $async.Future<$0.CompleteUnitRequest> request) async {
    return completeUnit(call, await request);
  }

  $async.Future<$0.InventoryUnit> restoreUnit_Pre($grpc.ServiceCall call, $async.Future<$0.RestoreUnitRequest> request) async {
    return restoreUnit(call, await request);
  }

  $async.Future<$0.MoveToZoneResponse> moveToZone_Pre($grpc.ServiceCall call, $async.Future<$0.MoveToZoneRequest> request) async {
    return moveToZone(call, await request);
  }

  $async.Future<$0.InventoryUnit> updateUnit_Pre($grpc.ServiceCall call, $async.Future<$0.UpdateUnitRequest> request) async {
    return updateUnit(call, await request);
  }

  $async.Future<$0.SyncSnapshotResponse> syncSnapshot_Pre($grpc.ServiceCall call, $async.Future<$0.SyncSnapshotRequest> request) async {
    return syncSnapshot(call, await request);
  }

  $async.Future<$0.AddUnitsResponse> addUnits($grpc.ServiceCall call, $0.AddUnitsRequest request);
  $async.Future<$0.ListUnitsResponse> listUnits($grpc.ServiceCall call, $0.ListUnitsRequest request);
  $async.Future<$0.InventoryUnit> openUnit($grpc.ServiceCall call, $0.OpenUnitRequest request);
  $async.Future<$0.InventoryUnit> unopenUnit($grpc.ServiceCall call, $0.UnopenUnitRequest request);
  $async.Future<$0.InventoryUnit> completeUnit($grpc.ServiceCall call, $0.CompleteUnitRequest request);
  $async.Future<$0.InventoryUnit> restoreUnit($grpc.ServiceCall call, $0.RestoreUnitRequest request);
  $async.Future<$0.MoveToZoneResponse> moveToZone($grpc.ServiceCall call, $0.MoveToZoneRequest request);
  $async.Future<$0.InventoryUnit> updateUnit($grpc.ServiceCall call, $0.UpdateUnitRequest request);
  $async.Future<$0.SyncSnapshotResponse> syncSnapshot($grpc.ServiceCall call, $0.SyncSnapshotRequest request);
}
@$pb.GrpcServiceName('oxwaldfood.v1.ShoppingService')
class ShoppingServiceClient extends $grpc.Client {
  static final _$listShoppingLists = $grpc.ClientMethod<$0.ListShoppingListsRequest, $0.ListShoppingListsResponse>(
      '/oxwaldfood.v1.ShoppingService/ListShoppingLists',
      ($0.ListShoppingListsRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.ListShoppingListsResponse.fromBuffer(value));
  static final _$upsertShoppingList = $grpc.ClientMethod<$0.UpsertShoppingListRequest, $0.ShoppingList>(
      '/oxwaldfood.v1.ShoppingService/UpsertShoppingList',
      ($0.UpsertShoppingListRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.ShoppingList.fromBuffer(value));
  static final _$deleteShoppingList = $grpc.ClientMethod<$0.DeleteShoppingListRequest, $0.EmptyResponse>(
      '/oxwaldfood.v1.ShoppingService/DeleteShoppingList',
      ($0.DeleteShoppingListRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.EmptyResponse.fromBuffer(value));
  static final _$upsertShoppingItem = $grpc.ClientMethod<$0.UpsertShoppingItemRequest, $0.ShoppingListItem>(
      '/oxwaldfood.v1.ShoppingService/UpsertShoppingItem',
      ($0.UpsertShoppingItemRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.ShoppingListItem.fromBuffer(value));
  static final _$toggleShoppingItem = $grpc.ClientMethod<$0.ToggleShoppingItemRequest, $0.ShoppingListItem>(
      '/oxwaldfood.v1.ShoppingService/ToggleShoppingItem',
      ($0.ToggleShoppingItemRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.ShoppingListItem.fromBuffer(value));
  static final _$deleteShoppingItem = $grpc.ClientMethod<$0.DeleteShoppingItemRequest, $0.EmptyResponse>(
      '/oxwaldfood.v1.ShoppingService/DeleteShoppingItem',
      ($0.DeleteShoppingItemRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.EmptyResponse.fromBuffer(value));
  static final _$uncheckAllItems = $grpc.ClientMethod<$0.UncheckAllItemsRequest, $0.ShoppingList>(
      '/oxwaldfood.v1.ShoppingService/UncheckAllItems',
      ($0.UncheckAllItemsRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.ShoppingList.fromBuffer(value));
  static final _$enableShareLink = $grpc.ClientMethod<$0.EnableShareLinkRequest, $0.ShareLinkResponse>(
      '/oxwaldfood.v1.ShoppingService/EnableShareLink',
      ($0.EnableShareLinkRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.ShareLinkResponse.fromBuffer(value));
  static final _$revokeShareLink = $grpc.ClientMethod<$0.RevokeShareLinkRequest, $0.EmptyResponse>(
      '/oxwaldfood.v1.ShoppingService/RevokeShareLink',
      ($0.RevokeShareLinkRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.EmptyResponse.fromBuffer(value));

  ShoppingServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$0.ListShoppingListsResponse> listShoppingLists($0.ListShoppingListsRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$listShoppingLists, request, options: options);
  }

  $grpc.ResponseFuture<$0.ShoppingList> upsertShoppingList($0.UpsertShoppingListRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$upsertShoppingList, request, options: options);
  }

  $grpc.ResponseFuture<$0.EmptyResponse> deleteShoppingList($0.DeleteShoppingListRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$deleteShoppingList, request, options: options);
  }

  $grpc.ResponseFuture<$0.ShoppingListItem> upsertShoppingItem($0.UpsertShoppingItemRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$upsertShoppingItem, request, options: options);
  }

  $grpc.ResponseFuture<$0.ShoppingListItem> toggleShoppingItem($0.ToggleShoppingItemRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$toggleShoppingItem, request, options: options);
  }

  $grpc.ResponseFuture<$0.EmptyResponse> deleteShoppingItem($0.DeleteShoppingItemRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$deleteShoppingItem, request, options: options);
  }

  $grpc.ResponseFuture<$0.ShoppingList> uncheckAllItems($0.UncheckAllItemsRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$uncheckAllItems, request, options: options);
  }

  $grpc.ResponseFuture<$0.ShareLinkResponse> enableShareLink($0.EnableShareLinkRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$enableShareLink, request, options: options);
  }

  $grpc.ResponseFuture<$0.EmptyResponse> revokeShareLink($0.RevokeShareLinkRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$revokeShareLink, request, options: options);
  }
}

@$pb.GrpcServiceName('oxwaldfood.v1.ShoppingService')
abstract class ShoppingServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwaldfood.v1.ShoppingService';

  ShoppingServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.ListShoppingListsRequest, $0.ListShoppingListsResponse>(
        'ListShoppingLists',
        listShoppingLists_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ListShoppingListsRequest.fromBuffer(value),
        ($0.ListShoppingListsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpsertShoppingListRequest, $0.ShoppingList>(
        'UpsertShoppingList',
        upsertShoppingList_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UpsertShoppingListRequest.fromBuffer(value),
        ($0.ShoppingList value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteShoppingListRequest, $0.EmptyResponse>(
        'DeleteShoppingList',
        deleteShoppingList_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.DeleteShoppingListRequest.fromBuffer(value),
        ($0.EmptyResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpsertShoppingItemRequest, $0.ShoppingListItem>(
        'UpsertShoppingItem',
        upsertShoppingItem_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UpsertShoppingItemRequest.fromBuffer(value),
        ($0.ShoppingListItem value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ToggleShoppingItemRequest, $0.ShoppingListItem>(
        'ToggleShoppingItem',
        toggleShoppingItem_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ToggleShoppingItemRequest.fromBuffer(value),
        ($0.ShoppingListItem value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteShoppingItemRequest, $0.EmptyResponse>(
        'DeleteShoppingItem',
        deleteShoppingItem_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.DeleteShoppingItemRequest.fromBuffer(value),
        ($0.EmptyResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UncheckAllItemsRequest, $0.ShoppingList>(
        'UncheckAllItems',
        uncheckAllItems_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UncheckAllItemsRequest.fromBuffer(value),
        ($0.ShoppingList value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EnableShareLinkRequest, $0.ShareLinkResponse>(
        'EnableShareLink',
        enableShareLink_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EnableShareLinkRequest.fromBuffer(value),
        ($0.ShareLinkResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RevokeShareLinkRequest, $0.EmptyResponse>(
        'RevokeShareLink',
        revokeShareLink_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.RevokeShareLinkRequest.fromBuffer(value),
        ($0.EmptyResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.ListShoppingListsResponse> listShoppingLists_Pre($grpc.ServiceCall call, $async.Future<$0.ListShoppingListsRequest> request) async {
    return listShoppingLists(call, await request);
  }

  $async.Future<$0.ShoppingList> upsertShoppingList_Pre($grpc.ServiceCall call, $async.Future<$0.UpsertShoppingListRequest> request) async {
    return upsertShoppingList(call, await request);
  }

  $async.Future<$0.EmptyResponse> deleteShoppingList_Pre($grpc.ServiceCall call, $async.Future<$0.DeleteShoppingListRequest> request) async {
    return deleteShoppingList(call, await request);
  }

  $async.Future<$0.ShoppingListItem> upsertShoppingItem_Pre($grpc.ServiceCall call, $async.Future<$0.UpsertShoppingItemRequest> request) async {
    return upsertShoppingItem(call, await request);
  }

  $async.Future<$0.ShoppingListItem> toggleShoppingItem_Pre($grpc.ServiceCall call, $async.Future<$0.ToggleShoppingItemRequest> request) async {
    return toggleShoppingItem(call, await request);
  }

  $async.Future<$0.EmptyResponse> deleteShoppingItem_Pre($grpc.ServiceCall call, $async.Future<$0.DeleteShoppingItemRequest> request) async {
    return deleteShoppingItem(call, await request);
  }

  $async.Future<$0.ShoppingList> uncheckAllItems_Pre($grpc.ServiceCall call, $async.Future<$0.UncheckAllItemsRequest> request) async {
    return uncheckAllItems(call, await request);
  }

  $async.Future<$0.ShareLinkResponse> enableShareLink_Pre($grpc.ServiceCall call, $async.Future<$0.EnableShareLinkRequest> request) async {
    return enableShareLink(call, await request);
  }

  $async.Future<$0.EmptyResponse> revokeShareLink_Pre($grpc.ServiceCall call, $async.Future<$0.RevokeShareLinkRequest> request) async {
    return revokeShareLink(call, await request);
  }

  $async.Future<$0.ListShoppingListsResponse> listShoppingLists($grpc.ServiceCall call, $0.ListShoppingListsRequest request);
  $async.Future<$0.ShoppingList> upsertShoppingList($grpc.ServiceCall call, $0.UpsertShoppingListRequest request);
  $async.Future<$0.EmptyResponse> deleteShoppingList($grpc.ServiceCall call, $0.DeleteShoppingListRequest request);
  $async.Future<$0.ShoppingListItem> upsertShoppingItem($grpc.ServiceCall call, $0.UpsertShoppingItemRequest request);
  $async.Future<$0.ShoppingListItem> toggleShoppingItem($grpc.ServiceCall call, $0.ToggleShoppingItemRequest request);
  $async.Future<$0.EmptyResponse> deleteShoppingItem($grpc.ServiceCall call, $0.DeleteShoppingItemRequest request);
  $async.Future<$0.ShoppingList> uncheckAllItems($grpc.ServiceCall call, $0.UncheckAllItemsRequest request);
  $async.Future<$0.ShareLinkResponse> enableShareLink($grpc.ServiceCall call, $0.EnableShareLinkRequest request);
  $async.Future<$0.EmptyResponse> revokeShareLink($grpc.ServiceCall call, $0.RevokeShareLinkRequest request);
}
