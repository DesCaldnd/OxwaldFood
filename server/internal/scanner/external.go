package scanner

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net/http"
	"net/url"
	"os"
	"path/filepath"
	"regexp"
	"strings"
	"time"
	"unicode"
)

const (
	defaultOFFBaseURL = "https://world.openfoodfacts.org"
	defaultCZBaseURL  = "https://mobile.api.crpt.ru"
	offUserAgent      = "OxwaldFood/1.0 (https://oxwald.ru/food)"
	maxImageBytes     = 5 * 1024 * 1024 // 5 MiB
)

// ExternalProduct holds normalized product metadata fetched from OpenFoodFacts.
type ExternalProduct struct {
	GTIN         string
	Title        string
	Brand        string
	CategorySlug string
	ImageURL     string
	Kcal100g     float64
	Proteins100g float64
	Fats100g     float64
	Carbs100g    float64
	Nutriscore   string
}

type OpenFoodFactsClient struct {
	BaseURL       string
	HTTPClient    *http.Client
	ImagesDir     string
	PublicBaseURL string
}

func NewOpenFoodFactsClient(imagesDir, publicBaseURL string) *OpenFoodFactsClient {
	return &OpenFoodFactsClient{
		BaseURL: defaultOFFBaseURL,
		HTTPClient: &http.Client{
			Timeout: 4 * time.Second,
		},
		ImagesDir:     imagesDir,
		PublicBaseURL: strings.TrimRight(publicBaseURL, "/"),
	}
}

type offResponse struct {
	Status  any         `json:"status"`
	Product *offProduct `json:"product"`
}

type offProduct struct {
	ProductNameRu  string         `json:"product_name_ru"`
	ProductName    string         `json:"product_name"`
	GenericNameRu  string         `json:"generic_name_ru"`
	GenericName    string         `json:"generic_name"`
	Brands         string         `json:"brands"`
	Nutriscore     string         `json:"nutriscore_grade"`
	CategoriesTags []string       `json:"categories_tags"`
	ImageFrontURL  string         `json:"image_front_url"`
	ImageURL       string         `json:"image_url"`
	Nutriments     map[string]any `json:"nutriments"`
}

func (c *OpenFoodFactsClient) Lookup(ctx context.Context, gtin string) (*ExternalProduct, error) {
	if gtin == "" {
		return nil, errors.New("empty gtin")
	}
	baseURL := c.BaseURL
	if baseURL == "" {
		baseURL = defaultOFFBaseURL
	}
	endpoint := fmt.Sprintf("%s/api/v3/product/%s.json", strings.TrimRight(baseURL, "/"), url.PathEscape(gtin))
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, endpoint, nil)
	if err != nil {
		return nil, err
	}
	req.Header.Set("User-Agent", offUserAgent)
	req.Header.Set("Accept", "application/json")

	client := c.HTTPClient
	if client == nil {
		client = &http.Client{Timeout: 4 * time.Second}
	}
	resp, err := client.Do(req)
	if err != nil {
		return nil, err
	}
	defer resp.Body.Close()

	if resp.StatusCode != http.StatusOK {
		return nil, fmt.Errorf("openfoodfacts status %d", resp.StatusCode)
	}

	body, err := io.ReadAll(io.LimitReader(resp.Body, 2*1024*1024))
	if err != nil {
		return nil, err
	}

	var parsed offResponse
	if err := json.Unmarshal(body, &parsed); err != nil {
		return nil, err
	}
	if parsed.Product == nil {
		return nil, errors.New("product not found")
	}

	title := firstNonEmpty(
		strings.TrimSpace(parsed.Product.ProductNameRu),
		strings.TrimSpace(parsed.Product.ProductName),
		strings.TrimSpace(parsed.Product.GenericNameRu),
		strings.TrimSpace(parsed.Product.GenericName),
	)
	if !IsValidProductTitle(title) {
		return nil, errors.New("product has no valid title")
	}

	var localImageURL string
	remoteImg := firstNonEmpty(strings.TrimSpace(parsed.Product.ImageFrontURL), strings.TrimSpace(parsed.Product.ImageURL))
	if remoteImg != "" && c.ImagesDir != "" {
		if cached, err := c.downloadAndCacheImage(ctx, remoteImg); err == nil {
			localImageURL = cached
		}
	}

	ns := strings.ToUpper(strings.TrimSpace(parsed.Product.Nutriscore))
	if len(ns) > 1 || (ns != "" && (ns[0] < 'A' || ns[0] > 'E')) {
		ns = ""
	}

	return &ExternalProduct{
		GTIN:         NormalizeGTIN(gtin),
		Title:        title,
		Brand:        strings.TrimSpace(parsed.Product.Brands),
		CategorySlug: MapOFFCategoriesToSlug(parsed.Product.CategoriesTags),
		ImageURL:     localImageURL,
		Kcal100g:     extractNutriment(parsed.Product.Nutriments, "energy-kcal_100g", "energy-kcal"),
		Proteins100g: extractNutriment(parsed.Product.Nutriments, "proteins_100g", "proteins"),
		Fats100g:     extractNutriment(parsed.Product.Nutriments, "fat_100g", "fat"),
		Carbs100g:    extractNutriment(parsed.Product.Nutriments, "carbohydrates_100g", "carbohydrates"),
		Nutriscore:   ns,
	}, nil
}

func (c *OpenFoodFactsClient) downloadAndCacheImage(ctx context.Context, imgURL string) (string, error) {
	u, err := url.Parse(imgURL)
	if err != nil || (u.Scheme != "http" && u.Scheme != "https") {
		return "", errors.New("invalid image url")
	}
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, imgURL, nil)
	if err != nil {
		return "", err
	}
	req.Header.Set("User-Agent", offUserAgent)

	client := c.HTTPClient
	if client == nil {
		client = &http.Client{Timeout: 4 * time.Second}
	}
	resp, err := client.Do(req)
	if err != nil {
		return "", err
	}
	defer resp.Body.Close()

	if resp.StatusCode != http.StatusOK {
		return "", fmt.Errorf("image status %d", resp.StatusCode)
	}

	ct := strings.ToLower(strings.TrimSpace(strings.Split(resp.Header.Get("Content-Type"), ";")[0]))
	ext := imageExtFromContentType(ct)
	if ext == "" {
		return "", fmt.Errorf("unsupported content-type %q", ct)
	}

	data, err := io.ReadAll(io.LimitReader(resp.Body, maxImageBytes+1))
	if err != nil {
		return "", err
	}
	if len(data) == 0 || len(data) > maxImageBytes {
		return "", errors.New("invalid image size")
	}

	if err := os.MkdirAll(c.ImagesDir, 0o750); err != nil {
		return "", err
	}
	sum := sha256.Sum256(data)
	filename := hex.EncodeToString(sum[:]) + ext
	destPath := filepath.Join(c.ImagesDir, filename)

	if _, err := os.Stat(destPath); errors.Is(err, os.ErrNotExist) {
		tmpPath := destPath + ".tmp"
		if err := os.WriteFile(tmpPath, data, 0o640); err != nil {
			return "", err
		}
		if err := os.Rename(tmpPath, destPath); err != nil {
			_ = os.Remove(tmpPath)
			return "", err
		}
	}

	if c.PublicBaseURL == "" {
		return "/img/" + filename, nil
	}
	return c.PublicBaseURL + "/img/" + filename, nil
}

func imageExtFromContentType(ct string) string {
	switch ct {
	case "image/jpeg", "image/jpg":
		return ".jpg"
	case "image/png":
		return ".png"
	case "image/webp":
		return ".webp"
	case "image/gif":
		return ".gif"
	default:
		return ""
	}
}

func extractNutriment(m map[string]any, keys ...string) float64 {
	if m == nil {
		return 0
	}
	for _, k := range keys {
		v, ok := m[k]
		if !ok {
			continue
		}
		switch n := v.(type) {
		case float64:
			return n
		case int:
			return float64(n)
		}
	}
	return 0
}

// IsValidProductTitle rejects empty and numeric-only external product names
// while retaining legitimate names that combine digits and letters.
func IsValidProductTitle(title string) bool {
	title = strings.TrimSpace(title)
	if title == "" {
		return false
	}
	for _, r := range title {
		if unicode.IsLetter(r) {
			return true
		}
	}
	return false
}

// MapOFFCategoriesToSlug maps OpenFoodFacts category tags to our internal category slugs.
// More specific tags take precedence over broad parent tags (e.g. en:cheeses over en:dairies).
func MapOFFCategoriesToSlug(tags []string) string {
	tagSet := make(map[string]bool, len(tags))
	for _, raw := range tags {
		t := strings.ToLower(strings.TrimSpace(raw))
		tagSet[t] = true
	}

	hasAny := func(candidates ...string) bool {
		for _, c := range candidates {
			if tagSet[c] {
				return true
			}
		}
		// Substring fallback for regional variants
		for t := range tagSet {
			for _, c := range candidates {
				if strings.HasSuffix(t, ":"+strings.TrimPrefix(strings.TrimPrefix(c, "en:"), "ru:")) {
					return true
				}
			}
		}
		return false
	}

	switch {
	case hasAny("en:semi-finished-products", "en:prepared-meals", "en:ready-meals", "en:frozen-ready-meals", "en:dumplings", "en:pelmeni", "ru:полуфабрикаты", "ru:пельмени", "ru:вареники"):
		return "semi_finished"
	case hasAny("en:cheeses", "en:hard-cheeses", "en:semi-hard-cheeses", "ru:сыры"):
		return "hard_cheese"
	case hasAny("en:butters", "en:dairy-spreads", "ru:сливочное-масло"):
		return "butter"
	case hasAny("en:sour-creams", "en:cottage-cheeses", "en:quarks", "en:fromages-blancs", "ru:сметана", "ru:творог"):
		return "sour_cream_cottage"
	case hasAny("en:yogurts", "en:fermented-milk-products", "en:kefir", "en:fermented-milks", "ru:йогурты", "ru:кефир"):
		return "fermented_dairy"
	case hasAny("en:milks", "en:creams", "en:uht-milks", "ru:молоко", "ru:сливки"):
		return "milk_cream"
	case hasAny("en:dairies", "ru:молочные-продукты"):
		return "milk_cream"
	case hasAny("en:vegetable-oils", "en:olive-oils", "en:sunflower-oils", "ru:растительные-масла"):
		return "vegetable_oils"
	case hasAny("en:canned-foods", "en:caviar", "en:fish-roes", "ru:консервы", "ru:икра"):
		return "canned_caviar"
	case hasAny("en:waters", "en:beverages", "en:juices", "en:fruit-juices", "en:sodas", "en:soft-drinks", "ru:вода", "ru:напитки", "ru:соки"):
		return "drinks_water"
	case hasAny("en:berries", "ru:ягоды"):
		return "berries"
	case hasAny("en:fresh-herbs", "en:culinary-herbs", "ru:зелень"):
		return "fresh_herbs"
	case hasAny("en:root-vegetables", "en:potatoes", "en:carrots", "en:onions", "ru:корнеплоды", "ru:картофель"):
		return "root_vegetables"
	case hasAny("en:vegetables", "en:fresh-vegetables", "ru:овощи"):
		return "fresh_vegetables"
	case hasAny("en:fruits", "en:citrus", "en:apples", "en:bananas", "ru:фрукты"):
		return "fruits_citrus"
	case hasAny("en:meats", "en:poultries", "en:chickens", "en:beef", "en:pork", "ru:мясо", "ru:птица"):
		return "meat_poultry"
	case hasAny("en:seafood", "en:fishes", "en:salmons", "ru:рыба", "ru:морепродукты"):
		return "fish_seafood"
	case hasAny("en:eggs", "ru:яйца"):
		return "eggs"
	case hasAny("en:breads", "en:bakeries", "en:pastries", "ru:хлеб", "ru:выпечка"):
		return "bread_bakery"
	case hasAny("en:sauces", "en:condiments", "en:groceries", "en:pastas", "en:cereals", "ru:соусы", "ru:бакалея"):
		return "sauces_grocery"
	default:
		return "sauces_grocery"
	}
}

// ============================================================================
// Chestny Znak Optional Best-Effort API Client
// ============================================================================

type ChestnyZnakResult struct {
	ProductName   string
	HasExpiry     bool
	ExpiresAtUnix int64
}

type ChestnyZnakClient struct {
	BaseURL    string
	HTTPClient *http.Client
}

func NewChestnyZnakClient() *ChestnyZnakClient {
	return &ChestnyZnakClient{
		BaseURL: defaultCZBaseURL,
		HTTPClient: &http.Client{
			Timeout: 2500 * time.Millisecond,
		},
	}
}

func (c *ChestnyZnakClient) Lookup(ctx context.Context, rawCode string) (*ChestnyZnakResult, error) {
	if strings.TrimSpace(rawCode) == "" {
		return nil, errors.New("empty code")
	}
	baseURL := c.BaseURL
	if baseURL == "" {
		baseURL = defaultCZBaseURL
	}
	endpoint := fmt.Sprintf("%s/mobile/check?code=%s", strings.TrimRight(baseURL, "/"), url.QueryEscape(rawCode))
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, endpoint, nil)
	if err != nil {
		return nil, err
	}
	req.Header.Set("User-Agent", offUserAgent)
	req.Header.Set("Accept", "application/json")

	client := c.HTTPClient
	if client == nil {
		client = &http.Client{Timeout: 2500 * time.Millisecond}
	}
	resp, err := client.Do(req)
	if err != nil {
		return nil, err
	}
	defer resp.Body.Close()

	if resp.StatusCode != http.StatusOK {
		return nil, fmt.Errorf("crpt status %d", resp.StatusCode)
	}

	body, err := io.ReadAll(io.LimitReader(resp.Body, 512*1024))
	if err != nil {
		return nil, err
	}

	var raw map[string]any
	if err := json.Unmarshal(body, &raw); err != nil {
		return nil, err
	}

	out := &ChestnyZnakResult{}
	extractCZFields(raw, out)
	if !out.HasExpiry && out.ProductName == "" {
		return nil, errors.New("no useful fields in crpt response")
	}
	return out, nil
}

var (
	reISODate = regexp.MustCompile(`\b(\d{4})-(\d{2})-(\d{2})\b`)
	reDMYDate = regexp.MustCompile(`\b(\d{2})\.(\d{2})\.(\d{4})\b`)
)

func extractCZFields(node any, out *ChestnyZnakResult) {
	switch v := node.(type) {
	case map[string]any:
		for k, val := range v {
			kl := strings.ToLower(k)
			if !out.HasExpiry && (kl == "expiredate" || kl == "expirationdate" || kl == "expdate") {
				if ts, ok := parseFlexibleTimestamp(val); ok {
					out.HasExpiry = true
					out.ExpiresAtUnix = ts
				}
			}
			if out.ProductName == "" && (kl == "productname" || kl == "name") {
				if s, ok := val.(string); ok && strings.TrimSpace(s) != "" {
					out.ProductName = strings.TrimSpace(s)
				}
			}
			extractCZFields(val, out)
		}
	case []any:
		for _, item := range v {
			extractCZFields(item, out)
		}
	}
}

func parseFlexibleTimestamp(v any) (int64, bool) {
	switch val := v.(type) {
	case float64:
		n := int64(val)
		if n > 1_000_000_000_000 { // Unix ms
			return n / 1000, true
		}
		if n > 1_000_000_000 { // Unix sec
			return n, true
		}
	case string:
		s := strings.TrimSpace(val)
		if s == "" {
			return 0, false
		}
		for _, layout := range []string{time.RFC3339, "2006-01-02T15:04:05", "2006-01-02"} {
			if t, err := time.Parse(layout, s); err == nil {
				if layout == "2006-01-02" {
					t = time.Date(t.Year(), t.Month(), t.Day(), 23, 59, 59, 0, time.UTC)
				}
				return t.Unix(), true
			}
		}
		if m := reISODate.FindStringSubmatch(s); len(m) == 4 {
			if t, err := time.Parse("2006-01-02", m[0]); err == nil {
				return time.Date(t.Year(), t.Month(), t.Day(), 23, 59, 59, 0, time.UTC).Unix(), true
			}
		}
		if m := reDMYDate.FindStringSubmatch(s); len(m) == 4 {
			if t, err := time.Parse("02.01.2006", m[0]); err == nil {
				return time.Date(t.Year(), t.Month(), t.Day(), 23, 59, 59, 0, time.UTC).Unix(), true
			}
		}
	}
	return 0, false
}

func firstNonEmpty(vals ...string) string {
	for _, v := range vals {
		if v != "" {
			return v
		}
	}
	return ""
}
