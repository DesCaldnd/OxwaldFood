package service

import (
	"context"
	"encoding/json"
	"errors"
	"sync"
	"testing"
	"time"

	ecosystemv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/ecosystem/v1"
	idv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/id/v1"
	pb "github.com/oxwald/oxwaldfood/server/gen/oxwaldfood/v1"
	"github.com/oxwald/oxwaldfood/server/internal/store/storetest"
	"google.golang.org/protobuf/proto"
	"google.golang.org/protobuf/types/known/timestamppb"
)

type fakeNotificationClient struct {
	mu     sync.Mutex
	pushes []*ecosystemv1.PushNotificationRequest
	events []*ecosystemv1.EmitEventRequest
	err    error
}

func (f *fakeNotificationClient) PushNotification(_ context.Context, req *ecosystemv1.PushNotificationRequest) (*ecosystemv1.Notification, error) {
	f.mu.Lock()
	defer f.mu.Unlock()
	f.pushes = append(f.pushes, proto.Clone(req).(*ecosystemv1.PushNotificationRequest))
	if f.err != nil {
		return nil, f.err
	}
	return &ecosystemv1.Notification{NotificationId: "notification-1", UserId: req.GetUserId()}, nil
}

func (f *fakeNotificationClient) EmitEvent(_ context.Context, req *ecosystemv1.EmitEventRequest) (*ecosystemv1.EmitEventResponse, error) {
	f.mu.Lock()
	defer f.mu.Unlock()
	f.events = append(f.events, proto.Clone(req).(*ecosystemv1.EmitEventRequest))
	if f.err != nil {
		return nil, f.err
	}
	return &ecosystemv1.EmitEventResponse{EventId: "event-1"}, nil
}

func (f *fakeNotificationClient) counts() (int, int) {
	f.mu.Lock()
	defer f.mu.Unlock()
	return len(f.pushes), len(f.events)
}

type fakeFamilyDirectory struct {
	mu     sync.Mutex
	family *idv1.Family
	err    error
}

func (f *fakeFamilyDirectory) GetMyGroups(context.Context, string) (*idv1.GetMyGroupsResponse, error) {
	f.mu.Lock()
	defer f.mu.Unlock()
	if f.err != nil {
		return nil, f.err
	}
	return &idv1.GetMyGroupsResponse{Family: proto.Clone(f.family).(*idv1.Family)}, nil
}

type decodedFoodPayload struct {
	UnitID    string `json:"unit_id"`
	ProductID string `json:"product_id"`
	Scope     struct {
		Type    string `json:"type"`
		ScopeID string `json:"scope_id"`
	} `json:"scope"`
}

func decodeFoodPayload(t *testing.T, raw string) decodedFoodPayload {
	t.Helper()
	var payload decodedFoodPayload
	if err := json.Unmarshal([]byte(raw), &payload); err != nil {
		t.Fatalf("invalid action payload JSON: %v", err)
	}
	return payload
}

func TestShoppingAddPayloadContract(t *testing.T) {
	unit := &pb.InventoryUnit{
		Id: "unit-milk-1", ProductId: "product-milk-2.5", QuantityLabel: "2 л",
		EffectiveExpiresAtUnix: 1700000000, Status: pb.UnitStatus_UNIT_STATUS_IN_STOCK,
		Product: &pb.CatalogProduct{Id: "product-milk-2.5", Title: "Молоко 2,5%"},
	}
	scope := &pb.DataScope{Type: pb.DataScopeType_DATA_SCOPE_TYPE_FAMILY, ScopeId: "family-kitchen"}
	got := actionPayload(unit, scope)
	want := `{"unit_id":"unit-milk-1","product_id":"product-milk-2.5","title":"Молоко 2,5%","quantity_label":"2 л","effective_expires_at_unix":1700000000,"status":"IN_STOCK","scope_id":"family-kitchen","scope_type":"FAMILY","scope":{"type":"FAMILY","scope_id":"family-kitchen"}}`
	if got != want {
		t.Fatalf("shopping.add contract mismatch:\n got: %s\nwant: %s", got, want)
	}
	var fields map[string]any
	if err := json.Unmarshal([]byte(got), &fields); err != nil {
		t.Fatal(err)
	}
	if fields["title"] != "Молоко 2,5%" || fields["quantity_label"] != "2 л" {
		t.Fatalf("mobile action fields missing: %v", fields)
	}
	if _, exists := fields["account_id"]; exists {
		t.Fatal("account_id must not be exposed")
	}
	if _, exists := fields["list_id"]; exists {
		t.Fatal("payload must not prescribe default-weekly-list or any other list")
	}
}

func TestExpiringNotificationActionDedupAndDepletedEvent(t *testing.T) {
	st := storetest.Open(t)
	client := &fakeNotificationClient{}
	var factoryTokens []string
	notifier := NewFoodNotifierWithFactory(func(raw string) NotificationClient {
		factoryTokens = append(factoryTokens, raw)
		return client
	}, nil)
	inventory := NewInventoryService(st, "", NewScopeAuthorizer(nil), notifier)
	ctx := userContext("alice")
	expiry := time.Now().Add(time.Hour).Unix()
	added, err := inventory.AddUnits(ctx, &pb.AddUnitsRequest{Units: []*pb.AddUnitInput{{
		ClientUnitId: "expiring-personal", ProductId: "prod-seed-eggs-c1", SealedExpiresAtUnix: expiry,
	}}})
	if err != nil {
		t.Fatal(err)
	}
	pushes, events := client.counts()
	if pushes != 1 || events != 1 {
		t.Fatalf("personal delivery pushes=%d events=%d", pushes, events)
	}
	push := client.pushes[0]
	if push.GetUserId() != "alice" || push.GetAppId() != FoodAppID || len(push.GetActionButtons()) != 1 {
		t.Fatalf("unexpected notification: %+v", push)
	}
	button := push.GetActionButtons()[0]
	if button.GetActionId() != ShoppingAddActionID || button.GetTargetAppId() != FoodAppID {
		t.Fatalf("unexpected action: %+v", button)
	}
	payload := decodeFoodPayload(t, button.GetPayloadJson())
	if payload.UnitID != added.GetUnits()[0].GetId() || payload.ProductID != "prod-seed-eggs-c1" ||
		payload.Scope.Type != "USER" || payload.Scope.ScopeID != "alice" {
		t.Fatalf("unsafe or incomplete payload: %+v", payload)
	}
	if client.events[0].GetEventType() != ItemExpiringEventType || client.events[0].GetUserId() != "alice" {
		t.Fatalf("unexpected expiring event: %+v", client.events[0])
	}
	if len(factoryTokens) != 1 || factoryTokens[0] != "token-alice" {
		t.Fatalf("notification did not use caller bearer: %v", factoryTokens)
	}

	if _, err := inventory.ListUnits(ctx, &pb.ListUnitsRequest{}); err != nil {
		t.Fatal(err)
	}
	if _, err := inventory.SyncSnapshot(ctx, &pb.SyncSnapshotRequest{}); err != nil {
		t.Fatal(err)
	}
	pushes, events = client.counts()
	if pushes != 1 || events != 1 {
		t.Fatalf("dedup failed: pushes=%d events=%d", pushes, events)
	}

	if _, err := inventory.CompleteUnit(ctx, &pb.CompleteUnitRequest{
		UnitId: "expiring-personal", TargetStatus: pb.UnitStatus_UNIT_STATUS_CONSUMED,
	}); err != nil {
		t.Fatal(err)
	}
	pushes, events = client.counts()
	if pushes != 1 || events != 2 {
		t.Fatalf("depleted delivery pushes=%d events=%d", pushes, events)
	}
	depleted := client.events[1]
	if depleted.GetEventType() != ItemDepletedEventType || depleted.GetUserId() != "alice" {
		t.Fatalf("unexpected depleted event: %+v", depleted)
	}
	if got := decodeFoodPayload(t, depleted.GetPayloadJson()); got.UnitID != "expiring-personal" {
		t.Fatalf("depleted payload: %+v", got)
	}
}

func TestFamilyNotificationsUseOnlyCurrentMembers(t *testing.T) {
	st := storetest.Open(t)
	client := &fakeNotificationClient{}
	directory := &fakeFamilyDirectory{family: &idv1.Family{
		Id: "family-a", OwnerId: "outsider-owner-not-in-members",
		Members: []*idv1.GroupMember{
			{UserId: "alice"}, {UserId: "bob"}, {UserId: "alice"},
			{UserId: "expired-guest", ExpiresAt: timestamppb.New(time.Now().Add(-time.Hour))},
		},
	}}
	notifier := NewFoodNotifierWithFactory(func(string) NotificationClient { return client }, directory)
	authorizer := NewScopeAuthorizer(&fakeFamilies{families: map[string]string{"token-alice": "family-a"}})
	inventory := NewInventoryService(st, "", authorizer, notifier)
	scope := &pb.DataScope{Type: pb.DataScopeType_DATA_SCOPE_TYPE_FAMILY, ScopeId: "family-a"}
	_, err := inventory.AddUnits(userContext("alice"), &pb.AddUnitsRequest{Scope: scope, Units: []*pb.AddUnitInput{{
		ClientUnitId: "family-expiring", ProductId: "prod-seed-eggs-c1", SealedExpiresAtUnix: time.Now().Add(time.Hour).Unix(),
	}}})
	if err != nil {
		t.Fatal(err)
	}
	pushes, events := client.counts()
	if pushes != 2 || events != 2 {
		t.Fatalf("family delivery pushes=%d events=%d", pushes, events)
	}
	recipients := map[string]bool{}
	for _, push := range client.pushes {
		recipients[push.GetUserId()] = true
		payload := decodeFoodPayload(t, push.GetActionButtons()[0].GetPayloadJson())
		if payload.Scope.Type != "FAMILY" || payload.Scope.ScopeID != "family-a" {
			t.Fatalf("wrong family payload: %+v", payload)
		}
	}
	if !recipients["alice"] || !recipients["bob"] || recipients["outsider-owner-not-in-members"] || recipients["expired-guest"] || len(recipients) != 2 {
		t.Fatalf("family recipient leak: %v", recipients)
	}
	for _, event := range client.events {
		if event.GetGroupId() != "family-a" || !recipients[event.GetUserId()] {
			t.Fatalf("family event escaped recipients: %+v", event)
		}
	}
}

func TestPassNotificationFailureDoesNotBreakInventory(t *testing.T) {
	st := storetest.Open(t)
	client := &fakeNotificationClient{err: errors.New("pass unavailable")}
	notifier := NewFoodNotifierWithFactory(func(string) NotificationClient { return client }, nil)
	inventory := NewInventoryService(st, "", NewScopeAuthorizer(nil), notifier)
	ctx := userContext("alice")
	if _, err := inventory.AddUnits(ctx, &pb.AddUnitsRequest{Units: []*pb.AddUnitInput{{
		ClientUnitId: "survives-pass-outage", ProductId: "prod-seed-eggs-c1", SealedExpiresAtUnix: time.Now().Add(time.Hour).Unix(),
	}}}); err != nil {
		t.Fatalf("notification outage broke AddUnits: %v", err)
	}
	if _, err := inventory.CompleteUnit(ctx, &pb.CompleteUnitRequest{
		UnitId: "survives-pass-outage", TargetStatus: pb.UnitStatus_UNIT_STATUS_DISCARDED,
	}); err != nil {
		t.Fatalf("event outage broke CompleteUnit: %v", err)
	}
	list, err := inventory.ListUnits(ctx, &pb.ListUnitsRequest{IncludeClosed: true})
	if err != nil || len(list.GetUnits()) != 1 {
		t.Fatalf("inventory operation after Pass outage: %+v err=%v", list, err)
	}
}

func TestFamilyDirectoryFailureSkipsDeliveryWithoutBreakingInventory(t *testing.T) {
	st := storetest.Open(t)
	client := &fakeNotificationClient{}
	notifier := NewFoodNotifierWithFactory(func(string) NotificationClient { return client },
		&fakeFamilyDirectory{err: errors.New("groups unavailable")})
	authorizer := NewScopeAuthorizer(&fakeFamilies{families: map[string]string{"token-alice": "family-a"}})
	inventory := NewInventoryService(st, "", authorizer, notifier)
	scope := &pb.DataScope{Type: pb.DataScopeType_DATA_SCOPE_TYPE_FAMILY, ScopeId: "family-a"}
	if _, err := inventory.AddUnits(userContext("alice"), &pb.AddUnitsRequest{Scope: scope, Units: []*pb.AddUnitInput{{
		ClientUnitId: "family-outage", ProductId: "prod-seed-eggs-c1", SealedExpiresAtUnix: time.Now().Add(time.Hour).Unix(),
	}}}); err != nil {
		t.Fatalf("groups outage broke inventory: %v", err)
	}
	if pushes, events := client.counts(); pushes != 0 || events != 0 {
		t.Fatalf("delivered without membership proof: pushes=%d events=%d", pushes, events)
	}
}
