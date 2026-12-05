package scanner

import (
	"context"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"

	pb "github.com/oxwald/oxwaldfood/server/gen/oxwaldfood/v1"
)

func TestParseScan_GS1ChestnyZnak(t *testing.T) {
	t.Run("with ]d2 prefix, AI 01, 21, 17, 3103, 93", func(t *testing.T) {
		raw := "]d20104607025392405215'aB3c\x1d172605153103000500\x1d93dGVz"
		res := ParseScan(raw, pb.ScanCodeType_SCAN_CODE_TYPE_UNSPECIFIED)

		if res.DetectedType != pb.ScanCodeType_SCAN_CODE_TYPE_CHESTNY_ZNAK {
			t.Fatalf("expected CHESTNY_ZNAK, got %v", res.DetectedType)
		}
		if res.ExtractedGTIN != "4607025392405" {
			t.Fatalf("expected EAN-13 4607025392405, got %q", res.ExtractedGTIN)
		}
		if res.SerialCode != "5'aB3c" {
			t.Fatalf("expected serial 5'aB3c, got %q", res.SerialCode)
		}
		if res.WeightGrams != 500 {
			t.Fatalf("expected weight 500g, got %d", res.WeightGrams)
		}
		if !res.HasExpiry {
			t.Fatalf("expected HasExpiry=true")
		}
		wantExp := time.Date(2026, 5, 15, 23, 59, 59, 0, time.UTC).Unix()
		if res.ExpiresAtUnix != wantExp {
			t.Fatalf("expected expiry %d, got %d", wantExp, res.ExpiresAtUnix)
		}
		if res.CryptoTail != "93dGVz" {
			t.Fatalf("expected crypto tail 93dGVz, got %q", res.CryptoTail)
		}
	})

	t.Run("with AI 7003 datetime and leading GS", func(t *testing.T) {
		raw := "\x1d010460702539240521SER999\x1d70032612311830\x1d93ABCD"
		res := ParseScan(raw, pb.ScanCodeType_SCAN_CODE_TYPE_UNSPECIFIED)

		if res.DetectedType != pb.ScanCodeType_SCAN_CODE_TYPE_CHESTNY_ZNAK {
			t.Fatalf("expected CHESTNY_ZNAK, got %v", res.DetectedType)
		}
		if res.SerialCode != "SER999" {
			t.Fatalf("expected serial SER999, got %q", res.SerialCode)
		}
		wantExp := time.Date(2026, 12, 31, 18, 30, 0, 0, time.UTC).Unix()
		if !res.HasExpiry || res.ExpiresAtUnix != wantExp {
			t.Fatalf("expected expiry %d, got %d (has=%v)", wantExp, res.ExpiresAtUnix, res.HasExpiry)
		}
	})

	t.Run("without GS separator before 93 tail", func(t *testing.T) {
		raw := "010460702539240521abc12393XYZW"
		res := ParseScan(raw, pb.ScanCodeType_SCAN_CODE_TYPE_UNSPECIFIED)

		if res.DetectedType != pb.ScanCodeType_SCAN_CODE_TYPE_CHESTNY_ZNAK {
			t.Fatalf("expected CHESTNY_ZNAK, got %v", res.DetectedType)
		}
		if res.SerialCode != "abc123" {
			t.Fatalf("expected serial abc123, got %q", res.SerialCode)
		}
		if res.CryptoTail != "93XYZW" {
			t.Fatalf("expected crypto tail 93XYZW, got %q", res.CryptoTail)
		}
	})

	t.Run("AI 17 with DD=00 resolves to end of month", func(t *testing.T) {
		raw := "]C1010460702539240521XYZ\x1d17260200\x1d93TEST"
		res := ParseScan(raw, pb.ScanCodeType_SCAN_CODE_TYPE_UNSPECIFIED)
		wantExp := time.Date(2026, 2, 28, 23, 59, 59, 0, time.UTC).Unix()
		if !res.HasExpiry || res.ExpiresAtUnix != wantExp {
			t.Fatalf("expected end-of-Feb 2026 %d, got %d", wantExp, res.ExpiresAtUnix)
		}
	})
}

func TestParseScan_WeightedStoreBarcode(t *testing.T) {
	// 2212345 01340 + valid EAN-13 check digit
	code := "2212345013408"
	res := ParseScan(code, pb.ScanCodeType_SCAN_CODE_TYPE_UNSPECIFIED)

	if res.DetectedType != pb.ScanCodeType_SCAN_CODE_TYPE_WEIGHTED_STORE {
		t.Fatalf("expected WEIGHTED_STORE, got %v", res.DetectedType)
	}
	if res.WeightedPLUPrefix != "2212345" {
		t.Fatalf("expected PLU 2212345, got %q", res.WeightedPLUPrefix)
	}
	if res.WeightGrams != 1340 {
		t.Fatalf("expected 1340g, got %d", res.WeightGrams)
	}
}

func TestParseScan_StandardEAN(t *testing.T) {
	res := ParseScan("4607025392405", pb.ScanCodeType_SCAN_CODE_TYPE_UNSPECIFIED)
	if res.DetectedType != pb.ScanCodeType_SCAN_CODE_TYPE_EAN {
		t.Fatalf("expected EAN, got %v", res.DetectedType)
	}
	if res.ExtractedGTIN != "4607025392405" {
		t.Fatalf("expected 4607025392405, got %q", res.ExtractedGTIN)
	}
}

func TestOpenFoodFactsClient_LookupAndImageCache(t *testing.T) {
	imgBytes := []byte{0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x01, 0x02}
	var srvURL string
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		switch {
		case r.URL.Path == "/api/v3/product/4607025392405.json":
			if !strings.Contains(r.Header.Get("User-Agent"), "OxwaldFood") {
				t.Errorf("missing OxwaldFood User-Agent: %q", r.Header.Get("User-Agent"))
			}
			w.Header().Set("Content-Type", "application/json")
			_, _ = w.Write([]byte(`{
				"status": "success",
				"product": {
					"product_name_ru": "Молоко Простоквашино 3.2%",
					"brands": "Простоквашино",
					"nutriscore_grade": "b",
					"categories_tags": ["en:dairies", "en:milks"],
					"image_front_url": "` + srvURL + `/remote/milk.png",
					"nutriments": {
						"energy-kcal_100g": 59,
						"proteins_100g": 2.9,
						"fat_100g": 3.2,
						"carbohydrates_100g": 4.7
					}
				}
			}`))
		case r.URL.Path == "/remote/milk.png":
			w.Header().Set("Content-Type", "image/png")
			_, _ = w.Write(imgBytes)
		default:
			http.NotFound(w, r)
		}
	}))
	defer srv.Close()
	srvURL = srv.URL

	imgDir := t.TempDir()
	client := NewOpenFoodFactsClient(imgDir, "https://oxwald.ru/food")
	client.BaseURL = srv.URL

	prod, err := client.Lookup(context.Background(), "4607025392405")
	if err != nil {
		t.Fatalf("lookup failed: %v", err)
	}
	if prod.Title != "Молоко Простоквашино 3.2%" {
		t.Fatalf("unexpected title: %q", prod.Title)
	}
	if prod.CategorySlug != "milk_cream" {
		t.Fatalf("expected category milk_cream, got %q", prod.CategorySlug)
	}
	if prod.Nutriscore != "B" || prod.Kcal100g != 59 {
		t.Fatalf("unexpected nutriments: %+v", prod)
	}
	if !strings.HasPrefix(prod.ImageURL, "https://oxwald.ru/food/img/") || !strings.HasSuffix(prod.ImageURL, ".png") {
		t.Fatalf("unexpected cached image URL: %q", prod.ImageURL)
	}
	filename := strings.TrimPrefix(prod.ImageURL, "https://oxwald.ru/food/img/")
	saved, err := os.ReadFile(filepath.Join(imgDir, filename))
	if err != nil || len(saved) != len(imgBytes) {
		t.Fatalf("cached image missing or wrong size: err=%v len=%d", err, len(saved))
	}
}

func TestChestnyZnakClient_Lookup(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "application/json")
		_, _ = w.Write([]byte(`{
			"productName": "Кефир 2.5%",
			"milkData": {
				"expireDate": 1790000000000
			}
		}`))
	}))
	defer srv.Close()

	client := NewChestnyZnakClient()
	client.BaseURL = srv.URL

	res, err := client.Lookup(context.Background(), "010460702539240521abc93test")
	if err != nil {
		t.Fatalf("cz lookup failed: %v", err)
	}
	if !res.HasExpiry || res.ExpiresAtUnix != 1790000000 {
		t.Fatalf("expected unix 1790000000, got %d (has=%v)", res.ExpiresAtUnix, res.HasExpiry)
	}
	if res.ProductName != "Кефир 2.5%" {
		t.Fatalf("unexpected product name: %q", res.ProductName)
	}
}

func TestOpenFoodFactsClientRejectsNumericOnlyTitle(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "application/json")
		_, _ = w.Write([]byte(`{"status":"success","product":{"product_name":"123456"}}`))
	}))
	defer srv.Close()

	client := NewOpenFoodFactsClient("", "")
	client.BaseURL = srv.URL
	if prod, err := client.Lookup(context.Background(), "4607025392405"); err == nil || prod != nil {
		t.Fatalf("numeric-only OFF title must be ignored: product=%+v err=%v", prod, err)
	}

	for _, title := range []string{"365 дней", "Молоко 3.2%"} {
		if !IsValidProductTitle(title) {
			t.Errorf("valid title rejected: %q", title)
		}
	}
}

func TestMapOFFCategoriesToSemiFinished(t *testing.T) {
	for _, tags := range [][]string{
		{"en:prepared-meals"},
		{"en:frozen-foods", "en:dumplings"},
		{"ru:пельмени"},
	} {
		if got := MapOFFCategoriesToSlug(tags); got != "semi_finished" {
			t.Errorf("tags %v: got %q, want semi_finished", tags, got)
		}
	}
}
