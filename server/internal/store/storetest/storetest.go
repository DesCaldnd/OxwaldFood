package storetest

import (
	"context"
	"database/sql"
	"os"
	"testing"
	"time"

	"github.com/oxwald/oxwaldfood/server/internal/store"
	_ "modernc.org/sqlite"
)

// Open returns an initialized, seeded *store.Store for tests.
// If TEST_DATABASE_URL is set, it connects to PostgreSQL, resets test data,
// and re-runs migrations and seed. Otherwise it uses an in-memory SQLite DB
// so `go test -race ./...` works without any external database daemon.
func Open(t *testing.T) *store.Store {
	t.Helper()
	ctx := context.Background()

	if pgURL := os.Getenv("TEST_DATABASE_URL"); pgURL != "" {
		s, err := store.OpenPostgres(ctx, pgURL, 15*time.Second)
		if err != nil {
			t.Fatalf("open test postgres: %v", err)
		}
		// Clean mutable tables between test cases so each test starts cleanly.
		resetStmts := []string{
			`DELETE FROM inventory_units`,
			`DELETE FROM shopping_list_items`,
			`DELETE FROM shopping_lists`,
			`DELETE FROM store_weighted_codes`,
			`DELETE FROM pairing_codes`,
			`DELETE FROM devices`,
			`DELETE FROM products_catalog WHERE source <> 'seed'`,
		}
		for _, stmt := range resetStmts {
			if _, err := s.DB().ExecContext(ctx, stmt); err != nil {
				_ = s.Close()
				t.Fatalf("reset test postgres (%s): %v", stmt, err)
			}
		}
		if err := s.Seed(ctx); err != nil {
			_ = s.Close()
			t.Fatalf("re-seed test postgres: %v", err)
		}
		t.Cleanup(func() { _ = s.Close() })
		return s
	}

	db, err := sql.Open("sqlite", ":memory:")
	if err != nil {
		t.Fatalf("open in-memory sqlite: %v", err)
	}
	db.SetMaxOpenConns(1)
	if _, err := db.ExecContext(ctx, `PRAGMA foreign_keys = ON; PRAGMA busy_timeout = 5000;`); err != nil {
		_ = db.Close()
		t.Fatalf("configure sqlite pragmas: %v", err)
	}

	s, err := store.NewWithDB(ctx, db, false)
	if err != nil {
		_ = db.Close()
		t.Fatalf("init test store: %v", err)
	}
	t.Cleanup(func() { _ = s.Close() })
	return s
}
