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

	pb "github.com/oxwald/oxwaldfood/server/gen/oxwaldfood/v1"
	"github.com/oxwald/oxwaldfood/server/internal/auth"
	"github.com/oxwald/oxwaldfood/server/internal/service"
	"github.com/oxwald/oxwaldfood/server/internal/store/storetest"
	"google.golang.org/grpc"
	"google.golang.org/grpc/credentials/insecure"
)

func TestHTTP_Healthz_Images_And_SharedShoppingList(t *testing.T) {
	st := storetest.Open(t)
	ctx := context.Background()
	imgDir := t.TempDir()

	// Write a sample cached image and a secret file outside imgDir
	sampleImg := []byte{0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A}
	if err := os.WriteFile(filepath.Join(imgDir, "abc123.png"), sampleImg, 0o640); err != nil {
		t.Fatalf("write sample img: %v", err)
	}

	shopSvc := service.NewShoppingService(st, "https://oxwald.ru/food")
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

	// 1) /healthz and /food/healthz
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

	// 2) /img/{file} and /food/img/{file} + path traversal rejection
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

	// 3) GET /food/s/{token} renders dark-violet HTML with item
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

	// 4) POST /food/s/{token}/items/{id}/toggle toggles item checked state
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

	// 5) Switching share link to read-only blocks toggle with 403
	_, err = shopSvc.EnableShareLink(ctx, &pb.EnableShareLinkRequest{
		ListId:   list.Id,
		Editable: false,
	})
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

	// 6) Revoking share link returns 404 on GET /s/{token}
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
	hash, _ := auth.HashPassword("live-test-pass")
	authMgr := auth.NewManager(st, hash, []byte("0123456789abcdef0123456789abcdef"))

	grpcSrv := grpc.NewServer(grpc.UnaryInterceptor(authMgr.UnaryInterceptor()))
	pb.RegisterAuthServiceServer(grpcSrv, service.NewAuthService(st, authMgr))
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

	// HTTP check on same port
	hResp, err := http.Get("http://" + lis.Addr().String() + "/food/healthz")
	if err != nil || hResp.StatusCode != http.StatusOK {
		t.Fatalf("HTTP healthz on h2c port failed: err=%v resp=%v", err, hResp)
	}
	_ = hResp.Body.Close()

	// gRPC call on same port
	conn, err := grpc.NewClient(lis.Addr().String(), grpc.WithTransportCredentials(insecure.NewCredentials()))
	if err != nil {
		t.Fatalf("grpc dial: %v", err)
	}
	defer conn.Close()

	authClient := pb.NewAuthServiceClient(conn)
	tokResp, err := authClient.LoginWithPassword(context.Background(), &pb.LoginWithPasswordRequest{
		Password:   "live-test-pass",
		DeviceName: "IntegrationTest",
	})
	if err != nil {
		t.Fatalf("gRPC LoginWithPassword over h2c failed: %v", err)
	}
	if tokResp.AccessToken == "" {
		t.Fatal("expected non-empty access token")
	}
}
