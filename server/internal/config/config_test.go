package config

import (
	"os"
	"path/filepath"
	"testing"

	"github.com/oxwald/oxwaldfood/server/internal/auth"
)

func TestLoad_ProductionFailFast(t *testing.T) {
	t.Setenv("APP_ENV", "production")
	t.Setenv("DATABASE_URL", "")
	t.Setenv("OWNER_PASSWORD", "")
	t.Setenv("OWNER_PASSWORD_HASH", "")
	t.Setenv("DATA_DIR", t.TempDir())

	if _, err := Load(); err == nil {
		t.Fatal("expected error when DATABASE_URL is missing")
	}

	t.Setenv("DATABASE_URL", "postgres://oxwaldfood:pass@postgres:5432/oxwaldfood?sslmode=disable")
	if _, err := Load(); err == nil {
		t.Fatal("expected error when neither OWNER_PASSWORD nor OWNER_PASSWORD_HASH is set in production")
	}

	t.Setenv("OWNER_PASSWORD", "prod-secret")
	t.Setenv("JWT_SECRET", "0123456789abcdef0123456789abcdef")
	cfg, err := Load()
	if err != nil {
		t.Fatalf("expected valid production config, got %v", err)
	}
	if !auth.VerifyPassword("prod-secret", cfg.OwnerPasswordHash) {
		t.Fatal("expected hashed OWNER_PASSWORD to verify")
	}
	if cfg.ListenAddr != ":8080" || cfg.PublicBaseURL != "https://oxwald.ru/food" {
		t.Fatalf("unexpected defaults: %+v", cfg)
	}
}

func TestLoad_DevPersistsJWTSecret(t *testing.T) {
	dir := t.TempDir()
	t.Setenv("APP_ENV", "dev")
	t.Setenv("DATABASE_URL", "postgres://oxwaldfood:pass@localhost:5432/oxwaldfood?sslmode=disable")
	t.Setenv("DATA_DIR", dir)
	t.Setenv("OWNER_PASSWORD", "")
	t.Setenv("OWNER_PASSWORD_HASH", "")
	t.Setenv("JWT_SECRET", "")

	cfg1, err := Load()
	if err != nil {
		t.Fatalf("first dev load failed: %v", err)
	}
	if _, err := os.Stat(filepath.Join(dir, ".jwt_secret")); err != nil {
		t.Fatalf("expected persisted .jwt_secret in dev: %v", err)
	}

	cfg2, err := Load()
	if err != nil {
		t.Fatalf("second dev load failed: %v", err)
	}
	if string(cfg1.JWTSecret) != string(cfg2.JWTSecret) {
		t.Fatal("expected persisted dev JWT secret to match across loads")
	}
}
