# Хмарні акаунти та безпека: Власне (Vlasne / Власне²)

**Модуль:** 00_03_Хмарні_акаунти_та_безпека  
**Версія документа:** 1.1  
**Цільовий файл у репозиторії:** `docs/modules/00_03_cloud_accounts_and_security.md`  
**Пов'язані файли:** `infra/cors_proxy/worker.js`, `infra/cors_proxy/wrangler.toml`, `GEMINI.md`, `docs/roadmap.md`, `docs/modules/00_01_prd_mvp.md` (v1.4), `docs/modules/00_02_data_model_and_json_contract.md`

---

## 1. Мета модуля та принципи безпеки («Власне²»)

Модуль визначає інфраструктурну та юридичну основу для запуску **Власне (Vlasne)** на платформах Android, iOS та Web без власного бекенду (**Zero-Backend Privacy**):

1. **Авторизація та синхронізація через Google Drive (`appDataFolder`):** мінімально необхідний scope `https://www.googleapis.com/auth/drive.appdata`, який надає доступ виключно до прихованої папки застосунку.
2. **Stateless CORS-проксі для Flutter Web:** легкий Cloudflare Worker (`infra/cors_proxy/worker.js`), що проксує виключно публічні курси та котирування без передачі персональних даних або токенів.
3. **Політика конфіденційності (Privacy Policy):** двомовний документ (UK / EN) для публікації на сайті / GitHub Pages та подання у Google Cloud Console, Google Play та App Store.
4. **Безпека Web-хостингу та секретів:** коректні HTTP-заголовки для Drift Wasm (`application/wasm`) і Google Sign-In (`same-origin-allow-popups`), а також правила зберігання ключів і ідентифікаторів у репозиторії.

---

## 2. Налаштування Google Cloud Console та OAuth 2.0

> **Поточний статус (Dev/Test):** налаштовано для тестування (`Testing` mode) — Web origin `http://localhost:8080` та дефолтний Android Package Name `com.example.vlasne`. Після ініціалізації Flutter-проєкту (Модуль `01_01`) потрібно звірити `applicationId` у `android/app/build.gradle.kts`, а перед продакшн-релізом (`08_02`) — додати продакшн-домен, iOS Client ID, Release SHA-1 та пошту `support.vlasne@gmail.com`.

### 2.1. Створення проєкту та увімкнення Google Drive API
1. Відкрийте [Google Cloud Console](https://console.cloud.google.com/) і створіть новий проєкт (наприклад, `vlasne-app`).
2. Перейдіть до **APIs & Services → Library**, знайдіть **Google Drive API** і натисніть **Enable**.

### 2.2. Налаштування OAuth Consent Screen
1. Перейдіть до **Google Auth platform → Overview / Branding** (або **APIs & Services → OAuth consent screen**).
2. Оберіть тип користувачів **External** (доступний для будь-якого Google-акаунту).
3. Заповніть обов'язкові поля:
   - **App name:** `Власне (Vlasne)`
   - **User support email:** для тестування — пошта розробника; **перед продакшн-релізом** зареєструвати та вказати `support.vlasne@gmail.com`
   - **App logo:** квадратний логотип 120×120 px (PNG/JPG) — обов'язково перед Brand Verification
   - **App domain (заповнюється перед продакшн-релізом):**
     - Application home page: реальний продакшн-домен (або GitHub Pages)
     - Privacy policy link: URL опублікованої сторінки (див. розділ 4)
     - Terms of service link: опціонально або посилання на сторінку умов
   - **Authorized domains:** додайте кореневий домен перед переходом у Production.
4. На етапі розробки (Publishing status: **Testing**) додайте тестові Google-акаунти у розділі **Audience → Test users** (ліміт до 100 користувачів).

### 2.3. Налаштування OAuth Scopes (`drive.appdata`)
1. Перейдіть до **Data Access → Add or remove scopes**.
2. Додайте виключно один Drive scope:
   - `https://www.googleapis.com/auth/drive.appdata` — *"See, create, and delete its own configuration data in your Google Drive"* ([OAuth 2.0 Scopes for Google APIs](https://developers.google.com/identity/protocols/oauth2/scopes)).
3. **Важлива класифікація:** згідно з [Choose Google Drive API scopes](https://developers.google.com/workspace/drive/api/guides/api-specific-auth), `drive.appdata` належить до категорії **Non-sensitive scopes**. Це означає, що застосунок **не потребує** проходження складної перевірки Sensitive/Restricted Scopes або щорічного платного аудиту безпеки (CASA).

### 2.4. Створення OAuth Client ID для кожної платформи

Перейдіть до **Clients → Create Client** (або **APIs & Services → Credentials → Create Credentials → OAuth client ID**) та створіть окремі клієнти для кожної платформи:

| Платформа | Application type | Обов'язкові параметри | Де використовується у Flutter |
| :--- | :--- | :--- | :--- |
| **Android (Debug)** | Android | **Package name:** дефолтний `com.example.vlasne` (після `01_01` **обов'язково звірити** з `applicationId` у `android/app/build.gradle.kts`)<br>**SHA-1:** відбиток `~/.android/debug.keystore` | Автоматично підхоплюється `google_sign_in` за Package Name + SHA-1 |
| **Android (Release / Play)** | Android | **Package name:** фінальний `applicationId`<br>**SHA-1:** окремий OAuth Client ID для release upload key та окремий для **App signing key certificate** з Google Play Console | Обов'язково додати обидва SHA-1 перед релізом у Google Play |
| **iOS** | iOS | **Bundle ID:** із `ios/Runner.xcodeproj` (додати перед тестуванням / релізом на iOS) | Скопіюйте `iOS URL scheme` (`com.googleusercontent.apps.<ID>`) у `ios/Runner/Info.plist` (`CFBundleURLSchemes`) та `GIDClientID` |
| **Web** | Web application | **Authorized JavaScript origins:**<br>• `http://localhost:8080` (налаштовано для dev)<br>• реальний продакшн-домен (додати перед релізом `08_02`)<br>**Authorized redirect URIs:** не обов'язкові для GIS popup flow | Передати у `web/index.html` (`<meta name="google-signin-client_id" content="...">`) або в `GoogleSignIn(clientId: ...)` |

Команди для отримання SHA-1 на Android:
```bash
# Debug keystore (macOS / Linux / Git Bash)
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android

# Release keystore
keytool -list -v -keystore /path/to/upload-keystore.jks -alias upload
```

### 2.5. Вимоги до верифікації OAuth для публічного релізу
1. Переконайтеся, що домен головної сторінки та Privacy Policy підтверджений у [Google Search Console](https://search.google.com/search-console) на тому самому Google-акаунті, що володіє проєктом Cloud Console.
2. У **OAuth Consent Screen** переключіть статус із **Testing** на **In Production**.
3. Оскільки використовується лише **non-sensitive scope** (`drive.appdata`), подається лише базова **Brand Verification** (перевірка назви застосунку, логотипу та посилань на Privacy Policy — зазвичай займає 2–3 робочі дні).
4. **Застереження:** не перемикайте статус у Production без підтвердженої Privacy Policy та домену, інакше при перевищенні ліміту у 100 користувачів авторизація буде заблокована екраном *"This app isn't verified"*.

---

## 3. Stateless CORS-проксі (Cloudflare Worker)

> **Поточний статус (Dev/Test):** тестову версію задеплоєно на **`https://vlasne-cors-proxy.ihorstatsenko.workers.dev`** і перевірено для `Origin: http://localhost:8080`. **Перед продакшн-релізом (`08_02`)** потрібно оновити `ALLOWED_ORIGINS` у `infra/cors_proxy/worker.js` на реальний домен Flutter Web та повторно виконати `wrangler deploy`.

### 3.1. Архітектура та білий список публічних API
На Android та iOS запити до публічних API виконуються напряму. На **Flutter Web** (`kIsWeb`) браузер блокує запити до доменів без заголовків CORS ([MDN CORS](https://developer.mozilla.org/ru/docs/Web/HTTP/Guides/CORS)). Проксі `infra/cors_proxy/worker.js` реалізований як повністю **stateless** воркер на [Cloudflare Workers](https://developers.cloudflare.com/workers/):

- Дозволені лише методи `GET` та `OPTIONS` (preflight).
- Жодних довільних URL (`?url=...` заборонено для захисту від SSRF). Працює виключно параметр `source` зі строгою валідацією аргументів.
- Заголовки `Cookie`, `Authorization` та IP користувача не пересилаються до апстрімів.
- Edge-кешування через `caches.default` (спільний кеш незалежно від `Origin`) знижує навантаження та дотримується лімітів API (зокрема 1 запит / 5 хв для [Monobank API](https://api.monobank.ua/docs/index.html)).

| Ключ `source` | Цільовий публічний URL | Валідовані параметри | TTL кешу | Призначення |
| :--- | :--- | :--- | :--- | :--- |
| `nbu_rates` | [NBU Exchange API](https://bank.gov.ua/NBUStatService/v1/statdirectory/exchange?json) | `date` (`YYYYMMDD`), `valcode` (`[A-Z]{3}`) | 3600 с (1 год) | Офіційний курс НБУ для Net Worth |
| `nbu_ovdp` | [NBU Depo Securities](https://bank.gov.ua/depo_securities?json) | — | 86400 с (24 год) | Довідник випусків ОВДП |
| `monobank` | [Monobank Currency API](https://api.monobank.ua/bank/currency) | — | 300 с (5 хв) | Віджет курсів Monobank |
| `privatbank` | [PrivatBank PubInfo API](https://api.privatbank.ua/p24api/pubinfo?json&exchange&coursid=11) | `coursid` (`5` або `11`, дефолт `11`) | 300 с (5 хв) | Віджет курсів ПриватБанк |
| `stock_quote` | [Yahoo Finance Chart API](https://query1.finance.yahoo.com/v8/finance/chart/AAPL?interval=1d&range=1d) | `symbol` (`^[A-Z0-9.\-^=]{1,15}$`) | 300 с (5 хв) | Котирування закордонних акцій / ETF |
| `crypto_quote` | [Binance Spot Ticker](https://api.binance.com/api/v3/ticker/price?symbol=BTCUSDT) або [CoinGecko Simple Price](https://api.coingecko.com/api/v3/simple/price?ids=bitcoin&vs_currencies=usd) | `symbol` (`^[A-Z0-9]{2,20}$`) або `ids` (`^[a-z0-9,\-]{1,100}$`) + `vs_currencies` | 60 с (1 хв) | Котирування криптовалют |

Повний код воркера зберігається у файлі `infra/cors_proxy/worker.js`.

### 3.2. Деплой Cloudflare Worker
1. Встановіть Wrangler CLI (локально в середовищі розробника):
   ```bash
   npm install -g wrangler
   wrangler login
   ```
2. У директорії `infra/cors_proxy/` налаштовано `wrangler.toml`:
   ```toml
   name = "vlasne-cors-proxy"
   main = "worker.js"
   compatibility_date = "2026-12-01"
   ```
3. **Перед продакшн-деплоєм (`08_02`):** відкрийте `infra/cors_proxy/worker.js` та замініть плейсхолдер `https://vlasne.app` у масиві `ALLOWED_ORIGINS` на реальний продакшн-домен Flutter Web. Для dev-тестування `localhost` / `127.0.0.1` уже дозволений через `LOCALHOST_ORIGIN_REGEX`.
4. Задеплойте Worker:
   ```bash
   cd infra/cors_proxy
   wrangler deploy
   ```
5. Перевірка працездатності (`https://vlasne-cors-proxy.ihorstatsenko.workers.dev`):
   ```bash
   curl -i -H "Origin: http://localhost:8080" "https://vlasne-cors-proxy.ihorstatsenko.workers.dev/?source=nbu_rates"
   ```
   У відповіді має бути статус `200 OK`, заголовок `Access-Control-Allow-Origin: http://localhost:8080` та `X-Cache: MISS` (на другому запиті — `X-Cache: HIT`).

### 3.3. Інтеграція з Flutter Web (`--dart-define`)
У Dart-коді базовий URL проксі зчитується через константу часу компіляції:
```dart
const String corsProxyBaseUrl = String.fromEnvironment(
  'CORS_PROXY_BASE_URL',
  defaultValue: '',
);
```
Передача параметра при локальному запуску або збірці Web:
```bash
# Локальний запуск у Chrome
flutter run -d web-server --web-port=8080 \
  --dart-define=CORS_PROXY_BASE_URL=https://vlasne-cors-proxy.ihorstatsenko.workers.dev

# Продакшн-збірка Flutter Web
flutter build web --release \
  --dart-define=CORS_PROXY_BASE_URL=https://vlasne-cors-proxy.ihorstatsenko.workers.dev
```
На Android та iOS параметр `CORS_PROXY_BASE_URL` не використовується (`if (kIsWeb && corsProxyBaseUrl.isNotEmpty)`).

---

## 4. Політика конфіденційності (Privacy Policy — UK / EN)

> **Поточний статус:** публікація відкладена до етапу підготовки релізу (`08_02`). **Перед публікацією потрібно:**
> 1. Зареєструвати поштову скриньку `support.vlasne@gmail.com`.
> 2. Поставити актуальну дату набрання чинності (`[ДД.ММ.РРРР]` / `[YYYY-MM-DD]`).
> 3. Опублікувати сторінку на сайті або GitHub Pages і додати її URL у Google Cloud Console, Google Play та App Store.

### 4.1. Українська версія (UK)

> **Політика конфіденційності застосунку «Власне (Vlasne)»**
>
> **Дата набрання чинності:** [ДД.ММ.РРРР]
>
> Застосунок **«Власне (Vlasne)»** створено за принципом **«Власне²» (Zero-Backend Privacy)**: ми не маємо власних серверів для зберігання або обробки ваших фінансових даних.
>
> **1. Які дані ми не збираємо**
> Розробник не збирає, не зберігає на своїх серверах і не передає третім особам ваші баланси, транзакції, переліки активів, депозити, кредити, ОВДП, інвестиції чи фінансові плани. У застосунку відсутні рекламні трекери та системи профілювання.
>
> **2. Локальне зберігання та синхронізація через Google Drive (`appDataFolder`)**
> - Усі ваші фінансові записи зберігаються локально на вашому пристрої (у базі даних SQLite / браузерному сховищі).
> - Для синхронізації між пристроями застосунок використовує виключно ваш особистий хмарний диск **Google Drive** через офіційний інтерфейс Google Drive API з мінімальним рівнем доступу (`https://www.googleapis.com/auth/drive.appdata`).
> - Цей дозвіл надає доступ **лише до прихованої системної папки застосунку (`appDataFolder`)** для збереження та читання резервної копії ваших даних (`vlasne_backup_v1.json`). Застосунок **не має доступу** до жодних інших ваших файлів, документів або папок на Google Drive.
> - Передача даних між вашим пристроєм і Google Drive відбувається напряму через захищене з'єднання HTTPS без участі серверів розробника.
>
> **3. Отримання публічних ринкових котирувань і курсів валют**
> - Для відображення актуальних курсів валют (НБУ, Monobank, ПриватБанк), довідника ОВДП та ринкових котирувань акцій або криптовалют застосунок виконує запити до відкритих публічних API.
> - У вебверсії (Flutter Web) такі запити можуть проходити через безстановий (stateless) CORS-проксі на базі Cloudflare Workers. Через цей проксі передаються **виключно** анонімні запити публічних тікерів і валют; жодні персональні дані, баланси, транзакції чи токени авторизації Google Drive через проксі ніколи не проходять і не журналюються.
>
> **4. Видалення даних та керування доступом**
> - Ви в будь-який момент можете експортувати свої дані у локальний файл `.json`, видалити локальні дані застосунку або відкликати доступ до Google Drive у налаштуваннях безпеки вашого Google-акаунту ([Google Account Permissions](https://myaccount.google.com/permissions)).
>
> **5. Контакти**
> З питань приватності звертайтеся на адресу: `support.vlasne@gmail.com`.

### 4.2. English Version (EN)

> **Privacy Policy for Vlasne (Власне)**
>
> **Effective Date:** [YYYY-MM-DD]
>
> **Vlasne** is built on the **Zero-Backend Privacy** principle: the developer operates no backend servers to store, read, or process your personal financial data.
>
> **1. Data We Do Not Collect**
> The developer does not collect, store on developer servers, or sell your account balances, transactions, assets, deposits, loans, government bonds (OVDP), investments, or cash flow plans. The application contains no advertising trackers or user profiling SDKs.
>
> **2. Local Storage and Google Drive Sync (`appDataFolder`)**
> - All your financial records are stored locally on your device (in local SQLite / browser storage).
> - To synchronize data across your devices, Vlasne connects directly to your personal **Google Drive** using the Google Drive API with the minimal, non-sensitive scope `https://www.googleapis.com/auth/drive.appdata`.
> - This scope grants access **exclusively to the hidden application-specific folder (`appDataFolder`)** to read and write your backup snapshot (`vlasne_backup_v1.json`). Vlasne **cannot** view, read, modify, or delete any other files or folders in your Google Drive.
> - All synchronization traffic travels directly between your device and Google servers over HTTPS without passing through any developer backend.
>
> **3. Public Market Quotes and Exchange Rates**
> - To display public currency exchange rates (NBU, Monobank, PrivatBank), government bond catalogs, and public stock or cryptocurrency quotes, the app queries open public APIs.
> - In the web version (Flutter Web), these public requests may be routed through a stateless CORS proxy hosted on Cloudflare Workers. Only anonymous public ticker and currency queries pass through this proxy; no personal data, financial records, or Google OAuth tokens are ever transmitted through or logged by the proxy.
>
> **4. Data Deletion and User Control**
> - You can export your data to a local `.json` file, clear local app storage, or revoke Google Drive access at any time via your [Google Account Permissions](https://myaccount.google.com/permissions) settings.
>
> **5. Contact**
> For privacy-related inquiries, contact: `support.vlasne@gmail.com`.

---

## 5. Чекліст безпеки та Web-хостингу

### 5.1. Обов'язкові HTTP-заголовки для Web-хостингу
Згідно з модулем `00_02` та `GEMINI.md`, хостинг Flutter Web повинен забезпечувати:

1. **`Content-Type: application/wasm`** для файлів `.wasm` (зокрема `web/sqlite3.wasm` для роботи Drift у браузері).
2. **`Cross-Origin-Opener-Policy: same-origin-allow-popups`** — критично важливо **не** встановлювати жорсткий `Cross-Origin-Opener-Policy: same-origin`, оскільки він блокує взаємодію `window.opener` у попапі Google Sign-In OAuth. Заголовок `same-origin-allow-popups` забезпечує роботу авторизації, а Drift використовує надійний IndexedDB backend ([Drift Web docs](https://drift.simonbinder.eu/platforms/web/)).
3. **Додаткові рекомендовані заголовки безпеки:**
   - `X-Content-Type-Options: nosniff`
   - `Referrer-Policy: strict-origin-when-cross-origin`

> **Коли створювати файл:** створюється **один** файл під обраний хостинг після ініціалізації Flutter (Модуль `01_01`, коли з'явиться папка `web/`) або перед продакшн-деплоєм Web (`08_02`).

Приклад конфігурації `_headers` для **Cloudflare Pages** (розміщується у `web/_headers`):
```text
/*.wasm
  Content-Type: application/wasm

/*
  Cross-Origin-Opener-Policy: same-origin-allow-popups
  X-Content-Type-Options: nosniff
  Referrer-Policy: strict-origin-when-cross-origin
```

Приклад для **Firebase Hosting** (`firebase.json`):
```json
{
  "hosting": {
    "public": "build/web",
    "headers": [
      {
        "source": "**/*.wasm",
        "headers": [
          { "key": "Content-Type", "value": "application/wasm" }
        ]
      },
      {
        "source": "**",
        "headers": [
          { "key": "Cross-Origin-Opener-Policy", "value": "same-origin-allow-popups" },
          { "key": "X-Content-Type-Options", "value": "nosniff" }
        ]
      }
    ]
  }
}
```

### 5.2. Правила зберігання ключів та ідентифікаторів у проєкті

| Артефакт / Ідентифікатор | Публічний чи секретний | Де зберігати | Чи можна комітити у Git |
| :--- | :--- | :--- | :--- |
| **OAuth Web Client ID** (`...apps.googleusercontent.com`) | Публічний клієнтський ID | `web/index.html` або `--dart-define` | Так |
| **Android Package Name / iOS Bundle ID** | Публічний ідентифікатор | `build.gradle.kts`, `Info.plist` | Так |
| **`CORS_PROXY_BASE_URL`** | Публічний URL воркера | Передається через `--dart-define` під час збірки | Опціонально (у CI/скриптах) |
| **`.wrangler/` (`wrangler-account.json`, кеш Wrangler)** | Локальні дані CLI | `infra/cors_proxy/.wrangler/` | **Ніколи** (додати `.wrangler/` у `.gitignore`) |
| **Android Release Keystore (`*.jks`) та `key.properties`** | **Суворо секретно** | Локально поза репозиторієм / у секретах CI | **Ніколи** (додати в `.gitignore`) |
| **iOS Provisioning Profiles / `.p12` сертифікати** | **Суворо секретно** | Apple Keychain / CI Secrets | **Ніколи** |
| **Cloudflare API Token (для Wrangler)** | **Суворо секретно** | Змінна оточення `CLOUDFLARE_API_TOKEN` / CI Secrets | **Ніколи** |
| **OAuth Client Secret** | Не використовується | Mobile та Web OAuth 2.0 у Flutter використовують PKCE / GIS без Client Secret у клієнтському коді | **Ніколи** не додавати в код застосунку |

### 5.3. Зведений чекліст: Dev/Test vs Pre-production

#### Виконано для Dev/Test
- [x] Увімкнено Google Drive API та налаштовано OAuth Consent Screen зі scope `https://www.googleapis.com/auth/drive.appdata` (режим `Testing`).
- [x] Створено OAuth Client ID для Web (`http://localhost:8080`) та Android Debug (дефолтний `com.example.vlasne` — перевірити після `01_01`).
- [x] Задеплоєно та перевірено тестову версію Cloudflare Worker (`https://vlasne-cors-proxy.ihorstatsenko.workers.dev`).

#### Потрібно виконати перед продакшн-релізом (`08_02`)
- [ ] Після `01_01`: звірити `applicationId` у `android/app/build.gradle.kts` із `com.example.vlasne`, а також додати `.wrangler/` у `.gitignore`.
- [ ] Зареєструвати пошту `support.vlasne@gmail.com` і вказати її у Google Cloud Console та Privacy Policy.
- [ ] Поставити дату набрання чинності в Privacy Policy (UK / EN), опублікувати сторінку, підтвердити домен у Google Search Console та пройти Brand Verification (статус *In Production*).
- [ ] Додати Android Release / Google Play App Signing SHA-1, iOS Bundle ID та реальний продакшн-домен Web у Google Cloud Console.
- [ ] Оновити `ALLOWED_ORIGINS` у `infra/cors_proxy/worker.js` на реальний продакшн-домен та виконати `wrangler deploy`.
- [ ] Створити конфіг Web-хостингу (`web/_headers` або `firebase.json`) із `Content-Type: application/wasm` та `Cross-Origin-Opener-Policy: same-origin-allow-popups`.
- [ ] Зібрати продакшн-версію Flutter Web із `--dart-define=CORS_PROXY_BASE_URL=https://vlasne-cors-proxy.ihorstatsenko.workers.dev`.
