package config

import (
	"testing"
	"time"
)

func TestLoadPassIntegration(t *testing.T) {
	t.Setenv("APP_ENV", "production")
	t.Setenv("DATABASE_URL", "")
	t.Setenv("DATA_DIR", t.TempDir())
	if _, err := Load(); err == nil {
		t.Fatal("expected missing DATABASE_URL to fail")
	}
	t.Setenv("DATABASE_URL", "postgres://oxwaldfood:pass@postgres:5432/oxwaldfood?sslmode=disable")
	if _, err := Load(); err == nil {
		t.Fatal("expected missing PASS_GRPC_ADDR to fail")
	}
	t.Setenv("PASS_GRPC_ADDR", "oxwald-pass:8080")
	cfg, err := Load()
	if err != nil {
		t.Fatal(err)
	}
	if cfg.JWKSURL != "https://oxwald.ru/pass/.well-known/jwks.json" || Issuer != "https://oxwald.ru/pass" || Audience != "oxwald.food" {
		t.Fatalf("unexpected identity config: %+v", cfg)
	}
	if cfg.GroupCacheTTL != 15*time.Second || cfg.PublicBaseURL != "https://oxwald.ru/food" {
		t.Fatalf("unexpected defaults: %+v", cfg)
	}
}

func TestLoadRejectsInvalidCacheTTL(t *testing.T) {
	t.Setenv("DATABASE_URL", "postgres://localhost/test")
	t.Setenv("PASS_GRPC_ADDR", "localhost:8080")
	t.Setenv("DATA_DIR", t.TempDir())
	t.Setenv("GROUP_CACHE_TTL", "-1s")
	if _, err := Load(); err == nil {
		t.Fatal("negative cache TTL must fail")
	}
	t.Setenv("GROUP_CACHE_TTL", "0")
	cfg, err := Load()
	if err != nil || cfg.GroupCacheTTL != 0 {
		t.Fatalf("zero must disable membership cache: cfg=%+v err=%v", cfg, err)
	}
}
