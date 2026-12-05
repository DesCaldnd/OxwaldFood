package service

import (
	"context"
	"sync"
	"testing"

	oxauth "github.com/DesCaldnd/OxwaldApi/go/auth"
	oxtesting "github.com/DesCaldnd/OxwaldApi/go/testing"
	pb "github.com/oxwald/oxwaldfood/server/gen/oxwaldfood/v1"
	"github.com/oxwald/oxwaldfood/server/internal/store/storetest"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/metadata"
	"google.golang.org/grpc/status"
)

type fakeFamilies struct {
	mu       sync.Mutex
	families map[string]string
	calls    int
}

func (f *fakeFamilies) IsInFamily(_ context.Context, token, familyID string) (bool, error) {
	f.mu.Lock()
	defer f.mu.Unlock()
	f.calls++
	return f.families[token] == familyID, nil
}

func (f *fakeFamilies) remove(token string) {
	f.mu.Lock()
	defer f.mu.Unlock()
	delete(f.families, token)
}

func userContext(user string) context.Context {
	p := oxtesting.NewTestPrincipal(oxtesting.WithUserID(user), oxtesting.WithFamilyID("claim-must-not-be-trusted"))
	ctx := oxtesting.FakeAuthContext(context.Background(), p)
	return metadata.NewIncomingContext(ctx, metadata.Pairs("authorization", "Bearer token-"+user))
}

func TestPersonalAndFamilyIsolation(t *testing.T) {
	st := storetest.Open(t)
	families := &fakeFamilies{families: map[string]string{"token-alice": "family-a", "token-bob": "family-a"}}
	authorizer := NewScopeAuthorizer(families)
	inventory := NewInventoryService(st, "https://oxwald.ru/food", authorizer)
	shopping := NewShoppingService(st, "https://oxwald.ru/food", authorizer)
	alice, bob, outsider := userContext("alice"), userContext("bob"), userContext("mallory")

	personal, err := inventory.AddUnits(alice, &pb.AddUnitsRequest{Units: []*pb.AddUnitInput{
		{ClientUnitId: "alice-unit", ProductId: "prod-seed-eggs-c1"},
	}})
	if err != nil || personal.Scope.GetScopeId() != "alice" || personal.Units[0].Scope.GetScopeId() != "alice" {
		t.Fatalf("personal add: %+v err=%v", personal, err)
	}
	for name, ctx := range map[string]context.Context{"bob": bob, "outsider": outsider} {
		units, err := inventory.ListUnits(ctx, &pb.ListUnitsRequest{})
		if err != nil || len(units.GetUnits()) != 0 {
			t.Fatalf("%s sees Alice's unit: %v err=%v", name, units, err)
		}
		_, err = inventory.UpdateUnit(ctx, &pb.UpdateUnitRequest{UnitId: "alice-unit", QuantityLabel: "stolen"})
		if status.Code(err) != codes.NotFound {
			t.Fatalf("%s cross-user update: %v", name, err)
		}
	}

	familyScope := &pb.DataScope{Type: pb.DataScopeType_DATA_SCOPE_TYPE_FAMILY, ScopeId: "family-a"}
	_, err = inventory.AddUnits(alice, &pb.AddUnitsRequest{Scope: familyScope, Units: []*pb.AddUnitInput{
		{ClientUnitId: "family-unit", ProductId: "prod-seed-eggs-c1"},
	}})
	if err != nil {
		t.Fatal(err)
	}
	list, err := shopping.UpsertShoppingList(alice, &pb.UpsertShoppingListRequest{Id: "family-list", Title: "Shared", Scope: familyScope})
	if err != nil || list.Scope.GetScopeId() != "family-a" {
		t.Fatalf("family list: %+v err=%v", list, err)
	}
	item, err := shopping.UpsertShoppingItem(bob, &pb.UpsertShoppingItemRequest{Id: "shared-item", ListId: list.Id, Title: "Milk", Scope: familyScope})
	if err != nil || item.Scope.GetScopeId() != "family-a" {
		t.Fatalf("family member edit: %+v err=%v", item, err)
	}
	opened, err := inventory.OpenUnit(bob, &pb.OpenUnitRequest{UnitId: "family-unit", Scope: familyScope})
	if err != nil || !opened.IsOpened {
		t.Fatalf("family member inventory edit: %+v err=%v", opened, err)
	}
	snapshot, err := inventory.SyncSnapshot(bob, &pb.SyncSnapshotRequest{Scope: familyScope})
	if err != nil || len(snapshot.Units) != 1 || len(snapshot.ShoppingLists) != 1 {
		t.Fatalf("family snapshot: %+v err=%v", snapshot, err)
	}

	_, err = inventory.ListUnits(outsider, &pb.ListUnitsRequest{Scope: familyScope})
	if status.Code(err) != codes.PermissionDenied {
		t.Fatalf("cross-family read: %v", err)
	}
	_, err = shopping.ToggleShoppingItem(outsider, &pb.ToggleShoppingItemRequest{ItemId: item.Id, Scope: familyScope})
	if status.Code(err) != codes.PermissionDenied {
		t.Fatalf("cross-family edit: %v", err)
	}
	families.remove("token-bob")
	_, err = shopping.ListShoppingLists(bob, &pb.ListShoppingListsRequest{Scope: familyScope})
	if status.Code(err) != codes.PermissionDenied {
		t.Fatalf("removed member retained access: %v", err)
	}
}

func TestPrincipalAndScopeValidation(t *testing.T) {
	st := storetest.Open(t)
	authorizer := NewScopeAuthorizer(&fakeFamilies{families: map[string]string{}})
	inventory := NewInventoryService(st, "", authorizer)
	if _, err := inventory.ListUnits(context.Background(), &pb.ListUnitsRequest{}); status.Code(err) != codes.Unauthenticated {
		t.Fatalf("missing principal: %v", err)
	}
	external := oxtesting.FakeAuthContext(context.Background(), oxtesting.NewTestPrincipal(oxtesting.WithTier(oxauth.TierExternal)))
	if _, err := inventory.ListUnits(external, &pb.ListUnitsRequest{}); status.Code(err) != codes.PermissionDenied {
		t.Fatalf("external tier direct call: %v", err)
	}
	if _, err := inventory.ListUnits(userContext("alice"), &pb.ListUnitsRequest{Scope: &pb.DataScope{
		Type: pb.DataScopeType_DATA_SCOPE_TYPE_USER, ScopeId: "bob",
	}}); status.Code(err) != codes.PermissionDenied {
		t.Fatalf("forged user scope: %v", err)
	}
	if _, err := inventory.ListUnits(userContext("alice"), &pb.ListUnitsRequest{Scope: &pb.DataScope{
		Type: pb.DataScopeType_DATA_SCOPE_TYPE_FAMILY, ScopeId: "claim-must-not-be-trusted",
	}}); status.Code(err) != codes.PermissionDenied {
		t.Fatalf("trusted family claim instead of GroupsService: %v", err)
	}
}
