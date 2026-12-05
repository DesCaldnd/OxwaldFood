package auth_test

import (
	"context"
	"testing"
	"time"

	oxauth "github.com/DesCaldnd/OxwaldApi/go/auth"
	idv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/id/v1"
	oxtesting "github.com/DesCaldnd/OxwaldApi/go/testing"
	"google.golang.org/grpc"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/metadata"
	"google.golang.org/grpc/status"
)

const foodMethod = "/oxwaldfood.v1.InventoryService/ListUnits"

func token(t *testing.T, fake *oxtesting.FakeJWKS, aud, iss, tier string, exp time.Time) string {
	t.Helper()
	raw, err := fake.SignTokenWithClaims(map[string]any{
		"sub": "user-a", "did": "device-a", "sid": "session-a",
		"aud": aud, "iss": iss, "app_tier": tier,
		"iat": time.Now().Add(-time.Minute).Unix(), "exp": exp.Unix(),
	})
	if err != nil {
		t.Fatal(err)
	}
	return raw
}

func TestFoodJWTJWKSAndRevocation(t *testing.T) {
	fake := oxtesting.NewFakeJWKS()
	defer fake.Close()
	keys := oxauth.NewJWKSProvider(fake.URL(), oxauth.WithRefreshInterval(0))
	if err := keys.Start(context.Background()); err != nil {
		t.Fatal(err)
	}
	defer keys.Close()
	revocations := oxauth.NewRevocationCache()
	verifier := oxauth.NewVerifier(keys, oxauth.WithIssuer("https://oxwald.ru/pass"),
		oxauth.WithAudience("oxwald.food"), oxauth.WithRevocationCache(revocations))
	interceptor := oxauth.UnaryServerInterceptor(verifier, oxauth.RequireTier(oxauth.TierEcosystem))
	called := false
	handler := func(ctx context.Context, _ any) (any, error) {
		called = true
		p, ok := oxauth.FromContext(ctx)
		if !ok || p.UserID != "user-a" {
			t.Fatal("missing verified AuthPrincipal")
		}
		return "ok", nil
	}
	invoke := func(raw string) error {
		called = false
		ctx := metadata.NewIncomingContext(context.Background(), metadata.Pairs("authorization", "Bearer "+raw))
		_, err := interceptor(ctx, nil, &grpc.UnaryServerInfo{FullMethod: foodMethod}, handler)
		return err
	}

	valid := token(t, fake, "oxwald.food", fake.Issuer(), "ECOSYSTEM", time.Now().Add(time.Hour))
	if err := invoke(valid); err != nil || !called {
		t.Fatalf("valid token rejected: %v", err)
	}
	for _, tc := range []struct {
		name, aud, iss, tier string
		exp                  time.Time
		want                 codes.Code
	}{
		{"wrong audience", "other.app", fake.Issuer(), "ECOSYSTEM", time.Now().Add(time.Hour), codes.Unauthenticated},
		{"wrong issuer", "oxwald.food", "https://attacker.invalid", "ECOSYSTEM", time.Now().Add(time.Hour), codes.Unauthenticated},
		{"external tier", "oxwald.food", fake.Issuer(), "EXTERNAL", time.Now().Add(time.Hour), codes.PermissionDenied},
		{"expired", "oxwald.food", fake.Issuer(), "ECOSYSTEM", time.Now().Add(-time.Hour), codes.Unauthenticated},
	} {
		t.Run(tc.name, func(t *testing.T) {
			if err := invoke(token(t, fake, tc.aud, tc.iss, tc.tier, tc.exp)); status.Code(err) != tc.want || called {
				t.Fatalf("got %v called=%v want=%s", err, called, tc.want)
			}
		})
	}
	_, err := interceptor(context.Background(), nil, &grpc.UnaryServerInfo{FullMethod: foodMethod}, handler)
	if status.Code(err) != codes.Unauthenticated {
		t.Fatalf("missing token: %v", err)
	}

	revocations.ApplyEvent(&idv1.RevocationEvent{Kind: idv1.RevocationKind_REVOCATION_KIND_USER, UserId: "user-a"})
	if err := invoke(valid); status.Code(err) != codes.Unauthenticated || called {
		t.Fatalf("explicit user revocation was not enforced: %v", err)
	}
}

func TestJWKSRotationAndUnknownKey(t *testing.T) {
	fake := oxtesting.NewFakeJWKS()
	defer fake.Close()
	keys := oxauth.NewJWKSProvider(fake.URL(), oxauth.WithRefreshInterval(0), oxauth.WithMinRefreshCooldown(0))
	if err := keys.Start(context.Background()); err != nil {
		t.Fatal(err)
	}
	defer keys.Close()
	verifier := oxauth.NewVerifier(keys, oxauth.WithAudience("oxwald.food"))
	oldToken := token(t, fake, "oxwald.food", fake.Issuer(), "ECOSYSTEM", time.Now().Add(time.Hour))
	fake.RotateKey()
	newToken := token(t, fake, "oxwald.food", fake.Issuer(), "ECOSYSTEM", time.Now().Add(time.Hour))
	if _, err := verifier.Verify(context.Background(), newToken); err != nil {
		t.Fatalf("unknown kid did not refresh JWKS: %v", err)
	}
	if _, err := verifier.Verify(context.Background(), oldToken); err != nil {
		t.Fatalf("published old key must remain valid: %v", err)
	}
}
