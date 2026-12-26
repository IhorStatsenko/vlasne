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

* [x] **Модуль 03_01: Google Sign-In + Drive `appDataFolder` клієнт**
  * Авторизація Google (Web OAuth popup + email через `/drive/v3/about` + Android `serverClientId` = Web Client ID), доступ виключно до `drive.appdata`, читання/запис `vlasne_backup_v1.json` із підтримкою `ETag` / fallback на `version`.
* [x] **Модуль 03_02: Single-Device Sync Engine та ручний JSON-бекап**
  * `VlasneBackupEnvelope` (SHA-256 `checksum`, `JsonBackupMigrator`, атомарний `DriftBackupService`), контроль `activeDeviceId` + `ETag`/`version`, детекція конфліктів (`hijacked`), Offline Read-Only режим, `SyncAuthModal` (`reconnectAndPull`), ручний експорт/імпорт `.json`.
  * Верифікація: `flutter gen-l10n`, `flutter analyze` — чисто, `flutter test` — 77/77 passed, ручне QA на Web і Android пройдено.
* [x] **Модуль 04_01: Валюти та публічні API (через CORS-проксі)**
  * Реалізовано `lib/features/fx_rates/`: НБУ (`bank.gov.ua`), Monobank (`api.monobank.ua/bank/currency`), ПриватБанк (`api.privatbank.ua/p24api/pubinfo?exchange&coursid=5`).
  * Маршрутизація на Web (`kIsWeb`) через `AppConfig.corsProxyBaseUrl` (`https://vlasne-cors-proxy.ihorstatsenko.workers.dev`), на Mobile — напряму.
  * Кешування в `fx_rates_cache` (Drift, TTL 24 год) із fallback на кеш при офлайні/HTTP 429, точна `Decimal`-конвертація (`FxConverter`), інтеграція `CurrencyRatesCard` у `DashboardScreen` (ручне оновлення + Pull-to-Refresh на Mobile) та перерахунок `dashboardSummaryProvider`.
  * Верифікація: `flutter gen-l10n`, `flutter analyze` — чисто, `flutter test` — 97/97 passed, ручне QA на Web і Android пройдено.
* [x] **Модуль 04_02: Реальний Drift + Riverpod для Рахунків, Операцій, Переказів і мінімальних Налаштувань**
  * Заміна моків у готових екранах `02_02` на живі таблиці Drift (`accounts`, `transactions`, `user_settings`, `fx_rates_cache`) із `Decimal`-математикою.
  * Підключено `US-1.1`–`US-1.3` (уключно з парним мультивалютним переказом, редагуванням і видаленням через `transferGroupId` / `linkedTransactionId` і переглядом транзакцій за період `AC-6.1.5`).
  * Реалізовано `SettingsScreen`: мова (UK/EN), базова валюта (UAH/USD/EUR), джерело курсів валют, тема оформлення, Google Sign-In, статус синку, перемикач `showWelcomeModal` і ручний експорт/імпорт `.json`.
  * **`04_02+fix01` — Strict Auth Gate та UX-рефакторинг входу:**
    * Замінено старі `WelcomeScreen` та банерний флоу `SyncAuthModal` на суворий **Auth Gate** (`WelcomeModal` → `LoginModal`) поверх чистого фону `scaffoldBackgroundColor` (без витоку фінансових даних і мерехтіння до завершення входу).
    * Додано поле `showWelcomeModal` (`bool`, за замовчуванням `true`) у таблицю Drift `user_settings` (міграція `schemaVersion = 2`) та модель `UserSettingsModel` (`@Default(true)` для зворотної сумісності зі старими JSON-бекапами).
    * `WelcomeModal`: опис застосунку, внутрішнє модальне вікно «Політика конфіденційності» (UK/EN з `00_03`), перемикач мови (`uk` / `en`), кнопка «Вийти» (прихована на Web, `SystemNavigator.pop()` на Android) і чекбокс «Не показувати при вході» у футері (під кнопками), стан якого зберігається через `pendingShowWelcomeModal` після входу/pull із Drive і синхронізується з `SettingsScreen`.
    * `LoginModal`: вхід через Google, посилання для створення Google-акаунта (`url_launcher`), суворий офлайн-стан (блокує кнопку входу з повторною перевіркою з’єднання), повідомлення про перехоплення *«Сесія активна на іншому пристрої. Для продовження виконайте вхід повторно.» / “Session is active on another device. Please sign in again to continue.”*, а також модальне вікно створення першого рахунку після ініціалізації нової БД на Google Drive.
    * Миттєва детекція перехоплення сесії при поверненні фокусу (`AppLifecycleState.resumed` / Web `window.focus` & `visibilitychange`) і перед мутаціями (`ensureWritableAsync()`), автоматичне закриття всіх відкритих форм на root `Navigator` та скидання активної вкладки на `DashboardScreen` (`0`).
  * Верифікація: `flutter gen-l10n`, `flutter analyze` (без зауважень), `flutter test` (усі тести зелені).
* [x] **Модуль `04_02_fix02`: UI/UX polish pass (Огляд, логотип V², Profile Popover, Donut Chart, FX dropdown)**
  * Vector app logo (`VlasneLogo`): single theme-agnostic `assets/images/vlasne_logo.svg` via `flutter_svg` (transparent background, white `V²` glyph tinted dynamically via `colorScheme.primary` / `onPrimary`).
  * Navigation Shell & Profile Popover: renamed first tab/header from "Дашборд" / "Dashboard" to **"Огляд"** / **"Overview"** with subtitle **"Консолідований капітал і грошовий потік"**; removed theme toggle button from `NavigationRail` / Mobile Top App Bar (theme stays in `SettingsScreen`). Added circular `ProfileAvatarButton` (fetches `photoLink` from Google Drive `about.get` on Web without extra OAuth scopes; deterministic `codeUnits`-hash fallback color + white initial when no photo) with compact popover (Avatar/Name/Email -> "Вийти" -> "Політика конфіденційності").
  * Dashboard layout (`768px` breakpoint): Desktop (`>= 768`) 67%/33% top row (`Власний капітал` / `Курси валют`) and 50%/50% second row (`Структура капіталу` left; `Найближчий Cash Flow` + `Останні операції` stacked right). Mobile (`< 768`) vertical stack with `Курси валют` at the bottom. Unified card header typography (`title-lg` 18px Desktop / `title-md` 15px Mobile).
  * Capital Structure: replaced progress bars with a `Decimal`-based **Donut Chart** showing positive asset categories in Okabe–Ito colorblind-safe palette (matching `8px` dots, no bars) and separated `Кредити` liability below a divider.
  * Currency Rates (`CurrencyRatesCard`): replaced 3 bank filter chips with a single compact interactive dropdown pill (`PopupMenuButton<FxRateSource>`) and aligned rate numbers flush-right with `FittedBox` / `tabularFigures` (zero overflow at `768px`/`1024px`).
  * Verified: `flutter gen-l10n`, `flutter analyze` (No issues found), `flutter test` (122/122 passed), manual QA on Web and Android passed.
* [x] **Модуль 04_02_fix03: Accounts Tab UX/UI, Credit/Target Rules, Bank/Service & Sticky Headers**
  * Clean `AccountType` enum rename: `cash`, `debit_card`, `credit_card`, `bank_account`, `other` (removed old `card` / `envelope`).
  * Drift `schemaVersion = 4` (`accounts` optional columns: `cardLast4`, `creditLimit`, `gracePeriodDays`, `reminderDaysBefore`, `targetAmount`, `bankName`) + JSON backup export/import support.
  * Exact `Decimal` balance rules (`AccountRules`): `balance >= 0` for non-credit accounts; `credit_card` supports negative debt (`>= -creditLimit`) mapped to Liabilities (`Кредити`) on `DashboardScreen`.
  * `AccountFormModal`: dynamic `_AccountNameAutocompleteField` (`OverlayPortal`, presets + saved custom names per type, scrollable `> 5`), combined `Bank / Service` autocomplete (`Icons.keyboard_arrow_down`, Ukrainian banks + Revolut/Wise/Payoneer + saved custom), `cardNumber` masked to last 4 digits, `credit_card` field order (`Номер картки` -> `Баланс` -> `Кредитний ліміт`), select-all on focus for Balance and Reminder days, `320px`-safe modal padding/buttons.
  * `AccountsScreen`: grouped by `AccountType` with `ReorderableListView.builder` (`sortOrder` persisted in Drift via `onReorderItem`), 5-row mobile layout (`< 768px`, tested at `320px`), two-layer inline progress bar with adaptive dark-mode contrast (`computeLuminance() > 0.20`) and 3 credit utilization thresholds (`<= 75%`, `> 75%`, `> 90%`), split `VlasneTooltip` (`1s` independent per-widget timer, no instant-show warmup).
  * Shared `VlasneStickyHeaderDelegate` + compact `36px` header buttons applied to both **«Огляд»** (`DashboardScreen`) and **«Рахунки»** (`AccountsScreen`).
  * Verified: `flutter gen-l10n`, `build_runner`, `flutter analyze` (No issues found), `flutter test` (`140/140 passed`), manual QA on Web and Android passed.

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