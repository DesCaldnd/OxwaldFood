package httpweb

import (
	"context"
	"encoding/json"
	"errors"
	"html/template"
	"io"
	"net/http"
	"os"
	"path/filepath"
	"strings"
	"time"

	pb "github.com/oxwald/oxwaldfood/server/gen/oxwaldfood/v1"
	"github.com/oxwald/oxwaldfood/server/internal/store"
	"golang.org/x/net/http2"
	"golang.org/x/net/http2/h2c"
	"google.golang.org/grpc"
)

type Server struct {
	store         *store.Store
	imagesDir     string
	publicBaseURL string
	grpcServer    *grpc.Server
	shareTmpl     *template.Template
}

func NewServer(st *store.Store, imagesDir, publicBaseURL string, grpcServer *grpc.Server) *Server {
	absImgDir, err := filepath.Abs(imagesDir)
	if err != nil {
		absImgDir = imagesDir
	}
	return &Server{
		store:         st,
		imagesDir:     absImgDir,
		publicBaseURL: strings.TrimRight(publicBaseURL, "/"),
		grpcServer:    grpcServer,
		shareTmpl:     template.Must(template.New("share").Parse(sharePageHTML)),
	}
}

// Handler returns the h2c-enabled HTTP/2 + HTTP/1.1 multiplexing handler for gRPC and HTTP routes.
func (s *Server) Handler() http.Handler {
	h2s := &http2.Server{}
	return h2c.NewHandler(http.HandlerFunc(s.serveHTTP), h2s)
}

func (s *Server) serveHTTP(w http.ResponseWriter, r *http.Request) {
	req := r
	trimmedPath := trimFoodPrefix(r.URL.Path)
	if trimmedPath != r.URL.Path {
		req = r.Clone(r.Context())
		req.URL.Path = trimmedPath
		req.URL.RawPath = ""
	}

	// Route gRPC over HTTP/2 to grpc.Server.
	if s.grpcServer != nil && req.ProtoMajor == 2 && strings.HasPrefix(req.Header.Get("Content-Type"), "application/grpc") {
		s.grpcServer.ServeHTTP(w, req)
		return
	}

	path := req.URL.Path
	switch {
	case path == "/healthz" && (req.Method == http.MethodGet || req.Method == http.MethodHead):
		s.handleHealthz(w, req)
	case strings.HasPrefix(path, "/img/") && (req.Method == http.MethodGet || req.Method == http.MethodHead):
		s.handleImage(w, req)
	case strings.HasPrefix(path, "/s/"):
		s.handleShareRoute(w, req)
	default:
		http.NotFound(w, req)
	}
}

func trimFoodPrefix(p string) string {
	if p == "/food" {
		return "/"
	}
	if strings.HasPrefix(p, "/food/") {
		return strings.TrimPrefix(p, "/food")
	}
	return p
}

func (s *Server) handleHealthz(w http.ResponseWriter, r *http.Request) {
	ctx, cancel := context.WithTimeout(r.Context(), 2*time.Second)
	defer cancel()

	w.Header().Set("Content-Type", "application/json; charset=utf-8")
	if err := s.store.Ping(ctx); err != nil {
		w.WriteHeader(http.StatusServiceUnavailable)
		_ = json.NewEncoder(w).Encode(map[string]string{"status": "error", "error": "database unavailable"})
		return
	}
	w.WriteHeader(http.StatusOK)
	_ = json.NewEncoder(w).Encode(map[string]string{"status": "ok"})
}

func (s *Server) handleImage(w http.ResponseWriter, r *http.Request) {
	name := strings.TrimPrefix(r.URL.Path, "/img/")
	if name == "" ||
		strings.Contains(name, "/") ||
		strings.Contains(name, "\\") ||
		strings.Contains(name, "..") ||
		strings.ContainsRune(name, '\x00') ||
		filepath.Base(name) != name {
		http.Error(w, "invalid image filename", http.StatusBadRequest)
		return
	}

	fullPath := filepath.Clean(filepath.Join(s.imagesDir, name))
	prefix := s.imagesDir + string(os.PathSeparator)
	if !strings.HasPrefix(fullPath, prefix) {
		http.Error(w, "forbidden", http.StatusForbidden)
		return
	}

	info, err := os.Stat(fullPath)
	if err != nil || info.IsDir() {
		http.NotFound(w, r)
		return
	}

	w.Header().Set("Cache-Control", "public, max-age=604800, immutable")
	w.Header().Set("X-Content-Type-Options", "nosniff")
	http.ServeFile(w, r, fullPath)
}

func (s *Server) handleShareRoute(w http.ResponseWriter, r *http.Request) {
	rest := strings.TrimPrefix(r.URL.Path, "/s/")
	rest = strings.Trim(rest, "/")
	if rest == "" {
		http.NotFound(w, r)
		return
	}

	parts := strings.Split(rest, "/")
	// GET /s/{token}
	if len(parts) == 1 && (r.Method == http.MethodGet || r.Method == http.MethodHead) {
		s.handleSharePage(w, r, parts[0])
		return
	}

	// POST /s/{token}/items/{id}/toggle
	if len(parts) == 4 && parts[1] == "items" && parts[3] == "toggle" && r.Method == http.MethodPost {
		s.handleShareToggle(w, r, parts[0], parts[2])
		return
	}

	http.NotFound(w, r)
}

type shareTemplateData struct {
	Title        string
	Editable     bool
	Items        []*pb.ShoppingListItem
	CheckedCount int
	TotalCount   int
}

func (s *Server) handleSharePage(w http.ResponseWriter, r *http.Request, token string) {
	list, err := s.store.GetShoppingListByShareToken(r.Context(), token, s.publicBaseURL)
	if err != nil {
		w.Header().Set("Content-Type", "text/html; charset=utf-8")
		w.WriteHeader(http.StatusNotFound)
		_, _ = io.WriteString(w, notFoundShareHTML)
		return
	}

	checked := 0
	for _, it := range list.Items {
		if it.IsChecked {
			checked++
		}
	}

	w.Header().Set("Content-Type", "text/html; charset=utf-8")
	w.Header().Set("Cache-Control", "no-store")
	w.Header().Set("X-Content-Type-Options", "nosniff")
	_ = s.shareTmpl.Execute(w, shareTemplateData{
		Title:        list.Title,
		Editable:     list.ShareEditable,
		Items:        list.Items,
		CheckedCount: checked,
		TotalCount:   len(list.Items),
	})
}

func (s *Server) handleShareToggle(w http.ResponseWriter, r *http.Request, token, itemID string) {
	w.Header().Set("Content-Type", "application/json; charset=utf-8")

	list, err := s.store.GetShoppingListByShareToken(r.Context(), token, s.publicBaseURL)
	if err != nil {
		if errors.Is(err, store.ErrNotFound) {
			w.WriteHeader(http.StatusNotFound)
			_ = json.NewEncoder(w).Encode(map[string]string{"error": "shared list not found"})
			return
		}
		w.WriteHeader(http.StatusInternalServerError)
		_ = json.NewEncoder(w).Encode(map[string]string{"error": "internal error"})
		return
	}

	if !list.ShareEditable {
		w.WriteHeader(http.StatusForbidden)
		_ = json.NewEncoder(w).Encode(map[string]string{"error": "list is read-only"})
		return
	}

	var target *pb.ShoppingListItem
	for _, it := range list.Items {
		if it.Id == itemID {
			target = it
			break
		}
	}
	if target == nil {
		w.WriteHeader(http.StatusNotFound)
		_ = json.NewEncoder(w).Encode(map[string]string{"error": "item not found in list"})
		return
	}

	// Optional JSON body {"is_checked": true|false}; if absent, flip current state.
	desired := !target.IsChecked
	if r.Body != nil {
		body, _ := io.ReadAll(io.LimitReader(r.Body, 4096))
		if len(strings.TrimSpace(string(body))) > 0 {
			var payload struct {
				IsChecked *bool `json:"is_checked"`
			}
			if err := json.Unmarshal(body, &payload); err == nil && payload.IsChecked != nil {
				desired = *payload.IsChecked
			}
		}
	}

	updated, err := s.store.SetSharedShoppingItemChecked(r.Context(), token, target.Id, desired, time.Now().Unix())
	if err != nil {
		w.WriteHeader(http.StatusInternalServerError)
		_ = json.NewEncoder(w).Encode(map[string]string{"error": "failed to update item"})
		return
	}

	w.WriteHeader(http.StatusOK)
	_ = json.NewEncoder(w).Encode(map[string]any{
		"id":         updated.Id,
		"is_checked": updated.IsChecked,
	})
}

const notFoundShareHTML = `<!DOCTYPE html>
<html lang="ru">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>OxwaldFood — Список не найден</title>
<style>
  body { margin: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; background: #110D22; color: #F5F3FF; display: flex; align-items: center; justify-content: center; min-height: 100vh; padding: 24px; box-sizing: border-box; }
  .card { max-width: 400px; width: 100%; background: #1A1433; border: 1px solid #2D2452; border-radius: 20px; padding: 28px; text-align: center; }
  h1 { margin: 0 0 10px; font-size: 20px; color: #F5F3FF; }
  p { margin: 0; font-size: 15px; color: #A79EC7; line-height: 1.5; }
</style>
</head>
<body>
  <div class="card">
    <h1>Список не найден</h1>
    <p>Ссылка недействительна или владелец закрыл доступ к этому списку покупок.</p>
  </div>
</body>
</html>`

const sharePageHTML = `<!DOCTYPE html>
<html lang="ru">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
<title>{{.Title}} — OxwaldFood</title>
<style>
  :root {
    --bg: #110D22;
    --surface: #1A1433;
    --surface-checked: #151029;
    --border: #2D2452;
    --text: #F5F3FF;
    --muted: #A79EC7;
    --blue: #3B82F6;
    --teal: #2DD4BF;
  }
  * { box-sizing: border-box; -webkit-tap-highlight-color: transparent; }
  body {
    margin: 0;
    background: var(--bg);
    color: var(--text);
    font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Inter, sans-serif;
    min-height: 100vh;
    padding: 20px 16px 40px;
  }
  .container { max-width: 520px; margin: 0 auto; }
  .header { margin-bottom: 18px; }
  .brand {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    font-size: 12px;
    font-weight: 700;
    letter-spacing: 0.08em;
    text-transform: uppercase;
    color: var(--teal);
    margin-bottom: 8px;
  }
  .badge {
    display: inline-block;
    padding: 3px 9px;
    border-radius: 999px;
    font-size: 11px;
    font-weight: 600;
    background: rgba(59, 130, 246, 0.16);
    color: var(--blue);
    margin-left: 8px;
    text-transform: none;
    letter-spacing: 0;
  }
  h1 { margin: 0 0 12px; font-size: 26px; font-weight: 700; line-height: 1.2; }
  .progress-row { display: flex; justify-content: space-between; align-items: center; font-size: 13px; color: var(--muted); margin-bottom: 8px; }
  .progress-bar { height: 6px; border-radius: 999px; background: #241C42; overflow: hidden; }
  .progress-fill { height: 100%; background: linear-gradient(90deg, var(--blue), var(--teal)); width: 0%; transition: width 0.25s ease; }
  .list { list-style: none; padding: 0; margin: 18px 0 0; display: flex; flex-direction: column; gap: 10px; }
  .item {
    display: flex;
    align-items: center;
    gap: 14px;
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: 16px;
    padding: 14px 16px;
    transition: background 0.2s, border-color 0.2s, opacity 0.2s;
  }
  .item.editable { cursor: pointer; }
  .item.editable:active { transform: scale(0.99); }
  .item.checked { background: var(--surface-checked); border-color: rgba(45, 212, 191, 0.28); opacity: 0.72; }
  .checkbox {
    width: 24px;
    height: 24px;
    min-width: 24px;
    border-radius: 8px;
    border: 2px solid var(--blue);
    display: flex;
    align-items: center;
    justify-content: center;
    transition: all 0.2s;
  }
  .item.checked .checkbox { background: var(--teal); border-color: var(--teal); }
  .checkmark { width: 14px; height: 14px; display: none; color: #110D22; }
  .item.checked .checkmark { display: block; }
  .item-body { flex: 1; min-width: 0; }
  .item-title { font-size: 16px; font-weight: 600; word-break: break-word; }
  .item.checked .item-title { text-decoration: line-through; color: var(--muted); }
  .item-qty { font-size: 13px; color: var(--muted); margin-top: 2px; }
  .empty { text-align: center; padding: 40px 20px; color: var(--muted); background: var(--surface); border: 1px dashed var(--border); border-radius: 16px; margin-top: 20px; }
</style>
</head>
<body>
  <div class="container">
    <div class="header">
      <div class="brand">
        OxwaldFood
        {{if .Editable}}
          <span class="badge">Можно отмечать</span>
        {{else}}
          <span class="badge">Только чтение</span>
        {{end}}
      </div>
      <h1>{{.Title}}</h1>
      <div class="progress-row">
        <span id="progressText">{{.CheckedCount}} из {{.TotalCount}} куплено</span>
      </div>
      <div class="progress-bar"><div class="progress-fill" id="progressFill"></div></div>
    </div>

    {{if .Items}}
    <ul class="list" id="shoppingList">
      {{range .Items}}
      <li class="item {{if $.Editable}}editable{{end}} {{if .IsChecked}}checked{{end}}" data-id="{{.Id}}" data-checked="{{if .IsChecked}}true{{else}}false{{end}}">
        <div class="checkbox" aria-hidden="true">
          <svg class="checkmark" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3.2" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"></polyline></svg>
        </div>
        <div class="item-body">
          <div class="item-title">{{.Title}}</div>
          {{if .QuantityLabel}}<div class="item-qty">{{.QuantityLabel}}</div>{{end}}
        </div>
      </li>
      {{end}}
    </ul>
    {{else}}
      <div class="empty">Список пока пуст</div>
    {{end}}
  </div>

<script>
(function() {
  const editable = {{if .Editable}}true{{else}}false{{end}};
  const listEl = document.getElementById('shoppingList');
  const progressText = document.getElementById('progressText');
  const progressFill = document.getElementById('progressFill');

  function updateProgress() {
    if (!listEl) return;
    const items = listEl.querySelectorAll('.item');
    const total = items.length;
    let checked = 0;
    items.forEach(el => { if (el.dataset.checked === 'true') checked++; });
    if (progressText) progressText.textContent = checked + ' из ' + total + ' куплено';
    if (progressFill) progressFill.style.width = total > 0 ? Math.round((checked / total) * 100) + '%' : '0%';
  }

  updateProgress();

  if (!editable || !listEl) return;

  const basePath = window.location.pathname.replace(/\/+$/, '');
  listEl.addEventListener('click', async (ev) => {
    const item = ev.target.closest('.item');
    if (!item || item.dataset.busy === '1') return;
    const id = item.dataset.id;
    const prev = item.dataset.checked === 'true';
    const next = !prev;

    item.dataset.busy = '1';
    item.dataset.checked = next ? 'true' : 'false';
    item.classList.toggle('checked', next);
    updateProgress();

    try {
      const resp = await fetch(basePath + '/items/' + encodeURIComponent(id) + '/toggle', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ is_checked: next })
      });
      if (!resp.ok) throw new Error('HTTP ' + resp.status);
      const data = await resp.json();
      const confirmed = !!data.is_checked;
      item.dataset.checked = confirmed ? 'true' : 'false';
      item.classList.toggle('checked', confirmed);
    } catch (e) {
      item.dataset.checked = prev ? 'true' : 'false';
      item.classList.toggle('checked', prev);
    } finally {
      item.dataset.busy = '0';
      updateProgress();
    }
  });
})();
</script>
</body>
</html>`
