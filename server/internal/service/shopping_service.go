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
	nowFunc       func() time.Time
}

func NewShoppingService(st *store.Store, publicBaseURL string) *ShoppingService {
	return &ShoppingService{
		store:         st,
		publicBaseURL: strings.TrimRight(publicBaseURL, "/"),
		nowFunc:       time.Now,
	}
}

func (s *ShoppingService) ListShoppingLists(ctx context.Context, _ *pb.ListShoppingListsRequest) (*pb.ListShoppingListsResponse, error) {
	lists, err := s.store.ListShoppingLists(ctx, s.publicBaseURL)
	if err != nil {
		return nil, status.Errorf(codes.Internal, "list shopping lists: %v", err)
	}
	return &pb.ListShoppingListsResponse{Lists: lists}, nil
}

func (s *ShoppingService) UpsertShoppingList(ctx context.Context, req *pb.UpsertShoppingListRequest) (*pb.ShoppingList, error) {
	title := strings.TrimSpace(req.GetTitle())
	if title == "" {
		return nil, status.Error(codes.InvalidArgument, "title is required")
	}
	id := strings.TrimSpace(req.GetId())
	if id == "" {
		id = uuid.NewString()
	}

	list, err := s.store.UpsertShoppingList(
		ctx, id, title, req.GetReminderDaysMask(), strings.TrimSpace(req.GetReminderTime()),
		s.nowFunc().Unix(), s.publicBaseURL,
	)
	if err != nil {
		return nil, status.Errorf(codes.Internal, "upsert shopping list: %v", err)
	}
	return list, nil
}

func (s *ShoppingService) DeleteShoppingList(ctx context.Context, req *pb.DeleteShoppingListRequest) (*pb.EmptyResponse, error) {
	id := strings.TrimSpace(req.GetId())
	if id == "" {
		return nil, status.Error(codes.InvalidArgument, "id is required")
	}
	if err := s.store.DeleteShoppingList(ctx, id); err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.NotFound, "shopping list not found")
		}
		return nil, status.Errorf(codes.Internal, "delete shopping list: %v", err)
	}
	return &pb.EmptyResponse{}, nil
}

func (s *ShoppingService) UpsertShoppingItem(ctx context.Context, req *pb.UpsertShoppingItemRequest) (*pb.ShoppingListItem, error) {
	listID := strings.TrimSpace(req.GetListId())
	title := strings.TrimSpace(req.GetTitle())
	if listID == "" || title == "" {
		return nil, status.Error(codes.InvalidArgument, "list_id and title are required")
	}
	id := strings.TrimSpace(req.GetId())
	if id == "" {
		id = uuid.NewString()
	}

	item, err := s.store.UpsertShoppingItem(ctx, id, listID, title, strings.TrimSpace(req.GetQuantityLabel()), s.nowFunc().Unix())
	if err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.NotFound, "shopping list not found")
		}
		return nil, status.Errorf(codes.Internal, "upsert shopping item: %v", err)
	}
	return item, nil
}

func (s *ShoppingService) ToggleShoppingItem(ctx context.Context, req *pb.ToggleShoppingItemRequest) (*pb.ShoppingListItem, error) {
	itemID := strings.TrimSpace(req.GetItemId())
	if itemID == "" {
		return nil, status.Error(codes.InvalidArgument, "item_id is required")
	}
	item, err := s.store.SetShoppingItemChecked(ctx, itemID, req.GetIsChecked(), s.nowFunc().Unix())
	if err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.NotFound, "shopping item not found")
		}
		return nil, status.Errorf(codes.Internal, "toggle shopping item: %v", err)
	}
	return item, nil
}

func (s *ShoppingService) DeleteShoppingItem(ctx context.Context, req *pb.DeleteShoppingItemRequest) (*pb.EmptyResponse, error) {
	itemID := strings.TrimSpace(req.GetItemId())
	if itemID == "" {
		return nil, status.Error(codes.InvalidArgument, "item_id is required")
	}
	if err := s.store.DeleteShoppingItem(ctx, itemID, s.nowFunc().Unix()); err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.NotFound, "shopping item not found")
		}
		return nil, status.Errorf(codes.Internal, "delete shopping item: %v", err)
	}
	return &pb.EmptyResponse{}, nil
}

func (s *ShoppingService) UncheckAllItems(ctx context.Context, req *pb.UncheckAllItemsRequest) (*pb.ShoppingList, error) {
	listID := strings.TrimSpace(req.GetListId())
	if listID == "" {
		return nil, status.Error(codes.InvalidArgument, "list_id is required")
	}
	list, err := s.store.UncheckAllShoppingItems(ctx, listID, s.nowFunc().Unix(), s.publicBaseURL)
	if err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.NotFound, "shopping list not found")
		}
		return nil, status.Errorf(codes.Internal, "uncheck all items: %v", err)
	}
	return list, nil
}

func (s *ShoppingService) EnableShareLink(ctx context.Context, req *pb.EnableShareLinkRequest) (*pb.ShareLinkResponse, error) {
	listID := strings.TrimSpace(req.GetListId())
	if listID == "" {
		return nil, status.Error(codes.InvalidArgument, "list_id is required")
	}
	existing, err := s.store.GetShoppingListByID(ctx, listID, s.publicBaseURL)
	if err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.NotFound, "shopping list not found")
		}
		return nil, status.Errorf(codes.Internal, "get shopping list: %v", err)
	}

	token := existing.ShareToken
	if token == "" || req.GetRegenerate() {
		token, err = auth.GenerateShareToken()
		if err != nil {
			return nil, status.Error(codes.Internal, "generate share token")
		}
	}

	if err := s.store.SetShoppingListShareLink(ctx, listID, token, req.GetEditable(), s.nowFunc().Unix()); err != nil {
		return nil, status.Errorf(codes.Internal, "enable share link: %v", err)
	}

	shareURL := s.publicBaseURL + "/s/" + token
	if s.publicBaseURL == "" {
		shareURL = "/s/" + token
	}
	return &pb.ShareLinkResponse{
		ShareToken: token,
		ShareUrl:   shareURL,
		Editable:   req.GetEditable(),
	}, nil
}

func (s *ShoppingService) RevokeShareLink(ctx context.Context, req *pb.RevokeShareLinkRequest) (*pb.EmptyResponse, error) {
	listID := strings.TrimSpace(req.GetListId())
	if listID == "" {
		return nil, status.Error(codes.InvalidArgument, "list_id is required")
	}
	if err := s.store.SetShoppingListShareLink(ctx, listID, "", false, s.nowFunc().Unix()); err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.NotFound, "shopping list not found")
		}
		return nil, status.Errorf(codes.Internal, "revoke share link: %v", err)
	}
	return &pb.EmptyResponse{}, nil
}
