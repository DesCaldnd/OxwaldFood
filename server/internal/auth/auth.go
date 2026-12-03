package auth

import (
	"context"
	"crypto/rand"
	"crypto/sha256"
	"crypto/subtle"
	"encoding/base64"
	"encoding/hex"
	"errors"
	"fmt"
	"math/big"
	"net"
	"strconv"
	"strings"
	"sync"
	"time"

	"github.com/golang-jwt/jwt/v5"
	"github.com/oxwald/oxwaldfood/server/internal/store"
	"golang.org/x/crypto/argon2"
	"google.golang.org/grpc"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/metadata"
	"google.golang.org/grpc/peer"
	"google.golang.org/grpc/status"
)

const (
	AccessTokenTTL  = 15 * time.Minute
	RefreshTokenTTL = 180 * 24 * time.Hour
	PairingCodeTTL  = 120 * time.Second

	argonTime    uint32 = 2
	argonMemory  uint32 = 64 * 1024 // 64 MiB
	argonThreads uint8  = 2
	argonKeyLen  uint32 = 32
	argonSaltLen        = 16

	rateLimitMaxAttempts = 5
	rateLimitWindow      = 15 * time.Minute
)

var (
	ErrInvalidHashFormat = errors.New("invalid argon2id hash format")
	ErrInvalidToken      = errors.New("invalid or expired token")
)

// HashPassword encodes a plaintext password using Argon2id PHC string format.
func HashPassword(password string) (string, error) {
	salt := make([]byte, argonSaltLen)
	if _, err := rand.Read(salt); err != nil {
		return "", fmt.Errorf("generate salt: %w", err)
	}
	hash := argon2.IDKey([]byte(password), salt, argonTime, argonMemory, argonThreads, argonKeyLen)
	b64Salt := base64.RawStdEncoding.EncodeToString(salt)
	b64Hash := base64.RawStdEncoding.EncodeToString(hash)
	return fmt.Sprintf("$argon2id$v=%d$m=%d,t=%d,p=%d$%s$%s",
		argon2.Version, argonMemory, argonTime, argonThreads, b64Salt, b64Hash), nil
}

// ValidateArgon2Hash checks that encodedHash is a valid PHC-formatted Argon2id string.
func ValidateArgon2Hash(encodedHash string) error {
	_, _, _, _, _, err := parseArgon2Hash(encodedHash)
	return err
}

// VerifyPassword compares a plaintext password against a PHC-formatted Argon2id hash in constant time.
func VerifyPassword(password, encodedHash string) bool {
	memory, iterations, threads, salt, expectedHash, err := parseArgon2Hash(encodedHash)
	if err != nil {
		return false
	}
	computed := argon2.IDKey([]byte(password), salt, iterations, memory, threads, uint32(len(expectedHash)))
	return subtle.ConstantTimeCompare(computed, expectedHash) == 1
}

func parseArgon2Hash(encoded string) (memory, iterations uint32, threads uint8, salt, hash []byte, err error) {
	parts := strings.Split(encoded, "$")
	if len(parts) != 6 || parts[1] != "argon2id" {
		return 0, 0, 0, nil, nil, ErrInvalidHashFormat
	}
	if !strings.HasPrefix(parts[2], "v=") {
		return 0, 0, 0, nil, nil, ErrInvalidHashFormat
	}
	ver, err := strconv.Atoi(strings.TrimPrefix(parts[2], "v="))
	if err != nil || ver != argon2.Version {
		return 0, 0, 0, nil, nil, ErrInvalidHashFormat
	}
	var m, t, p uint64
	for _, kv := range strings.Split(parts[3], ",") {
		pair := strings.SplitN(kv, "=", 2)
		if len(pair) != 2 {
			return 0, 0, 0, nil, nil, ErrInvalidHashFormat
		}
		v, err := strconv.ParseUint(pair[1], 10, 32)
		if err != nil {
			return 0, 0, 0, nil, nil, ErrInvalidHashFormat
		}
		switch pair[0] {
		case "m":
			m = v
		case "t":
			t = v
		case "p":
			p = v
		default:
			return 0, 0, 0, nil, nil, ErrInvalidHashFormat
		}
	}
	if m == 0 || t == 0 || p == 0 {
		return 0, 0, 0, nil, nil, ErrInvalidHashFormat
	}
	salt, err = base64.RawStdEncoding.DecodeString(parts[4])
	if err != nil || len(salt) == 0 {
		return 0, 0, 0, nil, nil, ErrInvalidHashFormat
	}
	hash, err = base64.RawStdEncoding.DecodeString(parts[5])
	if err != nil || len(hash) == 0 {
		return 0, 0, 0, nil, nil, ErrInvalidHashFormat
	}
	return uint32(m), uint32(t), uint8(p), salt, hash, nil
}

// SHA256Hex returns the lowercase hex-encoded SHA-256 digest of s.
func SHA256Hex(s string) string {
	sum := sha256.Sum256([]byte(s))
	return hex.EncodeToString(sum[:])
}

// GenerateRefreshToken creates a cryptographically random 32-byte URL-safe token.
func GenerateRefreshToken() (string, error) {
	b := make([]byte, 32)
	if _, err := rand.Read(b); err != nil {
		return "", err
	}
	return base64.RawURLEncoding.EncodeToString(b), nil
}

const pairingAlphabet = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"

// GeneratePairingCode creates an 8-character uppercase alphanumeric one-time pairing code.
func GeneratePairingCode() (string, error) {
	var sb strings.Builder
	sb.Grow(8)
	maxIdx := big.NewInt(int64(len(pairingAlphabet)))
	for i := 0; i < 8; i++ {
		n, err := rand.Int(rand.Reader, maxIdx)
		if err != nil {
			return "", err
		}
		sb.WriteByte(pairingAlphabet[n.Int64()])
	}
	return sb.String(), nil
}

// GenerateShareToken creates a 24-character URL-safe token (18 random bytes) for shopping list sharing.
func GenerateShareToken() (string, error) {
	b := make([]byte, 18)
	if _, err := rand.Read(b); err != nil {
		return "", err
	}
	return base64.RawURLEncoding.EncodeToString(b), nil
}

// Manager handles owner password verification, JWT issuance/validation, and per-IP auth rate limiting.
type Manager struct {
	ownerPasswordHash string
	jwtSecret         []byte
	store             *store.Store
	rateLimiter       *RateLimiter
	nowFunc           func() time.Time
}

func NewManager(st *store.Store, ownerPasswordHash string, jwtSecret []byte) *Manager {
	secretCopy := make([]byte, len(jwtSecret))
	copy(secretCopy, jwtSecret)
	return &Manager{
		ownerPasswordHash: ownerPasswordHash,
		jwtSecret:         secretCopy,
		store:             st,
		rateLimiter:       NewRateLimiter(rateLimitMaxAttempts, rateLimitWindow),
		nowFunc:           time.Now,
	}
}

func (m *Manager) Now() time.Time {
	return m.nowFunc()
}

func (m *Manager) VerifyOwnerPassword(password string) bool {
	return VerifyPassword(password, m.ownerPasswordHash)
}

func (m *Manager) AllowAuthAttempt(ip string) bool {
	return m.rateLimiter.Allow(ip, m.nowFunc())
}

func (m *Manager) RecordAuthFailure(ip string) {
	m.rateLimiter.RecordFailure(ip, m.nowFunc())
}

func (m *Manager) ResetAuthFailures(ip string) {
	m.rateLimiter.Reset(ip)
}

type accessClaims struct {
	jwt.RegisteredClaims
}

// IssueAccessToken creates a signed HS256 JWT for the given deviceID valid for 15 minutes.
func (m *Manager) IssueAccessToken(deviceID string) (string, int64, error) {
	now := m.nowFunc()
	exp := now.Add(AccessTokenTTL)
	claims := accessClaims{
		RegisteredClaims: jwt.RegisteredClaims{
			Issuer:    "oxwaldfood",
			Subject:   deviceID,
			IssuedAt:  jwt.NewNumericDate(now),
			ExpiresAt: jwt.NewNumericDate(exp),
		},
	}
	tok := jwt.NewWithClaims(jwt.SigningMethodHS256, claims)
	signed, err := tok.SignedString(m.jwtSecret)
	if err != nil {
		return "", 0, err
	}
	return signed, exp.Unix(), nil
}

// ParseAccessToken verifies the JWT signature and expiry and returns the deviceID (subject).
func (m *Manager) ParseAccessToken(tokenStr string) (string, error) {
	claims := &accessClaims{}
	parsed, err := jwt.ParseWithClaims(tokenStr, claims, func(t *jwt.Token) (any, error) {
		if _, ok := t.Method.(*jwt.SigningMethodHMAC); !ok || t.Method.Alg() != jwt.SigningMethodHS256.Alg() {
			return nil, fmt.Errorf("unexpected signing method: %v", t.Header["alg"])
		}
		return m.jwtSecret, nil
	}, jwt.WithTimeFunc(m.nowFunc), jwt.WithIssuer("oxwaldfood"))
	if err != nil || !parsed.Valid || claims.Subject == "" {
		return "", ErrInvalidToken
	}
	return claims.Subject, nil
}

// ============================================================================
// Context & gRPC Unary Interceptor
// ============================================================================

type ctxKey string

const deviceIDKey ctxKey = "oxwaldfood_device_id"

func ContextWithDeviceID(ctx context.Context, deviceID string) context.Context {
	return context.WithValue(ctx, deviceIDKey, deviceID)
}

func DeviceIDFromContext(ctx context.Context) (string, bool) {
	v, ok := ctx.Value(deviceIDKey).(string)
	return v, ok && v != ""
}

var unauthenticatedMethods = map[string]bool{
	"/oxwaldfood.v1.AuthService/LoginWithPassword":      true,
	"/oxwaldfood.v1.AuthService/PairDevice":             true,
	"/oxwaldfood.v1.AuthService/RefreshToken":           true,
	"/food/oxwaldfood.v1.AuthService/LoginWithPassword": true,
	"/food/oxwaldfood.v1.AuthService/PairDevice":        true,
	"/food/oxwaldfood.v1.AuthService/RefreshToken":      true,
}

// UnaryInterceptor enforces Bearer JWT authentication on all non-public RPCs
// and verifies that the device has not been revoked.
func (m *Manager) UnaryInterceptor() grpc.UnaryServerInterceptor {
	return func(ctx context.Context, req any, info *grpc.UnaryServerInfo, handler grpc.UnaryHandler) (any, error) {
		if unauthenticatedMethods[info.FullMethod] {
			return handler(ctx, req)
		}

		md, ok := metadata.FromIncomingContext(ctx)
		if !ok {
			return nil, status.Error(codes.Unauthenticated, "missing authorization metadata")
		}
		vals := md.Get("authorization")
		if len(vals) == 0 {
			return nil, status.Error(codes.Unauthenticated, "missing authorization token")
		}
		rawAuth := strings.TrimSpace(vals[0])
		if len(rawAuth) < 8 || !strings.EqualFold(rawAuth[:7], "Bearer ") {
			return nil, status.Error(codes.Unauthenticated, "invalid authorization scheme")
		}
		tokenStr := strings.TrimSpace(rawAuth[7:])
		deviceID, err := m.ParseAccessToken(tokenStr)
		if err != nil {
			return nil, status.Error(codes.Unauthenticated, "invalid or expired access token")
		}

		// Verify device is still active (revocation takes effect immediately).
		if _, err := m.store.GetActiveDeviceByID(ctx, deviceID); err != nil {
			return nil, status.Error(codes.Unauthenticated, "device has been revoked")
		}

		// Best-effort touch last_seen_at.
		_ = m.store.TouchDeviceLastSeen(ctx, deviceID, m.nowFunc().Unix())

		return handler(ContextWithDeviceID(ctx, deviceID), req)
	}
}

// ExtractClientIP extracts the client IP from X-Forwarded-For / X-Real-IP metadata or gRPC peer address.
func ExtractClientIP(ctx context.Context) string {
	if md, ok := metadata.FromIncomingContext(ctx); ok {
		if xff := md.Get("x-forwarded-for"); len(xff) > 0 {
			first := strings.TrimSpace(strings.Split(xff[0], ",")[0])
			if first != "" {
				return first
			}
		}
		if xri := md.Get("x-real-ip"); len(xri) > 0 {
			ip := strings.TrimSpace(xri[0])
			if ip != "" {
				return ip
			}
		}
	}
	if p, ok := peer.FromContext(ctx); ok && p.Addr != nil {
		host, _, err := net.SplitHostPort(p.Addr.String())
		if err == nil && host != "" {
			return host
		}
		return p.Addr.String()
	}
	return "unknown"
}

// ============================================================================
// Per-IP Sliding-Window Rate Limiter (5 failed attempts / 15 min)
// ============================================================================

type RateLimiter struct {
	mu          sync.Mutex
	maxAttempts int
	window      time.Duration
	failures    map[string][]time.Time
}

func NewRateLimiter(maxAttempts int, window time.Duration) *RateLimiter {
	return &RateLimiter{
		maxAttempts: maxAttempts,
		window:      window,
		failures:    make(map[string][]time.Time),
	}
}

func (rl *RateLimiter) pruneLocked(ip string, now time.Time) []time.Time {
	cutoff := now.Add(-rl.window)
	list := rl.failures[ip]
	kept := list[:0]
	for _, ts := range list {
		if ts.After(cutoff) {
			kept = append(kept, ts)
		}
	}
	if len(kept) == 0 {
		delete(rl.failures, ip)
		return nil
	}
	rl.failures[ip] = kept
	return kept
}

func (rl *RateLimiter) Allow(ip string, now time.Time) bool {
	rl.mu.Lock()
	defer rl.mu.Unlock()
	kept := rl.pruneLocked(ip, now)
	return len(kept) < rl.maxAttempts
}

func (rl *RateLimiter) RecordFailure(ip string, now time.Time) {
	rl.mu.Lock()
	defer rl.mu.Unlock()
	kept := rl.pruneLocked(ip, now)
	rl.failures[ip] = append(kept, now)
}

func (rl *RateLimiter) Reset(ip string) {
	rl.mu.Lock()
	defer rl.mu.Unlock()
	delete(rl.failures, ip)
}
