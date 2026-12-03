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

	pb "github.com/oxwald/oxwaldfood/server/gen/oxwaldfood/v1"
	"github.com/oxwald/oxwaldfood/server/internal/auth"
	"github.com/oxwald/oxwaldfood/server/internal/config"
	"github.com/oxwald/oxwaldfood/server/internal/httpweb"
	"github.com/oxwald/oxwaldfood/server/internal/scanner"
	"github.com/oxwald/oxwaldfood/server/internal/service"
	"github.com/oxwald/oxwaldfood/server/internal/store"
	"google.golang.org/grpc"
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

	slog.Info("connecting to PostgreSQL...")
	st, err := store.OpenPostgres(ctx, cfg.DatabaseURL, 30*time.Second)
	if err != nil {
		slog.Error("failed to initialize PostgreSQL store", "err", err)
		os.Exit(1)
	}
	defer func() {
		if err := st.Close(); err != nil {
			slog.Warn("error closing database", "err", err)
		}
	}()

	authMgr := auth.NewManager(st, cfg.OwnerPasswordHash, cfg.JWTSecret)
	offClient := scanner.NewOpenFoodFactsClient(cfg.ImagesDir(), cfg.PublicBaseURL)
	czClient := scanner.NewChestnyZnakClient()

	grpcServer := grpc.NewServer(
		grpc.UnaryInterceptor(authMgr.UnaryInterceptor()),
	)

	pb.RegisterAuthServiceServer(grpcServer, service.NewAuthService(st, authMgr))
	pb.RegisterCatalogServiceServer(grpcServer, service.NewCatalogService(st, offClient, czClient, cfg.DisableExternalLookups))
	pb.RegisterInventoryServiceServer(grpcServer, service.NewInventoryService(st, cfg.PublicBaseURL))
	pb.RegisterShoppingServiceServer(grpcServer, service.NewShoppingService(st, cfg.PublicBaseURL))
	reflection.Register(grpcServer)

	webServer := httpweb.NewServer(st, cfg.ImagesDir(), cfg.PublicBaseURL, grpcServer)

	httpServer := &http.Server{
		Addr:              cfg.ListenAddr,
		Handler:           webServer.Handler(),
		ReadHeaderTimeout: 10 * time.Second,
	}

	errCh := make(chan error, 1)
	go func() {
		slog.Info("OxwaldFood server listening",
			"addr", cfg.ListenAddr,
			"public_base_url", cfg.PublicBaseURL,
			"images_dir", cfg.ImagesDir(),
			"external_lookups_disabled", cfg.DisableExternalLookups,
		)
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
	slog.Info("OxwaldFood server stopped cleanly")
}
