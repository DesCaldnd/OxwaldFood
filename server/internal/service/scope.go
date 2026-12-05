package service

import (
	"context"
	"strings"

	oxauth "github.com/DesCaldnd/OxwaldApi/go/auth"
	pb "github.com/oxwald/oxwaldfood/server/gen/oxwaldfood/v1"
	"github.com/oxwald/oxwaldfood/server/internal/store"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/metadata"
	"google.golang.org/grpc/status"
)

// FamilyMembership is the current OxwaldPass GroupsService view. go/groups
// supplies a bounded TTL cache; token family_id claims are never consulted.
type FamilyMembership interface {
	IsInFamily(ctx context.Context, token, familyID string) (bool, error)
}

type ScopeAuthorizer struct {
	families FamilyMembership
}

func NewScopeAuthorizer(families FamilyMembership) *ScopeAuthorizer {
	return &ScopeAuthorizer{families: families}
}

// Resolve requires a verified ECOSYSTEM principal and maps a request to a
// server-owned scope. An omitted scope means the caller's personal scope.
func (a *ScopeAuthorizer) Resolve(ctx context.Context, requested *pb.DataScope) (store.Scope, *pb.DataScope, error) {
	principal, ok := oxauth.FromContext(ctx)
	if !ok || strings.TrimSpace(principal.UserID) == "" {
		return store.Scope{}, nil, status.Error(codes.Unauthenticated, "authenticated principal is required")
	}
	if !principal.IsEcosystem() {
		return store.Scope{}, nil, status.Error(codes.PermissionDenied, "ECOSYSTEM tier is required")
	}

	type_ := pb.DataScopeType_DATA_SCOPE_TYPE_USER
	if requested != nil && requested.GetType() != pb.DataScopeType_DATA_SCOPE_TYPE_UNSPECIFIED {
		type_ = requested.GetType()
	}
	switch type_ {
	case pb.DataScopeType_DATA_SCOPE_TYPE_USER:
		// The subject is authoritative; a client cannot select another user.
		if requested != nil && requested.GetScopeId() != "" && requested.GetScopeId() != principal.UserID {
			return store.Scope{}, nil, status.Error(codes.PermissionDenied, "USER scope must belong to the authenticated principal")
		}
		resolved := &pb.DataScope{Type: type_, ScopeId: principal.UserID}
		return store.Scope{Type: type_, ID: principal.UserID}, resolved, nil
	case pb.DataScopeType_DATA_SCOPE_TYPE_FAMILY:
		familyID := strings.TrimSpace(requested.GetScopeId())
		if familyID == "" {
			return store.Scope{}, nil, status.Error(codes.InvalidArgument, "FAMILY scope_id is required")
		}
		if a == nil || a.families == nil {
			return store.Scope{}, nil, status.Error(codes.FailedPrecondition, "family membership service is not configured")
		}
		token := bearerToken(ctx)
		if token == "" {
			return store.Scope{}, nil, status.Error(codes.Unauthenticated, "bearer token is required for family membership")
		}
		member, err := a.families.IsInFamily(ctx, token, familyID)
		if err != nil {
			return store.Scope{}, nil, status.Errorf(codes.Unavailable, "verify family membership: %v", err)
		}
		if !member {
			return store.Scope{}, nil, status.Error(codes.PermissionDenied, "not a member of the requested family")
		}
		resolved := &pb.DataScope{Type: type_, ScopeId: familyID}
		return store.Scope{Type: type_, ID: familyID}, resolved, nil
	default:
		return store.Scope{}, nil, status.Error(codes.InvalidArgument, "unknown data scope type")
	}
}

func bearerToken(ctx context.Context) string {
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

func scopedNotFound(kind string) error {
	// NotFound deliberately avoids disclosing another scope's object IDs.
	return status.Errorf(codes.NotFound, "%s not found in the requested scope", kind)
}
