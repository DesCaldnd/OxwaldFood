package service

import (
	"context"
	"errors"
	"strings"
	"time"

	"github.com/google/uuid"
	pb "github.com/oxwald/oxwaldfood/server/gen/oxwaldfood/v1"
	"github.com/oxwald/oxwaldfood/server/internal/store"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/status"
)

type InventoryService struct {
	pb.UnimplementedInventoryServiceServer
	store         *store.Store
	publicBaseURL string
	scopes        *ScopeAuthorizer
	notifier      *FoodNotifier
	nowFunc       func() time.Time
}

func NewInventoryService(st *store.Store, publicBaseURL string, scopes *ScopeAuthorizer, notifiers ...*FoodNotifier) *InventoryService {
	var notifier *FoodNotifier
	if len(notifiers) > 0 {
		notifier = notifiers[0]
	}
	return &InventoryService{store: st, publicBaseURL: strings.TrimRight(publicBaseURL, "/"), scopes: scopes, notifier: notifier, nowFunc: time.Now}
}

func (s *InventoryService) AddUnits(ctx context.Context, req *pb.AddUnitsRequest) (*pb.AddUnitsResponse, error) {
	scope, resolved, err := s.scopes.Resolve(ctx, req.GetScope())
	if err != nil {
		return nil, err
	}
	if len(req.GetUnits()) == 0 {
		return nil, status.Error(codes.InvalidArgument, "units must not be empty")
	}

	now := s.nowFunc()
	nowUnix := now.Unix()
	out := make([]*pb.InventoryUnit, 0, len(req.GetUnits()))

	for _, in := range req.GetUnits() {
		productID := strings.TrimSpace(in.GetProductId())
		if productID == "" {
			return nil, status.Error(codes.InvalidArgument, "product_id is required")
		}
		prod, err := s.store.GetCatalogProductByID(ctx, productID)
		if err != nil {
			if errors.Is(err, store.ErrNotFound) {
				return nil, status.Errorf(codes.NotFound, "product %q not found", productID)
			}
			return nil, status.Errorf(codes.Internal, "lookup product: %v", err)
		}

		unitID := strings.TrimSpace(in.GetClientUnitId())
		if unitID == "" {
			unitID = uuid.NewString()
		}

		zone := in.GetStorageZone()
		if zone == pb.StorageZone_STORAGE_ZONE_UNSPECIFIED {
			zone = defaultZoneOrFridge(prod.DefaultZone)
		}

		sealedExp := in.GetSealedExpiresAtUnix()
		if sealedExp <= 0 {
			days := shelfDaysForZone(prod, zone)
			sealedExp = now.Add(time.Duration(days) * 24 * time.Hour).Unix()
		}

		afterOpen := in.GetAfterOpenHours()
		if afterOpen <= 0 {
			afterOpen = prod.AfterOpenHours
		}

		unit := &pb.InventoryUnit{
			Id:                     unitID,
			ProductId:              prod.Id,
			StorageZone:            zone,
			WeightGrams:            in.GetWeightGrams(),
			QuantityLabel:          strings.TrimSpace(in.GetQuantityLabel()),
			SerialCode:             strings.TrimSpace(in.GetSerialCode()),
			HasChestnyZnak:         in.GetHasChestnyZnak(),
			AddedAtUnix:            nowUnix,
			SealedExpiresAtUnix:    sealedExp,
			IsOpened:               false,
			OpenedAtUnix:           0,
			AfterOpenHours:         afterOpen,
			EffectiveExpiresAtUnix: sealedExp,
			Status:                 pb.UnitStatus_UNIT_STATUS_IN_STOCK,
			ClosedAtUnix:           0,
			UpdatedAtUnix:          nowUnix,
		}

		saved, err := s.store.InsertInventoryUnit(ctx, scope, unit)
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.NotFound, "unit not found in the requested scope")
		}
		if err != nil {
			return nil, status.Errorf(codes.Internal, "insert inventory unit: %v", err)
		}
		out = append(out, saved)
	}

	s.notifier.NotifyExpiring(ctx, resolved, out)
	return &pb.AddUnitsResponse{Units: out, Scope: resolved}, nil
}

func (s *InventoryService) ListUnits(ctx context.Context, req *pb.ListUnitsRequest) (*pb.ListUnitsResponse, error) {
	scope, resolved, err := s.scopes.Resolve(ctx, req.GetScope())
	if err != nil {
		return nil, err
	}
	units, err := s.store.ListInventoryUnits(ctx, scope, req.GetZoneFilter(), req.GetIncludeClosed())
	if err != nil {
		return nil, status.Errorf(codes.Internal, "list inventory units: %v", err)
	}
	s.notifier.NotifyExpiring(ctx, resolved, units)
	return &pb.ListUnitsResponse{Units: units, ServerTimeUnix: s.nowFunc().Unix(), Scope: resolved}, nil
}

func (s *InventoryService) OpenUnit(ctx context.Context, req *pb.OpenUnitRequest) (*pb.InventoryUnit, error) {
	scope, _, err := s.scopes.Resolve(ctx, req.GetScope())
	if err != nil {
		return nil, err
	}
	var unit *pb.InventoryUnit
	if id := strings.TrimSpace(req.GetUnitId()); id != "" {
		unit, err = s.store.GetInventoryUnitByID(ctx, scope, id)
	} else if prodID := strings.TrimSpace(req.GetProductId()); prodID != "" {
		unit, err = s.store.FindFEFOUnopenedUnit(ctx, scope, prodID, req.GetStorageZone())
	} else {
		return nil, status.Error(codes.InvalidArgument, "unit_id or product_id is required")
	}

	if err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.NotFound, "no unopened unit found")
		}
		return nil, status.Errorf(codes.Internal, "find unit to open: %v", err)
	}

	if unit.Status != pb.UnitStatus_UNIT_STATUS_IN_STOCK {
		return nil, status.Error(codes.FailedPrecondition, "unit is not in stock")
	}

	nowUnix := s.nowFunc().Unix()
	afterOpen := unit.AfterOpenHours
	if req.GetOverrideAfterOpenHours() > 0 {
		afterOpen = req.GetOverrideAfterOpenHours()
	} else if afterOpen <= 0 && unit.Product != nil {
		afterOpen = unit.Product.AfterOpenHours
	}

	unit.IsOpened = true
	unit.OpenedAtUnix = nowUnix
	unit.AfterOpenHours = afterOpen
	unit.EffectiveExpiresAtUnix = computeEffectiveExpiry(unit.SealedExpiresAtUnix, nowUnix, afterOpen)
	unit.UpdatedAtUnix = nowUnix

	saved, err := s.store.SaveInventoryUnit(ctx, scope, unit)
	if err != nil {
		return nil, status.Errorf(codes.Internal, "save opened unit: %v", err)
	}
	s.notifier.NotifyExpiring(ctx, unit.Scope, []*pb.InventoryUnit{saved})
	return saved, nil
}

func (s *InventoryService) UnopenUnit(ctx context.Context, req *pb.UnopenUnitRequest) (*pb.InventoryUnit, error) {
	scope, _, err := s.scopes.Resolve(ctx, req.GetScope())
	if err != nil {
		return nil, err
	}
	id := strings.TrimSpace(req.GetUnitId())
	if id == "" {
		return nil, status.Error(codes.InvalidArgument, "unit_id is required")
	}
	unit, err := s.store.GetInventoryUnitByID(ctx, scope, id)
	if err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.NotFound, "unit not found")
		}
		return nil, status.Errorf(codes.Internal, "get unit: %v", err)
	}

	nowUnix := s.nowFunc().Unix()
	unit.IsOpened = false
	unit.OpenedAtUnix = 0
	unit.EffectiveExpiresAtUnix = unit.SealedExpiresAtUnix
	unit.UpdatedAtUnix = nowUnix

	saved, err := s.store.SaveInventoryUnit(ctx, scope, unit)
	if err != nil {
		return nil, status.Errorf(codes.Internal, "save unopened unit: %v", err)
	}
	s.notifier.NotifyExpiring(ctx, unit.Scope, []*pb.InventoryUnit{saved})
	return saved, nil
}

func (s *InventoryService) CompleteUnit(ctx context.Context, req *pb.CompleteUnitRequest) (*pb.InventoryUnit, error) {
	scope, _, err := s.scopes.Resolve(ctx, req.GetScope())
	if err != nil {
		return nil, err
	}
	targetStatus := req.GetTargetStatus()
	if targetStatus == pb.UnitStatus_UNIT_STATUS_UNSPECIFIED {
		targetStatus = pb.UnitStatus_UNIT_STATUS_CONSUMED
	}
	if targetStatus != pb.UnitStatus_UNIT_STATUS_CONSUMED && targetStatus != pb.UnitStatus_UNIT_STATUS_DISCARDED {
		return nil, status.Error(codes.InvalidArgument, "target_status must be CONSUMED or DISCARDED")
	}

	var unit *pb.InventoryUnit
	if id := strings.TrimSpace(req.GetUnitId()); id != "" {
		unit, err = s.store.GetInventoryUnitByID(ctx, scope, id)
	} else if prodID := strings.TrimSpace(req.GetProductId()); prodID != "" {
		unit, err = s.store.FindFEFOUnitForComplete(ctx, scope, prodID, req.GetStorageZone())
	} else {
		return nil, status.Error(codes.InvalidArgument, "unit_id or product_id is required")
	}

	if err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.NotFound, "no matching unit in stock")
		}
		return nil, status.Errorf(codes.Internal, "find unit to complete: %v", err)
	}

	nowUnix := s.nowFunc().Unix()
	unit.Status = targetStatus
	unit.ClosedAtUnix = nowUnix
	unit.UpdatedAtUnix = nowUnix

	saved, err := s.store.SaveInventoryUnit(ctx, scope, unit)
	if err != nil {
		return nil, status.Errorf(codes.Internal, "complete unit: %v", err)
	}
	s.notifier.NotifyDepleted(ctx, saved.GetScope(), saved)
	return saved, nil
}

func (s *InventoryService) RestoreUnit(ctx context.Context, req *pb.RestoreUnitRequest) (*pb.InventoryUnit, error) {
	scope, _, err := s.scopes.Resolve(ctx, req.GetScope())
	if err != nil {
		return nil, err
	}
	id := strings.TrimSpace(req.GetUnitId())
	if id == "" {
		return nil, status.Error(codes.InvalidArgument, "unit_id is required")
	}
	unit, err := s.store.GetInventoryUnitByID(ctx, scope, id)
	if err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.NotFound, "unit not found")
		}
		return nil, status.Errorf(codes.Internal, "get unit: %v", err)
	}

	nowUnix := s.nowFunc().Unix()
	unit.Status = pb.UnitStatus_UNIT_STATUS_IN_STOCK
	unit.ClosedAtUnix = 0
	unit.UpdatedAtUnix = nowUnix

	saved, err := s.store.SaveInventoryUnit(ctx, scope, unit)
	if err != nil {
		return nil, status.Errorf(codes.Internal, "restore unit: %v", err)
	}
	s.notifier.NotifyExpiring(ctx, unit.Scope, []*pb.InventoryUnit{saved})
	return saved, nil
}

func (s *InventoryService) MoveToZone(ctx context.Context, req *pb.MoveToZoneRequest) (*pb.MoveToZoneResponse, error) {
	scope, resolved, err := s.scopes.Resolve(ctx, req.GetScope())
	if err != nil {
		return nil, err
	}
	targetZone := req.GetTargetZone()
	if targetZone == pb.StorageZone_STORAGE_ZONE_UNSPECIFIED {
		return nil, status.Error(codes.InvalidArgument, "target_zone is required")
	}

	var unit *pb.InventoryUnit
	if id := strings.TrimSpace(req.GetUnitId()); id != "" {
		unit, err = s.store.GetInventoryUnitByID(ctx, scope, id)
	} else if prodID := strings.TrimSpace(req.GetProductId()); prodID != "" {
		unit, err = s.store.FindFEFOUnitForMove(ctx, scope, prodID, req.GetFromZone())
	} else {
		return nil, status.Error(codes.InvalidArgument, "unit_id or product_id is required")
	}

	if err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.NotFound, "unit not found")
		}
		return nil, status.Errorf(codes.Internal, "find unit to move: %v", err)
	}
	if unit.Status != pb.UnitStatus_UNIT_STATUS_IN_STOCK {
		return nil, status.Error(codes.FailedPrecondition, "unit is not in stock")
	}

	freezePolicy := pb.FreezePolicy_FREEZE_POLICY_ALLOWED
	freezeNote := ""
	var freezerDays int32 = 90
	if unit.Product != nil {
		if unit.Product.FreezePolicy != pb.FreezePolicy_FREEZE_POLICY_UNSPECIFIED {
			freezePolicy = unit.Product.FreezePolicy
		}
		freezeNote = unit.Product.FreezeNoteRu
		if unit.Product.ShelfDaysFreezer > 0 {
			freezerDays = unit.Product.ShelfDaysFreezer
		}
	}

	now := s.nowFunc()
	nowUnix := now.Unix()

	if targetZone == pb.StorageZone_STORAGE_ZONE_FREEZER {
		switch freezePolicy {
		case pb.FreezePolicy_FREEZE_POLICY_FORBIDDEN:
			return &pb.MoveToZoneResponse{
				Moved:          false,
				FreezePolicy:   pb.FreezePolicy_FREEZE_POLICY_FORBIDDEN,
				WarningMessage: freezeNote,
				Unit:           unit,
				Scope:          resolved,
			}, nil
		case pb.FreezePolicy_FREEZE_POLICY_WARN_QUALITY:
			if !req.GetForceFreeze() {
				return &pb.MoveToZoneResponse{
					Moved:          false,
					FreezePolicy:   pb.FreezePolicy_FREEZE_POLICY_WARN_QUALITY,
					WarningMessage: freezeNote,
					Unit:           unit,
					Scope:          resolved,
				}, nil
			}
		}

		// Allowed or force-confirmed WARN_QUALITY -> move to freezer and recalculate expiry.
		newExpiry := now.Add(time.Duration(freezerDays) * 24 * time.Hour).Unix()
		unit.StorageZone = pb.StorageZone_STORAGE_ZONE_FREEZER
		unit.IsOpened = false
		unit.OpenedAtUnix = 0
		unit.SealedExpiresAtUnix = newExpiry
		unit.EffectiveExpiresAtUnix = newExpiry
		unit.UpdatedAtUnix = nowUnix

		saved, err := s.store.SaveInventoryUnit(ctx, scope, unit)
		if err != nil {
			return nil, status.Errorf(codes.Internal, "save frozen unit: %v", err)
		}
		s.notifier.NotifyExpiring(ctx, resolved, []*pb.InventoryUnit{saved})
		return &pb.MoveToZoneResponse{Moved: true, FreezePolicy: freezePolicy,
			WarningMessage: freezeNote, Unit: saved, Scope: resolved}, nil
	}

	unit.StorageZone = targetZone
	unit.UpdatedAtUnix = nowUnix
	saved, err := s.store.SaveInventoryUnit(ctx, scope, unit)
	if err != nil {
		return nil, status.Errorf(codes.Internal, "move unit: %v", err)
	}
	s.notifier.NotifyExpiring(ctx, resolved, []*pb.InventoryUnit{saved})
	return &pb.MoveToZoneResponse{Moved: true, FreezePolicy: freezePolicy, Unit: saved, Scope: resolved}, nil
}

func (s *InventoryService) UpdateUnit(ctx context.Context, req *pb.UpdateUnitRequest) (*pb.InventoryUnit, error) {
	scope, _, err := s.scopes.Resolve(ctx, req.GetScope())
	if err != nil {
		return nil, err
	}
	id := strings.TrimSpace(req.GetUnitId())
	if id == "" {
		return nil, status.Error(codes.InvalidArgument, "unit_id is required")
	}
	unit, err := s.store.GetInventoryUnitByID(ctx, scope, id)
	if err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, scopedNotFound("unit")
		}
		return nil, status.Errorf(codes.Internal, "get unit: %v", err)
	}
	if req.GetSealedExpiresAtUnix() > 0 {
		unit.SealedExpiresAtUnix = req.GetSealedExpiresAtUnix()
		if unit.IsOpened {
			unit.EffectiveExpiresAtUnix = computeEffectiveExpiry(unit.SealedExpiresAtUnix, unit.OpenedAtUnix, unit.AfterOpenHours)
		} else {
			unit.EffectiveExpiresAtUnix = unit.SealedExpiresAtUnix
		}
	}
	if req.GetQuantityLabel() != "" {
		unit.QuantityLabel = strings.TrimSpace(req.GetQuantityLabel())
	}
	unit.UpdatedAtUnix = s.nowFunc().Unix()
	saved, err := s.store.SaveInventoryUnit(ctx, scope, unit)
	if err != nil {
		return nil, status.Errorf(codes.Internal, "update unit: %v", err)
	}
	s.notifier.NotifyExpiring(ctx, unit.Scope, []*pb.InventoryUnit{saved})
	return saved, nil
}

func (s *InventoryService) SyncSnapshot(ctx context.Context, req *pb.SyncSnapshotRequest) (*pb.SyncSnapshotResponse, error) {
	scope, resolved, err := s.scopes.Resolve(ctx, req.GetScope())
	if err != nil {
		return nil, err
	}
	since := req.GetSinceUnix()
	units, err := s.store.ListInventoryUnitsForSync(ctx, scope, since)
	if err != nil {
		return nil, status.Errorf(codes.Internal, "sync units: %v", err)
	}
	products, err := s.store.ListCatalogProducts(ctx, since)
	if err != nil {
		return nil, status.Errorf(codes.Internal, "sync catalog: %v", err)
	}
	categories, err := s.store.ListCategories(ctx)
	if err != nil {
		return nil, status.Errorf(codes.Internal, "sync categories: %v", err)
	}
	lists, err := s.store.ListShoppingLists(ctx, scope, s.publicBaseURL)
	if err != nil {
		return nil, status.Errorf(codes.Internal, "sync shopping lists: %v", err)
	}
	s.notifier.NotifyExpiring(ctx, resolved, units)
	return &pb.SyncSnapshotResponse{Units: units, CatalogProducts: products, Categories: categories,
		ShoppingLists: lists, ServerTimeUnix: s.nowFunc().Unix(), Scope: resolved}, nil
}

func computeEffectiveExpiry(sealedUnix, openedUnix int64, afterOpenHours int32) int64 {
	if afterOpenHours <= 0 {
		return sealedUnix
	}
	openExp := openedUnix + int64(afterOpenHours)*3600
	if openExp < sealedUnix {
		return openExp
	}
	return sealedUnix
}
