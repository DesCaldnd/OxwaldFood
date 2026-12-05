package service

import (
	"context"
	"errors"
	"strings"
	"time"

	"github.com/google/uuid"
	pb "github.com/oxwald/oxwaldfood/server/gen/oxwaldfood/v1"
	"github.com/oxwald/oxwaldfood/server/internal/scanner"
	"github.com/oxwald/oxwaldfood/server/internal/store"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/status"
)

type CatalogService struct {
	pb.UnimplementedCatalogServiceServer
	store                  *store.Store
	offClient              *scanner.OpenFoodFactsClient
	czClient               *scanner.ChestnyZnakClient
	disableExternalLookups bool
	nowFunc                func() time.Time
}

func NewCatalogService(st *store.Store, offClient *scanner.OpenFoodFactsClient, czClient *scanner.ChestnyZnakClient, disableExternal bool) *CatalogService {
	return &CatalogService{
		store:                  st,
		offClient:              offClient,
		czClient:               czClient,
		disableExternalLookups: disableExternal,
		nowFunc:                time.Now,
	}
}

func (s *CatalogService) ResolveScan(ctx context.Context, req *pb.ResolveScanRequest) (*pb.ResolveScanResponse, error) {
	raw := strings.TrimSpace(req.GetRawCode())
	if raw == "" {
		return nil, status.Error(codes.InvalidArgument, "raw_code is required")
	}

	parsed := scanner.ParseScan(req.GetRawCode(), req.GetCodeTypeHint())
	now := s.nowFunc()

	resp := &pb.ResolveScanResponse{
		DetectedType:      parsed.DetectedType,
		ExtractedGtin:     parsed.ExtractedGTIN,
		SerialCode:        parsed.SerialCode,
		WeightGrams:       parsed.WeightGrams,
		WeightedPluPrefix: parsed.WeightedPLUPrefix,
		SuggestedZone:     pb.StorageZone_STORAGE_ZONE_FRIDGE,
	}

	switch parsed.DetectedType {
	case pb.ScanCodeType_SCAN_CODE_TYPE_WEIGHTED_STORE:
		prod, err := s.store.GetCatalogProductByWeightedPLU(ctx, parsed.WeightedPLUPrefix)
		if err == nil && prod != nil {
			resp.FoundInCatalog = true
			resp.Product = prod
			resp.SuggestedZone = defaultZoneOrFridge(prod.DefaultZone)
			days := shelfDaysForZone(prod, resp.SuggestedZone)
			resp.SuggestedExpiresAtUnix = now.Add(time.Duration(days) * 24 * time.Hour).Unix()
			resp.ExpirySource = "AUTO_CATEGORY"
			resp.NeedsManualExpiry = false
		} else {
			resp.FoundInCatalog = false
			resp.SuggestedZone = pb.StorageZone_STORAGE_ZONE_FRIDGE
			resp.SuggestedExpiresAtUnix = now.Add(7 * 24 * time.Hour).Unix()
			resp.ExpirySource = "AUTO_CATEGORY"
			resp.NeedsManualExpiry = false
		}
		return resp, nil

	case pb.ScanCodeType_SCAN_CODE_TYPE_CHESTNY_ZNAK:
		resp.ChestnyZnakVerified = true

		if expected := scanner.NormalizeGTIN(req.GetExpectedGtin()); expected != "" {
			actual := scanner.NormalizeGTIN(parsed.ExtractedGTIN)
			if actual != expected {
				resp.ChestnyZnakVerified = false
				resp.WarningMessage = "GTIN в коде «Честный ЗНАК» (" + actual + ") не совпадает со штрихкодом товара (" + expected + ")"
			}
		}

		prod := s.lookupOrFetchByGTIN(ctx, parsed.ExtractedGTIN)
		if prod != nil {
			resp.FoundInCatalog = true
			resp.Product = prod
			resp.SuggestedZone = defaultZoneOrFridge(prod.DefaultZone)
		}

		switch {
		case parsed.HasExpiry:
			resp.SuggestedExpiresAtUnix = parsed.ExpiresAtUnix
			resp.ExpirySource = "CHESTNY_ZNAK_GS1"
			resp.NeedsManualExpiry = false
		default:
			// Optional best-effort CRPT API lookup.
			var czRes *scanner.ChestnyZnakResult
			if !s.disableExternalLookups && s.czClient != nil {
				if r, err := s.czClient.Lookup(ctx, req.GetRawCode()); err == nil {
					czRes = r
				}
			}
			if czRes != nil && czRes.HasExpiry {
				resp.SuggestedExpiresAtUnix = czRes.ExpiresAtUnix
				resp.ExpirySource = "CHESTNY_ZNAK_API"
				resp.NeedsManualExpiry = false
			} else if prod != nil && prod.ExpiryPolicy == pb.ExpiryPolicy_EXPIRY_POLICY_AUTO_BY_CATEGORY {
				days := shelfDaysForZone(prod, resp.SuggestedZone)
				resp.SuggestedExpiresAtUnix = now.Add(time.Duration(days) * 24 * time.Hour).Unix()
				resp.ExpirySource = "AUTO_CATEGORY"
				resp.NeedsManualExpiry = false
			} else {
				resp.NeedsManualExpiry = true
				resp.ExpirySource = "MANUAL_REQUIRED"
			}
		}
		return resp, nil

	default: // SCAN_CODE_TYPE_EAN
		prod := s.lookupOrFetchByGTIN(ctx, parsed.ExtractedGTIN)
		if prod != nil {
			resp.FoundInCatalog = true
			resp.Product = prod
			resp.SuggestedZone = defaultZoneOrFridge(prod.DefaultZone)

			if prod.RequiresChestnyZnak {
				resp.NeedsChestnyZnak = true
				resp.WarningMessage = "Категория «" + prod.CategoryTitleRu + "» подлежит маркировке «Честный ЗНАК». Отсканируйте DataMatrix-код на упаковке."
			}

			if prod.ExpiryPolicy == pb.ExpiryPolicy_EXPIRY_POLICY_AUTO_BY_CATEGORY {
				days := shelfDaysForZone(prod, resp.SuggestedZone)
				resp.SuggestedExpiresAtUnix = now.Add(time.Duration(days) * 24 * time.Hour).Unix()
				resp.ExpirySource = "AUTO_CATEGORY"
				resp.NeedsManualExpiry = false
			} else {
				resp.NeedsManualExpiry = true
				resp.ExpirySource = "MANUAL_REQUIRED"
			}
		} else {
			resp.FoundInCatalog = false
			resp.NeedsManualExpiry = true
			resp.ExpirySource = "MANUAL_REQUIRED"
		}
		return resp, nil
	}
}

func (s *CatalogService) lookupOrFetchByGTIN(ctx context.Context, gtin string) *pb.CatalogProduct {
	norm := scanner.NormalizeGTIN(gtin)
	if norm == "" {
		return nil
	}
	if prod, err := s.store.GetCatalogProductByGTIN(ctx, norm); err == nil {
		return prod
	}
	if s.disableExternalLookups || s.offClient == nil {
		return nil
	}
	ext, err := s.offClient.Lookup(ctx, norm)
	if err != nil || ext == nil {
		return nil
	}

	cat, err := s.store.GetCategoryBySlug(ctx, ext.CategorySlug)
	if err != nil {
		cat, err = s.store.GetCategoryBySlug(ctx, "sauces_grocery")
		if err != nil {
			return nil
		}
	}

	prod, err := s.store.UpsertCatalogProduct(ctx, store.UpsertProductParams{
		ID:            uuid.NewString(),
		GTIN:          norm,
		IsWeighted:    false,
		Title:         ext.Title,
		Brand:         ext.Brand,
		CategoryID:    cat.Id,
		ImageURL:      ext.ImageURL,
		Kcal100g:      ext.Kcal100g,
		Proteins100g:  ext.Proteins100g,
		Fats100g:      ext.Fats100g,
		Carbs100g:     ext.Carbs100g,
		Nutriscore:    ext.Nutriscore,
		Source:        "openfoodfacts",
		UpdatedAtUnix: s.nowFunc().Unix(),
	})
	if err != nil {
		return nil
	}
	return prod
}

func (s *CatalogService) BindWeightedCode(ctx context.Context, req *pb.BindWeightedCodeRequest) (*pb.CatalogProduct, error) {
	plu := strings.TrimSpace(req.GetPluPrefix())
	productID := strings.TrimSpace(req.GetProductId())
	if plu == "" || productID == "" {
		return nil, status.Error(codes.InvalidArgument, "plu_prefix and product_id are required")
	}

	prod, err := s.store.BindWeightedCode(ctx, plu, productID, strings.TrimSpace(req.GetStoreHint()), s.nowFunc().Unix())
	if err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.NotFound, "product not found")
		}
		return nil, status.Errorf(codes.Internal, "bind weighted code: %v", err)
	}
	return prod, nil
}

func (s *CatalogService) SearchCatalog(ctx context.Context, req *pb.SearchCatalogRequest) (*pb.SearchCatalogResponse, error) {
	prods, err := s.store.SearchCatalog(ctx, req.GetQuery(), req.GetWeightedOnly(), int(req.GetLimit()))
	if err != nil {
		return nil, status.Errorf(codes.Internal, "search catalog: %v", err)
	}
	return &pb.SearchCatalogResponse{Products: prods}, nil
}

func (s *CatalogService) UpsertCatalogProduct(ctx context.Context, req *pb.UpsertCatalogProductRequest) (*pb.CatalogProduct, error) {
	title := strings.TrimSpace(req.GetTitle())
	if title == "" {
		return nil, status.Error(codes.InvalidArgument, "title is required")
	}
	if !scanner.IsValidProductTitle(title) {
		return nil, status.Error(codes.InvalidArgument, "title must contain letters")
	}

	if req.Id != nil {
		productID := strings.TrimSpace(req.GetId())
		if productID == "" {
			return nil, status.Error(codes.InvalidArgument, "id must not be empty")
		}
		prod, err := s.store.RenameCatalogProduct(ctx, productID, title, s.nowFunc().Unix())
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.NotFound, "product not found")
		}
		if err != nil {
			return nil, status.Errorf(codes.Internal, "rename catalog product: %v", err)
		}
		return prod, nil
	}

	catID := strings.TrimSpace(req.GetCategoryId())
	if catID == "" {
		cat, err := s.store.GetCategoryBySlug(ctx, "sauces_grocery")
		if err != nil {
			return nil, status.Error(codes.InvalidArgument, "category_id is required")
		}
		catID = cat.Id
	} else {
		if _, err := s.store.GetCategoryByID(ctx, catID); err != nil {
			// Also allow passing category slug as convenience
			if catBySlug, slugErr := s.store.GetCategoryBySlug(ctx, catID); slugErr == nil {
				catID = catBySlug.Id
			} else {
				return nil, status.Error(codes.InvalidArgument, "unknown category_id")
			}
		}
	}

	prod, err := s.store.UpsertCatalogProduct(ctx, store.UpsertProductParams{
		ID:                   uuid.NewString(),
		GTIN:                 scanner.NormalizeGTIN(req.GetGtin()),
		IsWeighted:           req.GetIsWeighted(),
		Title:                title,
		Variety:              strings.TrimSpace(req.GetVariety()),
		Brand:                strings.TrimSpace(req.GetBrand()),
		CategoryID:           catID,
		Kcal100g:             req.GetKcal_100G(),
		Proteins100g:         req.GetProteins_100G(),
		Fats100g:             req.GetFats_100G(),
		Carbs100g:            req.GetCarbs_100G(),
		CustomAfterOpenHours: req.GetCustomAfterOpenHours(),
		Source:               "manual",
		UpdatedAtUnix:        s.nowFunc().Unix(),
	})
	if err != nil {
		return nil, status.Errorf(codes.Internal, "upsert catalog product: %v", err)
	}
	return prod, nil
}

func (s *CatalogService) ListCategories(ctx context.Context, _ *pb.ListCategoriesRequest) (*pb.ListCategoriesResponse, error) {
	cats, err := s.store.ListCategories(ctx)
	if err != nil {
		return nil, status.Errorf(codes.Internal, "list categories: %v", err)
	}
	return &pb.ListCategoriesResponse{Categories: cats}, nil
}

func defaultZoneOrFridge(z pb.StorageZone) pb.StorageZone {
	if z == pb.StorageZone_STORAGE_ZONE_UNSPECIFIED {
		return pb.StorageZone_STORAGE_ZONE_FRIDGE
	}
	return z
}

func shelfDaysForZone(prod *pb.CatalogProduct, zone pb.StorageZone) int32 {
	if prod == nil {
		return 7
	}
	var days int32
	switch zone {
	case pb.StorageZone_STORAGE_ZONE_FRIDGE:
		days = prod.ShelfDaysFridge
	case pb.StorageZone_STORAGE_ZONE_PANTRY:
		days = prod.ShelfDaysPantry
	case pb.StorageZone_STORAGE_ZONE_FREEZER:
		days = prod.ShelfDaysFreezer
	}
	if days <= 0 {
		if prod.ShelfDaysFridge > 0 {
			return prod.ShelfDaysFridge
		}
		if prod.ShelfDaysPantry > 0 {
			return prod.ShelfDaysPantry
		}
		return 7
	}
	return days
}
