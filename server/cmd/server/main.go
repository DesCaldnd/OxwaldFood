package main

import (
	"context"
	"errors"
	"log/slog"
	"net/http"
	"os"
	"os/signal"
	"syscall"
	"time"

	oxauth "github.com/DesCaldnd/OxwaldApi/go/auth"
	idv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/id/v1"
	"github.com/DesCaldnd/OxwaldApi/go/groups"
	pb "github.com/oxwald/oxwaldfood/server/gen/oxwaldfood/v1"
	foodauth "github.com/oxwald/oxwaldfood/server/internal/auth"
	"github.com/oxwald/oxwaldfood/server/internal/config"
	"github.com/oxwald/oxwaldfood/server/internal/httpweb"
	"github.com/oxwald/oxwaldfood/server/internal/scanner"
	"github.com/oxwald/oxwaldfood/server/internal/service"
	"github.com/oxwald/oxwaldfood/server/internal/store"
	"google.golang.org/grpc"
	"google.golang.org/grpc/credentials"
	"google.golang.org/grpc/credentials/insecure"
	"google.golang.org/grpc/reflection"
)

func main() {
	logger := slog.New(slog.NewJSONHandler(os.Stdout, &slog.HandlerOptions{Level: slog.LevelInfo}))
	slog.SetDefault(logger)
	cfg, err := config.Load()
	if err != nil {
		slog.Error("failed to load configuration", "err", err)
		os.Exit(1)
	}
	ctx, stop := signal.NotifyContext(context.Background(), syscall.SIGINT, syscall.SIGTERM)
	defer stop()

	st, err := store.OpenPostgres(ctx, cfg.DatabaseURL, 30*time.Second)
	if err != nil {
		slog.Error("failed to initialize PostgreSQL store", "err", err)
		os.Exit(1)
	}
	defer func() { _ = st.Close() }()

	jwks := oxauth.NewJWKSProvider(cfg.JWKSURL)
	if err := jwks.Start(ctx); err != nil {
		// Start also schedules retries. Requests fail closed until a valid keyset
		// is available; no local signing or offline authentication fallback exists.
		slog.Warn("initial JWKS fetch failed; retrying in background", "err", err)
	}
	defer jwks.Close()
	transportCredentials := insecure.NewCredentials()
	if os.Getenv("PASS_GRPC_TLS") == "true" {
		transportCredentials = credentials.NewTLS(nil)
	}
	passConn, err := grpc.NewClient(cfg.PassGRPCAddr, grpc.WithTransportCredentials(transportCredentials))
	if err != nil {
		slog.Error("failed to configure OxwaldPass GroupsService client", "err", err)
		os.Exit(1)
	}
	defer passConn.Close()
	groupClient := groups.NewClient(idv1.NewGroupsServiceClient(passConn), groups.WithTTL(cfg.GroupCacheTTL))
	revocations := oxauth.NewRevocationCache(oxauth.WithOnRevocation(func(event *idv1.RevocationEvent) {
		if event.GetUserId() != "" {
			groupClient.Invalidate(event.GetUserId())
		}
	}))
	verifier := oxauth.NewVerifier(jwks,
		oxauth.WithIssuer(config.Issuer), oxauth.WithAudience(config.Audience),
		oxauth.WithRevocationCache(revocations),
	)
	// Pass filters SubscribeRevocations by the bearer principal. The manager
	// therefore starts one deduplicated authenticated watcher per active user,
	// never a single service-token watcher presented as global revocation.
	watchers := foodauth.NewRevocationWatcher(ctx, idv1.NewAuthServiceClient(passConn), revocations, config.Audience)
	defer watchers.Close()

	grpcServer := grpc.NewServer(grpc.ChainUnaryInterceptor(
		oxauth.UnaryServerInterceptor(verifier, oxauth.RequireTier(oxauth.TierEcosystem)),
		foodauth.UnaryRevocationWatcherInterceptor(watchers),
	))
	authorizer := service.NewScopeAuthorizer(groupClient)
	notifier := service.NewFoodNotifier(passConn, groupClient)
	pb.RegisterCatalogServiceServer(grpcServer, service.NewCatalogService(st,
		scanner.NewOpenFoodFactsClient(cfg.ImagesDir(), cfg.PublicBaseURL),
		scanner.NewChestnyZnakClient(), cfg.DisableExternalLookups))
	pb.RegisterInventoryServiceServer(grpcServer, service.NewInventoryService(st, cfg.PublicBaseURL, authorizer, notifier))
	pb.RegisterShoppingServiceServer(grpcServer, service.NewShoppingService(st, cfg.PublicBaseURL, authorizer))
	reflection.Register(grpcServer)

	webServer := httpweb.NewServer(st, cfg.ImagesDir(), cfg.PublicBaseURL, grpcServer)
	httpServer := &http.Server{Addr: cfg.ListenAddr, Handler: webServer.Handler(), ReadHeaderTimeout: 10 * time.Second}
	errCh := make(chan error, 1)
	go func() {
		slog.Info("OxwaldFood server listening", "addr", cfg.ListenAddr, "public_base_url", cfg.PublicBaseURL,
			"issuer", config.Issuer, "audience", config.Audience, "group_cache_ttl", cfg.GroupCacheTTL)
		if err := httpServer.ListenAndServe(); err != nil && !errors.Is(err, http.ErrServerClosed) {
			errCh <- err
		}
		close(errCh)
	}()
	select {
	case <-ctx.Done():
		slog.Info("shutdown signal received")
	case err := <-errCh:
		if err != nil {
			slog.Error("server exited with error", "err", err)
			os.Exit(1)
		}
	}
	shutdownCtx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()
	if err := httpServer.Shutdown(shutdownCtx); err != nil {
		slog.Warn("http server shutdown error", "err", err)
	}
	grpcServer.GracefulStop()
}
