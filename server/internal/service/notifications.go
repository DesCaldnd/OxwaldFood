package service

import (
	"context"
	"encoding/json"
	"fmt"
	"log/slog"
	"strings"
	"sync"
	"time"

	oxauth "github.com/DesCaldnd/OxwaldApi/go/auth"
	ecosystemv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/ecosystem/v1"
	idv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/id/v1"
	oxnotify "github.com/DesCaldnd/OxwaldApi/go/notify"
	pb "github.com/oxwald/oxwaldfood/server/gen/oxwaldfood/v1"
	"google.golang.org/grpc"
)

const (
	FoodAppID               = "oxwald.food"
	ShoppingAddActionID     = "food.shopping.add"
	ItemExpiringEventType   = "food.item_expiring"
	ItemDepletedEventType   = "food.item_depleted"
	expiringNotificationIn  = 48 * time.Hour
	notificationCallTimeout = 5 * time.Second
)

type NotificationClient interface {
	PushNotification(context.Context, *ecosystemv1.PushNotificationRequest) (*ecosystemv1.Notification, error)
	EmitEvent(context.Context, *ecosystemv1.EmitEventRequest) (*ecosystemv1.EmitEventResponse, error)
}

type NotificationClientFactory func(rawBearer string) NotificationClient

type FamilyDirectory interface {
	GetMyGroups(context.Context, string) (*idv1.GetMyGroupsResponse, error)
}

// FoodNotifier emits best-effort, user-scoped Pass notifications from an
// authenticated RPC. It has no background credentials and never substitutes an
// owner or service token for the current caller.
type FoodNotifier struct {
	newClient NotificationClientFactory
	families  FamilyDirectory
	now       func() time.Time

	mu       sync.Mutex
	sent     map[string]bool
	inflight map[string]chan struct{}
}

func NewFoodNotifier(passConn grpc.ClientConnInterface, families FamilyDirectory) *FoodNotifier {
	return NewFoodNotifierWithFactory(func(rawBearer string) NotificationClient {
		return oxnotify.NewClientFromConn(passConn, oxnotify.WithTokenFunc(func(context.Context) (string, error) {
			return rawBearer, nil
		}))
	}, families)
}

func NewFoodNotifierWithFactory(factory NotificationClientFactory, families FamilyDirectory) *FoodNotifier {
	return &FoodNotifier{newClient: factory, families: families, now: time.Now,
		sent: make(map[string]bool), inflight: make(map[string]chan struct{})}
}

// NotifyExpiring evaluates only the current authenticated scope. A separate
// success marker for notification and event prevents a partial Pass failure
// from duplicating the already delivered half on the next sync.
func (n *FoodNotifier) NotifyExpiring(ctx context.Context, scope *pb.DataScope, units []*pb.InventoryUnit) {
	if n == nil || n.newClient == nil || scope == nil {
		return
	}
	principal, raw, ok := notificationPrincipal(ctx)
	if !ok {
		return
	}
	callCtx, cancel := context.WithTimeout(context.WithoutCancel(ctx), notificationCallTimeout)
	defer cancel()
	recipients, err := n.recipients(callCtx, principal.UserID, raw, scope)
	if err != nil {
		slog.Warn("food notification recipients unavailable", "scope_id", scope.GetScopeId(), "err", err)
		return
	}
	if len(recipients) == 0 {
		return
	}
	client := n.newClient(raw)
	cutoff := n.now().Add(expiringNotificationIn).Unix()
	for _, unit := range units {
		if unit == nil || unit.GetStatus() != pb.UnitStatus_UNIT_STATUS_IN_STOCK || unit.GetEffectiveExpiresAtUnix() <= 0 || unit.GetEffectiveExpiresAtUnix() > cutoff {
			continue
		}
		payload := actionPayload(unit, scope)
		for _, recipient := range recipients {
			n.pushExpiring(callCtx, client, recipient, unit, scope, payload)
			n.emit(callCtx, client, ItemExpiringEventType, recipient, unit, scope, payload, unit.GetEffectiveExpiresAtUnix())
		}
	}
}

func (n *FoodNotifier) NotifyDepleted(ctx context.Context, scope *pb.DataScope, unit *pb.InventoryUnit) {
	if n == nil || n.newClient == nil || scope == nil || unit == nil ||
		(unit.GetStatus() != pb.UnitStatus_UNIT_STATUS_CONSUMED && unit.GetStatus() != pb.UnitStatus_UNIT_STATUS_DISCARDED) {
		return
	}
	principal, raw, ok := notificationPrincipal(ctx)
	if !ok {
		return
	}
	callCtx, cancel := context.WithTimeout(context.WithoutCancel(ctx), notificationCallTimeout)
	defer cancel()
	recipients, err := n.recipients(callCtx, principal.UserID, raw, scope)
	if err != nil {
		slog.Warn("food depleted-event recipients unavailable", "scope_id", scope.GetScopeId(), "err", err)
		return
	}
	if len(recipients) == 0 {
		return
	}
	client := n.newClient(raw)
	payload := actionPayload(unit, scope)
	for _, recipient := range recipients {
		n.emit(callCtx, client, ItemDepletedEventType, recipient, unit, scope, payload, unit.GetClosedAtUnix())
	}
}

func (n *FoodNotifier) recipients(ctx context.Context, callerID, raw string, scope *pb.DataScope) ([]string, error) {
	if scope.GetType() != pb.DataScopeType_DATA_SCOPE_TYPE_FAMILY {
		return []string{callerID}, nil
	}
	if n.families == nil {
		return nil, fmt.Errorf("family directory is not configured")
	}
	resp, err := n.families.GetMyGroups(ctx, raw)
	if err != nil {
		return nil, err
	}
	family := resp.GetFamily()
	if family.GetId() != scope.GetScopeId() {
		return nil, nil
	}
	now := n.now()
	seen := make(map[string]bool)
	callerIsMember := false
	out := make([]string, 0, len(family.GetMembers()))
	for _, member := range family.GetMembers() {
		userID := strings.TrimSpace(member.GetUserId())
		if userID == "" || seen[userID] {
			continue
		}
		if expires := member.GetExpiresAt(); expires != nil && !expires.AsTime().After(now) {
			continue
		}
		seen[userID] = true
		out = append(out, userID)
		callerIsMember = callerIsMember || userID == callerID
	}
	if !callerIsMember {
		return nil, nil
	}
	return out, nil
}

func (n *FoodNotifier) pushExpiring(ctx context.Context, client NotificationClient, recipient string, unit *pb.InventoryUnit, scope *pb.DataScope, payload string) {
	key := fmt.Sprintf("notification:%s:%s:%d:%s:%s", ItemExpiringEventType, unit.GetId(), unit.GetEffectiveExpiresAtUnix(), scopeKey(scope), recipient)
	if !n.begin(key) {
		return
	}
	title := unit.GetProduct().GetTitle()
	if title == "" {
		title = unit.GetProductId()
	}
	body := "Скоро истекает срок годности"
	if unit.GetEffectiveExpiresAtUnix() <= n.now().Unix() {
		body = "Срок годности истёк"
	}
	_, err := client.PushNotification(ctx, &ecosystemv1.PushNotificationRequest{
		UserId: recipient, AppId: FoodAppID, Title: title, Body: body,
		Priority:    ecosystemv1.NotificationPriority_NOTIFICATION_PRIORITY_HIGH,
		CollapseKey: fmt.Sprintf("food-expiry:%s:%d", unit.GetId(), unit.GetEffectiveExpiresAtUnix()),
		ActionButtons: []*ecosystemv1.NotificationActionButton{{
			Id: ShoppingAddActionID, Label: "В список покупок", TargetAppId: FoodAppID,
			ActionId: ShoppingAddActionID, PayloadJson: payload,
		}},
	})
	n.finish(key, err == nil)
	if err != nil {
		slog.Warn("food expiry notification failed", "unit_id", unit.GetId(), "recipient", recipient, "err", err)
	}
}

func (n *FoodNotifier) emit(ctx context.Context, client NotificationClient, eventType, recipient string, unit *pb.InventoryUnit, scope *pb.DataScope, payload string, version int64) {
	key := fmt.Sprintf("event:%s:%s:%d:%s:%s", eventType, unit.GetId(), version, scopeKey(scope), recipient)
	if !n.begin(key) {
		return
	}
	groupID := ""
	if scope.GetType() == pb.DataScopeType_DATA_SCOPE_TYPE_FAMILY {
		groupID = scope.GetScopeId()
	}
	_, err := client.EmitEvent(ctx, &ecosystemv1.EmitEventRequest{
		AppId: FoodAppID, EventType: eventType, PayloadJson: payload,
		UserId: recipient, GroupId: groupID,
	})
	n.finish(key, err == nil)
	if err != nil {
		slog.Warn("food event emission failed", "event_type", eventType, "unit_id", unit.GetId(), "recipient", recipient, "err", err)
	}
}

func (n *FoodNotifier) begin(key string) bool {
	n.mu.Lock()
	defer n.mu.Unlock()
	if n.sent[key] {
		return false
	}
	if _, running := n.inflight[key]; running {
		return false
	}
	n.inflight[key] = make(chan struct{})
	return true
}

func (n *FoodNotifier) finish(key string, success bool) {
	n.mu.Lock()
	if success {
		n.sent[key] = true
	}
	delete(n.inflight, key)
	n.mu.Unlock()
}

func notificationPrincipal(ctx context.Context) (*oxauth.AuthPrincipal, string, bool) {
	principal, ok := oxauth.FromContext(ctx)
	if !ok || strings.TrimSpace(principal.UserID) == "" {
		return nil, "", false
	}
	raw := bearerToken(ctx)
	return principal, raw, raw != ""
}

func scopeKey(scope *pb.DataScope) string {
	return scope.GetType().String() + ":" + scope.GetScopeId()
}

func actionPayload(unit *pb.InventoryUnit, scope *pb.DataScope) string {
	scopeType := "USER"
	if scope.GetType() == pb.DataScopeType_DATA_SCOPE_TYPE_FAMILY {
		scopeType = "FAMILY"
	}
	title := unit.GetProduct().GetTitle()
	if title == "" {
		title = unit.GetProductId()
	}
	encoded, _ := json.Marshal(struct {
		UnitID                 string `json:"unit_id"`
		ProductID              string `json:"product_id"`
		Title                  string `json:"title"`
		QuantityLabel          string `json:"quantity_label"`
		EffectiveExpiresAtUnix int64  `json:"effective_expires_at_unix,omitempty"`
		Status                 string `json:"status,omitempty"`
		ScopeID                string `json:"scope_id"`
		ScopeType              string `json:"scope_type"`
		Scope                  struct {
			Type    string `json:"type"`
			ScopeID string `json:"scope_id"`
		} `json:"scope"`
	}{
		UnitID: unit.GetId(), ProductID: unit.GetProductId(), Title: title,
		QuantityLabel: unit.GetQuantityLabel(), EffectiveExpiresAtUnix: unit.GetEffectiveExpiresAtUnix(),
		Status:  strings.TrimPrefix(unit.GetStatus().String(), "UNIT_STATUS_"),
		ScopeID: scope.GetScopeId(), ScopeType: scopeType,
		Scope: struct {
			Type    string `json:"type"`
			ScopeID string `json:"scope_id"`
		}{Type: scopeType, ScopeID: scope.GetScopeId()},
	})
	return string(encoded)
}
