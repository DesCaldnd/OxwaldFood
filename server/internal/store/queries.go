package store

import (
	"context"
	"database/sql"
	"errors"
	"fmt"
	"strings"
	"time"

	pb "github.com/oxwald/oxwaldfood/server/gen/oxwaldfood/v1"
)

// ============================================================================
// Auth Models & Queries
// ============================================================================

type Device struct {
	ID               string
	Name             string
	RefreshTokenHash string
	CreatedAtUnix    int64
	LastSeenAtUnix   int64
	ExpiresAtUnix    int64
	RevokedAtUnix    int64
}

func (s *Store) CreateDevice(ctx context.Context, d Device) error {
	_, err := s.db.ExecContext(ctx, `
		INSERT INTO devices (
			id, name, refresh_token_hash, created_at_unix, last_seen_at_unix, expires_at_unix, revoked_at_unix
		) VALUES ($1, $2, $3, $4, $5, $6, 0)
	`, d.ID, d.Name, d.RefreshTokenHash, d.CreatedAtUnix, d.LastSeenAtUnix, d.ExpiresAtUnix)
	return err
}

func (s *Store) GetActiveDeviceByID(ctx context.Context, id string) (*Device, error) {
	var d Device
	err := s.db.QueryRowContext(ctx, `
		SELECT id, name, refresh_token_hash, created_at_unix, last_seen_at_unix, expires_at_unix, revoked_at_unix
		FROM devices
		WHERE id = $1 AND revoked_at_unix = 0
	`, id).Scan(&d.ID, &d.Name, &d.RefreshTokenHash, &d.CreatedAtUnix, &d.LastSeenAtUnix, &d.ExpiresAtUnix, &d.RevokedAtUnix)
	if errors.Is(err, sql.ErrNoRows) {
		return nil, ErrNotFound
	}
	if err != nil {
		return nil, err
	}
	return &d, nil
}

func (s *Store) GetActiveDeviceByRefreshHash(ctx context.Context, hash string) (*Device, error) {
	var d Device
	err := s.db.QueryRowContext(ctx, `
		SELECT id, name, refresh_token_hash, created_at_unix, last_seen_at_unix, expires_at_unix, revoked_at_unix
		FROM devices
		WHERE refresh_token_hash = $1 AND revoked_at_unix = 0
	`, hash).Scan(&d.ID, &d.Name, &d.RefreshTokenHash, &d.CreatedAtUnix, &d.LastSeenAtUnix, &d.ExpiresAtUnix, &d.RevokedAtUnix)
	if errors.Is(err, sql.ErrNoRows) {
		return nil, ErrNotFound
	}
	if err != nil {
		return nil, err
	}
	return &d, nil
}

func (s *Store) RotateDeviceRefreshToken(ctx context.Context, deviceID, newHash string, lastSeenUnix, expiresAtUnix int64) error {
	res, err := s.db.ExecContext(ctx, `
		UPDATE devices
		SET refresh_token_hash = $1, last_seen_at_unix = $2, expires_at_unix = $3
		WHERE id = $4 AND revoked_at_unix = 0
	`, newHash, lastSeenUnix, expiresAtUnix, deviceID)
	if err != nil {
		return err
	}
	n, _ := res.RowsAffected()
	if n == 0 {
		return ErrNotFound
	}
	return nil
}

func (s *Store) TouchDeviceLastSeen(ctx context.Context, deviceID string, nowUnix int64) error {
	_, err := s.db.ExecContext(ctx, `UPDATE devices SET last_seen_at_unix = $1 WHERE id = $2`, nowUnix, deviceID)
	return err
}

func (s *Store) ListActiveDevices(ctx context.Context) ([]Device, error) {
	rows, err := s.db.QueryContext(ctx, `
		SELECT id, name, refresh_token_hash, created_at_unix, last_seen_at_unix, expires_at_unix, revoked_at_unix
		FROM devices
		WHERE revoked_at_unix = 0
		ORDER BY created_at_unix DESC
	`)
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	var out []Device
	for rows.Next() {
		var d Device
		if err := rows.Scan(&d.ID, &d.Name, &d.RefreshTokenHash, &d.CreatedAtUnix, &d.LastSeenAtUnix, &d.ExpiresAtUnix, &d.RevokedAtUnix); err != nil {
			return nil, err
		}
		out = append(out, d)
	}
	return out, rows.Err()
}

func (s *Store) RevokeDevice(ctx context.Context, deviceID string, revokedAtUnix int64) error {
	res, err := s.db.ExecContext(ctx, `
		UPDATE devices
		SET revoked_at_unix = $1
		WHERE id = $2 AND revoked_at_unix = 0
	`, revokedAtUnix, deviceID)
	if err != nil {
		return err
	}
	n, _ := res.RowsAffected()
	if n == 0 {
		return ErrNotFound
	}
	return nil
}

func (s *Store) CreatePairingCode(ctx context.Context, codeHash, createdByDeviceID string, createdAtUnix, expiresAtUnix int64) error {
	_, err := s.db.ExecContext(ctx, `
		INSERT INTO pairing_codes (code_hash, created_by_device_id, created_at_unix, expires_at_unix, used_at_unix)
		VALUES ($1, $2, $3, $4, 0)
	`, codeHash, createdByDeviceID, createdAtUnix, expiresAtUnix)
	return err
}

// ConsumePairingCode atomically marks a valid, unused, unexpired pairing code as used.
func (s *Store) ConsumePairingCode(ctx context.Context, codeHash string, nowUnix int64) error {
	res, err := s.db.ExecContext(ctx, `
		UPDATE pairing_codes
		SET used_at_unix = $1
		WHERE code_hash = $2 AND used_at_unix = 0 AND expires_at_unix >= $3
	`, nowUnix, codeHash, nowUnix)
	if err != nil {
		return err
	}
	n, _ := res.RowsAffected()
	if n == 0 {
		return ErrNotFound
	}
	return nil
}

// ============================================================================
// Category & Catalog Queries
// ============================================================================

func (s *Store) ListCategories(ctx context.Context) ([]*pb.Category, error) {
	rows, err := s.db.QueryContext(ctx, `
		SELECT id, slug, title_ru, requires_chestny_znak, expiry_policy, freeze_policy,
		       freeze_note_ru, shelf_days_fridge, shelf_days_pantry, shelf_days_freezer,
		       after_open_hours, icon_key, default_zone
		FROM categories
		ORDER BY title_ru ASC
	`)
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	var out []*pb.Category
	for rows.Next() {
		c, err := scanCategory(rows)
		if err != nil {
			return nil, err
		}
		out = append(out, c)
	}
	return out, rows.Err()
}

func (s *Store) GetCategoryByID(ctx context.Context, id string) (*pb.Category, error) {
	row := s.db.QueryRowContext(ctx, `
		SELECT id, slug, title_ru, requires_chestny_znak, expiry_policy, freeze_policy,
		       freeze_note_ru, shelf_days_fridge, shelf_days_pantry, shelf_days_freezer,
		       after_open_hours, icon_key, default_zone
		FROM categories
		WHERE id = $1
	`, id)
	c, err := scanCategory(row)
	if errors.Is(err, sql.ErrNoRows) {
		return nil, ErrNotFound
	}
	return c, err
}

func (s *Store) GetCategoryBySlug(ctx context.Context, slug string) (*pb.Category, error) {
	row := s.db.QueryRowContext(ctx, `
		SELECT id, slug, title_ru, requires_chestny_znak, expiry_policy, freeze_policy,
		       freeze_note_ru, shelf_days_fridge, shelf_days_pantry, shelf_days_freezer,
		       after_open_hours, icon_key, default_zone
		FROM categories
		WHERE slug = $1
	`, slug)
	c, err := scanCategory(row)
	if errors.Is(err, sql.ErrNoRows) {
		return nil, ErrNotFound
	}
	return c, err
}

type rowScanner interface {
	Scan(dest ...any) error
}

func scanCategory(sc rowScanner) (*pb.Category, error) {
	var (
		c            pb.Category
		expiryPolicy int32
		freezePolicy int32
		defaultZone  int32
	)
	err := sc.Scan(
		&c.Id, &c.Slug, &c.TitleRu, &c.RequiresChestnyZnak,
		&expiryPolicy, &freezePolicy, &c.FreezeNoteRu,
		&c.ShelfDaysFridge, &c.ShelfDaysPantry, &c.ShelfDaysFreezer,
		&c.AfterOpenHours, &c.IconKey, &defaultZone,
	)
	if err != nil {
		return nil, err
	}
	c.ExpiryPolicy = pb.ExpiryPolicy(expiryPolicy)
	c.FreezePolicy = pb.FreezePolicy(freezePolicy)
	c.DefaultZone = pb.StorageZone(defaultZone)
	return &c, nil
}

const catalogSelectSQL = `
	SELECT
		p.id, COALESCE(p.gtin, ''), p.is_weighted, p.title, p.variety, p.brand,
		p.category_id, c.title_ru, p.image_url,
		p.kcal_100g, p.proteins_100g, p.fats_100g, p.carbs_100g, p.nutriscore,
		c.requires_chestny_znak, c.expiry_policy, c.freeze_policy, c.freeze_note_ru,
		c.shelf_days_fridge, c.shelf_days_pantry, c.shelf_days_freezer,
		CASE WHEN p.custom_after_open_hours > 0 THEN p.custom_after_open_hours ELSE c.after_open_hours END,
		CASE WHEN p.icon_key <> '' THEN p.icon_key ELSE c.icon_key END,
		c.default_zone, p.source
	FROM products_catalog p
	JOIN categories c ON c.id = p.category_id
`

func scanCatalogProduct(sc rowScanner) (*pb.CatalogProduct, error) {
	var (
		p            pb.CatalogProduct
		expiryPolicy int32
		freezePolicy int32
		defaultZone  int32
	)
	err := sc.Scan(
		&p.Id, &p.Gtin, &p.IsWeighted, &p.Title, &p.Variety, &p.Brand,
		&p.CategoryId, &p.CategoryTitleRu, &p.ImageUrl,
		&p.Kcal_100G, &p.Proteins_100G, &p.Fats_100G, &p.Carbs_100G, &p.Nutriscore,
		&p.RequiresChestnyZnak, &expiryPolicy, &freezePolicy, &p.FreezeNoteRu,
		&p.ShelfDaysFridge, &p.ShelfDaysPantry, &p.ShelfDaysFreezer,
		&p.AfterOpenHours, &p.IconKey, &defaultZone, &p.Source,
	)
	if err != nil {
		return nil, err
	}
	p.ExpiryPolicy = pb.ExpiryPolicy(expiryPolicy)
	p.FreezePolicy = pb.FreezePolicy(freezePolicy)
	p.DefaultZone = pb.StorageZone(defaultZone)
	return &p, nil
}

func (s *Store) GetCatalogProductByID(ctx context.Context, id string) (*pb.CatalogProduct, error) {
	row := s.db.QueryRowContext(ctx, catalogSelectSQL+` WHERE p.id = $1`, id)
	p, err := scanCatalogProduct(row)
	if errors.Is(err, sql.ErrNoRows) {
		return nil, ErrNotFound
	}
	return p, err
}

func (s *Store) GetCatalogProductByGTIN(ctx context.Context, gtin string) (*pb.CatalogProduct, error) {
	if gtin == "" {
		return nil, ErrNotFound
	}
	row := s.db.QueryRowContext(ctx, catalogSelectSQL+` WHERE p.gtin = $1`, gtin)
	p, err := scanCatalogProduct(row)
	if errors.Is(err, sql.ErrNoRows) {
		return nil, ErrNotFound
	}
	return p, err
}

func (s *Store) GetCatalogProductByWeightedPLU(ctx context.Context, pluPrefix string) (*pb.CatalogProduct, error) {
	if pluPrefix == "" {
		return nil, ErrNotFound
	}
	row := s.db.QueryRowContext(ctx, catalogSelectSQL+`
		JOIN store_weighted_codes w ON w.product_id = p.id
		WHERE w.plu_prefix = $1
	`, pluPrefix)
	p, err := scanCatalogProduct(row)
	if errors.Is(err, sql.ErrNoRows) {
		return nil, ErrNotFound
	}
	return p, err
}

type UpsertProductParams struct {
	ID                   string
	GTIN                 string
	IsWeighted           bool
	Title                string
	Variety              string
	Brand                string
	CategoryID           string
	ImageURL             string
	Kcal100g             float64
	Proteins100g         float64
	Fats100g             float64
	Carbs100g            float64
	Nutriscore           string
	CustomAfterOpenHours int32
	IconKey              string
	Source               string
	UpdatedAtUnix        int64
}

func (s *Store) UpsertCatalogProduct(ctx context.Context, params UpsertProductParams) (*pb.CatalogProduct, error) {
	if params.UpdatedAtUnix == 0 {
		params.UpdatedAtUnix = time.Now().Unix()
	}
	if params.Source == "" {
		params.Source = "manual"
	}

	// If GTIN is supplied and already exists, update that product ID to keep GTIN unique cleanly.
	if params.GTIN != "" {
		var existingID string
		err := s.db.QueryRowContext(ctx, `SELECT id FROM products_catalog WHERE gtin = $1`, params.GTIN).Scan(&existingID)
		if err == nil && existingID != "" {
			params.ID = existingID
		}
	}

	_, err := s.db.ExecContext(ctx, `
		INSERT INTO products_catalog (
			id, gtin, is_weighted, title, variety, brand, category_id, image_url,
			kcal_100g, proteins_100g, fats_100g, carbs_100g, nutriscore,
			custom_after_open_hours, icon_key, source, updated_at_unix
		) VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14, $15, $16, $17)
		ON CONFLICT (id) DO UPDATE SET
			gtin = COALESCE(EXCLUDED.gtin, products_catalog.gtin),
			is_weighted = EXCLUDED.is_weighted,
			title = EXCLUDED.title,
			variety = EXCLUDED.variety,
			brand = EXCLUDED.brand,
			category_id = EXCLUDED.category_id,
			image_url = CASE WHEN EXCLUDED.image_url <> '' THEN EXCLUDED.image_url ELSE products_catalog.image_url END,
			kcal_100g = EXCLUDED.kcal_100g,
			proteins_100g = EXCLUDED.proteins_100g,
			fats_100g = EXCLUDED.fats_100g,
			carbs_100g = EXCLUDED.carbs_100g,
			nutriscore = CASE WHEN EXCLUDED.nutriscore <> '' THEN EXCLUDED.nutriscore ELSE products_catalog.nutriscore END,
			custom_after_open_hours = EXCLUDED.custom_after_open_hours,
			icon_key = CASE WHEN EXCLUDED.icon_key <> '' THEN EXCLUDED.icon_key ELSE products_catalog.icon_key END,
			source = EXCLUDED.source,
			updated_at_unix = EXCLUDED.updated_at_unix
	`,
		params.ID, nullableString(params.GTIN), params.IsWeighted, params.Title, params.Variety, params.Brand,
		params.CategoryID, params.ImageURL, params.Kcal100g, params.Proteins100g, params.Fats100g, params.Carbs100g,
		params.Nutriscore, params.CustomAfterOpenHours, params.IconKey, params.Source, params.UpdatedAtUnix,
	)
	if err != nil {
		return nil, err
	}
	return s.GetCatalogProductByID(ctx, params.ID)
}

func (s *Store) BindWeightedCode(ctx context.Context, pluPrefix, productID, storeHint string, nowUnix int64) (*pb.CatalogProduct, error) {
	if _, err := s.GetCatalogProductByID(ctx, productID); err != nil {
		return nil, err
	}
	_, err := s.db.ExecContext(ctx, `
		INSERT INTO store_weighted_codes (plu_prefix, product_id, store_hint, updated_at_unix)
		VALUES ($1, $2, $3, $4)
		ON CONFLICT (plu_prefix) DO UPDATE SET
			product_id = EXCLUDED.product_id,
			store_hint = EXCLUDED.store_hint,
			updated_at_unix = EXCLUDED.updated_at_unix
	`, pluPrefix, productID, storeHint, nowUnix)
	if err != nil {
		return nil, err
	}
	return s.GetCatalogProductByID(ctx, productID)
}

func (s *Store) SearchCatalog(ctx context.Context, query string, weightedOnly bool, limit int) ([]*pb.CatalogProduct, error) {
	if limit <= 0 {
		limit = 50
	}
	if limit > 200 {
		limit = 200
	}
	q := strings.TrimSpace(query)

	if s.isPostgres {
		var (
			args   []any
			conds  []string
			argIdx = 1
		)
		if weightedOnly {
			conds = append(conds, "p.is_weighted = TRUE")
		}
		if q != "" {
			pattern := "%" + q + "%"
			conds = append(conds, fmt.Sprintf("(p.title ILIKE $%d OR p.variety ILIKE $%d OR p.brand ILIKE $%d OR COALESCE(p.gtin, '') ILIKE $%d)", argIdx, argIdx, argIdx, argIdx))
			args = append(args, pattern)
			argIdx++
		}
		sqlStr := catalogSelectSQL
		if len(conds) > 0 {
			sqlStr += " WHERE " + strings.Join(conds, " AND ")
		}
		sqlStr += fmt.Sprintf(" ORDER BY p.title ASC, p.variety ASC LIMIT $%d", argIdx)
		args = append(args, limit)

		rows, err := s.db.QueryContext(ctx, sqlStr, args...)
		if err != nil {
			return nil, err
		}
		defer rows.Close()

		var out []*pb.CatalogProduct
		for rows.Next() {
			p, err := scanCatalogProduct(rows)
			if err != nil {
				return nil, err
			}
			out = append(out, p)
		}
		return out, rows.Err()
	}

	// Non-Postgres (SQLite test fallback): filter in Go for accurate Unicode/Cyrillic case-insensitive matching.
	sqlStr := catalogSelectSQL
	if weightedOnly {
		sqlStr += " WHERE p.is_weighted = TRUE"
	}
	sqlStr += " ORDER BY p.title ASC, p.variety ASC"

	rows, err := s.db.QueryContext(ctx, sqlStr)
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	lowerQ := strings.ToLower(q)
	var out []*pb.CatalogProduct
	for rows.Next() {
		p, err := scanCatalogProduct(rows)
		if err != nil {
			return nil, err
		}
		if lowerQ != "" {
			if !strings.Contains(strings.ToLower(p.Title), lowerQ) &&
				!strings.Contains(strings.ToLower(p.Variety), lowerQ) &&
				!strings.Contains(strings.ToLower(p.Brand), lowerQ) &&
				!strings.Contains(strings.ToLower(p.Gtin), lowerQ) {
				continue
			}
		}
		out = append(out, p)
		if len(out) >= limit {
			break
		}
	}
	return out, rows.Err()
}

func (s *Store) ListCatalogProducts(ctx context.Context, sinceUnix int64) ([]*pb.CatalogProduct, error) {
	var (
		rows *sql.Rows
		err  error
	)
	if sinceUnix > 0 {
		rows, err = s.db.QueryContext(ctx, catalogSelectSQL+` WHERE p.updated_at_unix >= $1 ORDER BY p.title ASC, p.variety ASC`, sinceUnix)
	} else {
		rows, err = s.db.QueryContext(ctx, catalogSelectSQL+` ORDER BY p.title ASC, p.variety ASC`)
	}
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	var out []*pb.CatalogProduct
	for rows.Next() {
		p, err := scanCatalogProduct(rows)
		if err != nil {
			return nil, err
		}
		out = append(out, p)
	}
	return out, rows.Err()
}

// ============================================================================
// Inventory Units Queries
// ============================================================================

const unitSelectSQL = `
	SELECT
		u.id, u.product_id, u.storage_zone, u.weight_grams, u.quantity_label,
		u.serial_code, u.has_chestny_znak, u.added_at_unix, u.sealed_expires_at_unix,
		u.is_opened, u.opened_at_unix, u.after_open_hours, u.effective_expires_at_unix,
		u.status, u.closed_at_unix, u.updated_at_unix,
		p.id, COALESCE(p.gtin, ''), p.is_weighted, p.title, p.variety, p.brand,
		p.category_id, c.title_ru, p.image_url,
		p.kcal_100g, p.proteins_100g, p.fats_100g, p.carbs_100g, p.nutriscore,
		c.requires_chestny_znak, c.expiry_policy, c.freeze_policy, c.freeze_note_ru,
		c.shelf_days_fridge, c.shelf_days_pantry, c.shelf_days_freezer,
		CASE WHEN p.custom_after_open_hours > 0 THEN p.custom_after_open_hours ELSE c.after_open_hours END,
		CASE WHEN p.icon_key <> '' THEN p.icon_key ELSE c.icon_key END,
		c.default_zone, p.source
	FROM inventory_units u
	JOIN products_catalog p ON p.id = u.product_id
	JOIN categories c ON c.id = p.category_id
`

func scanInventoryUnit(sc rowScanner) (*pb.InventoryUnit, error) {
	var (
		u            pb.InventoryUnit
		p            pb.CatalogProduct
		storageZone  int32
		status       int32
		expiryPolicy int32
		freezePolicy int32
		defaultZone  int32
	)
	err := sc.Scan(
		&u.Id, &u.ProductId, &storageZone, &u.WeightGrams, &u.QuantityLabel,
		&u.SerialCode, &u.HasChestnyZnak, &u.AddedAtUnix, &u.SealedExpiresAtUnix,
		&u.IsOpened, &u.OpenedAtUnix, &u.AfterOpenHours, &u.EffectiveExpiresAtUnix,
		&status, &u.ClosedAtUnix, &u.UpdatedAtUnix,
		&p.Id, &p.Gtin, &p.IsWeighted, &p.Title, &p.Variety, &p.Brand,
		&p.CategoryId, &p.CategoryTitleRu, &p.ImageUrl,
		&p.Kcal_100G, &p.Proteins_100G, &p.Fats_100G, &p.Carbs_100G, &p.Nutriscore,
		&p.RequiresChestnyZnak, &expiryPolicy, &freezePolicy, &p.FreezeNoteRu,
		&p.ShelfDaysFridge, &p.ShelfDaysPantry, &p.ShelfDaysFreezer,
		&p.AfterOpenHours, &p.IconKey, &defaultZone, &p.Source,
	)
	if err != nil {
		return nil, err
	}
	u.StorageZone = pb.StorageZone(storageZone)
	u.Status = pb.UnitStatus(status)
	p.ExpiryPolicy = pb.ExpiryPolicy(expiryPolicy)
	p.FreezePolicy = pb.FreezePolicy(freezePolicy)
	p.DefaultZone = pb.StorageZone(defaultZone)
	u.Product = &p
	return &u, nil
}

func (s *Store) InsertInventoryUnit(ctx context.Context, u *pb.InventoryUnit) (*pb.InventoryUnit, error) {
	_, err := s.db.ExecContext(ctx, `
		INSERT INTO inventory_units (
			id, product_id, storage_zone, weight_grams, quantity_label, serial_code,
			has_chestny_znak, added_at_unix, sealed_expires_at_unix, is_opened,
			opened_at_unix, after_open_hours, effective_expires_at_unix, status,
			closed_at_unix, updated_at_unix
		) VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14, $15, $16)
		ON CONFLICT (id) DO NOTHING
	`,
		u.Id, u.ProductId, int32(u.StorageZone), u.WeightGrams, u.QuantityLabel, u.SerialCode,
		u.HasChestnyZnak, u.AddedAtUnix, u.SealedExpiresAtUnix, u.IsOpened,
		u.OpenedAtUnix, u.AfterOpenHours, u.EffectiveExpiresAtUnix, int32(u.Status),
		u.ClosedAtUnix, u.UpdatedAtUnix,
	)
	if err != nil {
		return nil, err
	}
	return s.GetInventoryUnitByID(ctx, u.Id)
}

func (s *Store) SaveInventoryUnit(ctx context.Context, u *pb.InventoryUnit) (*pb.InventoryUnit, error) {
	res, err := s.db.ExecContext(ctx, `
		UPDATE inventory_units SET
			storage_zone = $1,
			weight_grams = $2,
			quantity_label = $3,
			sealed_expires_at_unix = $4,
			is_opened = $5,
			opened_at_unix = $6,
			after_open_hours = $7,
			effective_expires_at_unix = $8,
			status = $9,
			closed_at_unix = $10,
			updated_at_unix = $11
		WHERE id = $12
	`,
		int32(u.StorageZone), u.WeightGrams, u.QuantityLabel, u.SealedExpiresAtUnix,
		u.IsOpened, u.OpenedAtUnix, u.AfterOpenHours, u.EffectiveExpiresAtUnix,
		int32(u.Status), u.ClosedAtUnix, u.UpdatedAtUnix, u.Id,
	)
	if err != nil {
		return nil, err
	}
	n, _ := res.RowsAffected()
	if n == 0 {
		return nil, ErrNotFound
	}
	return s.GetInventoryUnitByID(ctx, u.Id)
}

func (s *Store) GetInventoryUnitByID(ctx context.Context, id string) (*pb.InventoryUnit, error) {
	row := s.db.QueryRowContext(ctx, unitSelectSQL+` WHERE u.id = $1`, id)
	u, err := scanInventoryUnit(row)
	if errors.Is(err, sql.ErrNoRows) {
		return nil, ErrNotFound
	}
	return u, err
}

func (s *Store) ListInventoryUnits(ctx context.Context, zoneFilter pb.StorageZone, includeClosed bool) ([]*pb.InventoryUnit, error) {
	var (
		conds  []string
		args   []any
		argIdx = 1
	)
	if !includeClosed {
		conds = append(conds, fmt.Sprintf("u.status = $%d", argIdx))
		args = append(args, int32(pb.UnitStatus_UNIT_STATUS_IN_STOCK))
		argIdx++
	}
	if zoneFilter != pb.StorageZone_STORAGE_ZONE_UNSPECIFIED {
		conds = append(conds, fmt.Sprintf("u.storage_zone = $%d", argIdx))
		args = append(args, int32(zoneFilter))
		argIdx++
	}
	sqlStr := unitSelectSQL
	if len(conds) > 0 {
		sqlStr += " WHERE " + strings.Join(conds, " AND ")
	}
	sqlStr += " ORDER BY u.effective_expires_at_unix ASC, u.added_at_unix ASC"

	rows, err := s.db.QueryContext(ctx, sqlStr, args...)
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	var out []*pb.InventoryUnit
	for rows.Next() {
		u, err := scanInventoryUnit(rows)
		if err != nil {
			return nil, err
		}
		out = append(out, u)
	}
	return out, rows.Err()
}

func (s *Store) ListInventoryUnitsForSync(ctx context.Context, sinceUnix int64) ([]*pb.InventoryUnit, error) {
	var (
		rows *sql.Rows
		err  error
	)
	if sinceUnix > 0 {
		rows, err = s.db.QueryContext(ctx, unitSelectSQL+`
			WHERE u.status = $1 OR u.updated_at_unix >= $2
			ORDER BY u.effective_expires_at_unix ASC, u.added_at_unix ASC
		`, int32(pb.UnitStatus_UNIT_STATUS_IN_STOCK), sinceUnix)
	} else {
		rows, err = s.db.QueryContext(ctx, unitSelectSQL+`
			ORDER BY u.effective_expires_at_unix ASC, u.added_at_unix ASC
		`)
	}
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	var out []*pb.InventoryUnit
	for rows.Next() {
		u, err := scanInventoryUnit(rows)
		if err != nil {
			return nil, err
		}
		out = append(out, u)
	}
	return out, rows.Err()
}

// FindFEFOUnopenedUnit returns the earliest-expiring unopened IN_STOCK unit for a product (and optional zone).
func (s *Store) FindFEFOUnopenedUnit(ctx context.Context, productID string, zone pb.StorageZone) (*pb.InventoryUnit, error) {
	args := []any{productID, int32(pb.UnitStatus_UNIT_STATUS_IN_STOCK)}
	sqlStr := unitSelectSQL + ` WHERE u.product_id = $1 AND u.status = $2 AND u.is_opened = FALSE`
	if zone != pb.StorageZone_STORAGE_ZONE_UNSPECIFIED {
		sqlStr += ` AND u.storage_zone = $3`
		args = append(args, int32(zone))
	}
	sqlStr += ` ORDER BY u.effective_expires_at_unix ASC, u.added_at_unix ASC LIMIT 1`

	row := s.db.QueryRowContext(ctx, sqlStr, args...)
	u, err := scanInventoryUnit(row)
	if errors.Is(err, sql.ErrNoRows) {
		return nil, ErrNotFound
	}
	return u, err
}

// FindFEFOUnitForComplete prioritizes OPENED units first (earliest expiry), then earliest-expiring UNOPENED units.
func (s *Store) FindFEFOUnitForComplete(ctx context.Context, productID string, zone pb.StorageZone) (*pb.InventoryUnit, error) {
	args := []any{productID, int32(pb.UnitStatus_UNIT_STATUS_IN_STOCK)}
	sqlStr := unitSelectSQL + ` WHERE u.product_id = $1 AND u.status = $2`
	if zone != pb.StorageZone_STORAGE_ZONE_UNSPECIFIED {
		sqlStr += ` AND u.storage_zone = $3`
		args = append(args, int32(zone))
	}
	sqlStr += ` ORDER BY u.is_opened DESC, u.effective_expires_at_unix ASC, u.added_at_unix ASC LIMIT 1`

	row := s.db.QueryRowContext(ctx, sqlStr, args...)
	u, err := scanInventoryUnit(row)
	if errors.Is(err, sql.ErrNoRows) {
		return nil, ErrNotFound
	}
	return u, err
}

// FindFEFOUnitForMove finds the earliest-expiring IN_STOCK unit for a product (and optional zone).
func (s *Store) FindFEFOUnitForMove(ctx context.Context, productID string, zone pb.StorageZone) (*pb.InventoryUnit, error) {
	args := []any{productID, int32(pb.UnitStatus_UNIT_STATUS_IN_STOCK)}
	sqlStr := unitSelectSQL + ` WHERE u.product_id = $1 AND u.status = $2`
	if zone != pb.StorageZone_STORAGE_ZONE_UNSPECIFIED {
		sqlStr += ` AND u.storage_zone = $3`
		args = append(args, int32(zone))
	}
	sqlStr += ` ORDER BY u.effective_expires_at_unix ASC, u.added_at_unix ASC LIMIT 1`

	row := s.db.QueryRowContext(ctx, sqlStr, args...)
	u, err := scanInventoryUnit(row)
	if errors.Is(err, sql.ErrNoRows) {
		return nil, ErrNotFound
	}
	return u, err
}

// ============================================================================
// Shopping List Queries
// ============================================================================

func (s *Store) ListShoppingLists(ctx context.Context, publicBaseURL string) ([]*pb.ShoppingList, error) {
	rows, err := s.db.QueryContext(ctx, `
		SELECT id, title, COALESCE(share_token, ''), share_editable, reminder_days_mask, reminder_time, updated_at_unix
		FROM shopping_lists
		ORDER BY updated_at_unix DESC, title ASC
	`)
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	var lists []*pb.ShoppingList
	for rows.Next() {
		var l pb.ShoppingList
		if err := rows.Scan(&l.Id, &l.Title, &l.ShareToken, &l.ShareEditable, &l.ReminderDaysMask, &l.ReminderTime, &l.UpdatedAtUnix); err != nil {
			return nil, err
		}
		if l.ShareToken != "" && publicBaseURL != "" {
			l.ShareUrl = strings.TrimRight(publicBaseURL, "/") + "/s/" + l.ShareToken
		}
		lists = append(lists, &l)
	}
	if err := rows.Err(); err != nil {
		return nil, err
	}

	for _, l := range lists {
		items, err := s.listShoppingItems(ctx, l.Id)
		if err != nil {
			return nil, err
		}
		l.Items = items
	}
	return lists, nil
}

func (s *Store) GetShoppingListByID(ctx context.Context, id, publicBaseURL string) (*pb.ShoppingList, error) {
	var l pb.ShoppingList
	err := s.db.QueryRowContext(ctx, `
		SELECT id, title, COALESCE(share_token, ''), share_editable, reminder_days_mask, reminder_time, updated_at_unix
		FROM shopping_lists
		WHERE id = $1
	`, id).Scan(&l.Id, &l.Title, &l.ShareToken, &l.ShareEditable, &l.ReminderDaysMask, &l.ReminderTime, &l.UpdatedAtUnix)
	if errors.Is(err, sql.ErrNoRows) {
		return nil, ErrNotFound
	}
	if err != nil {
		return nil, err
	}
	if l.ShareToken != "" && publicBaseURL != "" {
		l.ShareUrl = strings.TrimRight(publicBaseURL, "/") + "/s/" + l.ShareToken
	}
	items, err := s.listShoppingItems(ctx, l.Id)
	if err != nil {
		return nil, err
	}
	l.Items = items
	return &l, nil
}

func (s *Store) GetShoppingListByShareToken(ctx context.Context, token, publicBaseURL string) (*pb.ShoppingList, error) {
	if token == "" {
		return nil, ErrNotFound
	}
	var l pb.ShoppingList
	err := s.db.QueryRowContext(ctx, `
		SELECT id, title, COALESCE(share_token, ''), share_editable, reminder_days_mask, reminder_time, updated_at_unix
		FROM shopping_lists
		WHERE share_token = $1
	`, token).Scan(&l.Id, &l.Title, &l.ShareToken, &l.ShareEditable, &l.ReminderDaysMask, &l.ReminderTime, &l.UpdatedAtUnix)
	if errors.Is(err, sql.ErrNoRows) {
		return nil, ErrNotFound
	}
	if err != nil {
		return nil, err
	}
	if l.ShareToken != "" && publicBaseURL != "" {
		l.ShareUrl = strings.TrimRight(publicBaseURL, "/") + "/s/" + l.ShareToken
	}
	items, err := s.listShoppingItems(ctx, l.Id)
	if err != nil {
		return nil, err
	}
	l.Items = items
	return &l, nil
}

func (s *Store) listShoppingItems(ctx context.Context, listID string) ([]*pb.ShoppingListItem, error) {
	rows, err := s.db.QueryContext(ctx, `
		SELECT id, list_id, title, quantity_label, is_checked, sort_order, updated_at_unix
		FROM shopping_list_items
		WHERE list_id = $1
		ORDER BY sort_order ASC, id ASC
	`, listID)
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	var items []*pb.ShoppingListItem
	for rows.Next() {
		var it pb.ShoppingListItem
		if err := rows.Scan(&it.Id, &it.ListId, &it.Title, &it.QuantityLabel, &it.IsChecked, &it.SortOrder, &it.UpdatedAtUnix); err != nil {
			return nil, err
		}
		items = append(items, &it)
	}
	return items, rows.Err()
}

func (s *Store) UpsertShoppingList(ctx context.Context, id, title string, reminderDaysMask int32, reminderTime string, nowUnix int64, publicBaseURL string) (*pb.ShoppingList, error) {
	_, err := s.db.ExecContext(ctx, `
		INSERT INTO shopping_lists (id, title, share_token, share_editable, reminder_days_mask, reminder_time, updated_at_unix)
		VALUES ($1, $2, NULL, FALSE, $3, $4, $5)
		ON CONFLICT (id) DO UPDATE SET
			title = EXCLUDED.title,
			reminder_days_mask = EXCLUDED.reminder_days_mask,
			reminder_time = EXCLUDED.reminder_time,
			updated_at_unix = EXCLUDED.updated_at_unix
	`, id, title, reminderDaysMask, reminderTime, nowUnix)
	if err != nil {
		return nil, err
	}
	return s.GetShoppingListByID(ctx, id, publicBaseURL)
}

func (s *Store) DeleteShoppingList(ctx context.Context, id string) error {
	res, err := s.db.ExecContext(ctx, `DELETE FROM shopping_lists WHERE id = $1`, id)
	if err != nil {
		return err
	}
	n, _ := res.RowsAffected()
	if n == 0 {
		return ErrNotFound
	}
	return nil
}

func (s *Store) UpsertShoppingItem(ctx context.Context, id, listID, title, quantityLabel string, nowUnix int64) (*pb.ShoppingListItem, error) {
	// Ensure parent list exists
	var exists int
	if err := s.db.QueryRowContext(ctx, `SELECT COUNT(*) FROM shopping_lists WHERE id = $1`, listID).Scan(&exists); err != nil {
		return nil, err
	}
	if exists == 0 {
		return nil, ErrNotFound
	}

	var maxOrder int32
	_ = s.db.QueryRowContext(ctx, `SELECT COALESCE(MAX(sort_order), 0) FROM shopping_list_items WHERE list_id = $1`, listID).Scan(&maxOrder)

	_, err := s.db.ExecContext(ctx, `
		INSERT INTO shopping_list_items (id, list_id, title, quantity_label, is_checked, sort_order, updated_at_unix)
		VALUES ($1, $2, $3, $4, FALSE, $5, $6)
		ON CONFLICT (id) DO UPDATE SET
			title = EXCLUDED.title,
			quantity_label = EXCLUDED.quantity_label,
			updated_at_unix = EXCLUDED.updated_at_unix
	`, id, listID, title, quantityLabel, maxOrder+1, nowUnix)
	if err != nil {
		return nil, err
	}
	_, _ = s.db.ExecContext(ctx, `UPDATE shopping_lists SET updated_at_unix = $1 WHERE id = $2`, nowUnix, listID)
	return s.GetShoppingItemByID(ctx, id)
}

func (s *Store) GetShoppingItemByID(ctx context.Context, id string) (*pb.ShoppingListItem, error) {
	var it pb.ShoppingListItem
	err := s.db.QueryRowContext(ctx, `
		SELECT id, list_id, title, quantity_label, is_checked, sort_order, updated_at_unix
		FROM shopping_list_items
		WHERE id = $1
	`, id).Scan(&it.Id, &it.ListId, &it.Title, &it.QuantityLabel, &it.IsChecked, &it.SortOrder, &it.UpdatedAtUnix)
	if errors.Is(err, sql.ErrNoRows) {
		return nil, ErrNotFound
	}
	if err != nil {
		return nil, err
	}
	return &it, nil
}

func (s *Store) SetShoppingItemChecked(ctx context.Context, itemID string, checked bool, nowUnix int64) (*pb.ShoppingListItem, error) {
	it, err := s.GetShoppingItemByID(ctx, itemID)
	if err != nil {
		return nil, err
	}
	_, err = s.db.ExecContext(ctx, `
		UPDATE shopping_list_items SET is_checked = $1, updated_at_unix = $2 WHERE id = $3
	`, checked, nowUnix, itemID)
	if err != nil {
		return nil, err
	}
	_, _ = s.db.ExecContext(ctx, `UPDATE shopping_lists SET updated_at_unix = $1 WHERE id = $2`, nowUnix, it.ListId)
	return s.GetShoppingItemByID(ctx, itemID)
}

func (s *Store) DeleteShoppingItem(ctx context.Context, itemID string, nowUnix int64) error {
	it, err := s.GetShoppingItemByID(ctx, itemID)
	if err != nil {
		return err
	}
	_, err = s.db.ExecContext(ctx, `DELETE FROM shopping_list_items WHERE id = $1`, itemID)
	if err != nil {
		return err
	}
	_, _ = s.db.ExecContext(ctx, `UPDATE shopping_lists SET updated_at_unix = $1 WHERE id = $2`, nowUnix, it.ListId)
	return nil
}

func (s *Store) UncheckAllShoppingItems(ctx context.Context, listID string, nowUnix int64, publicBaseURL string) (*pb.ShoppingList, error) {
	if _, err := s.GetShoppingListByID(ctx, listID, publicBaseURL); err != nil {
		return nil, err
	}
	_, err := s.db.ExecContext(ctx, `
		UPDATE shopping_list_items SET is_checked = FALSE, updated_at_unix = $1 WHERE list_id = $2
	`, nowUnix, listID)
	if err != nil {
		return nil, err
	}
	_, _ = s.db.ExecContext(ctx, `UPDATE shopping_lists SET updated_at_unix = $1 WHERE id = $2`, nowUnix, listID)
	return s.GetShoppingListByID(ctx, listID, publicBaseURL)
}

func (s *Store) SetShoppingListShareLink(ctx context.Context, listID, shareToken string, editable bool, nowUnix int64) error {
	res, err := s.db.ExecContext(ctx, `
		UPDATE shopping_lists
		SET share_token = $1, share_editable = $2, updated_at_unix = $3
		WHERE id = $4
	`, nullableString(shareToken), editable, nowUnix, listID)
	if err != nil {
		return err
	}
	n, _ := res.RowsAffected()
	if n == 0 {
		return ErrNotFound
	}
	return nil
}
