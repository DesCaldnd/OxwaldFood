# CI и выпуск OxwaldFood

## Модель доверия

**Quality CI** и **Trusted Food release** находятся только в публичном `DesCaldnd/OxwaldFood`; отдельный CI-репозиторий не используется. Основная ветка — `main`. В настройках ветки запретите direct push, включите required PR/checks и оставьте обновление ветки владельцу. `CODEOWNERS` назначает владельца для release-инфраструктуры.

Quality jobs запускаются только при `github.actor == github.triggering_actor == DesCaldnd`; для `pull_request` дополнительно требуется `head.repo.full_name == github.repository`, поэтому fork PR не попадает на self-hosted runner. Required checks: `Go race tests` и `Flutter analyze and test`.

Release запускается только вручную с `refs/heads/main` публичного Food и только владельцем. Job использует GitHub Environment **`android-release`**: настройте required reviewer `DesCaldnd` и запретите доступ других actors. Секреты и переменные выпуска хранятся в этом environment, а не в общедоступном source. Обязательные explicit inputs: точный 40-символьный `source_commit`, `release_version`, `build_number`, `release_mode=package|publish` и `confirm=RELEASE`. Коммит должен совпадать с текущим `DesCaldnd/OxwaldFood@main`, а версия и build number — с `mobile/pubspec.yaml`.

Оба workflow используют только runner label **`oxwald-k3s`**. Runner должен быть выделен владельцу, зарегистрирован только для Food/доверенного owner scope, не быть общим с непроверенными репозиториями и не выполнять одновременно задачи с секретами.

## Переменные и секреты

Настройте их в GitHub Environment `android-release` публичного `DesCaldnd/OxwaldFood`.

| Имя | Тип | Назначение |
|---|---|---|
| `OXWALDFOOD_ANDROID_CERT_SHA256` | variable | 64 lowercase hex символа SHA-256 ожидаемого Android release certificate |
| `OXWALD_RELEASE_ENABLED` | variable | Должна быть `true` только при осознанном публичном `publish` |
| `FOOD_RELEASE_KEYSTORE_BASE64` | secret | PKCS#12 Android keystore в base64 |
| `FOOD_RELEASE_STORE_PASSWORD` | secret | Пароль PKCS#12 |
| `FOOD_RELEASE_KEY_ALIAS` | secret | Alias Android release key |
| `FOOD_RELEASE_KEY_PASSWORD` | secret | Пароль Android key |
| `FOOD_RELEASE_ED25519_PRIVATE_KEY_BASE64` | secret | Закрытый Ed25519 key в PKCS#8 PEM, закодированный base64 |
Для GitHub Releases и OxwaldPass не нужны PAT, app-specific owner token или refresh token. Package job имеет только `contents: read` и не получает `id-token`. Отдельный publish job использует встроенный `GITHUB_TOKEN` с `contents: write` и GitHub OIDC с `id-token: write`. Существующие legacy secrets больше не читаются workflow; удалять их отдельно не требуется.

Release trust anchor создан локально. `ecosystem/oxwaldfood-release-ed25519.b64` содержит стандартный base64 ровно **32 raw bytes** нового публичного Ed25519-ключа. Его private key в формате base64 от PKCS#8 PEM находится только в ignored-пути `code-rules-tools/private/food-release-ed25519.txt`; файл и каталог ограничены ACL текущего владельца. Не печатайте содержимое и не передавайте его через команды, логи или сторонние сервисы.

Владелец вручную открывает локальный private-файл и копирует его значение в GitHub Environment secret `FOOD_RELEASE_ED25519_PRIVATE_KEY_BASE64`. Это единственный допустимый канал передачи release private key; агент этого не выполняет. Владелец также вручную заполняет `FOOD_RELEASE_KEYSTORE_BASE64`, `FOOD_RELEASE_STORE_PASSWORD`, `FOOD_RELEASE_KEY_ALIAS` и `FOOD_RELEASE_KEY_PASSWORD` из существующего Android signing material вне Git. Keystore и пароли не входят в release trust anchor и не должны читаться инструментами подготовки.

`OXWALDFOOD_ANDROID_CERT_SHA256` остаётся обязательным отдельным trust anchor. Публичный IBook certificate pin не переносится автоматически: он подтверждает IBook signer, но найденные public config не подтверждают общий Oxwald release certificate. Владелец должен задать подтверждённый Food/Android fingerprint.

На runner должны быть Bash, Python 3, Go с поддержкой race detector/CGO, Java 17, Flutter 3.47.9, Android SDK 36, build-tools 36.0.0, NDK 28.2.13676358, `git`, `gh`, `curl`, `base64` и `sha256sum`. Composite action устанавливает pinned Flutter/Java/Android и использует `flutter pub get --enforce-lockfile`.

## Подпись и содержимое выпуска

Gradle требует все четыре Android signing parameter для любой release-задачи. В CI keystore создаётся с `umask 077` во временной папке runner, передаётся через `FOOD_*` environment и удаляется trap-обработчиком. Локально по-прежнему поддерживаются `~/.android/keystores/oxwald-release.properties` и `mobile/android/key.properties`; значения `FOOD_*` имеют приоритет.

`tools/AndroidReleaseSignature.java` вычисляет SHA-256 APK, подписывает **32 raw bytes digest** алгоритмом Ed25519 и записывает ровно **64 raw bytes** в `OxwaldFood-android.apk.sig`. Это не подпись hex-текста и не подпись всего APK. Публичный ключ проверяется до записи подписи. `SHA256SUMS` имеет формат `<64 lowercase hex>  OxwaldFood-android.apk\n`.

GitHub Release `v{version}` содержит только:

- `OxwaldFood-android.apk`;
- `SHA256SUMS`;
- `OxwaldFood-android.apk.sig`.

Канонический URL APK:

```text
https://github.com/DesCaldnd/OxwaldFood/releases/download/v{version}/OxwaldFood-android.apk
```

Публикация идемпотентна: существующий тег должен указывать на reviewed commit; неизвестные assets, prerelease, отличающиеся или неполные public assets отклоняются без `--clobber`. Draft дополняется недостающими файлами, затем все три публичных download побайтно сверяются с локальным bundle. APK проверяется по pinned certificate, `applicationId`, versionName/versionCode и наличию Flutter libraries для arm64-v8a, armeabi-v7a и x86_64.

## OxwaldPass

`tools/release.dart` использует GitHub Actions OIDC по контракту OxwaldPass `v0.1.12`. Перед GitHub publication выполняется `POST https://oxwald.ru/pass/releases/oxwald.food/verify` с единственным полем `sourceSha`. После проверки публичных GitHub assets выполняется `POST https://oxwald.ru/pass/releases/oxwald.food` с полями `sourceSha`, `version`, `buildNumber`, `platform=ANDROID`, `downloadUrl`, `sha256`, `signatureEd25519` и `changelog`. Audience OIDC token: `https://oxwald.ru/pass/releases/oxwald.food`. Token запрашивается заново для каждого вызова через `ACTIONS_ID_TOKEN_REQUEST_*`; bearer token и response body не логируются и не записываются на диск. Возвращённая сервером release record должна точно совпасть с подписанным запросом. Package mode не выполняет OIDC или Pass publication.

Production требует однократного добавления следующей записи в существующий `GITHUB_RELEASE_PUBLISHERS_JSON` OxwaldPass. Это подготовленный payload, а не выполненное изменение production:

```json
"oxwald.food": {
  "repository": "DesCaldnd/OxwaldFood",
  "repository_id": "1482179108",
  "owner_id": "77827817",
  "branch": "main",
  "environment": "android-release",
  "workflow": ".github/workflows/release.yml",
  "runner": "self-hosted",
  "assets": {
    "ANDROID": "OxwaldFood-android.apk"
  }
}
```

Runner указан `self-hosted`, потому что publish job запускается на `oxwaldfood-public-k3s`. OxwaldPass проверит repository/owner numeric IDs, environment, workflow и commit, `refs/heads/main`, actor, runner_environment и audience. Не объединяйте этот фрагмент с production config без сохранения существующих publisher entries.

### Регистрация приложения

`tools/oxwaldpass_registration.py` работает с `/pass/api/v1/admin/apps` через `https://oxwald.ru/pass`. Без аргументов он только печатает локальный JSON payload, не выполняя сеть:

```bash
python -B tools/oxwaldpass_registration.py
```

Для `--check` или `--apply` нужен app-specific owner token в `OXWALD_PASS_OWNER_TOKEN`. Существующие `allowed_scopes`, `redirect_uris` и неизвестные manifest fields сохраняются; snake_case aliases заменяются каноническими полями исходного `ecosystem/app-manifest.json`. Инструмент печатает точный список изменяемых полей, не печатает token, а после записи повторно читает catalog и требует нулевой diff. Повторный `--apply` без изменений не выполняет POST.

```bash
python -B tools/oxwaldpass_registration.py --check
python -B tools/oxwaldpass_registration.py --apply
```

Эти команды не запускались при подготовке инфраструктуры.

## Локальные безопасные проверки

```bash
bash scripts/test_release_tools.sh
```

Временные ключи и dry-run output создаются только под `code-rules-tools/` и удаляются после тестов; `registration-dry-run.json` содержит лишь публичный manifest. Java integration test генерирует одноразовую Ed25519 пару, подписывает fixture APK, проверяет round trip и отклонение tampered APK. Python тесты используют fake Android/GitHub/Pass boundaries; Dart тесты поднимают только loopback fake GitHub OIDC и OxwaldPass release endpoints. Удалённая публикация и реальные секреты не нужны.
