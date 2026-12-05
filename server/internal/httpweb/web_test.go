package httpweb

import (
	"context"
	"encoding/json"
	"io"
	"net"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"

	oxauth "github.com/DesCaldnd/OxwaldApi/go/auth"
	oxtesting "github.com/DesCaldnd/OxwaldApi/go/testing"
	pb "github.com/oxwald/oxwaldfood/server/gen/oxwaldfood/v1"
	"github.com/oxwald/oxwaldfood/server/internal/service"
	"github.com/oxwald/oxwaldfood/server/internal/store/storetest"
	"google.golang.org/grpc"
	"google.golang.org/grpc/credentials/insecure"
	"google.golang.org/grpc/metadata"
)

func webUserContext() context.Context {
	principal := oxtesting.NewTestPrincipal(oxtesting.WithUserID("web-user"))
	ctx := oxtesting.FakeAuthContext(context.Background(), principal)
	return metadata.NewIncomingContext(ctx, metadata.Pairs("authorization", "Bearer token-web-user"))
}

func TestHTTP_Healthz_Images_And_SharedShoppingList(t *testing.T) {
	st := storetest.Open(t)
	ctx := webUserContext()
	imgDir := t.TempDir()

	sampleImg := []byte{0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A}
	if err := os.WriteFile(filepath.Join(imgDir, "abc123.png"), sampleImg, 0o640); err != nil {
		t.Fatalf("write sample img: %v", err)
	}

	shopSvc := service.NewShoppingService(st, "https://oxwald.ru/food", service.NewScopeAuthorizer(nil))
	list, err := shopSvc.UpsertShoppingList(ctx, &pb.UpsertShoppingListRequest{
		Title:            "Субботний рынок",
		ReminderDaysMask: 32,
		ReminderTime:     "10:30",
	})
	if err != nil {
		t.Fatalf("upsert list: %v", err)
	}
	item, err := shopSvc.UpsertShoppingItem(ctx, &pb.UpsertShoppingItemRequest{
		ListId:        list.Id,
		Title:         "Томаты черри",
		QuantityLabel: "500 г",
	})
	if err != nil {
		t.Fatalf("upsert item: %v", err)
	}
	shareResp, err := shopSvc.EnableShareLink(ctx, &pb.EnableShareLinkRequest{
		ListId:   list.Id,
		Editable: true,
	})
	if err != nil {
		t.Fatalf("enable share link: %v", err)
	}

	webSrv := NewServer(st, imgDir, "https://oxwald.ru/food", nil)
	ts := httptest.NewServer(webSrv.Handler())
	defer ts.Close()

	for _, path := range []string{"/healthz", "/food/healthz"} {
		resp, err := http.Get(ts.URL + path)
		if err != nil {
			t.Fatalf("GET %s: %v", path, err)
		}
		body, _ := io.ReadAll(resp.Body)
		_ = resp.Body.Close()
		if resp.StatusCode != http.StatusOK || !strings.Contains(string(body), `"ok"`) {
			t.Fatalf("GET %s: status=%d body=%s", path, resp.StatusCode, string(body))
		}
	}

	for _, path := range []string{"/img/abc123.png", "/food/img/abc123.png"} {
		resp, err := http.Get(ts.URL + path)
		if err != nil {
			t.Fatalf("GET %s: %v", path, err)
		}
		_ = resp.Body.Close()
		if resp.StatusCode != http.StatusOK {
			t.Fatalf("GET %s: expected 200, got %d", path, resp.StatusCode)
		}
	}
	travResp, err := http.Get(ts.URL + "/img/..%2fetc%2fpasswd")
	if err != nil {
		t.Fatalf("traversal request: %v", err)
	}
	_ = travResp.Body.Close()
	if travResp.StatusCode == http.StatusOK {
		t.Fatalf("expected path traversal to be rejected, got 200")
	}

	pageResp, err := http.Get(ts.URL + "/food/s/" + shareResp.ShareToken)
	if err != nil {
		t.Fatalf("GET share page: %v", err)
	}
	htmlBytes, _ := io.ReadAll(pageResp.Body)
	_ = pageResp.Body.Close()
	html := string(htmlBytes)
	if pageResp.StatusCode != http.StatusOK {
		t.Fatalf("expected 200 for share page, got %d", pageResp.StatusCode)
	}
	for _, needle := range []string{"#110D22", "#3B82F6", "#2DD4BF", "Субботний рынок", "Томаты черри"} {
		if !strings.Contains(html, needle) {
			t.Fatalf("expected share page HTML to contain %q", needle)
		}
	}

	toggleURL := ts.URL + "/food/s/" + shareResp.ShareToken + "/items/" + item.Id + "/toggle"
	tResp, err := http.Post(toggleURL, "application/json", strings.NewReader(`{}`))
	if err != nil {
		t.Fatalf("POST toggle: %v", err)
	}
	var toggleOut struct {
		ID        string `json:"id"`
		IsChecked bool   `json:"is_checked"`
	}
	_ = json.NewDecoder(tResp.Body).Decode(&toggleOut)
	_ = tResp.Body.Close()
	if tResp.StatusCode != http.StatusOK || !toggleOut.IsChecked || toggleOut.ID != item.Id {
		t.Fatalf("unexpected toggle response: status=%d out=%+v", tResp.StatusCode, toggleOut)
	}

	_, err = shopSvc.EnableShareLink(ctx, &pb.EnableShareLinkRequest{ListId: list.Id, Editable: false})
	if err != nil {
		t.Fatalf("set read-only: %v", err)
	}
	roResp, err := http.Post(toggleURL, "application/json", strings.NewReader(`{}`))
	if err != nil {
		t.Fatalf("POST toggle read-only: %v", err)
	}
	_ = roResp.Body.Close()
	if roResp.StatusCode != http.StatusForbidden {
		t.Fatalf("expected 403 on read-only share toggle, got %d", roResp.StatusCode)
	}

	if _, err := shopSvc.RevokeShareLink(ctx, &pb.RevokeShareLinkRequest{ListId: list.Id}); err != nil {
		t.Fatalf("revoke share link: %v", err)
	}
	revResp, err := http.Get(ts.URL + "/s/" + shareResp.ShareToken)
	if err != nil {
		t.Fatalf("GET revoked share: %v", err)
	}
	_ = revResp.Body.Close()
	if revResp.StatusCode != http.StatusNotFound {
		t.Fatalf("expected 404 after share revocation, got %d", revResp.StatusCode)
	}
}

func TestSinglePortH2C_MultiplexingGRPCAndHTTP(t *testing.T) {
	st := storetest.Open(t)
	fake := oxtesting.NewFakeJWKS()
	defer fake.Close()
	keys := oxauth.NewJWKSProvider(fake.URL(), oxauth.WithRefreshInterval(0))
	if err := keys.Start(context.Background()); err != nil {
		t.Fatal(err)
	}
	defer keys.Close()
	verifier := oxauth.NewVerifier(keys, oxauth.WithIssuer(fake.Issuer()), oxauth.WithAudience("oxwald.food"))
	grpcSrv := grpc.NewServer(grpc.ChainUnaryInterceptor(
		oxauth.UnaryServerInterceptor(verifier, oxauth.RequireTier(oxauth.TierEcosystem)),
	))
	pb.RegisterCatalogServiceServer(grpcSrv, service.NewCatalogService(st, nil, nil, true))

	webSrv := NewServer(st, t.TempDir(), "https://oxwald.ru/food", grpcSrv)
	lis, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Fatalf("listen: %v", err)
	}
	httpSrv := &http.Server{Handler: webSrv.Handler()}
	go func() { _ = httpSrv.Serve(lis) }()
	defer func() {
		_ = httpSrv.Close()
		grpcSrv.Stop()
	}()

	hResp, err := http.Get("http://" + lis.Addr().String() + "/food/healthz")
	if err != nil || hResp.StatusCode != http.StatusOK {
		t.Fatalf("HTTP healthz on h2c port failed: err=%v resp=%v", err, hResp)
	}
	_ = hResp.Body.Close()

	conn, err := grpc.NewClient(lis.Addr().String(), grpc.WithTransportCredentials(insecure.NewCredentials()))
	if err != nil {
		t.Fatalf("grpc dial: %v", err)
	}
	defer conn.Close()
	client := pb.NewCatalogServiceClient(conn)
	if _, err := client.ListCategories(context.Background(), &pb.ListCategoriesRequest{}); err == nil {
		t.Fatal("unauthenticated gRPC call unexpectedly succeeded")
	}
	raw, err := fake.SignTokenWithClaims(map[string]any{
		"sub": "web-user", "did": "web-device", "sid": "web-session",
		"aud": "oxwald.food", "iss": fake.Issuer(), "app_tier": "ECOSYSTEM",
		"iat": time.Now().Add(-time.Minute).Unix(), "exp": time.Now().Add(time.Hour).Unix(),
	})
	if err != nil {
		t.Fatal(err)
	}
	ctx := metadata.NewOutgoingContext(context.Background(), metadata.Pairs("authorization", "Bearer "+raw))
	if _, err := client.ListCategories(ctx, &pb.ListCategoriesRequest{}); err != nil {
		t.Fatalf("authenticated gRPC over h2c failed: %v", err)
	}
}
