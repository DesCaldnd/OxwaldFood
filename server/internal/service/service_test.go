package service

import (
	"context"
	"strings"
	"testing"
	"time"

	pb "github.com/oxwald/oxwaldfood/server/gen/oxwaldfood/v1"
	"github.com/oxwald/oxwaldfood/server/internal/store"
	"github.com/oxwald/oxwaldfood/server/internal/store/storetest"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/status"
)

func TestSeedDataAndIdempotency(t *testing.T) {
	st := storetest.Open(t)
	ctx := context.Background()
	if err := st.Seed(ctx); err != nil {
		t.Fatalf("second seed failed: %v", err)
	}
	cats, err := st.ListCategories(ctx)
	if err != nil || len(cats) < 18 {
		t.Fatalf("categories=%d err=%v", len(cats), err)
	}
	prods, err := st.ListCatalogProducts(ctx, 0)
	if err != nil || len(prods) < 40 {
		t.Fatalf("products=%d err=%v", len(prods), err)
	}
	lists, err := st.ListShoppingLists(ctx, store.Scope{Type: pb.DataScopeType_DATA_SCOPE_TYPE_USER, ID: "nobody"}, "")
	if err != nil || len(lists) != 0 {
		t.Fatalf("global list seed is forbidden: %+v err=%v", lists, err)
	}
}

func TestCatalogService_ChestnyZnakAndWeighted(t *testing.T) {
	st := storetest.Open(t)
	ctx := context.Background()
	catSvc := NewCatalogService(st, nil, nil, true)

	// Insert a milk product (category milk_cream requires Chestny Znak)
	milk, err := catSvc.UpsertCatalogProduct(ctx, &pb.UpsertCatalogProductRequest{
		Gtin:       "4607025392405",
		Title:      "Молоко 3.2%",
		Brand:      "Простоквашино",
		CategoryId: "cat-milk-cream",
	})
	if err != nil {
		t.Fatalf("upsert milk: %v", err)
	}
	if !milk.RequiresChestnyZnak || milk.AfterOpenHours != 72 {
		t.Fatalf("expected milk category traits, got %+v", milk)
	}

	// 1) Scanning EAN-13 of milk must require Chestny Znak
	eanResp, err := catSvc.ResolveScan(ctx, &pb.ResolveScanRequest{RawCode: "4607025392405"})
	if err != nil {
		t.Fatalf("resolve EAN: %v", err)
	}
	if !eanResp.FoundInCatalog || !eanResp.NeedsChestnyZnak || eanResp.WarningMessage == "" || !eanResp.NeedsManualExpiry {
		t.Fatalf("unexpected milk EAN resolve response: %+v", eanResp)
	}

	// 2) Scanning Chestny Znak DataMatrix with matching expected_gtin + AI 17 expiry
	czResp, err := catSvc.ResolveScan(ctx, &pb.ResolveScanRequest{
		RawCode:      "]d2010460702539240521abc123\x1d17261220\x1d93ABCD",
		ExpectedGtin: "4607025392405",
	})
	if err != nil {
		t.Fatalf("resolve CZ: %v", err)
	}
	if !czResp.ChestnyZnakVerified || czResp.NeedsManualExpiry || czResp.ExpirySource != "CHESTNY_ZNAK_GS1" {
		t.Fatalf("unexpected CZ response: %+v", czResp)
	}
	if czResp.WarningMessage != "" {
		t.Fatalf("expected no warning on matching GTIN, got %q", czResp.WarningMessage)
	}

	// 3) Scanning Chestny Znak DataMatrix with MISMATCHED expected_gtin
	mismatchResp, err := catSvc.ResolveScan(ctx, &pb.ResolveScanRequest{
		RawCode:      "]d2010460702539240521abc123\x1d17261220\x1d93ABCD",
		ExpectedGtin: "4600000000001",
	})
	if err != nil {
		t.Fatalf("resolve mismatched CZ: %v", err)
	}
	if mismatchResp.ChestnyZnakVerified || mismatchResp.WarningMessage == "" {
		t.Fatalf("expected mismatch warning & verified=false, got %+v", mismatchResp)
	}

	// 4) Weighted barcode (20-29) before binding -> unbound but auto-expiry
	wResp1, err := catSvc.ResolveScan(ctx, &pb.ResolveScanRequest{RawCode: "2212345013408"})
	if err != nil {
		t.Fatalf("resolve unbound weighted: %v", err)
	}
	if wResp1.DetectedType != pb.ScanCodeType_SCAN_CODE_TYPE_WEIGHTED_STORE || wResp1.FoundInCatalog || wResp1.WeightGrams != 1340 || wResp1.WeightedPluPrefix != "2212345" {
		t.Fatalf("unexpected unbound weighted response: %+v", wResp1)
	}

	// 5) Russian Cyrillic case-insensitive search for "картофель"
	searchResp, err := catSvc.SearchCatalog(ctx, &pb.SearchCatalogRequest{Query: "картофель", WeightedOnly: true})
	if err != nil {
		t.Fatalf("search catalog: %v", err)
	}
	if len(searchResp.Products) < 3 {
		t.Fatalf("expected >=3 potato varieties, got %d", len(searchResp.Products))
	}

	// 6) Bind weighted PLU to Red Potato -> next scan resolves automatically with AUTO_CATEGORY expiry
	_, err = catSvc.BindWeightedCode(ctx, &pb.BindWeightedCodeRequest{
		PluPrefix: "2212345",
		ProductId: "prod-seed-potato-red",
		StoreHint: "Пятёрочка",
	})
	if err != nil {
		t.Fatalf("bind weighted: %v", err)
	}
	wResp2, err := catSvc.ResolveScan(ctx, &pb.ResolveScanRequest{RawCode: "2212345013408"})
	if err != nil {
		t.Fatalf("resolve bound weighted: %v", err)
	}
	if !wResp2.FoundInCatalog || wResp2.Product.Id != "prod-seed-potato-red" || wResp2.NeedsManualExpiry || wResp2.ExpirySource != "AUTO_CATEGORY" || wResp2.SuggestedZone != pb.StorageZone_STORAGE_ZONE_PANTRY {
		t.Fatalf("unexpected bound weighted response: %+v", wResp2)
	}
}

func TestInventoryService_FEFO_AfterOpenMath_And_FreezePolicies(t *testing.T) {
	st := storetest.Open(t)
	ctx := userContext("inventory-test-user")
	catalogCtx := context.Background()
	catSvc := NewCatalogService(st, nil, nil, true)
	invSvc := NewInventoryService(st, "https://oxwald.ru/food", NewScopeAuthorizer(nil))

	fixedNow := time.Date(2026, 12, 3, 12, 0, 0, 0, time.UTC)
	invSvc.nowFunc = func() time.Time { return fixedNow }

	// Create milk (WARN_QUALITY, after_open_hours=72, freezer=60d)
	milk, err := catSvc.UpsertCatalogProduct(catalogCtx, &pb.UpsertCatalogProductRequest{
		Gtin:       "4601111111111",
		Title:      "Молоко Домик",
		CategoryId: "cat-milk-cream",
	})
	if err != nil {
		t.Fatalf("create milk: %v", err)
	}

	// Add 3 units of milk with different sealed expiry dates:
	// unitA: expires in 24h (sooner than 72h after-open!)
	// unitB: expires in 10d (later than 72h after-open!)
	// unitC: expires in 20d
	exp24h := fixedNow.Add(24 * time.Hour).Unix()
	exp10d := fixedNow.Add(10 * 24 * time.Hour).Unix()
	exp20d := fixedNow.Add(20 * 24 * time.Hour).Unix()

	addResp, err := invSvc.AddUnits(ctx, &pb.AddUnitsRequest{
		Units: []*pb.AddUnitInput{
			{ClientUnitId: "milk-later", ProductId: milk.Id, StorageZone: pb.StorageZone_STORAGE_ZONE_FRIDGE, SealedExpiresAtUnix: exp10d},
			{ClientUnitId: "milk-soonest", ProductId: milk.Id, StorageZone: pb.StorageZone_STORAGE_ZONE_FRIDGE, SealedExpiresAtUnix: exp24h},
			{ClientUnitId: "milk-latest", ProductId: milk.Id, StorageZone: pb.StorageZone_STORAGE_ZONE_FRIDGE, SealedExpiresAtUnix: exp20d},
		},
	})
	if err != nil || len(addResp.Units) != 3 {
		t.Fatalf("add units failed: err=%v count=%d", err, len(addResp.Units))
	}

	// 1) FEFO OpenUnit by product_id must pick "milk-soonest" (exp24h).
	// Because sealed (24h) < opened + 72h, effective_expires_at = min(24h, 72h) = exp24h!
	opened1, err := invSvc.OpenUnit(ctx, &pb.OpenUnitRequest{
		ProductId:   milk.Id,
		StorageZone: pb.StorageZone_STORAGE_ZONE_FRIDGE,
	})
	if err != nil {
		t.Fatalf("open unit 1: %v", err)
	}
	if opened1.Id != "milk-soonest" || !opened1.IsOpened {
		t.Fatalf("expected FEFO to open milk-soonest, got %s", opened1.Id)
	}
	if opened1.EffectiveExpiresAtUnix != exp24h {
		t.Fatalf("expected effective=%d (clamped to sealed), got %d", exp24h, opened1.EffectiveExpiresAtUnix)
	}

	// 2) FEFO OpenUnit again must pick next unopened unit "milk-later" (exp10d).
	// Here opened + 72h < 10d, so effective_expires_at = now + 72h!
	opened2, err := invSvc.OpenUnit(ctx, &pb.OpenUnitRequest{
		ProductId:   milk.Id,
		StorageZone: pb.StorageZone_STORAGE_ZONE_FRIDGE,
	})
	if err != nil {
		t.Fatalf("open unit 2: %v", err)
	}
	if opened2.Id != "milk-later" {
		t.Fatalf("expected FEFO to open milk-later, got %s", opened2.Id)
	}
	want72h := fixedNow.Add(72 * time.Hour).Unix()
	if opened2.EffectiveExpiresAtUnix != want72h {
		t.Fatalf("expected effective=%d (now+72h), got %d", want72h, opened2.EffectiveExpiresAtUnix)
	}

	// 3) UnopenUnit on milk-soonest restores effective_expires_at = sealed_expires_at
	unopened1, err := invSvc.UnopenUnit(ctx, &pb.UnopenUnitRequest{UnitId: "milk-soonest"})
	if err != nil {
		t.Fatalf("unopen unit: %v", err)
	}
	if unopened1.IsOpened || unopened1.EffectiveExpiresAtUnix != exp24h {
		t.Fatalf("unexpected unopen state: %+v", unopened1)
	}

	// 4) FEFO CompleteUnit by product_id must prioritize OPENED unit ("milk-later", exp=72h)
	// even though "milk-soonest" (unopened, exp=24h) expires earlier!
	completed, err := invSvc.CompleteUnit(ctx, &pb.CompleteUnitRequest{
		ProductId:    milk.Id,
		StorageZone:  pb.StorageZone_STORAGE_ZONE_FRIDGE,
		TargetStatus: pb.UnitStatus_UNIT_STATUS_CONSUMED,
	})
	if err != nil {
		t.Fatalf("complete unit: %v", err)
	}
	if completed.Id != "milk-later" || completed.Status != pb.UnitStatus_UNIT_STATUS_CONSUMED {
		t.Fatalf("expected FEFO CompleteUnit to prioritize opened milk-later, got %s (%v)", completed.Id, completed.Status)
	}

	// 5) RestoreUnit brings milk-later back IN_STOCK
	restored, err := invSvc.RestoreUnit(ctx, &pb.RestoreUnitRequest{UnitId: "milk-later"})
	if err != nil || restored.Status != pb.UnitStatus_UNIT_STATUS_IN_STOCK {
		t.Fatalf("restore failed: err=%v unit=%+v", err, restored)
	}

	// 6) FreezePolicy WARN_QUALITY (milk): without force_freeze -> moved=false + warning; with force_freeze=true -> moved=true + 60d expiry + is_opened=false
	warnMove, err := invSvc.MoveToZone(ctx, &pb.MoveToZoneRequest{
		UnitId:      "milk-later",
		TargetZone:  pb.StorageZone_STORAGE_ZONE_FREEZER,
		ForceFreeze: false,
	})
	if err != nil {
		t.Fatalf("move warn: %v", err)
	}
	if warnMove.Moved || warnMove.FreezePolicy != pb.FreezePolicy_FREEZE_POLICY_WARN_QUALITY || warnMove.WarningMessage == "" {
		t.Fatalf("expected WARN_QUALITY block without force, got %+v", warnMove)
	}

	forceMove, err := invSvc.MoveToZone(ctx, &pb.MoveToZoneRequest{
		UnitId:      "milk-later",
		TargetZone:  pb.StorageZone_STORAGE_ZONE_FREEZER,
		ForceFreeze: true,
	})
	if err != nil {
		t.Fatalf("move force: %v", err)
	}
	wantFreezerExp := fixedNow.Add(60 * 24 * time.Hour).Unix()
	if !forceMove.Moved || forceMove.Unit.StorageZone != pb.StorageZone_STORAGE_ZONE_FREEZER || forceMove.Unit.IsOpened || forceMove.Unit.EffectiveExpiresAtUnix != wantFreezerExp {
		t.Fatalf("unexpected forced freeze result: %+v", forceMove)
	}

	// 7) FreezePolicy FORBIDDEN (eggs): blocked even if force_freeze=true!
	eggsAdd, err := invSvc.AddUnits(ctx, &pb.AddUnitsRequest{
		Units: []*pb.AddUnitInput{{ClientUnitId: "eggs-1", ProductId: "prod-seed-eggs-c1", StorageZone: pb.StorageZone_STORAGE_ZONE_FRIDGE}},
	})
	if err != nil || len(eggsAdd.Units) != 1 {
		t.Fatalf("add eggs: %v", err)
	}
	forbMove, err := invSvc.MoveToZone(ctx, &pb.MoveToZoneRequest{
		UnitId:      "eggs-1",
		TargetZone:  pb.StorageZone_STORAGE_ZONE_FREEZER,
		ForceFreeze: true,
	})
	if err != nil {
		t.Fatalf("move forbidden: %v", err)
	}
	if forbMove.Moved || forbMove.FreezePolicy != pb.FreezePolicy_FREEZE_POLICY_FORBIDDEN || !strings.Contains(forbMove.WarningMessage, "Яйца") {
		t.Fatalf("expected FORBIDDEN block for eggs, got %+v", forbMove)
	}

	// 8) FreezePolicy ALLOWED (chicken fillet, freezer=120d): moves immediately without force_freeze!
	chickenAdd, err := invSvc.AddUnits(ctx, &pb.AddUnitsRequest{
		Units: []*pb.AddUnitInput{{ClientUnitId: "chicken-1", ProductId: "prod-seed-chicken-fillet", StorageZone: pb.StorageZone_STORAGE_ZONE_FRIDGE}},
	})
	if err != nil || len(chickenAdd.Units) != 1 {
		t.Fatalf("add chicken: %v", err)
	}
	allowMove, err := invSvc.MoveToZone(ctx, &pb.MoveToZoneRequest{
		UnitId:     "chicken-1",
		TargetZone: pb.StorageZone_STORAGE_ZONE_FREEZER,
	})
	if err != nil {
		t.Fatalf("move allowed: %v", err)
	}
	wantChickenExp := fixedNow.Add(120 * 24 * time.Hour).Unix()
	if !allowMove.Moved || allowMove.FreezePolicy != pb.FreezePolicy_FREEZE_POLICY_ALLOWED || allowMove.Unit.EffectiveExpiresAtUnix != wantChickenExp {
		t.Fatalf("unexpected ALLOWED freeze result: %+v", allowMove)
	}

	// 9) SyncSnapshot returns units, catalog, categories, shopping lists, and server_time_unix
	snap, err := invSvc.SyncSnapshot(ctx, &pb.SyncSnapshotRequest{})
	if err != nil {
		t.Fatalf("sync snapshot: %v", err)
	}
	if len(snap.Units) < 5 || len(snap.Categories) < 18 || len(snap.CatalogProducts) < 40 || len(snap.ShoppingLists) != 0 || snap.ServerTimeUnix != fixedNow.Unix() {
		t.Fatalf("unexpected snapshot: units=%d cats=%d prods=%d lists=%d time=%d",
			len(snap.Units), len(snap.Categories), len(snap.CatalogProducts), len(snap.ShoppingLists), snap.ServerTimeUnix)
	}
}

func TestSemiFinishedCategoryAndZoneShelfLife(t *testing.T) {
	st := storetest.Open(t)
	ctx := context.Background()

	cat, err := st.GetCategoryByID(ctx, "cat-semi-finished")
	if err != nil {
		t.Fatalf("get semi-finished category: %v", err)
	}
	if cat.Slug != "semi_finished" || cat.TitleRu != "Полуфабрикаты" || cat.IconKey != "semi_finished" {
		t.Fatalf("unexpected semi-finished identity: %+v", cat)
	}
	if cat.ExpiryPolicy != pb.ExpiryPolicy_EXPIRY_POLICY_PACKAGE_DATE || cat.FreezePolicy != pb.FreezePolicy_FREEZE_POLICY_ALLOWED || cat.DefaultZone != pb.StorageZone_STORAGE_ZONE_FREEZER {
		t.Fatalf("unexpected semi-finished policies: %+v", cat)
	}

	prod := &pb.CatalogProduct{
		ShelfDaysFridge:  cat.ShelfDaysFridge,
		ShelfDaysPantry:  cat.ShelfDaysPantry,
		ShelfDaysFreezer: cat.ShelfDaysFreezer,
	}
	for _, tc := range []struct {
		zone pb.StorageZone
		want int32
	}{
		{zone: pb.StorageZone_STORAGE_ZONE_FRIDGE, want: 3},
		{zone: pb.StorageZone_STORAGE_ZONE_PANTRY, want: 3},
		{zone: pb.StorageZone_STORAGE_ZONE_FREEZER, want: 90},
	} {
		if got := shelfDaysForZone(prod, tc.zone); got != tc.want {
			t.Errorf("zone %s: got %d days, want %d", tc.zone, got, tc.want)
		}
	}
}

func TestCatalogServiceRejectsNumericOnlyTitles(t *testing.T) {
	st := storetest.Open(t)
	ctx := context.Background()
	svc := NewCatalogService(st, nil, nil, true)
	before, err := st.ListCatalogProducts(ctx, 0)
	if err != nil {
		t.Fatalf("list products: %v", err)
	}

	for _, title := range []string{"123456", "１２３", "3.14"} {
		_, err := svc.UpsertCatalogProduct(ctx, &pb.UpsertCatalogProductRequest{Title: title})
		if status.Code(err) != codes.InvalidArgument {
			t.Errorf("title %q: expected InvalidArgument, got %v", title, err)
		}
	}

	created, err := svc.UpsertCatalogProduct(ctx, &pb.UpsertCatalogProductRequest{Title: "365 дней"})
	if err != nil {
		t.Fatalf("title with digits and letters must be accepted: %v", err)
	}
	if created.Title != "365 дней" {
		t.Fatalf("unexpected title: %q", created.Title)
	}
	after, err := st.ListCatalogProducts(ctx, 0)
	if err != nil {
		t.Fatalf("list products after validation: %v", err)
	}
	if len(after) != len(before)+1 {
		t.Fatalf("numeric titles created products: before=%d after=%d", len(before), len(after))
	}
}

func TestCatalogServiceRenameByIDPreservesIdentityAndRelations(t *testing.T) {
	st := storetest.Open(t)
	ctx := context.Background()
	svc := NewCatalogService(st, nil, nil, true)

	gtinProduct, err := svc.UpsertCatalogProduct(ctx, &pb.UpsertCatalogProductRequest{
		Gtin: "4600000000017", Title: "Пельмени старые", CategoryId: "cat-semi-finished",
	})
	if err != nil {
		t.Fatalf("create GTIN product: %v", err)
	}
	weightedProduct, err := svc.UpsertCatalogProduct(ctx, &pb.UpsertCatalogProductRequest{
		Title: "Весовые пельмени", IsWeighted: true, CategoryId: "cat-semi-finished",
	})
	if err != nil {
		t.Fatalf("create weighted product: %v", err)
	}
	localProduct, err := svc.UpsertCatalogProduct(ctx, &pb.UpsertCatalogProductRequest{
		Title: "Домашние вареники", CategoryId: "cat-semi-finished",
	})
	if err != nil {
		t.Fatalf("create local product: %v", err)
	}
	if _, err := svc.BindWeightedCode(ctx, &pb.BindWeightedCodeRequest{PluPrefix: "2298765", ProductId: weightedProduct.Id}); err != nil {
		t.Fatalf("bind weighted product: %v", err)
	}

	zones := []pb.StorageZone{
		pb.StorageZone_STORAGE_ZONE_FRIDGE,
		pb.StorageZone_STORAGE_ZONE_PANTRY,
		pb.StorageZone_STORAGE_ZONE_FREEZER,
	}
	testScope := store.Scope{Type: pb.DataScopeType_DATA_SCOPE_TYPE_USER, ID: "rename-test-user"}
	for i, zone := range zones {
		_, err := st.InsertInventoryUnit(ctx, testScope, &pb.InventoryUnit{
			Id: "rename-unit-" + string(rune('a'+i)), ProductId: gtinProduct.Id, StorageZone: zone,
			AddedAtUnix: 1, SealedExpiresAtUnix: 2_000_000_000, EffectiveExpiresAtUnix: 2_000_000_000,
			Status: pb.UnitStatus_UNIT_STATUS_IN_STOCK, UpdatedAtUnix: 1,
		})
		if err != nil {
			t.Fatalf("insert inventory unit in %s: %v", zone, err)
		}
	}

	before, err := st.ListCatalogProducts(ctx, 0)
	if err != nil {
		t.Fatalf("list products before rename: %v", err)
	}
	for _, tc := range []struct {
		product *pb.CatalogProduct
		title   string
	}{
		{product: gtinProduct, title: "Пельмени новые"},
		{product: weightedProduct, title: "Весовые пельмени новые"},
		{product: localProduct, title: "Домашние вареники новые"},
	} {
		id := tc.product.Id
		renamed, err := svc.UpsertCatalogProduct(ctx, &pb.UpsertCatalogProductRequest{Id: &id, Title: tc.title})
		if err != nil {
			t.Fatalf("rename %s: %v", id, err)
		}
		if renamed.Id != id || renamed.Title != tc.title || renamed.Gtin != tc.product.Gtin || renamed.IsWeighted != tc.product.IsWeighted || renamed.CategoryId != tc.product.CategoryId {
			t.Fatalf("rename changed identity or metadata: before=%+v after=%+v", tc.product, renamed)
		}
	}

	after, err := st.ListCatalogProducts(ctx, 0)
	if err != nil {
		t.Fatalf("list products after rename: %v", err)
	}
	if len(after) != len(before) {
		t.Fatalf("rename created duplicates: before=%d after=%d", len(before), len(after))
	}
	byGTIN, err := st.GetCatalogProductByGTIN(ctx, gtinProduct.Gtin)
	if err != nil || byGTIN.Id != gtinProduct.Id || byGTIN.Title != "Пельмени новые" {
		t.Fatalf("GTIN relation was not preserved: product=%+v err=%v", byGTIN, err)
	}
	byPLU, err := st.GetCatalogProductByWeightedPLU(ctx, "2298765")
	if err != nil || byPLU.Id != weightedProduct.Id || byPLU.Title != "Весовые пельмени новые" {
		t.Fatalf("weighted relation was not preserved: product=%+v err=%v", byPLU, err)
	}

	units, err := st.ListInventoryUnits(ctx, testScope, pb.StorageZone_STORAGE_ZONE_UNSPECIFIED, true)
	if err != nil {
		t.Fatalf("list inventory after rename: %v", err)
	}
	seenZones := make(map[pb.StorageZone]bool)
	for _, unit := range units {
		if unit.ProductId == gtinProduct.Id {
			seenZones[unit.StorageZone] = true
			if unit.Product.Title != "Пельмени новые" {
				t.Errorf("inventory unit %s has stale title %q", unit.Id, unit.Product.Title)
			}
		}
	}
	for _, zone := range zones {
		if !seenZones[zone] {
			t.Errorf("inventory relation lost in zone %s", zone)
		}
	}

	missingID := "prod-does-not-exist"
	_, err = svc.UpsertCatalogProduct(ctx, &pb.UpsertCatalogProductRequest{Id: &missingID, Title: "Новое название"})
	if status.Code(err) != codes.NotFound {
		t.Fatalf("unknown rename ID: expected NotFound, got %v", err)
	}
}
