package auth

import (
	"context"
	"testing"
	"time"

	"github.com/oxwald/oxwaldfood/server/internal/store"
	"github.com/oxwald/oxwaldfood/server/internal/store/storetest"
	"google.golang.org/grpc"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/metadata"
	"google.golang.org/grpc/status"
)

func TestArgon2idHashAndVerify(t *testing.T) {
	hash, err := HashPassword("super-secret-pass-123")
	if err != nil {
		t.Fatalf("hash failed: %v", err)
	}
	if err := ValidateArgon2Hash(hash); err != nil {
		t.Fatalf("validate failed: %v", err)
	}
	if !VerifyPassword("super-secret-pass-123", hash) {
		t.Fatal("expected valid password to verify")
	}
	if VerifyPassword("wrong-password", hash) {
		t.Fatal("expected wrong password to fail verification")
	}
}

func TestRateLimiter(t *testing.T) {
	rl := NewRateLimiter(5, 15*time.Minute)
	base := time.Date(2026, 12, 3, 12, 0, 0, 0, time.UTC)

	for i := 0; i < 5; i++ {
		if !rl.Allow("1.2.3.4", base.Add(time.Duration(i)*time.Second)) {
			t.Fatalf("expected attempt %d to be allowed", i+1)
		}
		rl.RecordFailure("1.2.3.4", base.Add(time.Duration(i)*time.Second))
	}

	if rl.Allow("1.2.3.4", base.Add(5*time.Minute)) {
		t.Fatal("expected 6th attempt within 15m window to be blocked")
	}
	// Different IP is unaffected
	if !rl.Allow("5.6.7.8", base.Add(5*time.Minute)) {
		t.Fatal("expected other IP to be allowed")
	}
	// After 15m window expires, allowed again
	if !rl.Allow("1.2.3.4", base.Add(16*time.Minute)) {
		t.Fatal("expected attempt after window to be allowed")
	}
}

func TestUnaryInterceptor(t *testing.T) {
	st := storetest.Open(t)
	hash, _ := HashPassword("pass")
	mgr := NewManager(st, hash, []byte("0123456789abcdef0123456789abcdef"))
	interceptor := mgr.UnaryInterceptor()

	okHandler := func(ctx context.Context, req any) (any, error) {
		id, _ := DeviceIDFromContext(ctx)
		return id, nil
	}

	// Unauthenticated methods (with and without /food prefix) must pass
	for _, m := range []string{
		"/oxwaldfood.v1.AuthService/LoginWithPassword",
		"/food/oxwaldfood.v1.AuthService/LoginWithPassword",
		"/oxwaldfood.v1.AuthService/PairDevice",
		"/food/oxwaldfood.v1.AuthService/RefreshToken",
	} {
		if _, err := interceptor(context.Background(), nil, &grpc.UnaryServerInfo{FullMethod: m}, okHandler); err != nil {
			t.Fatalf("expected public method %s to pass, got %v", m, err)
		}
	}

	// Protected method without token fails with Unauthenticated
	_, err := interceptor(context.Background(), nil, &grpc.UnaryServerInfo{FullMethod: "/oxwaldfood.v1.InventoryService/ListUnits"}, okHandler)
	if status.Code(err) != codes.Unauthenticated {
		t.Fatalf("expected Unauthenticated, got %v", err)
	}

	// Create active device & valid token
	now := time.Now()
	devID := "dev-test-1"
	if err := st.CreateDevice(context.Background(), store.Device{
		ID:               devID,
		Name:             "Pixel",
		RefreshTokenHash: SHA256Hex("refresh-1"),
		CreatedAtUnix:    now.Unix(),
		LastSeenAtUnix:   now.Unix(),
		ExpiresAtUnix:    now.Add(24 * time.Hour).Unix(),
	}); err != nil {
		t.Fatalf("create device: %v", err)
	}

	tok, _, err := mgr.IssueAccessToken(devID)
	if err != nil {
		t.Fatalf("issue token: %v", err)
	}
	authedCtx := metadata.NewIncomingContext(context.Background(), metadata.Pairs("authorization", "Bearer "+tok))
	res, err := interceptor(authedCtx, nil, &grpc.UnaryServerInfo{FullMethod: "/oxwaldfood.v1.InventoryService/ListUnits"}, okHandler)
	if err != nil {
		t.Fatalf("expected authed call to succeed, got %v", err)
	}
	if res.(string) != devID {
		t.Fatalf("expected deviceID %q in context, got %q", devID, res)
	}

	// Revoke device -> token must immediately be rejected
	if err := st.RevokeDevice(context.Background(), devID, now.Unix()); err != nil {
		t.Fatalf("revoke device: %v", err)
	}
	_, err = interceptor(authedCtx, nil, &grpc.UnaryServerInfo{FullMethod: "/oxwaldfood.v1.InventoryService/ListUnits"}, okHandler)
	if status.Code(err) != codes.Unauthenticated {
		t.Fatalf("expected Unauthenticated after revocation, got %v", err)
	}
}
