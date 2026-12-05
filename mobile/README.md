# OxwaldFood mobile

Android-клиент OxwaldFood на Flutter: локальный учёт продуктов и сроков годности, сканирование, списки покупок и синхронизация с сервером.

## Проверки

```bash
flutter pub get --enforce-lockfile
flutter analyze --no-pub
flutter test --no-pub
```

Release-версия и Android `versionCode` задаются одним полем `version: x.y.z+N` в `pubspec.yaml`. Сборка release требует Android signing config; параметры и безопасный CI описаны в [../docs/release.md](../docs/release.md).

## OxwaldPass

Аутентификация делегирована OxwaldPass через OAuth 2.0 Authorization Code с PKCE и Device Authorization Grant. Приложение использует client ID `oxwald.food`, scopes `openid profile email`, Android redirect `oxwald-sso://android` и не имеет отдельного локального мастер-пароля. Доступ к API проверяется сервером по OxwaldPass JWT и группам.

## Сторонние компоненты

Vendored generated protobuf stubs и тестовые шрифты перечислены в [../THIRD_PARTY_NOTICES.md](../THIRD_PARTY_NOTICES.md). Отсутствие upstream `LICENSE` у OxwaldApi/OxwaldDesign зафиксировано как факт без присвоения им лицензии. Apache-2.0 относится только к Food; upstream-репозитории этим проектом не изменяются.
