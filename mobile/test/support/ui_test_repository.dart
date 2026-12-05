import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite/sqflite.dart';
import 'package:oxwaldfood/data/local/scoped_local_db.dart';
import 'package:oxwaldfood/data/remote/grpc_client.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/ecosystem/food_updates.dart';
import 'package:oxwaldfood/gen/oxwaldfood/v1/oxwaldfood.pb.dart' as pb;
import 'package:oxwaldfood/services/notification_service.dart';

import 'fake_food_account.dart';

class UiTestGrpcClient extends OxwaldGrpcClient {
  UiTestGrpcClient({required super.account});

  @override
  Future<pb.SyncSnapshotResponse> syncSnapshot(
    pb.SyncSnapshotRequest request,
  ) async => pb.SyncSnapshotResponse(serverTimeUnix: Int64(0));

  @override
  Future<pb.AddUnitsResponse> addUnits(pb.AddUnitsRequest request) async =>
      pb.AddUnitsResponse();

  @override
  Future<pb.CatalogProduct> upsertCatalogProduct(
    pb.UpsertCatalogProductRequest request,
  ) async => pb.CatalogProduct(
    id: request.hasId() && request.id.isNotEmpty
        ? request.id
        : 'test-product-id',
    title: request.title,
  );

  @override
  Future<pb.ShoppingListItem> upsertShoppingItem(
    pb.UpsertShoppingItemRequest request,
  ) async => pb.ShoppingListItem(id: request.id);

  @override
  Future<pb.ShoppingListItem> toggleShoppingItem(
    pb.ToggleShoppingItemRequest request,
  ) async =>
      pb.ShoppingListItem(id: request.itemId, isChecked: request.isChecked);

  @override
  Future<pb.ShoppingList> uncheckAllItems(String listId) async =>
      pb.ShoppingList(id: listId);
}

Future<(FoodRepository, FakeFoodAccount)> createUiTestRepository({
  FakeFoodAccount? account,
  FoodUpdates? updates,
  bool offline = false,
}) async {
  final testAccount = account ?? FakeFoodAccount(online: false);
  final repo = FoodRepository(
    account: testAccount,
    db: ScopedLocalDb(customPath: inMemoryDatabasePath),
    grpc: UiTestGrpcClient(account: testAccount),
    notifications: NotificationService(enabled: false),
    updates: updates,
  );
  await repo.init();
  if (offline) await repo.continueOffline();
  return (repo, testAccount);
}

Future<void> closeUiTestRepository(FoodRepository repo) async {
  repo.dispose();
  await repo.grpc.dispose();
  await repo.db.close();
  repo.account.dispose();
}
