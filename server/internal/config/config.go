package config

import (
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"strconv"
	"strings"
	"time"

	oxauth "github.com/DesCaldnd/OxwaldApi/go/auth"
)

const (
	Issuer   = oxauth.DefaultIssuer
	Audience = "oxwald.food"
)

type Config struct {
	ListenAddr             string
	DatabaseURL            string
	DataDir                string
	PublicBaseURL          string
	PassGRPCAddr           string
	JWKSURL                string
	GroupCacheTTL          time.Duration
	DisableExternalLookups bool
	IsDev                  bool
}

func (c *Config) ImagesDir() string {
	return filepath.Join(c.DataDir, "images")
}

// Load reads configuration from environment variables. Authentication secrets
// belong to OxwaldPass; Food only needs its public JWKS and GroupsService.
func Load() (*Config, error) {
	envMode := strings.ToLower(strings.TrimSpace(os.Getenv("APP_ENV")))
	isDev := envMode == "dev" || envMode == "development"

	listenAddr := strings.TrimSpace(os.Getenv("LISTEN_ADDR"))
	if listenAddr == "" {
		listenAddr = ":8080"
	}
	databaseURL := strings.TrimSpace(os.Getenv("DATABASE_URL"))
	if databaseURL == "" {
		return nil, errors.New("DATABASE_URL environment variable is required")
	}
	dataDir := strings.TrimSpace(os.Getenv("DATA_DIR"))
	if dataDir == "" {
		dataDir = "./data"
	}
	if err := os.MkdirAll(filepath.Join(dataDir, "images"), 0o750); err != nil {
		return nil, fmt.Errorf("create images dir: %w", err)
	}
	publicBaseURL := strings.TrimRight(strings.TrimSpace(os.Getenv("PUBLIC_BASE_URL")), "/")
	if publicBaseURL == "" {
		publicBaseURL = "https://oxwald.ru/food"
	}
	passAddr := strings.TrimSpace(os.Getenv("PASS_GRPC_ADDR"))
	if passAddr == "" {
		return nil, errors.New("PASS_GRPC_ADDR environment variable is required")
	}
	jwksURL := strings.TrimSpace(os.Getenv("PASS_JWKS_URL"))
	if jwksURL == "" {
		jwksURL = oxauth.DefaultJWKSURL
	}
	groupTTL := 15 * time.Second
	if raw := strings.TrimSpace(os.Getenv("GROUP_CACHE_TTL")); raw != "" {
		parsed, err := time.ParseDuration(raw)
		if err != nil || parsed < 0 {
			return nil, fmt.Errorf("invalid GROUP_CACHE_TTL %q", raw)
		}
		groupTTL = parsed
	}
	disableExternal := false
	if raw := strings.TrimSpace(os.Getenv("DISABLE_EXTERNAL_LOOKUPS")); raw != "" {
		parsed, err := strconv.ParseBool(raw)
		if err != nil {
			return nil, fmt.Errorf("invalid DISABLE_EXTERNAL_LOOKUPS %q: %w", raw, err)
		}
		disableExternal = parsed
	}
	return &Config{
		ListenAddr: listenAddr, DatabaseURL: databaseURL, DataDir: dataDir,
		PublicBaseURL: publicBaseURL, PassGRPCAddr: passAddr, JWKSURL: jwksURL,
		GroupCacheTTL: groupTTL, DisableExternalLookups: disableExternal, IsDev: isDev,
	}, nil
}
