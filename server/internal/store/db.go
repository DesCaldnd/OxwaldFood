package store

import (
	"context"
	"database/sql"
	"errors"
	"fmt"
	"log/slog"
	"time"

	_ "github.com/jackc/pgx/v5/stdlib"
)

var (
	ErrNotFound = errors.New("not found")
	ErrConflict = errors.New("conflict")
)

// Store wraps a database/sql connection pool and provides typed persistence methods.
// In production it runs exclusively on PostgreSQL (via pgx/v5/stdlib).
type Store struct {
	db         *sql.DB
	isPostgres bool
}

// OpenPostgres connects to PostgreSQL using pgx/v5/stdlib, waiting up to waitTimeout
// for the database to become ready (useful in Kubernetes/k3s pod startup).
func OpenPostgres(ctx context.Context, databaseURL string, waitTimeout time.Duration) (*Store, error) {
	if databaseURL == "" {
		return nil, errors.New("DATABASE_URL is required")
	}

	db, err := sql.Open("pgx", databaseURL)
	if err != nil {
		return nil, fmt.Errorf("open postgres: %w", err)
	}

	db.SetMaxOpenConns(25)
	db.SetMaxIdleConns(10)
	db.SetConnMaxLifetime(30 * time.Minute)
	db.SetConnMaxIdleTime(5 * time.Minute)

	if waitTimeout <= 0 {
		waitTimeout = 30 * time.Second
	}

	deadline := time.Now().Add(waitTimeout)
	var lastErr error
	attempt := 0
	for {
		attempt++
		pingCtx, cancel := context.WithTimeout(ctx, 3*time.Second)
		err = db.PingContext(pingCtx)
		cancel()
		if err == nil {
			break
		}
		lastErr = err
		if time.Now().After(deadline) || ctx.Err() != nil {
			_ = db.Close()
			return nil, fmt.Errorf("postgres not ready after %s (attempts=%d): %w", waitTimeout, attempt, lastErr)
		}
		slog.Warn("waiting for postgres readiness", "attempt", attempt, "err", err)
		select {
		case <-ctx.Done():
			_ = db.Close()
			return nil, fmt.Errorf("context cancelled waiting for postgres: %w", ctx.Err())
		case <-time.After(1 * time.Second):
		}
	}

	s := &Store{db: db, isPostgres: true}
	if err := s.Migrate(ctx); err != nil {
		_ = db.Close()
		return nil, fmt.Errorf("migrate postgres schema: %w", err)
	}
	if err := s.Seed(ctx); err != nil {
		_ = db.Close()
		return nil, fmt.Errorf("seed postgres data: %w", err)
	}
	return s, nil
}

// NewWithDB wraps an existing *sql.DB (intended for tests and storetest).
func NewWithDB(ctx context.Context, db *sql.DB, isPostgres bool) (*Store, error) {
	s := &Store{db: db, isPostgres: isPostgres}
	if err := s.Migrate(ctx); err != nil {
		return nil, fmt.Errorf("migrate schema: %w", err)
	}
	if err := s.Seed(ctx); err != nil {
		return nil, fmt.Errorf("seed data: %w", err)
	}
	return s, nil
}

// Close closes the underlying database pool.
func (s *Store) Close() error {
	if s.db == nil {
		return nil
	}
	return s.db.Close()
}

// DB exposes the underlying *sql.DB for health checks or advanced tests.
func (s *Store) DB() *sql.DB {
	return s.db
}

// Ping checks database reachability.
func (s *Store) Ping(ctx context.Context) error {
	return s.db.PingContext(ctx)
}

// Migrate applies transactional, versioned migrations. v1 is the legacy
// single-owner schema; v2 removes local credentials and isolates mutable data.
// Pre-production legacy rows are backfilled to USER/legacy and therefore are
// not exposed to ordinary OxwaldPass users.
func (s *Store) Migrate(ctx context.Context) error {
	if _, err := s.db.ExecContext(ctx, `CREATE TABLE IF NOT EXISTS schema_migrations (
		version INTEGER PRIMARY KEY, applied_at_unix BIGINT NOT NULL
	)`); err != nil {
		return fmt.Errorf("create migration ledger: %w", err)
	}
	migrations := []struct {
		version int
		stmts   []string
	}{
		{version: 1, stmts: legacySchemaV1},
		{version: 2, stmts: []string{
			`DROP TABLE IF EXISTS pairing_codes`,
			`DROP TABLE IF EXISTS devices`,
			`ALTER TABLE inventory_units ADD COLUMN scope_type TEXT NOT NULL DEFAULT 'USER'`,
			`ALTER TABLE inventory_units ADD COLUMN scope_id TEXT NOT NULL DEFAULT 'legacy'`,
			`ALTER TABLE shopping_lists ADD COLUMN scope_type TEXT NOT NULL DEFAULT 'USER'`,
			`ALTER TABLE shopping_lists ADD COLUMN scope_id TEXT NOT NULL DEFAULT 'legacy'`,
			`CREATE INDEX IF NOT EXISTS idx_units_scope ON inventory_units(scope_type, scope_id, status, storage_zone)`,
			`CREATE INDEX IF NOT EXISTS idx_units_scope_updated ON inventory_units(scope_type, scope_id, updated_at_unix)`,
			`CREATE INDEX IF NOT EXISTS idx_shopping_scope ON shopping_lists(scope_type, scope_id, updated_at_unix)`,
		}},
	}
	for _, migration := range migrations {
		var applied int
		if err := s.db.QueryRowContext(ctx, `SELECT COUNT(*) FROM schema_migrations WHERE version = $1`, migration.version).Scan(&applied); err != nil {
			return fmt.Errorf("check migration %d: %w", migration.version, err)
		}
		if applied != 0 {
			continue
		}
		tx, err := s.db.BeginTx(ctx, nil)
		if err != nil {
			return err
		}
		if s.isPostgres {
			// Blocks concurrent application replicas without leaking a connection.
			if _, err = tx.ExecContext(ctx, `SELECT pg_advisory_xact_lock(731942015)`); err != nil {
				_ = tx.Rollback()
				return fmt.Errorf("lock migrations: %w", err)
			}
		}
		// A second replica may have completed this migration while this one was
		// waiting for the advisory lock. Re-check inside the same transaction.
		if err = tx.QueryRowContext(ctx, `SELECT COUNT(*) FROM schema_migrations WHERE version = $1`, migration.version).Scan(&applied); err != nil {
			_ = tx.Rollback()
			return fmt.Errorf("recheck migration %d: %w", migration.version, err)
		}
		if applied != 0 {
			if err = tx.Commit(); err != nil {
				return fmt.Errorf("commit skipped migration %d: %w", migration.version, err)
			}
			continue
		}
		for _, stmt := range migration.stmts {
			if _, err = tx.ExecContext(ctx, stmt); err != nil {
				_ = tx.Rollback()
				return fmt.Errorf("migration %d statement %.60q: %w", migration.version, stmt, err)
			}
		}
		if _, err = tx.ExecContext(ctx, `INSERT INTO schema_migrations(version, applied_at_unix) VALUES ($1, $2)`, migration.version, time.Now().Unix()); err != nil {
			_ = tx.Rollback()
			return fmt.Errorf("record migration %d: %w", migration.version, err)
		}
		if err = tx.Commit(); err != nil {
			return fmt.Errorf("commit migration %d: %w", migration.version, err)
		}
	}
	return nil
}

var legacySchemaV1 = []string{
	`CREATE TABLE IF NOT EXISTS devices (id TEXT PRIMARY KEY, name TEXT NOT NULL, refresh_token_hash TEXT NOT NULL UNIQUE, created_at_unix BIGINT NOT NULL, last_seen_at_unix BIGINT NOT NULL, expires_at_unix BIGINT NOT NULL, revoked_at_unix BIGINT NOT NULL DEFAULT 0)`,
	`CREATE TABLE IF NOT EXISTS pairing_codes (code_hash TEXT PRIMARY KEY, created_by_device_id TEXT NOT NULL, created_at_unix BIGINT NOT NULL, expires_at_unix BIGINT NOT NULL, used_at_unix BIGINT NOT NULL DEFAULT 0)`,
	`CREATE TABLE IF NOT EXISTS categories (
		id TEXT PRIMARY KEY, slug TEXT NOT NULL UNIQUE, title_ru TEXT NOT NULL,
		requires_chestny_znak BOOLEAN NOT NULL DEFAULT FALSE, expiry_policy INTEGER NOT NULL DEFAULT 2,
		freeze_policy INTEGER NOT NULL DEFAULT 1, freeze_note_ru TEXT NOT NULL DEFAULT '',
		shelf_days_fridge INTEGER NOT NULL DEFAULT 0, shelf_days_pantry INTEGER NOT NULL DEFAULT 0,
		shelf_days_freezer INTEGER NOT NULL DEFAULT 0, after_open_hours INTEGER NOT NULL DEFAULT 0,
		icon_key TEXT NOT NULL DEFAULT '', default_zone INTEGER NOT NULL DEFAULT 1
	)`,
	`CREATE TABLE IF NOT EXISTS products_catalog (
		id TEXT PRIMARY KEY, gtin TEXT UNIQUE, is_weighted BOOLEAN NOT NULL DEFAULT FALSE,
		title TEXT NOT NULL, variety TEXT NOT NULL DEFAULT '', brand TEXT NOT NULL DEFAULT '',
		category_id TEXT NOT NULL REFERENCES categories(id), image_url TEXT NOT NULL DEFAULT '',
		kcal_100g DOUBLE PRECISION NOT NULL DEFAULT 0, proteins_100g DOUBLE PRECISION NOT NULL DEFAULT 0,
		fats_100g DOUBLE PRECISION NOT NULL DEFAULT 0, carbs_100g DOUBLE PRECISION NOT NULL DEFAULT 0,
		nutriscore TEXT NOT NULL DEFAULT '', custom_after_open_hours INTEGER NOT NULL DEFAULT 0,
		icon_key TEXT NOT NULL DEFAULT '', source TEXT NOT NULL DEFAULT 'manual', updated_at_unix BIGINT NOT NULL DEFAULT 0
	)`,
	`CREATE INDEX IF NOT EXISTS idx_products_category ON products_catalog(category_id)`,
	`CREATE INDEX IF NOT EXISTS idx_products_updated_at ON products_catalog(updated_at_unix)`,
	`CREATE TABLE IF NOT EXISTS store_weighted_codes (
		plu_prefix TEXT PRIMARY KEY, product_id TEXT NOT NULL REFERENCES products_catalog(id) ON DELETE CASCADE,
		store_hint TEXT NOT NULL DEFAULT '', updated_at_unix BIGINT NOT NULL DEFAULT 0
	)`,
	`CREATE TABLE IF NOT EXISTS inventory_units (
		id TEXT PRIMARY KEY, product_id TEXT NOT NULL REFERENCES products_catalog(id), storage_zone INTEGER NOT NULL,
		weight_grams INTEGER NOT NULL DEFAULT 0, quantity_label TEXT NOT NULL DEFAULT '', serial_code TEXT NOT NULL DEFAULT '',
		has_chestny_znak BOOLEAN NOT NULL DEFAULT FALSE, added_at_unix BIGINT NOT NULL, sealed_expires_at_unix BIGINT NOT NULL,
		is_opened BOOLEAN NOT NULL DEFAULT FALSE, opened_at_unix BIGINT NOT NULL DEFAULT 0,
		after_open_hours INTEGER NOT NULL DEFAULT 0, effective_expires_at_unix BIGINT NOT NULL,
		status INTEGER NOT NULL DEFAULT 1, closed_at_unix BIGINT NOT NULL DEFAULT 0, updated_at_unix BIGINT NOT NULL
	)`,
	`CREATE INDEX IF NOT EXISTS idx_units_status_zone ON inventory_units(status, storage_zone)`,
	`CREATE INDEX IF NOT EXISTS idx_units_product_status ON inventory_units(product_id, status)`,
	`CREATE INDEX IF NOT EXISTS idx_units_updated_at ON inventory_units(updated_at_unix)`,
	`CREATE TABLE IF NOT EXISTS shopping_lists (
		id TEXT PRIMARY KEY, title TEXT NOT NULL, share_token TEXT UNIQUE, share_editable BOOLEAN NOT NULL DEFAULT FALSE,
		reminder_days_mask INTEGER NOT NULL DEFAULT 0, reminder_time TEXT NOT NULL DEFAULT '', updated_at_unix BIGINT NOT NULL
	)`,
	`CREATE TABLE IF NOT EXISTS shopping_list_items (
		id TEXT PRIMARY KEY, list_id TEXT NOT NULL REFERENCES shopping_lists(id) ON DELETE CASCADE,
		title TEXT NOT NULL, quantity_label TEXT NOT NULL DEFAULT '', is_checked BOOLEAN NOT NULL DEFAULT FALSE,
		sort_order INTEGER NOT NULL DEFAULT 0, updated_at_unix BIGINT NOT NULL
	)`,
	`CREATE INDEX IF NOT EXISTS idx_shopping_items_list ON shopping_list_items(list_id, sort_order)`,
}

func nullableString(s string) sql.NullString {
	if s == "" {
		return sql.NullString{}
	}
	return sql.NullString{String: s, Valid: true}
}
