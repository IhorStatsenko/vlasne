### Roadmap: Власне (Vlasne / Власне²)
**Цільовий файл у репозиторії:** `docs/roadmap.md`

#### Статус модулів

##### Блок 00: Підготовка та проєктування
* [x] **Модуль 00_00: Концепція та загальний план (`docs/modules/00_00_overview.md`)**
  * Зафіксовано позиціонування «Власне²», стек (Flutter, Riverpod, Freezed, Drift SQLite + Wasm, Google Drive `appDataFolder`), Online-First запис та Single-Device сесію.
* [x] **Модуль 00_01: Функціональні вимоги MVP (`docs/modules/00_01_prd_mvp.md`)**
  * Погоджено User Stories та Acceptance Criteria (QA) для 6 модулів MVP, безкоштовні публічні API, локалізацію UK/EN, відмову від PDF та AI.
* [x] **Модуль 00_02: Модель даних та JSON-контракт (`docs/modules/00_02_data_model_and_json_contract.md`)**
  * Схема таблиць Drift, UUID v4, Decimal як String, `transferGroupId`, `fxRateSnapshot`, єдиний JSON-снепшот із ETag і checksum, перевірка сумісності Drift Wasm та CORS для Web.
* [x] **Модуль 00_03: Хмарні акаунти та безпека (`docs/modules/00_03_cloud_accounts_and_security.md`) — Dev/Test етап завершено**
  * Налаштовано Google Cloud Console (Google Drive API + OAuth Consent Screen у режимі `Testing` для `http://localhost:8080` та дефолтного Android `com.example.vlasne`).
  * Задеплоєно та перевірено тестову версію stateless CORS-проксі (`infra/cors_proxy/worker.js` → `https://vlasne-cors-proxy.ihorstatsenko.workers.dev`).
  * Політика конфіденційності (текст UK/EN підготовлено у специфікації; публікація відкладена до pre-deploy).

##### Блок 01: Ініціалізація застосунку
* [x] **Модуль 01_01: Ініціалізація Flutter, структури та локалізації**
  * Розгорнуто Flutter-проєкт (Android, iOS, Web) у `d:/dev/projects/vlasne`, створено Feature-first структуру `lib/`, підключено Riverpod, Freezed, `json_serializable`, Drift (SQLite + Web Wasm: `web/sqlite3.wasm`, `web/drift_worker.dart.js`), `AppConfig` (`CORS_PROXY_BASE_URL`) та локалізацію `flutter_localizations` (`l10n.yaml`, `app_uk.arb`, `app_en.arb`).
  * Перевірено `android/app/build.gradle.kts`: `applicationId` збігається з `com.example.vlasne` у Google Cloud Console.
  * Перевірено `.gitignore` (`.wrangler/` ігнорується), пройдено `flutter analyze`, `flutter test` та ручний запуск на Web (`http://localhost:8080`) і Android (`R5CY80CF6WJ`).

* [x] **Модуль 01_02: Ядро БД Drift та базові провайдери**
  * Реалізовано утиліти (`DecimalUtils`, `UuidUtils`), 14 enum, Freezed-моделі та `build.yaml` (`explicit_to_json`).
  * Налаштовано всі 12 таблиць Drift з індексами, `PRAGMA foreign_keys = ON`, `AppDatabase` (Mobile + Web Wasm) та Riverpod-провайдери (`appDatabaseProvider`, `userSettingsProvider`).
  * Верифіковано через `build_runner`, `flutter analyze` і `flutter test` (18/18 тестів).

###### Блок 02: UI-шар та дизайн-система
* [x] **Модуль 02_01: Дизайн-система, токени та спільні адаптивні віджети**
  * Світла/темна тема Material 3 (`VlasneColors`, `VlasneSpacing`, `VlasneRadii`, `VlasneBreakpoints`, `VlasneTypography`), `MoneyAmountText` (`tabularFigures`), `SyncStatusBanner`, `AdaptiveTwoColumnRow`, `showAdaptiveFormModal`, `VlasneScaffold`.
* [x] **Модуль 02_02: UI Дашборда, Рахунків, Операцій та мультивалютних переказів**
  * Реалізовано за візуальними референсами Stitch (`vlasne_design_system.md`, `01_net_worth_dashboard_desktop.html`–`04_multicurrency_transfer_modal.html`): плаваючий мобільний pill-бар навігації з окремою круглою кнопкою `+`, 5 вкладок у `HomeShell` із `PopScope`, адаптивний `DashboardScreen` (на мобільному `Currency Rates` у самому низу), `AccountsScreen`, `AccountDetailsScreen` та модальні форми створення/редагування рахунку, операцій/коригування балансу й мультивалютних переказів через `Decimal`.
  * Виконано QA-фікси для Web і Android: повноширинний `CustomScrollView` із `VlasneCenteredSliver` (`maxWidth: 1200`), скролований `NavigationRail` для landscape, відступ `max(viewInsets.bottom, max(viewPadding.bottom, padding.bottom))` у `showModalBottomSheet`, адаптивні поля переказу та підтримка системної кнопки «Назад».
  * Верифіковано: `flutter analyze` (без зауважень), `flutter test` (35/35 тестів пройдено), ручне QA на Web та Android пройдено.
* [ ] **QA UX follow-ups (наступні модулі `02_04` / `04_02` / `06_01`):**
  * «Найближчий грошовий потік»: натискання на елемент має відкривати модальне вікно підтвердження/коригування з вибором рахунку списання/зарахування, фактичної суми та дати (US-5.3 / AC-5.3.2).
  * «Останні операції»: натискання на елемент має відкривати модальне вікно редагування транзакції (AC-1.3.4); натискання «Усі» має відкривати повний екран/модал транзакцій із фільтром за періодом (AC-6.1.5).
* [ ] **Модуль 02_03: Екрани Депозитів, Кредитів, ОВДП та Інвестицій**
* [ ] **Модуль 02_04: Екрани Планувальника Cash Flow та Налаштувань**

##### Блок 03: Синхронізація та приватність (Core Sync)
* [ ] **Модуль 03_01: Google Sign-In та Drive `appDataFolder` клієнт**
* [ ] **Модуль 03_02: Single-Device Sync Engine (`activeDeviceId` + `ETag`) та ручний JSON-експорт/імпорт**

##### Блок 04–06: Бізнес-модулі MVP
* [ ] **Модуль 04_01: Валюти та публічні API (НБУ, Monobank, ПриватБанк)**
* [ ] **Модуль 04_02: Обігові кошти та зв'язані мультивалютні перекази**
* [ ] **Модуль 04_03: Депозити (податковий агент / самостійний розрахунок) та кредити**
* [ ] **Модуль 05_01: ОВДП (API НБУ `depo_securities`, пошук за 4–6 цифрами ISIN, автогенерація купонів)**
* [ ] **Модуль 05_02: Закордонні/українські акції та криптовалюти**
* [ ] **Модуль 06_01: Планувальник Cash Flow та підтвердження фактичних зарахувань**
* [ ] **Модуль 06_02: Консолідований дашборд Net Worth та фільтри активів**

##### Блок 07–08: QA, Реліз та Наступні фази
* [ ] **Модуль 08_01: Наскрізне QA (Android, iOS, Web + CORS + Offline Read-Only)**
* [ ] **Модуль 08_02: Реліз MVP (Google Play, App Store, Web)**
* [ ] **Phase 2 (Автоматизація):** Monobank API, імпорт CSV/XLSX-виписок, періодичні оновлення котирувань за TTL, локальний захист (PIN / біометрія).
* [ ] **Phase 3 (Розширена аналітика):** Історія динаміки Net Worth, XIRR / TWR, курсові різниці, фінансові цілі та What-If сценарії.

---

#### Pre-deploy / Pre-production Checklist (перед релізом 08_02)
* [ ] **Google Cloud Console (перехід із `Testing` у `In Production`):**
  * `applicationId` підтверджено як `com.example.vlasne`; перед релізом додати Release SHA-1 та Google Play App Signing SHA-1 для Android OAuth Client ID (`00_03`).
  * Створити iOS OAuth Client ID (Bundle ID) та прописати URL scheme у `ios/Runner/Info.plist`.
  * Додати реальний продакшн-домен у **Authorized JavaScript Origins** (Web OAuth Client ID) на додачу до `http://localhost:8080`.
  * Зареєструвати пошту `support.vlasne@gmail.com` та вказати її у **User support email**.
  * Підтвердити домен у Google Search Console, переключити статус із `Testing` на `In Production` і пройти Brand Verification.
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

#### Пам’ятка команд для ручного QA-тестування
Запускати з папки `d:/dev/projects/vlasne`:
* **Перевірка списку пристроїв:** `flutter devices`
* **Перевірка у браузері (Web):** `flutter run -d web-server --web-port=8080 --dart-define=CORS_PROXY_BASE_URL=https://vlasne-cors-proxy.ihorstatsenko.workers.dev` → відкрити в Chrome `http://localhost:8080`
* **Перевірка на фізичному смартфоні по USB:** `flutter run -d R5CY80CF6WJ`
* **Перевірка коду та тестів (без збірки):** `flutter analyze` та `flutter test`
* **Керування під час `flutter run`:** `r` (Hot Reload), `R` (Hot Restart), `q` (вихід).
