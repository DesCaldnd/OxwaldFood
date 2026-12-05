import 'package:grpc/grpc.dart';

import 'package:oxwaldfood/data/food_data_scope.dart';
import 'package:oxwaldfood/gen/oxwaldfood/v1/oxwaldfood.pbgrpc.dart' as pb;

/// Pass session consumed by Food transport; tokens never enter Food storage.
abstract interface class FoodPassSession {
  bool get isOnline;
  FoodDataScope get selectedScope;
  Future<CallOptions> authenticatedOptions();
  Future<void> refresh();
}

class OxwaldGrpcClient {
  OxwaldGrpcClient({
    required FoodPassSession account,
    String host = 'oxwald.ru',
    int port = 443,
  }) : _account = account,
       _host = host,
       _port = port;

  final FoodPassSession _account;
  final String _host;
  final int _port;

  ClientChannel? _channel;
  pb.CatalogServiceClient? _catalogClient;
  pb.InventoryServiceClient? _inventoryClient;
  pb.ShoppingServiceClient? _shoppingClient;

  String get host => _host;
  bool get isOnline => _account.isOnline;
  FoodDataScope get scope => _account.selectedScope;

  Future<void> init() async {
    _rebuildChannel();
  }

  void _rebuildChannel() {
    if (_channel != null) return;
    final channel = ClientChannel(
      _host,
      port: _port,
      options: const ChannelOptions(
        credentials: ChannelCredentials.secure(),
        connectTimeout: Duration(seconds: 6),
        connectionTimeout: Duration(seconds: 8),
      ),
    );
    _channel = channel;
    _catalogClient = pb.CatalogServiceClient(channel);
    _inventoryClient = pb.InventoryServiceClient(channel);
    _shoppingClient = pb.ShoppingServiceClient(channel);
  }

  Future<void> dispose() async {
    final channel = _channel;
    _channel = null;
    _catalogClient = null;
    _inventoryClient = null;
    _shoppingClient = null;
    await channel?.shutdown();
  }

  Future<T> _withAuthRetry<T>(
    Future<T> Function(CallOptions options) action,
  ) async {
    if (!_account.isOnline) {
      throw StateError('OxwaldPass online session required');
    }
    _rebuildChannel();
    try {
      return await action(await _account.authenticatedOptions());
    } on GrpcError catch (error) {
      if (error.code != StatusCode.unauthenticated) rethrow;
      await _account.refresh();
      return action(await _account.authenticatedOptions());
    }
  }

  pb.DataScope _scope() => _account.selectedScope.toProto();

  // CatalogService is account-authenticated; scoped mutations live in outbox metadata.
  Future<pb.ResolveScanResponse> resolveScan(pb.ResolveScanRequest request) {
    return _withAuthRetry(
      (options) => _catalogClient!.resolveScan(request, options: options),
    );
  }

  Future<pb.CatalogProduct> bindWeightedCode(
    pb.BindWeightedCodeRequest request,
  ) {
    return _withAuthRetry(
      (options) => _catalogClient!.bindWeightedCode(request, options: options),
    );
  }

  Future<pb.SearchCatalogResponse> searchCatalog(
    pb.SearchCatalogRequest request,
  ) {
    return _withAuthRetry(
      (options) => _catalogClient!.searchCatalog(request, options: options),
    );
  }

  Future<pb.CatalogProduct> upsertCatalogProduct(
    pb.UpsertCatalogProductRequest request,
  ) {
    return _withAuthRetry(
      (options) =>
          _catalogClient!.upsertCatalogProduct(request, options: options),
    );
  }

  Future<pb.ListCategoriesResponse> listCategories() {
    return _withAuthRetry(
      (options) => _catalogClient!.listCategories(
        pb.ListCategoriesRequest(),
        options: options,
      ),
    );
  }

  // InventoryService — every request carries the current Pass DataScope.
  Future<pb.AddUnitsResponse> addUnits(pb.AddUnitsRequest request) {
    request.scope = _scope();
    return _withAuthRetry(
      (options) => _inventoryClient!.addUnits(request, options: options),
    );
  }

  Future<pb.InventoryUnit> openUnit(pb.OpenUnitRequest request) {
    request.scope = _scope();
    return _withAuthRetry(
      (options) => _inventoryClient!.openUnit(request, options: options),
    );
  }

  Future<pb.InventoryUnit> unopenUnit(pb.UnopenUnitRequest request) {
    request.scope = _scope();
    return _withAuthRetry(
      (options) => _inventoryClient!.unopenUnit(request, options: options),
    );
  }

  Future<pb.InventoryUnit> completeUnit(pb.CompleteUnitRequest request) {
    request.scope = _scope();
    return _withAuthRetry(
      (options) => _inventoryClient!.completeUnit(request, options: options),
    );
  }

  Future<pb.InventoryUnit> restoreUnit(pb.RestoreUnitRequest request) {
    request.scope = _scope();
    return _withAuthRetry(
      (options) => _inventoryClient!.restoreUnit(request, options: options),
    );
  }

  Future<pb.MoveToZoneResponse> moveToZone(pb.MoveToZoneRequest request) {
    request.scope = _scope();
    return _withAuthRetry(
      (options) => _inventoryClient!.moveToZone(request, options: options),
    );
  }

  Future<pb.InventoryUnit> updateUnit(pb.UpdateUnitRequest request) {
    request.scope = _scope();
    return _withAuthRetry(
      (options) => _inventoryClient!.updateUnit(request, options: options),
    );
  }

  Future<pb.SyncSnapshotResponse> syncSnapshot(pb.SyncSnapshotRequest request) {
    request.scope = _scope();
    return _withAuthRetry(
      (options) => _inventoryClient!.syncSnapshot(request, options: options),
    );
  }

  // ShoppingService — every request carries the same scope as inventory.
  Future<pb.ListShoppingListsResponse> listShoppingLists() {
    final request = pb.ListShoppingListsRequest(scope: _scope());
    return _withAuthRetry(
      (options) =>
          _shoppingClient!.listShoppingLists(request, options: options),
    );
  }

  Future<pb.ShoppingList> upsertShoppingList(
    pb.UpsertShoppingListRequest request,
  ) {
    request.scope = _scope();
    return _withAuthRetry(
      (options) =>
          _shoppingClient!.upsertShoppingList(request, options: options),
    );
  }

  Future<void> deleteShoppingList(String id) async {
    final request = pb.DeleteShoppingListRequest(id: id, scope: _scope());
    await _withAuthRetry(
      (options) =>
          _shoppingClient!.deleteShoppingList(request, options: options),
    );
  }

  Future<pb.ShoppingListItem> upsertShoppingItem(
    pb.UpsertShoppingItemRequest request,
  ) {
    request.scope = _scope();
    return _withAuthRetry(
      (options) =>
          _shoppingClient!.upsertShoppingItem(request, options: options),
    );
  }

  Future<pb.ShoppingListItem> toggleShoppingItem(
    pb.ToggleShoppingItemRequest request,
  ) {
    request.scope = _scope();
    return _withAuthRetry(
      (options) =>
          _shoppingClient!.toggleShoppingItem(request, options: options),
    );
  }

  Future<void> deleteShoppingItem(String itemId) async {
    final request = pb.DeleteShoppingItemRequest(
      itemId: itemId,
      scope: _scope(),
    );
    await _withAuthRetry(
      (options) =>
          _shoppingClient!.deleteShoppingItem(request, options: options),
    );
  }

  Future<pb.ShoppingList> uncheckAllItems(String listId) {
    final request = pb.UncheckAllItemsRequest(listId: listId, scope: _scope());
    return _withAuthRetry(
      (options) => _shoppingClient!.uncheckAllItems(request, options: options),
    );
  }

  Future<pb.ShareLinkResponse> enableShareLink(
    pb.EnableShareLinkRequest request,
  ) {
    request.scope = _scope();
    return _withAuthRetry(
      (options) => _shoppingClient!.enableShareLink(request, options: options),
    );
  }

  Future<void> revokeShareLink(String listId) async {
    final request = pb.RevokeShareLinkRequest(listId: listId, scope: _scope());
    await _withAuthRetry(
      (options) => _shoppingClient!.revokeShareLink(request, options: options),
    );
  }
}
