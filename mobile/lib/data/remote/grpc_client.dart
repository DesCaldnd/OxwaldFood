import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:grpc/grpc.dart';

import 'package:oxwaldfood/gen/oxwaldfood/v1/oxwaldfood.pbgrpc.dart' as pb;

abstract class TokenStorage {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
}

class SecureTokenStorage implements TokenStorage {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) => _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);
}

class MemoryTokenStorage implements TokenStorage {
  final Map<String, String> _map = {};

  @override
  Future<String?> read(String key) async => _map[key];

  @override
  Future<void> write(String key, String value) async => _map[key] = value;

  @override
  Future<void> delete(String key) async => _map.remove(key);
}

class OxwaldGrpcClient {
  static const _kAccessToken = 'oxwald_access_token';
  static const _kRefreshToken = 'oxwald_refresh_token';
  static const _kDeviceId = 'oxwald_device_id';
  static const _kHost = 'oxwald_server_host';
  static const _kPort = 'oxwald_server_port';
  static const _kUseTls = 'oxwald_server_tls';

  final TokenStorage _storage;

  String _host = 'oxwald.ru';
  int _port = 443;
  bool _useTls = true;

  String? _accessToken;
  String? _refreshToken;
  String? _deviceId;

  ClientChannel? _channel;
  pb.AuthServiceClient? _authClient;
  pb.CatalogServiceClient? _catalogClient;
  pb.InventoryServiceClient? _inventoryClient;
  pb.ShoppingServiceClient? _shoppingClient;

  OxwaldGrpcClient({TokenStorage? storage}) : _storage = storage ?? SecureTokenStorage();

  String get host => _host;
  int get port => _port;
  bool get useTls => _useTls;
  String? get deviceId => _deviceId;
  bool get hasTokens => (_accessToken != null && _accessToken!.isNotEmpty) ||
      (_refreshToken != null && _refreshToken!.isNotEmpty);

  Future<void> init() async {
    _host = (await _storage.read(_kHost)) ?? 'oxwald.ru';
    _port = int.tryParse((await _storage.read(_kPort)) ?? '') ?? 443;
    _useTls = ((await _storage.read(_kUseTls)) ?? 'true') == 'true';
    _accessToken = await _storage.read(_kAccessToken);
    _refreshToken = await _storage.read(_kRefreshToken);
    _deviceId = await _storage.read(_kDeviceId);
    _rebuildChannel();
  }

  Future<void> configureServer({
    required String host,
    required int port,
    required bool useTls,
  }) async {
    _host = host.trim().isEmpty ? 'oxwald.ru' : host.trim();
    _port = port;
    _useTls = useTls;
    await _storage.write(_kHost, _host);
    await _storage.write(_kPort, _port.toString());
    await _storage.write(_kUseTls, _useTls.toString());
    await _shutdownChannel();
    _rebuildChannel();
  }

  void _rebuildChannel() {
    _channel = ClientChannel(
      _host,
      port: _port,
      options: ChannelOptions(
        credentials: _useTls
            ? const ChannelCredentials.secure()
            : const ChannelCredentials.insecure(),
        connectTimeout: const Duration(seconds: 6),
        connectionTimeout: const Duration(seconds: 8),
      ),
    );
    _authClient = pb.AuthServiceClient(_channel!);
    _catalogClient = pb.CatalogServiceClient(_channel!);
    _inventoryClient = pb.InventoryServiceClient(_channel!);
    _shoppingClient = pb.ShoppingServiceClient(_channel!);
  }

  Future<void> _shutdownChannel() async {
    final ch = _channel;
    _channel = null;
    if (ch != null) {
      await ch.shutdown();
    }
  }

  Future<void> dispose() async {
    await _shutdownChannel();
  }

  CallOptions _authOptions({Duration timeout = const Duration(seconds: 10)}) {
    final metadata = <String, String>{};
    if (_accessToken != null && _accessToken!.isNotEmpty) {
      metadata['authorization'] = 'Bearer $_accessToken';
    }
    return CallOptions(metadata: metadata, timeout: timeout);
  }

  Future<void> _saveAuthResponse(pb.AuthTokenResponse res) async {
    _accessToken = res.accessToken;
    _refreshToken = res.refreshToken;
    _deviceId = res.deviceId;
    await _storage.write(_kAccessToken, res.accessToken);
    await _storage.write(_kRefreshToken, res.refreshToken);
    await _storage.write(_kDeviceId, res.deviceId);
  }

  Future<void> clearTokens() async {
    _accessToken = null;
    _refreshToken = null;
    _deviceId = null;
    await _storage.delete(_kAccessToken);
    await _storage.delete(_kRefreshToken);
    await _storage.delete(_kDeviceId);
  }

  Future<T> _withAuthRetry<T>(Future<T> Function(CallOptions opts) action) async {
    if (_channel == null) _rebuildChannel();
    try {
      return await action(_authOptions());
    } on GrpcError catch (e) {
      if (e.code == StatusCode.unauthenticated &&
          _refreshToken != null &&
          _refreshToken!.isNotEmpty) {
        final refreshed = await _authClient!.refreshToken(
          pb.RefreshTokenRequest(refreshToken: _refreshToken!),
          options: CallOptions(timeout: const Duration(seconds: 8)),
        );
        await _saveAuthResponse(refreshed);
        return await action(_authOptions());
      }
      rethrow;
    }
  }

  // === Auth Service ===
  Future<pb.AuthTokenResponse> loginWithPassword(String password, String deviceName) async {
    if (_channel == null) _rebuildChannel();
    final res = await _authClient!.loginWithPassword(
      pb.LoginWithPasswordRequest(password: password, deviceName: deviceName),
      options: CallOptions(timeout: const Duration(seconds: 10)),
    );
    await _saveAuthResponse(res);
    return res;
  }

  Future<pb.AuthTokenResponse> pairDevice(String pairingCode, String deviceName) async {
    if (_channel == null) _rebuildChannel();
    final res = await _authClient!.pairDevice(
      pb.PairDeviceRequest(pairingCode: pairingCode, deviceName: deviceName),
      options: CallOptions(timeout: const Duration(seconds: 10)),
    );
    await _saveAuthResponse(res);
    return res;
  }

  Future<pb.CreatePairingCodeResponse> createPairingCode() {
    return _withAuthRetry((opts) => _authClient!.createPairingCode(
          pb.CreatePairingCodeRequest(),
          options: opts,
        ));
  }

  Future<pb.ListDevicesResponse> listDevices() {
    return _withAuthRetry((opts) => _authClient!.listDevices(
          pb.ListDevicesRequest(),
          options: opts,
        ));
  }

  Future<void> revokeDevice(String deviceId) async {
    await _withAuthRetry((opts) => _authClient!.revokeDevice(
          pb.RevokeDeviceRequest(deviceId: deviceId),
          options: opts,
        ));
  }

  // === Catalog Service ===
  Future<pb.ResolveScanResponse> resolveScan(pb.ResolveScanRequest req) {
    return _withAuthRetry((opts) => _catalogClient!.resolveScan(req, options: opts));
  }

  Future<pb.CatalogProduct> bindWeightedCode(pb.BindWeightedCodeRequest req) {
    return _withAuthRetry((opts) => _catalogClient!.bindWeightedCode(req, options: opts));
  }

  Future<pb.SearchCatalogResponse> searchCatalog(pb.SearchCatalogRequest req) {
    return _withAuthRetry((opts) => _catalogClient!.searchCatalog(req, options: opts));
  }

  Future<pb.CatalogProduct> upsertCatalogProduct(pb.UpsertCatalogProductRequest req) {
    return _withAuthRetry((opts) => _catalogClient!.upsertCatalogProduct(req, options: opts));
  }

  Future<pb.ListCategoriesResponse> listCategories() {
    return _withAuthRetry((opts) => _catalogClient!.listCategories(
          pb.ListCategoriesRequest(),
          options: opts,
        ));
  }

  // === Inventory Service ===
  Future<pb.AddUnitsResponse> addUnits(pb.AddUnitsRequest req) {
    return _withAuthRetry((opts) => _inventoryClient!.addUnits(req, options: opts));
  }

  Future<pb.InventoryUnit> openUnit(pb.OpenUnitRequest req) {
    return _withAuthRetry((opts) => _inventoryClient!.openUnit(req, options: opts));
  }

  Future<pb.InventoryUnit> unopenUnit(pb.UnopenUnitRequest req) {
    return _withAuthRetry((opts) => _inventoryClient!.unopenUnit(req, options: opts));
  }

  Future<pb.InventoryUnit> completeUnit(pb.CompleteUnitRequest req) {
    return _withAuthRetry((opts) => _inventoryClient!.completeUnit(req, options: opts));
  }

  Future<pb.InventoryUnit> restoreUnit(pb.RestoreUnitRequest req) {
    return _withAuthRetry((opts) => _inventoryClient!.restoreUnit(req, options: opts));
  }

  Future<pb.MoveToZoneResponse> moveToZone(pb.MoveToZoneRequest req) {
    return _withAuthRetry((opts) => _inventoryClient!.moveToZone(req, options: opts));
  }

  Future<pb.InventoryUnit> updateUnit(pb.UpdateUnitRequest req) {
    return _withAuthRetry((opts) => _inventoryClient!.updateUnit(req, options: opts));
  }

  Future<pb.SyncSnapshotResponse> syncSnapshot(pb.SyncSnapshotRequest req) {
    return _withAuthRetry((opts) => _inventoryClient!.syncSnapshot(req, options: opts));
  }

  // === Shopping Service ===
  Future<pb.ListShoppingListsResponse> listShoppingLists() {
    return _withAuthRetry((opts) => _shoppingClient!.listShoppingLists(
          pb.ListShoppingListsRequest(),
          options: opts,
        ));
  }

  Future<pb.ShoppingList> upsertShoppingList(pb.UpsertShoppingListRequest req) {
    return _withAuthRetry((opts) => _shoppingClient!.upsertShoppingList(req, options: opts));
  }

  Future<void> deleteShoppingList(String id) async {
    await _withAuthRetry((opts) => _shoppingClient!.deleteShoppingList(
          pb.DeleteShoppingListRequest(id: id),
          options: opts,
        ));
  }

  Future<pb.ShoppingListItem> upsertShoppingItem(pb.UpsertShoppingItemRequest req) {
    return _withAuthRetry((opts) => _shoppingClient!.upsertShoppingItem(req, options: opts));
  }

  Future<pb.ShoppingListItem> toggleShoppingItem(pb.ToggleShoppingItemRequest req) {
    return _withAuthRetry((opts) => _shoppingClient!.toggleShoppingItem(req, options: opts));
  }

  Future<void> deleteShoppingItem(String itemId) async {
    await _withAuthRetry((opts) => _shoppingClient!.deleteShoppingItem(
          pb.DeleteShoppingItemRequest(itemId: itemId),
          options: opts,
        ));
  }

  Future<pb.ShoppingList> uncheckAllItems(String listId) {
    return _withAuthRetry((opts) => _shoppingClient!.uncheckAllItems(
          pb.UncheckAllItemsRequest(listId: listId),
          options: opts,
        ));
  }

  Future<pb.ShareLinkResponse> enableShareLink(pb.EnableShareLinkRequest req) {
    return _withAuthRetry((opts) => _shoppingClient!.enableShareLink(req, options: opts));
  }

  Future<void> revokeShareLink(String listId) async {
    await _withAuthRetry((opts) => _shoppingClient!.revokeShareLink(
          pb.RevokeShareLinkRequest(listId: listId),
          options: opts,
        ));
  }
}
