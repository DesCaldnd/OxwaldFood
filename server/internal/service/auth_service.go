package service

import (
	"context"
	"errors"
	"strings"

	"github.com/google/uuid"
	pb "github.com/oxwald/oxwaldfood/server/gen/oxwaldfood/v1"
	"github.com/oxwald/oxwaldfood/server/internal/auth"
	"github.com/oxwald/oxwaldfood/server/internal/store"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/status"
)

type AuthService struct {
	pb.UnimplementedAuthServiceServer
	store *store.Store
	auth  *auth.Manager
}

func NewAuthService(st *store.Store, authMgr *auth.Manager) *AuthService {
	return &AuthService{
		store: st,
		auth:  authMgr,
	}
}

func (s *AuthService) LoginWithPassword(ctx context.Context, req *pb.LoginWithPasswordRequest) (*pb.AuthTokenResponse, error) {
	ip := auth.ExtractClientIP(ctx)
	if !s.auth.AllowAuthAttempt(ip) {
		return nil, status.Error(codes.ResourceExhausted, "too many failed authentication attempts; try again later")
	}

	if req.GetPassword() == "" || !s.auth.VerifyOwnerPassword(req.GetPassword()) {
		s.auth.RecordAuthFailure(ip)
		return nil, status.Error(codes.Unauthenticated, "invalid password")
	}

	s.auth.ResetAuthFailures(ip)
	return s.issueDeviceSession(ctx, req.GetDeviceName())
}

func (s *AuthService) CreatePairingCode(ctx context.Context, _ *pb.CreatePairingCodeRequest) (*pb.CreatePairingCodeResponse, error) {
	deviceID, ok := auth.DeviceIDFromContext(ctx)
	if !ok {
		return nil, status.Error(codes.Unauthenticated, "unauthenticated")
	}

	code, err := auth.GeneratePairingCode()
	if err != nil {
		return nil, status.Error(codes.Internal, "failed to generate pairing code")
	}
	now := s.auth.Now()
	expiresAt := now.Add(auth.PairingCodeTTL).Unix()

	if err := s.store.CreatePairingCode(ctx, auth.SHA256Hex(code), deviceID, now.Unix(), expiresAt); err != nil {
		return nil, status.Errorf(codes.Internal, "store pairing code: %v", err)
	}

	return &pb.CreatePairingCodeResponse{
		PairingCode:   code,
		ExpiresAtUnix: expiresAt,
	}, nil
}

func (s *AuthService) PairDevice(ctx context.Context, req *pb.PairDeviceRequest) (*pb.AuthTokenResponse, error) {
	ip := auth.ExtractClientIP(ctx)
	if !s.auth.AllowAuthAttempt(ip) {
		return nil, status.Error(codes.ResourceExhausted, "too many failed authentication attempts; try again later")
	}

	rawCode := strings.ToUpper(strings.TrimSpace(req.GetPairingCode()))
	if rawCode == "" {
		s.auth.RecordAuthFailure(ip)
		return nil, status.Error(codes.InvalidArgument, "pairing_code is required")
	}

	nowUnix := s.auth.Now().Unix()
	if err := s.store.ConsumePairingCode(ctx, auth.SHA256Hex(rawCode), nowUnix); err != nil {
		s.auth.RecordAuthFailure(ip)
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.Unauthenticated, "invalid or expired pairing code")
		}
		return nil, status.Errorf(codes.Internal, "verify pairing code: %v", err)
	}

	s.auth.ResetAuthFailures(ip)
	return s.issueDeviceSession(ctx, req.GetDeviceName())
}

func (s *AuthService) RefreshToken(ctx context.Context, req *pb.RefreshTokenRequest) (*pb.AuthTokenResponse, error) {
	rawRefresh := strings.TrimSpace(req.GetRefreshToken())
	if rawRefresh == "" {
		return nil, status.Error(codes.InvalidArgument, "refresh_token is required")
	}

	dev, err := s.store.GetActiveDeviceByRefreshHash(ctx, auth.SHA256Hex(rawRefresh))
	if err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.Unauthenticated, "invalid refresh token")
		}
		return nil, status.Errorf(codes.Internal, "lookup refresh token: %v", err)
	}

	now := s.auth.Now()
	if dev.ExpiresAtUnix < now.Unix() {
		return nil, status.Error(codes.Unauthenticated, "refresh token expired")
	}

	newRefresh, err := auth.GenerateRefreshToken()
	if err != nil {
		return nil, status.Error(codes.Internal, "generate refresh token")
	}
	newRefreshExp := now.Add(auth.RefreshTokenTTL).Unix()
	if err := s.store.RotateDeviceRefreshToken(ctx, dev.ID, auth.SHA256Hex(newRefresh), now.Unix(), newRefreshExp); err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.Unauthenticated, "device revoked")
		}
		return nil, status.Errorf(codes.Internal, "rotate refresh token: %v", err)
	}

	accessTok, accessExp, err := s.auth.IssueAccessToken(dev.ID)
	if err != nil {
		return nil, status.Error(codes.Internal, "issue access token")
	}

	return &pb.AuthTokenResponse{
		AccessToken:          accessTok,
		RefreshToken:         newRefresh,
		AccessExpiresAtUnix:  accessExp,
		DeviceId:             dev.ID,
	}, nil
}

func (s *AuthService) ListDevices(ctx context.Context, _ *pb.ListDevicesRequest) (*pb.ListDevicesResponse, error) {
	currentID, ok := auth.DeviceIDFromContext(ctx)
	if !ok {
		return nil, status.Error(codes.Unauthenticated, "unauthenticated")
	}

	devices, err := s.store.ListActiveDevices(ctx)
	if err != nil {
		return nil, status.Errorf(codes.Internal, "list devices: %v", err)
	}

	out := make([]*pb.DeviceInfo, 0, len(devices))
	for _, d := range devices {
		out = append(out, &pb.DeviceInfo{
			Id:             d.ID,
			Name:           d.Name,
			CreatedAtUnix:  d.CreatedAtUnix,
			LastSeenAtUnix: d.LastSeenAtUnix,
			IsCurrent:      d.ID == currentID,
		})
	}
	return &pb.ListDevicesResponse{Devices: out}, nil
}

func (s *AuthService) RevokeDevice(ctx context.Context, req *pb.RevokeDeviceRequest) (*pb.EmptyResponse, error) {
	if _, ok := auth.DeviceIDFromContext(ctx); !ok {
		return nil, status.Error(codes.Unauthenticated, "unauthenticated")
	}
	targetID := strings.TrimSpace(req.GetDeviceId())
	if targetID == "" {
		return nil, status.Error(codes.InvalidArgument, "device_id is required")
	}
	if err := s.store.RevokeDevice(ctx, targetID, s.auth.Now().Unix()); err != nil {
		if errors.Is(err, store.ErrNotFound) {
			return nil, status.Error(codes.NotFound, "device not found")
		}
		return nil, status.Errorf(codes.Internal, "revoke device: %v", err)
	}
	return &pb.EmptyResponse{}, nil
}

func (s *AuthService) issueDeviceSession(ctx context.Context, rawDeviceName string) (*pb.AuthTokenResponse, error) {
	deviceName := strings.TrimSpace(rawDeviceName)
	if deviceName == "" {
		deviceName = "OxwaldFood Device"
	}
	if len(deviceName) > 80 {
		deviceName = deviceName[:80]
	}

	deviceID := uuid.NewString()
	refreshTok, err := auth.GenerateRefreshToken()
	if err != nil {
		return nil, status.Error(codes.Internal, "generate refresh token")
	}

	now := s.auth.Now()
	dev := store.Device{
		ID:               deviceID,
		Name:             deviceName,
		RefreshTokenHash: auth.SHA256Hex(refreshTok),
		CreatedAtUnix:    now.Unix(),
		LastSeenAtUnix:   now.Unix(),
		ExpiresAtUnix:    now.Add(auth.RefreshTokenTTL).Unix(),
	}
	if err := s.store.CreateDevice(ctx, dev); err != nil {
		return nil, status.Errorf(codes.Internal, "create device: %v", err)
	}

	accessTok, accessExp, err := s.auth.IssueAccessToken(deviceID)
	if err != nil {
		return nil, status.Error(codes.Internal, "issue access token")
	}

	return &pb.AuthTokenResponse{
		AccessToken:         accessTok,
		RefreshToken:        refreshTok,
		AccessExpiresAtUnix: accessExp,
		DeviceId:            deviceID,
	}, nil
}
