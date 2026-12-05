<p align="center">
  <img src="docs/design/icon/oxwaldfood_logo.png" alt="OxwaldFood Logo" width="140" />
</p>

# OxwaldFood

Домашняя система учёта продуктов питания, сроков годности и списков покупок.

## Структура репозитория

- `proto/oxwaldfood/v1/oxwaldfood.proto` — единый gRPC/Protobuf v3 контракт
- `server/` — Go + gRPC + HTTP + PostgreSQL 17 сервер (`h2c` на одном порту `:8080`)
- `mobile/` — Android-приложение на Flutter (Material 3, оффлайн SQLite, ML Kit Barcode & CPU Date OCR)
- `deploy/k3s/oxwaldfood.yaml` — манифесты Kubernetes (k3s: PostgreSQL 17 + OxwaldFood + Traefik Ingress `https://oxwald.ru/food`)
- `dist/OxwaldFood-android.apk` — подписанный release APK (ключ подписи хранится вне репозитория в `~/.android/keystores/`)

## Основные возможности

- **Сканер + Конвейер «Разбор пакета»:** EAN-13/8, GS1 DataMatrix («Честный ЗНАК») с контролем обязательности маркировки для молочной продукции/воды/соков/консервов, весовые штрихкоды супермаркетов `20–29` (PLU + автоизвлечение веса в граммах) и локальное on-device распознавание напечатанных дат (Google ML Kit Text Recognition на CPU).
- **Зоны хранения и группировка `×N` (FEFO):** Холодильник, Морозилка, Полка; одинаковые товары группируются в один стек с действиями по принципу «сначала ближайший срок», пересчётом после вскрытия `min(исходный, вскрытие + срок_после_вскрытия)` и проверкой допустимости заморозки (`ALLOWED` / `WARN_QUALITY` / `FORBIDDEN`).
- **Интерактивный таймлайн годности** и карточки товаров с превью/КБЖУ из Open Food Facts (с локальным кэшированием картинок на сервере) + 43 предзаполненных весовых продукта РФ.
- **Списки покупок:** галочки, повторяющиеся push-напоминания по дням недели (например, каждое воскресенье в 11:00) и шаринг живой интерактивной веб-ссылкой `https://oxwald.ru/food/s/<token>`.
- **Оффлайн-режим:** локальная SQLite БД на Android с outbox-синхронизацией по gRPC.

## Запуск тестов

```bash
# Go-сервер
cd ~/OxwaldFood/server && go test -race -v ./...

# Flutter Android-клиент
cd ~/OxwaldFood/mobile && /opt/flutter/bin/flutter analyze && /opt/flutter/bin/flutter test
```

## Аутентификация

OxwaldFood не имеет отдельного мастер-пароля или собственного JWT secret. Приложение использует OxwaldPass OAuth 2.0 с PKCE/Device Authorization Grant, client ID `oxwald.food` и scopes `openid profile email`. Сервер проверяет OxwaldPass JWT через публичный JWKS и запрашивает состав групп через `GroupsService`. Настройки клиента описаны в [mobile/README.md](mobile/README.md).

## CI и выпуск

Owner-only self-hosted quality checks и release для публичной ветки `main`, Ed25519 sidecar, GitHub Releases и регистрация в OxwaldPass описаны в [docs/release.md](docs/release.md). Release secrets находятся в GitHub Environment `android-release`; отдельный CI-репозиторий не используется. Локальные проверки release-инструментов без секретов и сети: `bash scripts/test_release_tools.sh`.

## Деплой в k3s

Манифест требует `DATABASE_URL`, `PASS_GRPC_ADDR` и использует публичный `PASS_JWKS_URL`; старые `OWNER_PASSWORD` и `JWT_SECRET` не нужны. Секреты создаются и изменяются только владельцем вне Git; команды чтения паролей в документации намеренно отсутствуют.

```bash
cd ~/OxwaldFood/server && CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -trimpath -ldflags="-s -w" -o ~/OxwaldFood/bin/oxwaldfood-server ./cmd/server
KUBECONFIG=~/.kube/config kubectl -n oxwaldfood rollout restart deployment/oxwaldfood
```

## Сторонние компоненты

OxwaldFood лицензирован владельцем под [Apache-2.0](LICENSE) — только сам Food. Происхождение vendored protobuf stubs и Roboto описано в [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md); эта лицензия не назначается OxwaldApi/OxwaldDesign и не изменяет их upstream.
