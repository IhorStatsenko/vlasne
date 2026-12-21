# Roadmap: Власне (Vlasne / Власне²)

**Цільовий файл у репозиторії:** `docs/roadmap.md`

---

## Статус модулів

### Блок 00: Підготовка та проєктування
* [x] **Модуль 00_00: Концепція та загальний план (`docs/modules/00_00_overview.md`)**
  * Зафіксовано позиціонування «Власне²», стек (Flutter, Riverpod, Freezed, Drift SQLite + Wasm, Google Drive `appDataFolder`), Online-First запис та Single-Device сесію.
* [x] **Модуль 00_01: Функціональні вимоги MVP (`docs/modules/00_01_prd_mvp.md`)**
  * Погоджено User Stories та Acceptance Criteria (QA) для 6 модулів MVP, безкоштовні публічні API, локалізацію UK/EN, відмову від PDF та AI.
* [x] **Модуль 00_02: Модель даних та JSON-контракт (`docs/modules/00_02_data_model_and_json_contract.md`)**
  * Схема таблиць Drift, UUID v4, `Decimal` як `String`, `transferGroupId`, `fxRateSnapshot`, єдиний JSON-снепшот із `ETag` і `checksum`, перевірка сумісності Drift Wasm та CORS для Web.
* [x] **Модуль 00_03: Хмарні акаунти та безпека (`docs/modules/00_03_cloud_accounts_and_security.md`) — Dev/Test етап завершено**
  * Налаштовано Google Cloud Console (Google Drive API + OAuth Consent Screen у режимі Testing для `http://localhost:8080` та дефолтного Android `com.example.vlasne`).
  * Задеплоєно та перевірено тестову версію stateless CORS-проксі (`infra/cors_proxy/worker.js` → `https://vlasne-cors-proxy.ihorstatsenko.workers.dev`).
  * Політика конфіденційності (текст UK/EN підготовлено у специфікації; публікація відкладена до pre-deploy).

### Блок 01: Ініціалізація застосунку
* [x] **Модуль 01_01: Ініціалізація Flutter, структури та локалізації**
  * Розгорнуто Flutter-проєкт (Android, iOS, Web) у `d:/dev/projects/vlasne`, створено Feature-first структуру `lib/`, підключено Riverpod, Freezed, `json_serializable`, Drift (SQLite + Web Wasm: `web/sqlite3.wasm`, `web/drift_worker.dart.js`), `AppConfig` (`CORS_PROXY_BASE_URL`) та локалізацію `flutter_localizations` (`l10n.yaml`, `app_uk.arb`, `app_en.arb`).
  * Перевірено `android/app/build.gradle.kts`: `applicationId` збігається з `com.example.vlasne` у Google Cloud Console.
  * Перевірено `.gitignore` (`.wrangler/` ігнорується), пройдено `flutter analyze`, `flutter test` та ручний запуск на Web (`http://localhost:8080`) і Android (`R5CY80CF6WJ`).
* [x] **Модуль 01_02: Ядро БД Drift та базові провайдери**
  * Реалізовано утиліти (`DecimalUtils`, `UuidUtils`), 14 enum, Freezed-моделі та `build.yaml` (`explicit_to_json`).
  * Налаштовано всі 12 таблиць Drift з індексами, `PRAGMA foreign_keys = ON`, `AppDatabase` (Mobile + Web Wasm) та Riverpod-провайдери (`appDatabaseProvider`, `userSettingsProvider`).
  * Верифіковано через `build_runner`, `flutter analyze` і `flutter test` (18/18 тестів).

### Блок 02: UI-фундамент (Дизайн-система та Обігові кошти)
* [x] **Модуль 02_01: Дизайн-система, токени та спільні адаптивні віджети**
  * Світла/темна тема Material 3 (`VlasneColors`, `VlasneSpacing`, `VlasneRadii`, `VlasneBreakpoints`, `VlasneTypography`), `MoneyAmountText` (`tabularFigures`), `SyncStatusBanner`, `AdaptiveTwoColumnRow`, `showAdaptiveFormModal`, `VlasneScaffold`.
* [x] **Модуль 02_02: UI Дашборда, Рахунків, Операцій та мультивалютних переказів**
  * Реалізовано за візуальними референсами Stitch (`vlasne_design_system.md`, `01_net_worth_dashboard_desktop.html`–`04_multicurrency_transfer_modal.html`): плаваючий мобільний pill-бар навігації з окремою круглою кнопкою `+`, 5 вкладок у `HomeShell` із `PopScope`, адаптивний `DashboardScreen` (на мобільному Currency Rates у самому низу), `AccountsScreen`, `AccountDetailsScreen` та модальні форми створення/редагування рахунку, операцій/коригування балансу й мультивалютних переказів через `Decimal`.
  * Виконано QA-фікси для Web і Android: повноширинний `CustomScrollView` із `VlasneCenteredSliver` (`maxWidth: 1200`), скролований `NavigationRail` для landscape, відступ `max(viewInsets.bottom, max(viewPadding.bottom, padding.bottom))` у `showModalBottomSheet`, адаптивні поля переказу та підтримка системної кнопки «Назад».
  * Верифіковано: `flutter analyze` (без зауважень), `flutter test` (35/35 тестів пройдено), ручне QA на Web та Android пройдено.

---

##### Блок 03: MVP v0.1 — Liquid Cash (перший робочий реліз)
*Архітектурна зміна:* замість подальшого накопичення UI-моків, спершу запускаємо вертикальний «робочий скелет» (Walking Skeleton) для обігових коштів із реальною БД, курсами валют і синхронізацією в Google Drive.

* [x] **Модуль 03_01: Google Sign-In + Drive appDataFolder клієнт**
  * Реалізовано `GoogleAuthService` (`google_sign_in` v7, scope виключно `https://www.googleapis.com/auth/drive.appdata`), Web OAuth popup + fallback отримання `email`/`displayName` через `/drive/v3/about`, Android `authenticate()` + негайний `authorizeScopes(...)`.
  * Реалізовано `GoogleDriveClient` для `appDataFolder/vlasne_backup_v1.json` (`find`, `read`, `create`, `update` з `If-Match`, fallback на `version`/`headRevisionId` для Web CORS, один автоматичний retry на `401`, обробка `412 Precondition Failed`).
  * Верифіковано: `flutter analyze` (без зауважень), `flutter test` (44/44 тестів), ручне QA на Web та Android пройдено.
* [x] **Модуль 03_02: Single-Device Sync Engine та ручний JSON-бекап**
  * Додано `VlasneBackupEnvelope` (реекспорт із `lib/core/models/backup_models.dart`), `kCurrentBackupSchemaVersion = 1`, детермінований SHA-256 `ChecksumHelper`, чистий Dart-мігратор `JsonBackupMigrator` (захист від перезапису новішої `schemaVersion` -> `needsAppUpdate`).
  * Реалізовано `DriftBackupService` з атомарним `importEnvelopeAtomic` усередині `db.transaction(...)` (без затирання локальних кеш-таблиць `fx_rates_cache`, `depo_securities_cache`, `market_quotes_cache`, `sync_metadata`).
  * Реалізовано `SyncEngine` (локальний UUID v4 `deviceId`, `debounce` 1800ms, детекція `hijacked`, `offlineReadOnly` через `connectivity_plus`), а також кросплатформний ручний експорт/імпорт `.json` через `file_picker` v13.
  * Спрощено UX конфлікту сесій до єдиної адаптивної модалки `SyncAuthModal` (Web `Dialog` / Mobile `showModalBottomSheet`) з однією кнопкою дії: «Увійти через Google» (`unauthenticated`) / «Підключитися та оновити дані» (`hijacked`, `reconnectAndPull()`). В `offlineReadOnly` модалка не показується.
  * Виправлено QA-баг із застарілим `etag`/`version` у `sync_metadata` після `takeOverSession`/`pullFromDrive`.
  * Верифіковано: `flutter gen-l10n`, `flutter analyze` (без зауважень), `flutter test` (77/77 тестів), ручне QA на Web та Android пройдено.
  * *Заплановано на 04_02:* додати Welcome Screen для найпершого входу, коли в Google Drive ще немає `vlasne_backup_v1.json`.
* [ ] **Модуль 04_01: Валюти та публічні API (через CORS-проксі)**
  * Інтеграція НБУ, Monobank та ПриватБанк через `https://vlasne-cors-proxy.ihorstatsenko.workers.dev`, кешування в `fx_rates_cache`, примусове оновлення (кнопка на Web / Pull-to-Refresh + кнопка на Mobile).
* [ ] **Модуль 04_02: Реальний Drift + Riverpod для Рахунків, Операцій, Переказів і мінімальних Налаштувань**
  * Заміна моків у вже готових екранах 02_02 на живі таблиці Drift (`accounts`, `transactions`, `user_settings`, `fx_rates_cache`).
  * Підключення US-1.1–US-1.3 (уключно з парним редагуванням/видаленням `transferGroupId` і переглядом усіх транзакцій за період AC-6.1.5).
  * Welcome Screen для найпершого завантаження, коли в Google Drive ще немає резервної копії.
  * Мінімальний екран **Налаштувань**: мова (UK/EN), основна валюта (UAH/USD/EUR), джерело курсу, Google Sign-In, статус синку, ручний експорт/імпорт `.json`.

---

### Вертикальні інкременти (End-to-End: БД + Логіка + UI + Тести)
* [ ] **Реліз v0.2 — Депозити та кредити (`02_03a` + `04_03`)**
  * UI (Stitch → Flutter) + логіка Drift/Riverpod для `deposits` і `loans`: податковий режим (`bank_tax_agent` 23% за замовчуванням / `self_calculated`), закриття депозиту на обіговий рахунок, облік кредиту як пасиву.
* [ ] **Реліз v0.3 — ОВДП (`02_03b` + `05_01`)**
  * Завантаження й локальне кешування довідника НБУ (`depo_securities_cache`), пошук за повним ISIN або 4–6 останніми цифрами, ручна ціна покупки, автогенерація графіка купонів і погашення.
* [ ] **Реліз v0.4 — Інвестиції та крипто (`02_03c` + `05_02`)**
  * Закордонні акції/ETF (публічні API), українські акції (ручна оцінка `isManualPricing`), криптовалюти (точність `Decimal` до 8 знаків), базовий P&L та фіксація дивідендів.
* [ ] **Реліз v0.5 — Планувальник Cash Flow та фіналізація Dashboard (`02_04` + `06_01` + `06_02`)**
  * Єдина стрічка майбутніх потоків (ручні + автоподії з депозитів, ОВДП, кредитів).
  * Модальне вікно підтвердження/коригування подій Cash Flow (`US-5.3` / `AC-5.3.2`: вибір рахунку, фактична сума та дата) без «тихих» змін балансу.
  * Повна поліровка `DashboardScreen`: фільтри `includeInNetWorth`, індикатор «враховано X з Y активів», фінальний UX-прохід по «Останніх операціях» і «Найближчому Cash Flow».

---

### Блок 07–08: QA, Реліз та Наступні фази
* [ ] **Модуль 08_01: Наскрізне QA (Android, iOS, Web + CORS + Offline Read-Only)**
* [ ] **Модуль 08_02: Реліз MVP (Google Play, App Store, Web)**
* [ ] **Phase 2 (Автоматизація):** Monobank API, імпорт CSV/XLSX-виписок, періодичні оновлення котирувань за TTL, локальний захист (PIN / біометрія).
* [ ] **Phase 3 (Розширена аналітика):** Історія динаміки Net Worth, XIRR / TWR, курсові різниці, фінансові цілі та What-If сценарії.

---

## Pre-deploy / Pre-production Checklist (перед релізом 08_02)
* [ ] **Google Cloud Console (перехід із Testing у In Production):**
  * `applicationId` підтверджено як `com.example.vlasne`; перед релізом додати Release SHA-1 та Google Play App Signing SHA-1 для Android OAuth Client ID (`00_03`).
  * Створити iOS OAuth Client ID (Bundle ID) та прописати URL scheme у `ios/Runner/Info.plist`.
  * Додати реальний продакшн-домен у **Authorized JavaScript Origins** (Web OAuth Client ID) на додачу до `http://localhost:8080`.
  * Зареєструвати пошту `support.vlasne@gmail.com` та вказати її у **User support email**.
  * Підтвердити домен у Google Search Console, переключити статус із Testing на In Production і пройти Brand Verification.
* [ ] **Політика конфіденційності (Privacy Policy):**
  * Вказати актуальну дату набрання чинності та зареєстровану пошту `support.vlasne@gmail.com` у тексті UK / EN (`00_03`, розділ 4).
  * Опублікувати сторінку (на сайті або GitHub Pages) і додати посилання в Google Cloud Console, Google Play та App Store.
* [ ] **Cloudflare Worker (`infra/cors_proxy/worker.js`):**
  * Зараз задеплоєна тестова версія (`https://vlasne-cors-proxy.ihorstatsenko.workers.dev`) для `localhost`. Перед продакшн-релізом замінити `"https://vlasne.app"` у `ALLOWED_ORIGINS` на реальний продакшн-домен Flutter Web та повторно виконати `wrangler deploy` (`00_03`).
* [ ] **Flutter Web build config:**
  * Передати актуальний `--dart-define=CORS_PROXY_BASE_URL=https://vlasne-cors-proxy.ihorstatsenko.workers.dev` у продакшн-збірку Web.
* [ ] **Web-хостинг (Drift Wasm + Google Sign-In):**
  * Додати один конфігураційний файл для обраного хостингу (`web/_headers` для Cloudflare Pages або `firebase.json` для Firebase Hosting): `.wasm` має віддаватися з `Content-Type: application/wasm`, а `Cross-Origin-Opener-Policy` — зі значенням `same-origin-allow-popups` (не `same-origin`), щоб працювали OAuth-попапи Google Sign-In (`00_02`, `00_03`).
* [ ] **Безпека репозиторію (`.gitignore`):**
  * Перевірити, що `.wrangler/` (зокрема `.wrangler/cache/wrangler-account.json`), `*.jks`, `key.properties` і локальні секрети не відстежуються Git.

---

## Пам’ятка команд для ручного QA-тестування
Запускати з папки `d:/dev/projects/vlasne`:
* **Перевірка списку пристроїв:** `flutter devices`
* **Перевірка у браузері (Web):** `flutter run -d web-server --web-port=8080 --dart-define=CORS_PROXY_BASE_URL=https://vlasne-cors-proxy.ihorstatsenko.workers.dev` → відкрити в Chrome `http://localhost:8080`
* **Перевірка на фізичному смартфоні по USB:** `flutter run -d R5CY80CF6WJ`
* **Перевірка коду та тестів (без збірки):** `flutter analyze` та `flutter test`
* **Керування під час `flutter run`:** `r` (Hot Reload), `R` (Hot Restart), `q` (вихід).