package config

import (
	"crypto/rand"
	"encoding/hex"
	"errors"
	"fmt"
	"log/slog"
	"os"
	"path/filepath"
	"strconv"
	"strings"

	"github.com/oxwald/oxwaldfood/server/internal/auth"
)

type Config struct {
	ListenAddr             string
	DatabaseURL            string
	DataDir                string
	PublicBaseURL          string
	OwnerPasswordHash      string
	JWTSecret              []byte
	DisableExternalLookups bool
	IsDev                  bool
}

func (c *Config) ImagesDir() string {
	return filepath.Join(c.DataDir, "images")
}

// Load reads configuration from environment variables and validates production invariants.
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

	publicBaseURL := strings.TrimSpace(os.Getenv("PUBLIC_BASE_URL"))
	if publicBaseURL == "" {
		publicBaseURL = "https://oxwald.ru/food"
	}
	publicBaseURL = strings.TrimRight(publicBaseURL, "/")

	ownerHash := strings.TrimSpace(os.Getenv("OWNER_PASSWORD_HASH"))
	ownerPassword := os.Getenv("OWNER_PASSWORD")
	switch {
	case ownerHash != "":
		if err := auth.ValidateArgon2Hash(ownerHash); err != nil {
			return nil, fmt.Errorf("invalid OWNER_PASSWORD_HASH: %w", err)
		}
	case ownerPassword != "":
		hashed, err := auth.HashPassword(ownerPassword)
		if err != nil {
			return nil, fmt.Errorf("hash OWNER_PASSWORD: %w", err)
		}
		ownerHash = hashed
	case isDev:
		slog.Warn("neither OWNER_PASSWORD nor OWNER_PASSWORD_HASH set; using dev fallback password 'oxwald-dev'")
		hashed, err := auth.HashPassword("oxwald-dev")
		if err != nil {
			return nil, fmt.Errorf("hash dev password: %w", err)
		}
		ownerHash = hashed
	default:
		return nil, errors.New("OWNER_PASSWORD or OWNER_PASSWORD_HASH must be set in production")
	}

	jwtSecret, err := loadJWTSecret(dataDir, isDev)
	if err != nil {
		return nil, err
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
		ListenAddr:             listenAddr,
		DatabaseURL:            databaseURL,
		DataDir:                dataDir,
		PublicBaseURL:          publicBaseURL,
		OwnerPasswordHash:      ownerHash,
		JWTSecret:              jwtSecret,
		DisableExternalLookups: disableExternal,
		IsDev:                  isDev,
	}, nil
}

func loadJWTSecret(dataDir string, isDev bool) ([]byte, error) {
	if envSecret := strings.TrimSpace(os.Getenv("JWT_SECRET")); envSecret != "" {
		if len(envSecret) < 16 {
			return nil, errors.New("JWT_SECRET must be at least 16 characters")
		}
		return []byte(envSecret), nil
	}

	if isDev {
		secretPath := filepath.Join(dataDir, ".jwt_secret")
		if b, err := os.ReadFile(secretPath); err == nil {
			trimmed := strings.TrimSpace(string(b))
			if raw, decErr := hex.DecodeString(trimmed); decErr == nil && len(raw) >= 32 {
				return raw, nil
			}
		}
		secret := make([]byte, 32)
		if _, err := rand.Read(secret); err != nil {
			return nil, fmt.Errorf("generate dev jwt secret: %w", err)
		}
		if err := os.WriteFile(secretPath, []byte(hex.EncodeToString(secret)), 0o600); err != nil {
			slog.Warn("failed to persist dev jwt secret", "path", secretPath, "err", err)
		}
		return secret, nil
	}

	slog.Warn("JWT_SECRET not set; generating ephemeral 32-byte key (sessions will reset on restart)")
	secret := make([]byte, 32)
	if _, err := rand.Read(secret); err != nil {
		return nil, fmt.Errorf("generate jwt secret: %w", err)
	}
	return secret, nil
}
