package service

import (
	"context"
	"errors"
	"strings"
	"time"

	"github.com/google/uuid"
	pb "github.com/oxwald/oxwaldfood/server/gen/oxwaldfood/v1"
	"github.com/oxwald/oxwaldfood/server/internal/auth"
	"github.com/oxwald/oxwaldfood/server/internal/store"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/status"
)

type ShoppingService struct {
	pb.UnimplementedShoppingServiceServer
	store         *store.Store
	publicBaseURL string
	scopes        *ScopeAuthorizer
	nowFunc       func() time.Time
}

func NewShoppingService(st *store.Store, publicBaseURL string, scopes *ScopeAuthorizer) *ShoppingService {
	return &ShoppingService{store: st, publicBaseURL: strings.TrimRight(publicBaseURL, "/"), scopes: scopes, nowFunc: time.Now}
}

func (s *ShoppingService) ListShoppingLists(ctx context.Context, req *pb.ListShoppingListsRequest) (*pb.ListShoppingListsResponse, error) {
	scope, resolved, err := s.scopes.Resolve(ctx, req.GetScope())
	if err != nil {
		return nil, err
	}
	lists, err := s.store.ListShoppingLists(ctx, scope, s.publicBaseURL)
	if err != nil {
		return nil, status.Errorf(codes.Internal, "list shopping lists: %v", err)
	}
	return &pb.ListShoppingListsResponse{Lists: lists, Scope: resolved}, nil
}

func (s *ShoppingService) UpsertShoppingList(ctx context.Context, req *pb.UpsertShoppingListRequest) (*pb.ShoppingList, error) {
	scope, _, err := s.scopes.Resolve(ctx, req.GetScope())
	if err != nil {
		return nil, err
	}
	title := strings.TrimSpace(req.GetTitle())
	if title == "" {
		return nil, status.Error(codes.InvalidArgument, "title is required")
	}
	id := strings.TrimSpace(req.GetId())
	if id == "" {
		id = uuid.NewString()
	}
	list, err := s.store.UpsertShoppingList(ctx, scope, id, title, req.GetReminderDaysMask(),
		strings.TrimSpace(req.GetReminderTime()), s.nowFunc().Unix(), s.publicBaseURL)
	if errors.Is(err, store.ErrNotFound) {
		return nil, scopedNotFound("shopping list")
	}
	if err != nil {
		return nil, status.Errorf(codes.Internal, "upsert shopping list: %v", err)
	}
	return list, nil
}

func (s *ShoppingService) DeleteShoppingList(ctx context.Context, req *pb.DeleteShoppingListRequest) (*pb.EmptyResponse, error) {
	scope, _, err := s.scopes.Resolve(ctx, req.GetScope())
	if err != nil {
		return nil, err
	}
	if strings.TrimSpace(req.GetId()) == "" {
		return nil, status.Error(codes.InvalidArgument, "id is required")
	}
	if err := s.store.DeleteShoppingList(ctx, scope, req.GetId()); err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, scopedNotFound("shopping list")
		}
		return nil, status.Errorf(codes.Internal, "delete shopping list: %v", err)
	}
	return &pb.EmptyResponse{}, nil
}

func (s *ShoppingService) UpsertShoppingItem(ctx context.Context, req *pb.UpsertShoppingItemRequest) (*pb.ShoppingListItem, error) {
	scope, _, err := s.scopes.Resolve(ctx, req.GetScope())
	if err != nil {
		return nil, err
	}
	if strings.TrimSpace(req.GetListId()) == "" || strings.TrimSpace(req.GetTitle()) == "" {
		return nil, status.Error(codes.InvalidArgument, "list_id and title are required")
	}
	id := strings.TrimSpace(req.GetId())
	if id == "" {
		id = uuid.NewString()
	}
	item, err := s.store.UpsertShoppingItem(ctx, scope, id, req.GetListId(), strings.TrimSpace(req.GetTitle()),
		strings.TrimSpace(req.GetQuantityLabel()), s.nowFunc().Unix())
	if errors.Is(err, store.ErrNotFound) {
		return nil, scopedNotFound("shopping list or item")
	}
	if err != nil {
		return nil, status.Errorf(codes.Internal, "upsert shopping item: %v", err)
	}
	return item, nil
}

func (s *ShoppingService) ToggleShoppingItem(ctx context.Context, req *pb.ToggleShoppingItemRequest) (*pb.ShoppingListItem, error) {
	scope, _, err := s.scopes.Resolve(ctx, req.GetScope())
	if err != nil {
		return nil, err
	}
	if strings.TrimSpace(req.GetItemId()) == "" {
		return nil, status.Error(codes.InvalidArgument, "item_id is required")
	}
	item, err := s.store.SetShoppingItemChecked(ctx, scope, req.GetItemId(), req.GetIsChecked(), s.nowFunc().Unix())
	if errors.Is(err, store.ErrNotFound) {
		return nil, scopedNotFound("shopping item")
	}
	if err != nil {
		return nil, status.Errorf(codes.Internal, "toggle shopping item: %v", err)
	}
	return item, nil
}

func (s *ShoppingService) DeleteShoppingItem(ctx context.Context, req *pb.DeleteShoppingItemRequest) (*pb.EmptyResponse, error) {
	scope, _, err := s.scopes.Resolve(ctx, req.GetScope())
	if err != nil {
		return nil, err
	}
	if strings.TrimSpace(req.GetItemId()) == "" {
		return nil, status.Error(codes.InvalidArgument, "item_id is required")
	}
	if err := s.store.DeleteShoppingItem(ctx, scope, req.GetItemId(), s.nowFunc().Unix()); err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, scopedNotFound("shopping item")
		}
		return nil, status.Errorf(codes.Internal, "delete shopping item: %v", err)
	}
	return &pb.EmptyResponse{}, nil
}

func (s *ShoppingService) UncheckAllItems(ctx context.Context, req *pb.UncheckAllItemsRequest) (*pb.ShoppingList, error) {
	scope, _, err := s.scopes.Resolve(ctx, req.GetScope())
	if err != nil {
		return nil, err
	}
	list, err := s.store.UncheckAllShoppingItems(ctx, scope, req.GetListId(), s.nowFunc().Unix(), s.publicBaseURL)
	if errors.Is(err, store.ErrNotFound) {
		return nil, scopedNotFound("shopping list")
	}
	if err != nil {
		return nil, status.Errorf(codes.Internal, "uncheck all items: %v", err)
	}
	return list, nil
}

func (s *ShoppingService) EnableShareLink(ctx context.Context, req *pb.EnableShareLinkRequest) (*pb.ShareLinkResponse, error) {
	scope, resolved, err := s.scopes.Resolve(ctx, req.GetScope())
	if err != nil {
		return nil, err
	}
	existing, err := s.store.GetShoppingListByID(ctx, scope, req.GetListId(), s.publicBaseURL)
	if errors.Is(err, store.ErrNotFound) {
		return nil, scopedNotFound("shopping list")
	}
	if err != nil {
		return nil, status.Errorf(codes.Internal, "get shopping list: %v", err)
	}
	token := existing.ShareToken
	if token == "" || req.GetRegenerate() {
		token, err = auth.GenerateShareToken()
		if err != nil {
			return nil, status.Error(codes.Internal, "generate share token")
		}
	}
	if err := s.store.SetShoppingListShareLink(ctx, scope, req.GetListId(), token, req.GetEditable(), s.nowFunc().Unix()); err != nil {
		return nil, status.Errorf(codes.Internal, "enable share link: %v", err)
	}
	shareURL := s.publicBaseURL + "/s/" + token
	if s.publicBaseURL == "" {
		shareURL = "/s/" + token
	}
	return &pb.ShareLinkResponse{ShareToken: token, ShareUrl: shareURL, Editable: req.GetEditable(), Scope: resolved}, nil
}

func (s *ShoppingService) RevokeShareLink(ctx context.Context, req *pb.RevokeShareLinkRequest) (*pb.EmptyResponse, error) {
	scope, _, err := s.scopes.Resolve(ctx, req.GetScope())
	if err != nil {
		return nil, err
	}
	if err := s.store.SetShoppingListShareLink(ctx, scope, req.GetListId(), "", false, s.nowFunc().Unix()); err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, scopedNotFound("shopping list")
		}
		return nil, status.Errorf(codes.Internal, "revoke share link: %v", err)
	}
	return &pb.EmptyResponse{}, nil
}
