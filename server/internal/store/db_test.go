package store

import (
	"context"
	"database/sql"
	"testing"

	_ "modernc.org/sqlite"
)

func TestFreshMigrationAndUpgradeIsolation(t *testing.T) {
	ctx := context.Background()
	db, err := sql.Open("sqlite", ":memory:")
	if err != nil {
		t.Fatal(err)
	}
	db.SetMaxOpenConns(1)
	defer db.Close()
	if _, err := db.ExecContext(ctx, `PRAGMA foreign_keys=ON`); err != nil {
		t.Fatal(err)
	}
	st, err := NewWithDB(ctx, db, false)
	if err != nil {
		t.Fatalf("fresh migration: %v", err)
	}
	var versions int
	if err := db.QueryRowContext(ctx, `SELECT COUNT(*) FROM schema_migrations`).Scan(&versions); err != nil || versions != 2 {
		t.Fatalf("versions=%d err=%v", versions, err)
	}
	if err := st.Migrate(ctx); err != nil {
		t.Fatalf("idempotent migration: %v", err)
	}
	var authTables int
	if err := db.QueryRowContext(ctx, `SELECT COUNT(*) FROM sqlite_master WHERE type='table' AND name IN ('devices','pairing_codes')`).Scan(&authTables); err != nil || authTables != 0 {
		t.Fatalf("legacy auth tables remain: %d err=%v", authTables, err)
	}
}

func TestUpgradeBackfillsInaccessibleLegacyScope(t *testing.T) {
	ctx := context.Background()
	db, err := sql.Open("sqlite", ":memory:")
	if err != nil {
		t.Fatal(err)
	}
	db.SetMaxOpenConns(1)
	defer db.Close()
	if _, err := db.ExecContext(ctx, `PRAGMA foreign_keys=ON`); err != nil {
		t.Fatal(err)
	}
	for _, stmt := range legacySchemaV1 {
		if _, err := db.ExecContext(ctx, stmt); err != nil {
			t.Fatalf("legacy schema: %v", err)
		}
	}
	_, err = db.ExecContext(ctx, `INSERT INTO categories(id,slug,title_ru) VALUES ('c','c','Category');
		INSERT INTO products_catalog(id,title,category_id) VALUES ('p','Product','c');
		INSERT INTO inventory_units(id,product_id,storage_zone,added_at_unix,sealed_expires_at_unix,effective_expires_at_unix,updated_at_unix)
		VALUES ('old-unit','p',1,1,2,2,1);
		INSERT INTO shopping_lists(id,title,updated_at_unix) VALUES ('old-list','Legacy',1)`)
	if err != nil {
		t.Fatal(err)
	}
	st, err := NewWithDB(ctx, db, false)
	if err != nil {
		t.Fatalf("upgrade: %v", err)
	}
	for _, user := range []string{"alice", "legacy"} {
		units, err := st.ListInventoryUnits(ctx, Scope{Type: 1, ID: user}, 0, true)
		if err != nil {
			t.Fatal(err)
		}
		if user == "legacy" && len(units) != 1 || user != "legacy" && len(units) != 0 {
			t.Fatalf("user %s sees %d units", user, len(units))
		}
	}
	lists, err := st.ListShoppingLists(ctx, Scope{Type: 1, ID: "alice"}, "")
	if err != nil || len(lists) != 0 {
		t.Fatalf("legacy list leaked: lists=%v err=%v", lists, err)
	}
}
