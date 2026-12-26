# Project Rules: Власне (Vlasne / Власне²)

## Project Context & Roles
- **Project Path:** `d:/dev/projects/vlasne`
- **Target File Location:** `GEMINI.md` (repository root)
- **Roles:** User = PM / QA; Gemini = feature decomposition & module specs (`docs/modules/`); Stitch MCP = UI generation; Antigravity = Flutter/Dart developer.
- **Language:**
  - All visible UI texts in the app must support **Ukrainian (uk)** and **English (en)** via `.arb` localization files (`flutter_localizations` + `intl`). Never hardcode UI strings inside widgets.
  - System categories, account types, and statuses must be stored as language-independent keys/enums in DB and JSON.
  - All code comments and docstrings (`//`, `///`) must be in **English**.
  - Explanations in chat — in **Ukrainian**.

## Tech Stack & Platforms
- **Framework:** Flutter (stable channel), Dart null-safety, Material 3 (`useMaterial3: true`)
- **State & Models:** Riverpod, Freezed + `json_serializable`
- **Local Storage:** Drift (SQLite for Android/iOS + Wasm/IndexedDB/OPFS for Web)
- **Cloud Sync:** Google Sign-In + Google Drive API (`drive.appdata` scope, `appDataFolder`, single active device via `activeDeviceId` + `ETag`)
- **Target Platforms:** Android, iOS, Web (Chrome)

## Architecture & Folder Structure (Feature-First)
Keep code modular using a **Feature-first** layout; keep each feature concise and cohesive (prefer keeping a single feature in one well-structured file or minimal files until complexity requires splitting):
- `lib/core/` — shared infrastructure: Drift database setup, Google Drive sync client, `Decimal`/money helpers, UUID utilities, `.arb` localization config, shared theme & widgets.
- `lib/features/dashboard/` — Net Worth dashboard, asset inclusion filter (`includeInNetWorth`), currency rates widget (NBU, Monobank, PrivatBank).
- `lib/features/accounts/` — liquid accounts (cash, cards, bank accounts, envelopes), transactions, balance adjustments, linked multicurrency transfers (`transferGroupId`).
- `lib/features/deposits_loans/` — deposits (tax agent vs self-calculated tax) and loans/installments.
- `lib/features/ovdp/` — NBU `depo_securities` cache, ISIN search (full or last 4–6 digits), manual purchase price, coupon/maturity auto-generation.
- `lib/features/investments/` — foreign stocks/ETFs (public API), Ukrainian stocks (manual), crypto (public API), P&L, dividends.
- `lib/features/cash_flow/` — upcoming income/expenses planner, mandatory user confirmation for actual crediting/debiting.

Reference module specifications in `docs/modules/`, technical overview in `docs/tz_overview.md`, and overall plan in `docs/roadmap.md`.

## Financial, Sync & Web API Rules
- **Money Precision:** Never use `double` for monetary amounts, crypto quantities, or interest rates in business logic. Use `Decimal` (serialized as `String` in JSON and `TEXT` via `TypeConverter` in Drift).
- **IDs:** Use UUID v4 strings for all business entities.
- **Online-First Write + Single Active Device:** Creating/editing/deleting data requires internet and an active device lock (`activeDeviceId` + `ETag` / `If-Match`). Offline mode is **Read-Only** with a clear status banner.
- **Web CORS Proxy:** On Flutter Web (`kIsWeb`), route public market API calls (NBU, Monobank, PrivatBank, foreign stocks, crypto) through a configurable `CORS_PROXY_BASE_URL` (`String.fromEnvironment`, stateless allowlisted Cloudflare Worker in `infra/cors_proxy/worker.js`) instead of calling non-CORS endpoints directly from the browser. Never pass user financial data or OAuth tokens through the proxy.
- **Drift Web Storage:** Configure `web/` with `sqlite3.wasm` and `drift_worker.dart.js`. Do not enforce strict `COOP: same-origin` (use `same-origin-allow-popups` or default) so Google Sign-In OAuth popups continue to work while Drift uses IndexedDB fallback cleanly.
- **Codegen Files:** Never read or manually edit generated `*.g.dart` or `*.freezed.dart` files. Run `dart run build_runner build --delete-conflicting-outputs` only when models or Drift tables change.

## UI & Layout Conventions
- **Web Responsiveness:** Keep `CustomScrollView` full-width so mouse-wheel scrolling works across side gutters and the scrollbar stays flush at the window edge, while centering inner slivers at `maxWidth: 1200` via `VlasneCenteredSliver`. Wrap `NavigationRail` in `LayoutBuilder` -> `SingleChildScrollView` -> `ConstrainedBox` -> `IntrinsicHeight` so it scrolls safely in mobile landscape without overflow. On wide screens (`width >= 840`), arrange paired dashboard summary blocks (e.g., Upcoming Cash Flow `AC-6.1.4` and Recent Operations `AC-6.1.5`) side-by-side in 2 columns, stacking vertically on narrow/mobile screens.
- **Modals & Forms (Web vs. Mobile):**
  - On **Web** (`kIsWeb`), present entry forms in a centered `showDialog` (`Dialog` with `ConstrainedBox(maxWidth: 480)`) instead of a bottom sheet.
  - On **Android/iOS**, use `showModalBottomSheet(isScrollControlled: true)` with `max(viewInsets.bottom, max(viewPadding.bottom, padding.bottom))` bottom padding so buttons and inputs stay above both the software keyboard and the system navigation bar.
  - Wrap modal forms in `FocusScope` + `FocusTraversalGroup` so `Tab` / `Shift+Tab` traversal stays isolated inside the modal.
- **Scroll & Overflow Safety:** For screens combining header cards with a dynamic list, use `CustomScrollView` (`SliverToBoxAdapter` + `SliverList.builder`) instead of `Column` + `Expanded(ListView.builder)` to prevent `RenderFlex overflowed` errors in landscape orientation on mobile.
- **Safe Area:** Use `SafeArea` inside `Scaffold` so content does not overlap system status bars or camera cutouts.

## Workflow & Command Constraints
- **NEVER run** `flutter run`, `flutter build apk`, `flutter build web`, or any long-running Android/Gradle/Web builds inside the agent terminal (this causes model unavailable / 1m30s polling timeouts). The user runs builds manually in their own terminal.
- **Verification:** After making code changes, run **only** `flutter analyze` (and `flutter test` when tests exist) to verify compilation and lint rules.
- **Dependencies:** Do not modify `pubspec.yaml` or add new packages without explicit user confirmation.
- **Copyable Output:** Always output shell commands, terminal URLs, and other copy-pasteable strings inside fenced code blocks using plain text URLs (never wrap URLs inside commands as Markdown links).
* **Release Cleanup Audit (Post-Milestone):** At the end of each major milestone/release (starting with `v0.1`), run a read-only audit before moving to the next phase:
  1. Run `dart fix --dry-run` to spot deprecations or auto-fixable lints.
  2. Scan `lib/` (excluding generated files and `lib/l10n/`) for unused `.dart` files, dead public widgets/providers, or leftover legacy/debug code (e.g., unused UI wiring).
  3. Cross-check `lib/l10n/app_uk.arb` and `app_en.arb` to list orphaned localization keys.
  4. Review `pubspec.yaml` dependencies against actual imports in `lib/` and `test/`.
  5. Identify oversized files or duplicated helpers that are good candidates for refactoring.
  *(Do NOT delete or refactor automatically during the audit — output a categorized report for user approval first.)*