package auth

import (
	"context"
	"crypto/sha256"
	"strings"
	"sync"
	"time"

	oxauth "github.com/DesCaldnd/OxwaldApi/go/auth"
	idv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/id/v1"
	"google.golang.org/grpc"
	"google.golang.org/grpc/metadata"
)

const DefaultRevocationWatchIdleTTL = 15 * time.Minute

type RevocationWatcherOption func(*RevocationWatcher)

func WithRevocationWatchIdleTTL(ttl time.Duration) RevocationWatcherOption {
	return func(w *RevocationWatcher) {
		if ttl > 0 {
			w.idleTTL = ttl
		}
	}
}

func WithRevocationWatchBackoff(initial, max time.Duration) RevocationWatcherOption {
	return func(w *RevocationWatcher) {
		w.watchOptions = append(w.watchOptions, oxauth.WithWatchBackoff(initial, max))
	}
}

type revocationWatch struct {
	tokenHash [sha256.Size]byte
	lastSeen  time.Time
	cancel    context.CancelFunc
}

// RevocationWatcher maintains at most one authenticated Pass stream per active
// user. Pass scopes each stream to the bearer principal; no service-wide or
// owner stream is assumed to deliver other users' events.
type RevocationWatcher struct {
	client       idv1.AuthServiceClient
	cache        *oxauth.RevocationCache
	appID        string
	idleTTL      time.Duration
	watchOptions []oxauth.WatchOption

	ctx    context.Context
	cancel context.CancelFunc
	mu     sync.Mutex
	users  map[string]*revocationWatch
	closed bool
	wg     sync.WaitGroup
}

func NewRevocationWatcher(parent context.Context, client idv1.AuthServiceClient, cache *oxauth.RevocationCache, appID string, opts ...RevocationWatcherOption) *RevocationWatcher {
	ctx, cancel := context.WithCancel(parent)
	w := &RevocationWatcher{
		client: client, cache: cache, appID: appID, idleTTL: DefaultRevocationWatchIdleTTL,
		ctx: ctx, cancel: cancel, users: make(map[string]*revocationWatch),
	}
	for _, opt := range opts {
		if opt != nil {
			opt(w)
		}
	}
	w.wg.Add(1)
	go w.reapIdle()
	return w
}

// Track records authenticated activity. Repeating a request with the same token
// only refreshes the idle deadline; a refreshed token replaces that user's old
// stream. Raw request contexts are deliberately not inherited by the stream.
func (w *RevocationWatcher) Track(userID, rawBearer string) {
	userID = strings.TrimSpace(userID)
	rawBearer = strings.TrimSpace(rawBearer)
	if w == nil || userID == "" || rawBearer == "" {
		return
	}
	hash := sha256.Sum256([]byte(rawBearer))
	now := time.Now()

	w.mu.Lock()
	if w.closed || w.ctx.Err() != nil {
		w.mu.Unlock()
		return
	}
	if current := w.users[userID]; current != nil && current.tokenHash == hash {
		current.lastSeen = now
		w.mu.Unlock()
		return
	}
	if current := w.users[userID]; current != nil {
		current.cancel()
	}
	watchCtx, cancel := context.WithCancel(w.ctx)
	entry := &revocationWatch{tokenHash: hash, lastSeen: now, cancel: cancel}
	w.users[userID] = entry
	w.wg.Add(1)
	w.mu.Unlock()

	go w.run(watchCtx, userID, rawBearer, entry)
}

func (w *RevocationWatcher) run(ctx context.Context, userID, rawBearer string, entry *revocationWatch) {
	defer w.wg.Done()
	ctx = metadata.AppendToOutgoingContext(ctx, "authorization", "Bearer "+rawBearer)
	client := &userRevocationClient{AuthServiceClient: w.client, userID: userID}
	opts := append([]oxauth.WatchOption{oxauth.WithWatchAppID(w.appID)}, w.watchOptions...)
	_ = w.cache.WatchRevocations(ctx, client, opts...)

	w.mu.Lock()
	if w.users[userID] == entry {
		delete(w.users, userID)
	}
	w.mu.Unlock()
}

func (w *RevocationWatcher) reapIdle() {
	defer w.wg.Done()
	interval := w.idleTTL / 2
	if interval > time.Minute {
		interval = time.Minute
	}
	if interval <= 0 {
		interval = time.Nanosecond
	}
	ticker := time.NewTicker(interval)
	defer ticker.Stop()
	for {
		select {
		case <-w.ctx.Done():
			return
		case now := <-ticker.C:
			w.mu.Lock()
			for userID, entry := range w.users {
				if now.Sub(entry.lastSeen) >= w.idleTTL {
					delete(w.users, userID)
					entry.cancel()
				}
			}
			w.mu.Unlock()
		}
	}
}

// Close cancels streams and context-aware reconnect sleeps, then waits for all
// watcher goroutines. It is safe to call more than once.
func (w *RevocationWatcher) Close() {
	if w == nil {
		return
	}
	w.mu.Lock()
	if !w.closed {
		w.closed = true
		w.cancel()
		for _, entry := range w.users {
			entry.cancel()
		}
	}
	w.mu.Unlock()
	w.wg.Wait()
}

// UnaryRevocationWatcherInterceptor runs after JWT verification and attaches
// only the verified caller's raw bearer to that caller's revocation stream.
func UnaryRevocationWatcherInterceptor(watcher *RevocationWatcher) grpc.UnaryServerInterceptor {
	return func(ctx context.Context, req any, info *grpc.UnaryServerInfo, handler grpc.UnaryHandler) (any, error) {
		if principal, ok := oxauth.FromContext(ctx); ok {
			watcher.Track(principal.UserID, bearerFromContext(ctx))
		}
		return handler(ctx, req)
	}
}

func bearerFromContext(ctx context.Context) string {
	md, ok := metadata.FromIncomingContext(ctx)
	if !ok {
		return ""
	}
	values := md.Get("authorization")
	if len(values) == 0 {
		return ""
	}
	parts := strings.SplitN(strings.TrimSpace(values[0]), " ", 2)
	if len(parts) != 2 || !strings.EqualFold(parts[0], "Bearer") {
		return ""
	}
	return strings.TrimSpace(parts[1])
}

// userRevocationClient is a second line of defence against cross-user cache
// poisoning if Pass filtering is broken or a stream is accidentally miswired.
type userRevocationClient struct {
	idv1.AuthServiceClient
	userID string
}

func (c *userRevocationClient) SubscribeRevocations(ctx context.Context, req *idv1.SubscribeRevocationsRequest, opts ...grpc.CallOption) (grpc.ServerStreamingClient[idv1.SubscribeRevocationsResponse], error) {
	stream, err := c.AuthServiceClient.SubscribeRevocations(ctx, req, opts...)
	if err != nil {
		return nil, err
	}
	return &userRevocationStream{ServerStreamingClient: stream, userID: c.userID}, nil
}

type userRevocationStream struct {
	grpc.ServerStreamingClient[idv1.SubscribeRevocationsResponse]
	userID string
}

func (s *userRevocationStream) Recv() (*idv1.SubscribeRevocationsResponse, error) {
	for {
		resp, err := s.ServerStreamingClient.Recv()
		if err != nil || resp.GetEvent() == nil || resp.GetEvent().GetUserId() == s.userID {
			return resp, err
		}
	}
}
