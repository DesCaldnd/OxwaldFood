package auth_test

import (
	"context"
	"errors"
	"testing"
	"time"

	oxauth "github.com/DesCaldnd/OxwaldApi/go/auth"
	idv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/id/v1"
	oxtesting "github.com/DesCaldnd/OxwaldApi/go/testing"
	foodauth "github.com/oxwald/oxwaldfood/server/internal/auth"
	"google.golang.org/protobuf/types/known/timestamppb"
)

func TestPerUserRevocationWatcherRejectsTokenAndStopsDuringReconnect(t *testing.T) {
	fakeKeys := oxtesting.NewFakeJWKS()
	defer fakeKeys.Close()
	keys := oxauth.NewJWKSProvider(fakeKeys.URL(), oxauth.WithRefreshInterval(0))
	if err := keys.Start(context.Background()); err != nil {
		t.Fatal(err)
	}
	defer keys.Close()
	cache := oxauth.NewRevocationCache()
	verifier := oxauth.NewVerifier(keys, oxauth.WithAudience("oxwald.food"), oxauth.WithRevocationCache(cache))
	raw := token(t, fakeKeys, "oxwald.food", fakeKeys.Issuer(), "ECOSYSTEM", time.Now().Add(time.Hour))
	otherRaw, err := fakeKeys.SignTokenWithClaims(map[string]any{
		"sub": "user-b", "did": "device-b", "sid": "session-b",
		"aud": "oxwald.food", "iss": fakeKeys.Issuer(), "app_tier": "ECOSYSTEM",
		"iat": time.Now().Add(-time.Minute).Unix(), "exp": time.Now().Add(time.Hour).Unix(),
	})
	if err != nil {
		t.Fatal(err)
	}

	stream := oxtesting.NewFakeRevocationStream()
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()
	watcher := foodauth.NewRevocationWatcher(ctx, stream, cache, "oxwald.food",
		foodauth.WithRevocationWatchBackoff(5*time.Millisecond, 20*time.Millisecond))
	defer watcher.Close()

	watcher.Track("user-a", raw)
	watcher.Track("user-a", raw) // Same user/token must reuse the active stream.
	if err := stream.WaitConnected(ctx, 1); err != nil {
		t.Fatal(err)
	}
	if got := stream.ConnectCount(); got != 1 {
		t.Fatalf("deduplicated watcher connected %d times", got)
	}
	if _, err := verifier.Verify(context.Background(), raw); err != nil {
		t.Fatalf("new token rejected before revocation: %v", err)
	}

	// Even a malformed upstream stream cannot put another user's revocation in
	// this watcher's shared cache.
	stream.Send(&idv1.RevocationEvent{Kind: idv1.RevocationKind_REVOCATION_KIND_USER, UserId: "user-b", RevokedAt: timestamppb.Now()})
	stream.Send(&idv1.RevocationEvent{Kind: idv1.RevocationKind_REVOCATION_KIND_USER, UserId: "user-a", RevokedAt: timestamppb.Now()})
	deadline := time.Now().Add(2 * time.Second)
	for {
		_, err = verifier.Verify(context.Background(), raw)
		if errors.Is(err, oxauth.ErrRevoked) {
			break
		}
		if time.Now().After(deadline) {
			t.Fatalf("watcher event did not revoke previously valid token: %v", err)
		}
		time.Sleep(5 * time.Millisecond)
	}
	if _, err := verifier.Verify(context.Background(), otherRaw); err != nil {
		t.Fatalf("cross-user event poisoned another principal: %v", err)
	}

	stream.DropStream(nil)
	if err := stream.WaitConnected(ctx, 2); err != nil {
		t.Fatalf("watcher did not reconnect: %v", err)
	}
	// Closing while the next subscribe/backoff is being torn down must unblock
	// Recv and all sleeps rather than leaking goroutines or hanging shutdown.
	stream.DropStream(nil)
	stream.Close()
	done := make(chan struct{})
	go func() {
		watcher.Close()
		close(done)
	}()
	select {
	case <-done:
	case <-time.After(time.Second):
		t.Fatal("watcher shutdown hung during reconnect/backoff")
	}
}

func TestRevocationWatcherRefreshesChangedBearer(t *testing.T) {
	stream := oxtesting.NewFakeRevocationStream()
	cache := oxauth.NewRevocationCache()
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()
	watcher := foodauth.NewRevocationWatcher(ctx, stream, cache, "oxwald.food",
		foodauth.WithRevocationWatchBackoff(5*time.Millisecond, 20*time.Millisecond))
	defer watcher.Close()

	watcher.Track("user-a", "first-token")
	if err := stream.WaitConnected(ctx, 1); err != nil {
		t.Fatal(err)
	}
	watcher.Track("user-a", "refreshed-token")
	if err := stream.WaitConnected(ctx, 2); err != nil {
		t.Fatalf("changed bearer did not replace watcher: %v", err)
	}
	watcher.Track("user-a", "refreshed-token")
	if got := stream.ConnectCount(); got != 2 {
		t.Fatalf("same refreshed bearer spawned another stream: %d", got)
	}
}
