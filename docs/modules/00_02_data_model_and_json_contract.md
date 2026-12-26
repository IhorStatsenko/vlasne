# Модель даних та JSON-контракт: Власне (Vlasne / Власне²)

**Модуль:** `00_02_Модель_даних_та_JSON_контракт`

**Версія документа:** `1.0`

**Цільовий файл у репозиторії:** `docs/modules/00_02_data_model_and_json_contract.md`

**Базові документи:** `docs/modules/00_00_overview.md`, `docs/modules/00_01_prd_mvp.md` (v1.4), `GEMINI.md`

**Стек:** Flutter / Dart, Riverpod, Freezed + `json_serializable`, Drift (SQLite + Wasm для Web), Google Drive API (`appDataFolder`)

## 1. Загальні принципи моделювання даних

1. **Ідентифікатори (`UUID v4`):** усі бізнес-сутності використовують рядковий `String` (36 символів, формат `uuid` v4) як первинний ключ. Автоінкрементні `int` ID заборонені, щоб уникнути колізій при міграціях, імпорті та синхронізації між пристроями.

2. **Фінансова точність (`Decimal` без `double`):**

   * У Dart-шарі всі грошові суми, курси валют (`fxRateSnapshot`), відсоткові ставки, кількість акцій та криптовалют (до 8 знаків після коми) представлені типом `Decimal` (`package:decimal`).

   * У SQLite / Drift значення `Decimal` зберігаються у колонках типу `TEXT` через `TypeConverter<Decimal, String>` (канонічний рядок без наукової нотації, наприклад `"12500.50"`, `"0.00045000"`).

   * У JSON-контракті `Decimal` серіалізується виключно як `String`.

3. **Мовно-незалежні ключі:** системні категорії (`categoryKey`), типи рахунків (`accountType`), статуси, типи подій та джерела курсів зберігаються як стабільні `snake_case` рядки / Dart `enum`. Відображення тексту виконується виключно на рівні UI через `.arb` словники (`uk` / `en`).

4. **Часові мітки (`UTC ISO-8601`):**

   * Моментні події (`createdAt`, `updatedAt`, `occurredAt`, `exportedAt`, `lastUpdatedAt`) зберігаються у **UTC** (`DateTime` у Drift як Unix timestamp або ISO-8601 `TEXT`; у JSON — завжди ISO-8601 UTC із суфіксом `Z`, наприклад `"2026-12-09T10:30:00.000Z"`).

   * Календарні дати без прив'язки до часового поясу (`startDate`, `maturityDate`, `scheduledDate`, `actualDate`) зберігаються як нормалізована дата `YYYY-MM-DD` (або UTC midnight), щоб уникнути зсуву дня при перетині часових поясів між Web і Mobile.

5. **Розділення користувацьких даних і локального кешу:**

   * **Користувацькі таблиці (9 таблиць)** входять до версіонованого JSON-снепшоту Google Drive та ручного експорту.

   * **Локальні кеш-таблиці та метадані сесії (4 таблиці)** зберігаються лише в локальному Drift і **не дублюються** в JSON-бекапі.

## 2. Реляційна схема БД Drift (SQLite / Wasm)

### 2.1. ER-діаграма зв'язків

```
accounts (1) ──────< (N) transactions (account_id)
   ▲                        │
   │ (counterparty)         ├── transfer_group_id (paired transfer)
   │                        ├── linked_transaction_id (1:1 self-ref)
   │                        └── cash_flow_event_id ──> (0..1) cash_flow_events
   │
   ├──────< (0..N) deposits (target_account_id)
   └──────< (0..N) cash_flow_events (target_account_id / actual_account_id)

deposits / loans / ovdp_positions / investment_positions
   └──────< (0..N) cash_flow_events (source_type + source_entity_id)

[Локальний кеш, поза JSON-бекапом]
depo_securities_cache | fx_rates_cache | market_quotes_cache | sync_metadata


```

### 2.2. Таблиці користувацьких даних (Sync Scope)

#### 1) `accounts` — Обігові рахунки (Модуль 1)

| Колонка (SQL) | Тип SQLite | Обмеження | Опис | 
| ----- | ----- | ----- | ----- | 
| `id` | `TEXT` | `PRIMARY KEY` | UUID v4 | 
| `name` | `TEXT` | `NOT NULL` | Назва рахунку (напр. `"Monobank Чорна"`) | 
| `account_type` | `TEXT` | `NOT NULL` | Enum: `cash`, `debit_card`, `credit_card`, `bank_account`, `other` | 
| `currency_code` | `TEXT` | `NOT NULL` | ISO-4217 (`"UAH"`, `"USD"`, `"EUR"`, ...) | 
| `balance` | `TEXT` | `NOT NULL DEFAULT '0'` | `Decimal` — поточний фактичний залишок | 
| `include_in_net_worth` | `INTEGER` | `NOT NULL DEFAULT 1` | `bool` (`AC-1.1.1`) | 
| `is_archived` | `INTEGER` | `NOT NULL DEFAULT 0` | `bool` (`AC-1.1.4`) | 
| `sort_order` | `INTEGER` | `NOT NULL DEFAULT 0` | Порядок відображення у списку | 
| `card_last4` | `TEXT` | `NULL` | Останні 4 цифри номера картки (для `debit_card`, `credit_card`; додано у Drift `schemaVersion = 3`) | 
| `credit_limit` | `TEXT` | `NULL` | `Decimal?` — кредитний ліміт (для `credit_card`; додано у Drift `schemaVersion = 3`) | 
| `grace_period_days` | `INTEGER` | `NULL` | Тривалість пільгового періоду у днях (для `credit_card`; додано у Drift `schemaVersion = 3`) | 
| `reminder_days_before` | `INTEGER` | `NULL` | За скільки днів нагадувати до кінця пільгового періоду (`null` = вимкнено; додано у Drift `schemaVersion = 3`) | 
| `target_amount` | `TEXT` | `NULL` | `Decimal?` — цільова сума накопичення (для `other`; додано у Drift `schemaVersion = 3`) | 
| `bank_name` | `TEXT` | `NULL` | Опціональна назва банку або сервісу (для `debit_card`, `credit_card`, `bank_account`; додано у Drift `schemaVersion = 4`) | 
| `created_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 | 
| `updated_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 | 

**Індекси:**

* `idx_accounts_active_sort ON accounts(is_archived, sort_order)`

#### 2) `transactions` — Фактичні операції та зв'язані перекази (Модуль 1)

| Колонка (SQL) | Тип SQLite | Обмеження | Опис | 
| ----- | ----- | ----- | ----- | 
| `id` | `TEXT` | `PRIMARY KEY` | UUID v4 | 
| `account_id` | `TEXT` | `NOT NULL REFERENCES accounts(id) ON DELETE RESTRICT` | Рахунок операції | 
| `type` | `TEXT` | `NOT NULL` | Enum: `income`, `expense`, `balance_adjustment`, `transfer_out`, `transfer_in` | 
| `amount` | `TEXT` | `NOT NULL` | `Decimal` (завжди > 0; модуль суми операції) | 
| `signed_delta` | `TEXT` | `NOT NULL` | `Decimal` — фактична зміна балансу рахунку (`+` для доходу/зарахування, `-` для витрати/списання) | 
| `currency_code` | `TEXT` | `NOT NULL` | Валюта рахунку | 
| `fx_rate_snapshot` | `TEXT` | `NOT NULL` | `Decimal` — курс 1 одиниці `currency_code` до базової валюти користувача на момент операції | 
| `base_currency_code` | `TEXT` | `NOT NULL` | Базова валюта на момент фіксації `fx_rate_snapshot` | 
| `category_key` | `TEXT` | `NULL` | Мовно-незалежний ключ категорії (напр. `salary`, `groceries`, `ovdp_coupon`, `transfer`) | 
| `transfer_group_id` | `TEXT` | `NULL` | Спільний UUID v4 для пари зв'язаних транзакцій переказу (`AC-1.3.1`) | 
| `linked_transaction_id` | `TEXT` | `NULL` | UUID v4 парної транзакції переказу | 
| `counterparty_account_id` | `TEXT` | `NULL REFERENCES accounts(id) ON DELETE SET NULL` | Рахунок-контрагент для переказу (`AC-1.3.2`) | 
| `fee_amount` | `TEXT` | `NULL` | `Decimal` — комісія переказу (у валюті джерела, якщо є) | 
| `cash_flow_event_id` | `TEXT` | `NULL REFERENCES cash_flow_events(id) ON DELETE SET NULL` | Посилання на підтверджену подію Cash Flow (`US-5.3`) | 
| `note` | `TEXT` | `NULL` | Опціональний коментар | 
| `occurred_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 дата/час фактичної операції | 
| `created_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 | 
| `updated_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 | 

**Індекси:**

* `idx_transactions_recent ON transactions(occurred_at DESC, created_at DESC)` — **критичний індекс для `AC-6.1.5`** (вибірка останніх 3–5 фактичних операцій для дашборду).

* `idx_transactions_account_date ON transactions(account_id, occurred_at DESC)` — історія операцій конкретного рахунку.

* `idx_transactions_transfer_group ON transactions(transfer_group_id)` — синхронне редагування/видалення пари переказу (`AC-1.3.4`).

#### 3) `deposits` — Банківські депозити (Модуль 2)

| Колонка (SQL) | Тип SQLite | Обмеження | Опис | 
| ----- | ----- | ----- | ----- | 
| `id` | `TEXT` | `PRIMARY KEY` | UUID v4 | 
| `name` | `TEXT` | `NOT NULL` | Назва / Банк | 
| `principal_amount` | `TEXT` | `NOT NULL` | `Decimal` — поточне тіло депозиту | 
| `currency_code` | `TEXT` | `NOT NULL` | ISO-4217 | 
| `annual_rate` | `TEXT` | `NOT NULL` | `Decimal` — річна ставка у % (напр. `"14.50"`) | 
| `start_date` | `TEXT` | `NOT NULL` | `YYYY-MM-DD` | 
| `end_date` | `TEXT` | `NOT NULL` | `YYYY-MM-DD` | 
| `payout_type` | `TEXT` | `NOT NULL` | Enum: `end_of_term`, `monthly_to_account`, `monthly_capitalization` | 
| `tax_mode` | `TEXT` | `NOT NULL DEFAULT 'bank_tax_agent'` | Enum: `bank_tax_agent`, `self_calculated` (`AC-2.1.2`) | 
| `tax_rate` | `TEXT` | `NOT NULL DEFAULT '23.00'` | `Decimal` — ставка податку у % (дефолт 18% ПДФО + 5% ВЗ) | 
| `status` | `TEXT` | `NOT NULL DEFAULT 'active'` | Enum: `active`, `closed` | 
| `target_account_id` | `TEXT` | `NULL REFERENCES accounts(id) ON DELETE SET NULL` | Рахунок для виплат / закриття | 
| `closed_at` | `TEXT` | `NULL` | `YYYY-MM-DD` фактичного закриття | 
| `include_in_net_worth` | `INTEGER` | `NOT NULL DEFAULT 1` | `bool` (`AC-2.1.1`) | 
| `created_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 | 
| `updated_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 | 

**Індекси:**

* `idx_deposits_status ON deposits(status, end_date)`

#### 4) `loans` — Кредити та розстрочки (Модуль 2)

| Колонка (SQL) | Тип SQLite | Обмеження | Опис | 
| ----- | ----- | ----- | ----- | 
| `id` | `TEXT` | `PRIMARY KEY` | UUID v4 | 
| `name` | `TEXT` | `NOT NULL` | Назва кредиту / розстрочки | 
| `initial_amount` | `TEXT` | `NOT NULL` | `Decimal` — початкова сума боргу | 
| `current_debt` | `TEXT` | `NOT NULL` | `Decimal` — поточний залишок боргу (пасив) | 
| `currency_code` | `TEXT` | `NOT NULL` | ISO-4217 | 
| `start_date` | `TEXT` | `NOT NULL` | `YYYY-MM-DD` | 
| `estimated_end_date` | `TEXT` | `NULL` | `YYYY-MM-DD` (опціонально для кредитної лінії) | 
| `monthly_payment` | `TEXT` | `NULL` | `Decimal?` — плановий щомісячний платіж | 
| `payment_day` | `INTEGER` | `NULL` | День місяця (1–31) | 
| `status` | `TEXT` | `NOT NULL DEFAULT 'active'` | Enum: `active`, `closed` | 
| `include_in_net_worth` | `INTEGER` | `NOT NULL DEFAULT 1` | `bool` (`AC-2.3.1`) | 
| `created_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 | 
| `updated_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 | 

**Індекси:**

* `idx_loans_status ON loans(status)`

#### 5) `ovdp_positions` — Позиції ОВДП (Модуль 3)

| Колонка (SQL) | Тип SQLite | Обмеження | Опис | 
| ----- | ----- | ----- | ----- | 
| `id` | `TEXT` | `PRIMARY KEY` | UUID v4 | 
| `isin` | `TEXT` | `NOT NULL` | Повний 12-символьний ISIN (напр. `"UA4000227193"`) | 
| `title` | `TEXT` | `NOT NULL` | Назва випуску | 
| `currency_code` | `TEXT` | `NOT NULL` | Валюта номіналу (`"UAH"`, `"USD"`, `"EUR"`) | 
| `nominal_per_unit` | `TEXT` | `NOT NULL` | `Decimal` — номінал 1 паперу (напр. `"1000.00"`) | 
| `quantity` | `INTEGER` | `NOT NULL` | Кількість облігацій (шт., > 0) | 
| `purchase_price_per_unit` | `TEXT` | `NOT NULL` | `Decimal` — фактична ціна покупки за 1 шт. (з НКД/комісією) | 
| `purchase_date` | `TEXT` | `NOT NULL` | `YYYY-MM-DD` | 
| `coupon_rate` | `TEXT` | `NOT NULL` | `Decimal` — купонна ставка (%) | 
| `maturity_date` | `TEXT` | `NOT NULL` | `YYYY-MM-DD` — дата погашення | 
| `coupon_schedule_json` | `TEXT` | `NOT NULL DEFAULT '[]'` | JSON-масив `[{"date":"YYYY-MM-DD","amountPerUnit":"Decimal"}]` для детермінованого перерахунку при зміні `quantity` (`AC-3.3.3`) | 
| `include_in_net_worth` | `INTEGER` | `NOT NULL DEFAULT 1` | `bool` (`AC-3.2.1`) | 
| `created_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 | 
| `updated_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 | 

**Індекси:**

* `idx_ovdp_isin ON ovdp_positions(isin)`

* `idx_ovdp_maturity ON ovdp_positions(maturity_date)`

#### 6) `investment_positions` — Акції, ETF та криптовалюти (Модуль 4)

| Колонка (SQL) | Тип SQLite | Обмеження | Опис | 
| ----- | ----- | ----- | ----- | 
| `id` | `TEXT` | `PRIMARY KEY` | UUID v4 | 
| `asset_type` | `TEXT` | `NOT NULL` | Enum: `foreign_stock`, `ukrainian_stock`, `crypto` | 
| `ticker` | `TEXT` | `NOT NULL` | Тікер або символ (`"VOO"`, `"AAPL"`, `"BTC"`) | 
| `external_id` | `TEXT` | `NULL` | ID монети/інструменту для API (напр. `"bitcoin"` для CoinGecko) | 
| `name` | `TEXT` | `NOT NULL` | Назва активу | 
| `quote_currency` | `TEXT` | `NOT NULL` | Валюта котирування (`"USD"`, `"EUR"`, `"UAH"`) | 
| `quantity` | `TEXT` | `NOT NULL` | `Decimal` — кількість із точністю до 8 знаків після коми (`AC-4.1.1`, `AC-4.3.1`) | 
| `average_buy_price` | `TEXT` | `NULL` | `Decimal?` — середня ціна покупки | 
| `manual_current_price` | `TEXT` | `NULL` | `Decimal?` — ручна оціночна ціна (обов'язкова для `ukrainian_stock`, fallback для інших) | 
| `is_manual_pricing` | `INTEGER` | `NOT NULL DEFAULT 0` | `bool` (`1` для `ukrainian_stock` — не перезаписується API, `AC-4.2.2`) | 
| `include_in_net_worth` | `INTEGER` | `NOT NULL DEFAULT 1` | `bool` | 
| `created_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 | 
| `updated_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 | 

**Індекси:**

* `idx_investments_type_ticker ON investment_positions(asset_type, ticker)`

#### 7) `cash_flow_events` — Планувальник Cash Flow (Модуль 5)

| Колонка (SQL) | Тип SQLite | Обмеження | Опис | 
| ----- | ----- | ----- | ----- | 
| `id` | `TEXT` | `PRIMARY KEY` | UUID v4 | 
| `title` | `TEXT` | `NOT NULL` | Назва події | 
| `type` | `TEXT` | `NOT NULL` | Enum: `income`, `expense` | 
| `amount` | `TEXT` | `NOT NULL` | `Decimal` — планова сума (для депозиту в режимі `bank_tax_agent` — вже **net** після податку) | 
| `currency_code` | `TEXT` | `NOT NULL` | ISO-4217 | 
| `scheduled_date` | `TEXT` | `NOT NULL` | `YYYY-MM-DD` — планова дата | 
| `recurrence` | `TEXT` | `NOT NULL DEFAULT 'once'` | Enum: `once`, `weekly`, `monthly`, `yearly` (`AC-5.1.1`) | 
| `status` | `TEXT` | `NOT NULL DEFAULT 'planned'` | Enum: `planned`, `pending_confirmation`, `completed`, `skipped`, `cancelled` | 
| `source_type` | `TEXT` | `NOT NULL DEFAULT 'manual'` | Enum: `manual`, `deposit_interest`, `deposit_principal`, `ovdp_coupon`, `ovdp_maturity`, `loan_payment`, `dividend` | 
| `source_entity_id` | `TEXT` | `NULL` | UUID v4 батьківського активу/пасиву (`Deposit`, `OvdpPosition`, `Loan`, `InvestmentPosition`) | 
| `target_account_id` | `TEXT` | `NULL REFERENCES accounts(id) ON DELETE SET NULL` | Плановий рахунок зарахування/списання | 
| `reference_tax_amount` | `TEXT` | `NULL` | `Decimal?` — довідкова сума податку для депозиту в режимі `self_calculated` (`AC-2.1.2`) | 
| `actual_amount` | `TEXT` | `NULL` | `Decimal?` — уточнена сума після підтвердження (`US-5.3`) | 
| `actual_date` | `TEXT` | `NULL` | `YYYY-MM-DD` — фактична дата підтвердження | 
| `actual_account_id` | `TEXT` | `NULL REFERENCES accounts(id) ON DELETE SET NULL` | Фактичний рахунок зарахування/списання | 
| `linked_transaction_id` | `TEXT` | `NULL` | UUID v4 створеної фактичної транзакції після підтвердження | 
| `note` | `TEXT` | `NULL` | Опціональний коментар | 
| `created_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 | 
| `updated_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 | 

**Індекси:**

* `idx_cash_flow_upcoming ON cash_flow_events(status, scheduled_date ASC)` — **критичний індекс для `AC-6.1.4`** (миттєва вибірка 3–5 найближчих майбутніх подій та подій у статусі `pending_confirmation`).

* `idx_cash_flow_source ON cash_flow_events(source_type, source_entity_id, status)` — **індекс для `AC-2.2.2` та `AC-3.3.3`** (швидке скасування при закритті депозиту або перерахунок купонів при зміні кількості ОВДП).

#### 8) `user_settings` — Налаштування користувача (Модуль 6)

| Колонка (SQL) | Тип SQLite | Обмеження | Опис | 
| ----- | ----- | ----- | ----- | 
| `id` | `TEXT` | `PRIMARY KEY` | Фіксований ключ `'default'` | 
| `base_currency` | `TEXT` | `NOT NULL DEFAULT 'UAH'` | Enum: `UAH`, `USD`, `EUR` | 
| `locale` | `TEXT` | `NOT NULL DEFAULT 'uk'` | Enum: `uk`, `en` (`US-6.6`) | 
| `fx_rate_source` | `TEXT` | `NOT NULL DEFAULT 'nbu'` | Enum: `nbu`, `monobank`, `privatbank` (`AC-6.2.2`) | 
| `show_welcome_modal` | `INTEGER` | `NOT NULL DEFAULT 1` | `bool` — показувати `WelcomeModal` при запуску (додано у Drift `schemaVersion = 2`) | 
| `updated_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 | 

> **Міграція Drift:** поточна версія схеми БД `AppDatabase.schemaVersion` = `4` (`from < 2`: `addColumn(userSettings, userSettings.showWelcomeModal)`; `from < 3`: `cardLast4`, `creditLimit`, `gracePeriodDays`, `reminderDaysBefore`, `targetAmount` у `accounts`; `from < 4`: `bankName` у `accounts`). Формат JSON-бекапу залишається зворотно сумісним (`schemaVersion: 1`): опціональні поля `accounts` десеріалізуються як `null`, а відсутнє `showWelcomeModal` — як `true` (`@Default(true)`).

### 2.3. Таблиці локального кешу API та метаданих сесії (Local-Only Scope)

Ці таблиці **ніколи не включаються** до JSON-бекапу Google Drive та ручного експорту (`AC-4` розділу 4 PRD).

#### 9) `fx_rates_cache` — Локальний кеш курсів валют

| Колонка (SQL) | Тип SQLite | Обмеження | Опис | 
| ----- | ----- | ----- | ----- | 
| `id` | `TEXT` | `PRIMARY KEY` | Складений ключ `{source}:{base}:{quote}`, напр. `"nbu:USD:UAH"` | 
| `source` | `TEXT` | `NOT NULL` | `nbu`, `monobank`, `privatbank` | 
| `base_currency` | `TEXT` | `NOT NULL` | Напр. `"USD"` | 
| `quote_currency` | `TEXT` | `NOT NULL` | Напр. `"UAH"` | 
| `official_rate` | `TEXT` | `NULL` | `Decimal?` (для НБУ) | 
| `buy_rate` | `TEXT` | `NULL` | `Decimal?` (для банків) | 
| `sell_rate` | `TEXT` | `NULL` | `Decimal?` (для банків) | 
| `last_updated_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 | 

**Індекси:**

* `idx_fx_rates_source ON fx_rates_cache(source, base_currency, quote_currency)`

#### 10) `depo_securities_cache` — Локальний кеш довідника ОВДП НБУ (`US-3.1`)

| Колонка (SQL) | Тип SQLite | Обмеження | Опис | 
| ----- | ----- | ----- | ----- | 
| `isin` | `TEXT` | `PRIMARY KEY` | Повний 12-символьний ISIN (напр. `"UA4000227193"`) | 
| `isin_suffix_6` | `TEXT` | `NOT NULL` | Останні 6 символів ISIN (`"227193"`) | 
| `isin_suffix_4` | `TEXT` | `NOT NULL` | Останні 4 символи ISIN (`"7193"`) | 
| `issuer_name` | `TEXT` | `NOT NULL` | Назва емітента / випуску | 
| `currency_code` | `TEXT` | `NOT NULL` | Валюта номіналу (`"UAH"`, `"USD"`, `"EUR"`) | 
| `nominal` | `TEXT` | `NOT NULL` | `Decimal` — номінал 1 паперу | 
| `coupon_rate` | `TEXT` | `NOT NULL` | `Decimal` — ставка купона (%) | 
| `maturity_date` | `TEXT` | `NOT NULL` | `YYYY-MM-DD` — дата погашення | 
| `coupons_json` | `TEXT` | `NOT NULL DEFAULT '[]'` | JSON-масив дат і сум купонів на 1 папір | 
| `last_updated_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 | 

**Індекси (для миттєвого пошуку за `AC-3.1.2`):**

* `idx_depo_suffix_6 ON depo_securities_cache(isin_suffix_6)`

* `idx_depo_suffix_4 ON depo_securities_cache(isin_suffix_4)`

#### 11) `market_quotes_cache` — Локальний кеш котирувань акцій та крипто

| Колонка (SQL) | Тип SQLite | Обмеження | Опис | 
| ----- | ----- | ----- | ----- | 
| `symbol_key` | `TEXT` | `PRIMARY KEY` | Ключ виду `{assetType}:{ticker}`, напр. `"foreign_stock:VOO"`, `"crypto:BTC"` | 
| `asset_type` | `TEXT` | `NOT NULL` | `foreign_stock`, `crypto` | 
| `ticker` | `TEXT` | `NOT NULL` | Тікер | 
| `quote_currency` | `TEXT` | `NOT NULL` | Валюта котирування (`"USD"`, `"EUR"`) | 
| `price` | `TEXT` | `NOT NULL` | `Decimal` — остання ринкова ціна | 
| `provider` | `TEXT` | `NOT NULL` | Назва публічного API-джерела | 
| `last_updated_at` | `TEXT` | `NOT NULL` | UTC ISO-8601 | 

#### 12) `sync_metadata` — Стан Single-Device сесії та Google Drive ETag

| Колонка (SQL) | Тип SQLite | Обмеження | Опис | 
| ----- | ----- | ----- | ----- | 
| `id` | `TEXT` | `PRIMARY KEY` | Фіксований ключ `'primary'` | 
| `device_id` | `TEXT` | `NOT NULL` | Локальний UUID v4 цього пристрою (генерується один раз при першому запуску) | 
| `active_device_id` | `TEXT` | `NULL` | Останній відомий `activeDeviceId` із Drive | 
| `drive_file_id` | `TEXT` | `NULL` | ID файлу снепшоту в `appDataFolder` | 
| `last_etag` | `TEXT` | `NULL` | Останній `ETag` з Google Drive API для `If-Match` | 
| `last_checksum` | `TEXT` | `NULL` | SHA-256 останнього синхронізованого снепшоту | 
| `last_synced_at` | `TEXT` | `NULL` | UTC ISO-8601 | 
| `session_status` | `TEXT` | `NOT NULL DEFAULT 'unauthenticated'` | Enum: `unauthenticated`, `active`, `hijacked`, `offline_readonly` | 

### 2.4. Ключові запити дашборду (Drift / SQL)

1. **`AC-6.1.4` — «Найближчий Cash Flow» (3–5 подій):**

   ```
   SELECT *
   FROM cash_flow_events
   WHERE status IN ('pending_confirmation', 'planned')
   ORDER BY scheduled_date ASC, created_at ASC
   LIMIT 5;
   
   
   ```

   *Покривається індексом `idx_cash_flow_upcoming`.*

2. **`AC-6.1.5` — «Останній Cash Flow» / «Останні операції» (3–5 операцій):**

   ```
   SELECT *
   FROM transactions
   ORDER BY occurred_at DESC, created_at DESC
   LIMIT 5;
   
   
   ```

   *Покривається індексом `idx_transactions_recent`. Для об'єднаних переказів UI групує сусідні записи за `transfer_group_id` або показує узагальнений рядок «Переказ».*

3. **`US-3.1` — Пошук ОВДП за повним ISIN або останніми 4–6 цифрами:**

   ```
   SELECT *
   FROM depo_securities_cache
   WHERE isin = UPPER(:query)
      OR isin_suffix_6 = UPPER(:query)
      OR isin_suffix_4 = UPPER(:query)
      OR isin LIKE '%' || UPPER(:query) || '%'
   ORDER BY maturity_date ASC
   LIMIT 20;
   
   
   ```

   *Точний збіг за 4 або 6 цифрами виконується миттєво через B-tree індекси `idx_depo_suffix_4` / `idx_depo_suffix_6`.*

## 3. Dart-моделі (Freezed + `json_serializable`)

Усі моделі розміщуються у відповідних feature-модулях (`lib/features/<feature>/domain/...`) та ядрі (`lib/core/...`). Згенеровані файли `*.freezed.dart` та `*.g.dart` створюються через `dart run build_runner build --delete-conflicting-outputs`.

### 3.1. Спільні конвертери та Enum (`lib/core/models/`)

```
import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

/// Serializes [Decimal] as an exact string without floating-point loss.
class DecimalStringConverter implements JsonConverter<Decimal, String> {
  const DecimalStringConverter();

  @override
  Decimal fromJson(String json) => Decimal.parse(json);

  @override
  String toJson(Decimal object) => object.toString();
}

/// Nullable variant of [DecimalStringConverter].
class NullableDecimalStringConverter implements JsonConverter<Decimal?, String?> {
  const NullableDecimalStringConverter();

  @override
  Decimal? fromJson(String? json) => json == null ? null : Decimal.parse(json);

  @override
  String? toJson(Decimal? object) => object?.toString();
}

@JsonEnum(fieldRename: FieldRename.snake)
enum AccountType { cash, debitCard, creditCard, bankAccount, other }

@JsonEnum(fieldRename: FieldRename.snake)
enum TransactionType {
  income,
  expense,
  balanceAdjustment,
  transferOut,
  transferIn,
}

@JsonEnum(fieldRename: FieldRename.snake)
enum DepositPayoutType { endOfTerm, monthlyToAccount, monthlyCapitalization }

@JsonEnum(fieldRename: FieldRename.snake)
enum DepositTaxMode { bankTaxAgent, selfCalculated }

@JsonEnum(fieldRename: FieldRename.snake)
enum ContractStatus { active, closed }

@JsonEnum(fieldRename: FieldRename.snake)
enum InvestmentAssetType { foreignStock, ukrainianStock, crypto }

@JsonEnum(fieldRename: FieldRename.snake)
enum CashFlowType { income, expense }

@JsonEnum(fieldRename: FieldRename.snake)
enum CashFlowRecurrence { once, weekly, monthly, yearly }

@JsonEnum(fieldRename: FieldRename.snake)
enum CashFlowStatus {
  planned,
  pendingConfirmation,
  completed,
  skipped,
  cancelled,
}

@JsonEnum(fieldRename: FieldRename.snake)
enum CashFlowSourceType {
  manual,
  depositInterest,
  depositPrincipal,
  ovdpCoupon,
  ovdpMaturity,
  loanPayment,
  dividend,
}

@JsonEnum(fieldRename: FieldRename.snake)
enum FxRateSource { nbu, monobank, privatbank }

@JsonEnum(fieldRename: FieldRename.snake)
enum BaseCurrency {
  @JsonValue('UAH')
  uah,
  @JsonValue('USD')
  usd,
  @JsonValue('EUR')
  eur,
}

@JsonEnum(fieldRename: FieldRename.snake)
enum AppLocale { uk, en }


```

### 3.2. Бізнес-моделі (Sync Scope)

```
@freezed
abstract class AccountModel with _$AccountModel {
  const factory AccountModel({
    required String id,
    required String name,
    required AccountType accountType,
    required String currencyCode,
    @DecimalStringConverter() required Decimal balance,
    @Default(true) bool includeInNetWorth,
    @Default(false) bool isArchived,
    @Default(0) int sortOrder,
    String? cardLast4,
    @NullableDecimalStringConverter() Decimal? creditLimit,
    int? gracePeriodDays,
    int? reminderDaysBefore,
    @NullableDecimalStringConverter() Decimal? targetAmount,
    String? bankName,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _AccountModel;

  factory AccountModel.fromJson(Map<String, dynamic> json) =>
      _$AccountModelFromJson(json);
}

@freezed
abstract class TransactionModel with _$TransactionModel {
  const factory TransactionModel({
    required String id,
    required String accountId,
    required TransactionType type,
    @DecimalStringConverter() required Decimal amount,
    @DecimalStringConverter() required Decimal signedDelta,
    required String currencyCode,
    @DecimalStringConverter() required Decimal fxRateSnapshot,
    required String baseCurrencyCode,
    String? categoryKey,
    String? transferGroupId,
    String? linkedTransactionId,
    String? counterpartyAccountId,
    @NullableDecimalStringConverter() Decimal? feeAmount,
    String? cashFlowEventId,
    String? note,
    required DateTime occurredAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _TransactionModel;

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);
}

@freezed
abstract class DepositModel with _$DepositModel {
  const factory DepositModel({
    required String id,
    required String name,
    @DecimalStringConverter() required Decimal principalAmount,
    required String currencyCode,
    @DecimalStringConverter() required Decimal annualRate,
    required String startDate,
    required String endDate,
    required DepositPayoutType payoutType,
    @Default(DepositTaxMode.bankTaxAgent) DepositTaxMode taxMode,
    @DecimalStringConverter() required Decimal taxRate,
    @Default(ContractStatus.active) ContractStatus status,
    String? targetAccountId,
    String? closedAt,
    @Default(true) bool includeInNetWorth,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _DepositModel;

  factory DepositModel.fromJson(Map<String, dynamic> json) =>
      _$DepositModelFromJson(json);
}

@freezed
abstract class LoanModel with _$LoanModel {
  const factory LoanModel({
    required String id,
    required String name,
    @DecimalStringConverter() required Decimal initialAmount,
    @DecimalStringConverter() required Decimal currentDebt,
    required String currencyCode,
    required String startDate,
    String? estimatedEndDate,
    @NullableDecimalStringConverter() Decimal? monthlyPayment,
    int? paymentDay,
    @Default(ContractStatus.active) ContractStatus status,
    @Default(true) bool includeInNetWorth,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LoanModel;

  factory LoanModel.fromJson(Map<String, dynamic> json) =>
      _$LoanModelFromJson(json);
}

@freezed
abstract class OvdpCouponItem with _$OvdpCouponItem {
  const factory OvdpCouponItem({
    required String date,
    @DecimalStringConverter() required Decimal amountPerUnit,
  }) = _OvdpCouponItem;

  factory OvdpCouponItem.fromJson(Map<String, dynamic> json) =>
      _$OvdpCouponItemFromJson(json);
}

@freezed
abstract class OvdpPositionModel with _$OvdpPositionModel {
  const factory OvdpPositionModel({
    required String id,
    required String isin,
    required String title,
    required String currencyCode,
    @DecimalStringConverter() required Decimal nominalPerUnit,
    required int quantity,
    @DecimalStringConverter() required Decimal purchasePricePerUnit,
    required String purchaseDate,
    @DecimalStringConverter() required Decimal couponRate,
    required String maturityDate,
    @Default([]) List<OvdpCouponItem> couponSchedule,
    @Default(true) bool includeInNetWorth,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _OvdpPositionModel;

  factory OvdpPositionModel.fromJson(Map<String, dynamic> json) =>
      _$OvdpPositionModelFromJson(json);
}

@freezed
abstract class InvestmentPositionModel with _$InvestmentPositionModel {
  const factory InvestmentPositionModel({
    required String id,
    required InvestmentAssetType assetType,
    required String ticker,
    String? externalId,
    required String name,
    required String quoteCurrency,
    @DecimalStringConverter() required Decimal quantity,
    @NullableDecimalStringConverter() Decimal? averageBuyPrice,
    @NullableDecimalStringConverter() Decimal? manualCurrentPrice,
    @Default(false) bool isManualPricing,
    @Default(true) bool includeInNetWorth,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _InvestmentPositionModel;

  factory InvestmentPositionModel.fromJson(Map<String, dynamic> json) =>
      _$InvestmentPositionModelFromJson(json);
}

@freezed
abstract class CashFlowEventModel with _$CashFlowEventModel {
  const factory CashFlowEventModel({
    required String id,
    required String title,
    required CashFlowType type,
    @DecimalStringConverter() required Decimal amount,
    required String currencyCode,
    required String scheduledDate,
    @Default(CashFlowRecurrence.once) CashFlowRecurrence recurrence,
    @Default(CashFlowStatus.planned) CashFlowStatus status,
    @Default(CashFlowSourceType.manual) CashFlowSourceType sourceType,
    String? sourceEntityId,
    String? targetAccountId,
    @NullableDecimalStringConverter() Decimal? referenceTaxAmount,
    @NullableDecimalStringConverter() Decimal? actualAmount,
    String? actualDate,
    String? actualAccountId,
    String? linkedTransactionId,
    String? note,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CashFlowEventModel;

  factory CashFlowEventModel.fromJson(Map<String, dynamic> json) =>
      _$CashFlowEventModelFromJson(json);
}

@freezed
abstract class UserSettingsModel with _$UserSettingsModel {
  const factory UserSettingsModel({
    @Default(BaseCurrency.uah) BaseCurrency baseCurrency,
    @Default(AppLocale.uk) AppLocale locale,
    @Default(FxRateSource.nbu) FxRateSource fxRateSource,
    @Default(true) bool showWelcomeModal,
    required DateTime updatedAt,
  }) = _UserSettingsModel;

  factory UserSettingsModel.fromJson(Map<String, dynamic> json) =>
      _$UserSettingsModelFromJson(json);
}


```

### 3.3. Моделі локального кешу API (Local-Only Scope)

```
@freezed
abstract class FxRateCacheModel with _$FxRateCacheModel {
  const factory FxRateCacheModel({
    required String id,
    required FxRateSource source,
    required String baseCurrency,
    required String quoteCurrency,
    @NullableDecimalStringConverter() Decimal? officialRate,
    @NullableDecimalStringConverter() Decimal? buyRate,
    @NullableDecimalStringConverter() Decimal? sellRate,
    required DateTime lastUpdatedAt,
  }) = _FxRateCacheModel;

  factory FxRateCacheModel.fromJson(Map<String, dynamic> json) =>
      _$FxRateCacheModelFromJson(json);
}

@freezed
abstract class DepoSecurityCacheModel with _$DepoSecurityCacheModel {
  const factory DepoSecurityCacheModel({
    required String isin,
    required String isinSuffix6,
    required String isinSuffix4,
    required String issuerName,
    required String currencyCode,
    @DecimalStringConverter() required Decimal nominal,
    @DecimalStringConverter() required Decimal couponRate,
    required String maturityDate,
    @Default([]) List<OvdpCouponItem> coupons,
    required DateTime lastUpdatedAt,
  }) = _DepoSecurityCacheModel;

  factory DepoSecurityCacheModel.fromJson(Map<String, dynamic> json) =>
      _$DepoSecurityCacheModelFromJson(json);
}

@freezed
abstract class MarketQuoteCacheModel with _$MarketQuoteCacheModel {
  const factory MarketQuoteCacheModel({
    required String symbolKey,
    required InvestmentAssetType assetType,
    required String ticker,
    required String quoteCurrency,
    @DecimalStringConverter() required Decimal price,
    required String provider,
    required DateTime lastUpdatedAt,
  }) = _MarketQuoteCacheModel;

  factory MarketQuoteCacheModel.fromJson(Map<String, dynamic> json) =>
      _$MarketQuoteCacheModelFromJson(json);
}


```

## 4. Єдиний версіонований JSON-контракт (Google Drive + ручний експорт)

Файл синхронізації в Google Drive `appDataFolder` має фіксоване ім'я `vlasne_backup_v1.json`. Той самий формат використовується для ручного експорту/імпорту (`AC-6.3.4`, `AC-6.3.5`).

### 4.1. Структура кореневої обгортки (`VlasneBackupEnvelope`)

```
@freezed
abstract class VlasneBackupData with _$VlasneBackupData {
  const factory VlasneBackupData({
    required UserSettingsModel settings,
    @Default([]) List<AccountModel> accounts,
    @Default([]) List<TransactionModel> transactions,
    @Default([]) List<DepositModel> deposits,
    @Default([]) List<LoanModel> loans,
    @Default([]) List<OvdpPositionModel> ovdpPositions,
    @Default([]) List<InvestmentPositionModel> investmentPositions,
    @Default([]) List<CashFlowEventModel> cashFlowEvents,
  }) = _VlasneBackupData;

  factory VlasneBackupData.fromJson(Map<String, dynamic> json) =>
      _$VlasneBackupDataFromJson(json);
}

@freezed
abstract class VlasneBackupEnvelope with _$VlasneBackupEnvelope {
  const factory VlasneBackupEnvelope({
    required int schemaVersion,
    required DateTime exportedAt,
    required String activeDeviceId,
    required String checksum,
    required VlasneBackupData data,
  }) = _VlasneBackupEnvelope;

  factory VlasneBackupEnvelope.fromJson(Map<String, dynamic> json) =>
      _$VlasneBackupEnvelopeFromJson(json);
}


```

### 4.2. Правила обчислення `checksum` (SHA-256)

Щоб контрольна сума була детермінованою на будь-якій платформі (Android, iOS, Web) і не залежала від порядку ключів чи форматування відступів:

1. Береться об'єкт `data` (`VlasneBackupData`).

2. Усі `Map`-об'єкти всередині `data` рекурсивно сортуються за ключами за зростанням (`a-z`), а масиви сутностей зберігаються у стабільному порядку (сортування за `id`).

3. Виконується компактна серіалізація `jsonEncode(canonicalData)` без зайвих пробілів та переносів рядків.

4. Обчислюється **SHA-256** від UTF-8 байтів цього рядка, результат записується в `checksum` у вигляді 64-символьного lowercase hex-рядка.

5. При імпорті / завантаженні з Drive клієнт перераховує SHA-256 для `data`: якщо `calculated != envelope.checksum`, файл вважається пошкодженим і відхиляється до запису в Drift.

### 4.3. Протокол Single-Device Session + Optimistic Locking (Google Drive `appDataFolder`)

1. **Авторизація:** Google Sign-In із мінімальним scope `https://www.googleapis.com/auth/drive.appdata`.

2. **Старт сесії / перехоплення:**

   * Клієнт шукає файл `vlasne_backup_v1.json` у `spaces=appDataFolder`.

   * Якщо файлу немає — створює новий із власним `activeDeviceId` і зберігає отриманий `ETag`.

   * Якщо файл існує — завантажує його, перевіряє `checksum`, імпортує `data` в Drift (у межах транзакції), а потім перезаписує файл зі своїм `activeDeviceId`, передаючи заголовок `If-Match: <lastETag>`.

3. **Запис змін (Online-First):**

   * Кнопка збереження активна лише коли `isOnline == true && sessionStatus == active`.

   * Після локальної транзакції в Drift запускається **debounce 1.5–2 с** (із негайним `flush()` при згортанні/закритті).

   * Запит `PATCH /upload/drive/v3/files/{fileId}` завжди містить `If-Match: <lastETag>`.

4. **Виявлення перехоплення (`AC-6.4.3`):**

   * При поверненні у фокус (`onResume` / `visibilitychange`), ручному оновленні або отриманні `412 Precondition Failed` клієнт читає метадані/контент файлу з Drive.

   * Якщо `remote.activeDeviceId != localDeviceId`, сесія переходить у статус `hijacked`, будь-який запис блокується, а UI показує повідомлення *«Активна сесія перехоплена іншим пристроєм. Поточну сесію відключено»* з кнопкою повторного підключення.

### 4.4. Приклад валідного JSON-пейлоаду (`schemaVersion: 1`)

```
{
  "schemaVersion": 1,
  "exportedAt": "2026-12-09T10:30:00.000Z",
  "activeDeviceId": "7b9a4c2e-5f1d-4e8a-9c3b-2a1d8e4f6b01",
  "checksum": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
  "data": {
    "settings": {
      "baseCurrency": "UAH",
      "locale": "uk",
      "fxRateSource": "nbu",
      "showWelcomeModal": true,
      "updatedAt": "2026-12-09T09:00:00.000Z"
    },
    "accounts": [
      {
        "id": "11111111-1111-4111-8111-111111111111",
        "name": "Monobank Чорна",
        "accountType": "debit_card",
        "currencyCode": "UAH",
        "balance": "45200.50",
        "includeInNetWorth": true,
        "isArchived": false,
        "sortOrder": 0,
        "cardLast4": null,
        "creditLimit": null,
        "gracePeriodDays": null,
        "reminderDaysBefore": null,
        "targetAmount": null,
        "bankName": "Monobank",
        "createdAt": "2026-11-01T08:00:00.000Z",
        "updatedAt": "2026-12-09T10:15:00.000Z"
      },
      {
        "id": "22222222-2222-4222-8222-222222222222",
        "name": "Валютна картка USD",
        "accountType": "debit_card",
        "currencyCode": "USD",
        "balance": "1200.00",
        "includeInNetWorth": true,
        "isArchived": false,
        "sortOrder": 1,
        "cardLast4": null,
        "creditLimit": null,
        "gracePeriodDays": null,
        "reminderDaysBefore": null,
        "targetAmount": null,
        "bankName": null,
        "createdAt": "2026-11-01T08:05:00.000Z",
        "updatedAt": "2026-12-09T10:15:00.000Z"
      }
    ],
    "transactions": [
      {
        "id": "33333333-3333-4333-8333-333333333331",
        "accountId": "11111111-1111-4111-8111-111111111111",
        "type": "transfer_out",
        "amount": "8300.00",
        "signedDelta": "-8300.00",
        "currencyCode": "UAH",
        "fxRateSnapshot": "1.0000",
        "baseCurrencyCode": "UAH",
        "categoryKey": "transfer",
        "transferGroupId": "44444444-4444-4444-8444-444444444444",
        "linkedTransactionId": "33333333-3333-4333-8333-333333333332",
        "counterpartyAccountId": "22222222-2222-4222-8222-222222222222",
        "feeAmount": "0.00",
        "cashFlowEventId": null,
        "note": "Купівля USD",
        "occurredAt": "2026-12-08T14:20:00.000Z",
        "createdAt": "2026-12-08T14:20:00.000Z",
        "updatedAt": "2026-12-08T14:20:00.000Z"
      },
      {
        "id": "33333333-3333-4333-8333-333333333332",
        "accountId": "22222222-2222-4222-8222-222222222222",
        "type": "transfer_in",
        "amount": "200.00",
        "signedDelta": "200.00",
        "currencyCode": "USD",
        "fxRateSnapshot": "41.5000",
        "baseCurrencyCode": "UAH",
        "categoryKey": "transfer",
        "transferGroupId": "44444444-4444-4444-8444-444444444444",
        "linkedTransactionId": "33333333-3333-4333-8333-333333333331",
        "counterpartyAccountId": "11111111-1111-4111-8111-111111111111",
        "feeAmount": null,
        "cashFlowEventId": null,
        "note": "Купівля USD",
        "occurredAt": "2026-12-08T14:20:00.000Z",
        "createdAt": "2026-12-08T14:20:00.000Z",
        "updatedAt": "2026-12-08T14:20:00.000Z"
      }
    ],
    "deposits": [
      {
        "id": "55555555-5555-4555-8555-555555555555",
        "name": "ПриватБанк Стандарт 6 міс",
        "principalAmount": "100000.00",
        "currencyCode": "UAH",
        "annualRate": "14.00",
        "startDate": "2026-09-01",
        "endDate": "2027-03-01",
        "payoutType": "monthly_to_account",
        "taxMode": "bank_tax_agent",
        "taxRate": "23.00",
        "status": "active",
        "targetAccountId": "11111111-1111-4111-8111-111111111111",
        "closedAt": null,
        "includeInNetWorth": true,
        "createdAt": "2026-09-01T10:00:00.000Z",
        "updatedAt": "2026-09-01T10:00:00.000Z"
      }
    ],
    "loans": [
      {
        "id": "66666666-6666-4666-8666-666666666666",
        "name": "Оплата частинами Ноутбук",
        "initialAmount": "36000.00",
        "currentDebt": "24000.00",
        "currencyCode": "UAH",
        "startDate": "2026-08-15",
        "estimatedEndDate": "2027-08-15",
        "monthlyPayment": "3000.00",
        "paymentDay": 15,
        "status": "active",
        "includeInNetWorth": true,
        "createdAt": "2026-08-15T12:00:00.000Z",
        "updatedAt": "2026-11-15T12:00:00.000Z"
      }
    ],
    "ovdpPositions": [
      {
        "id": "77777777-7777-4777-8777-777777777777",
        "isin": "UA4000227193",
        "title": "ОВДП UA4000227193",
        "currencyCode": "UAH",
        "nominalPerUnit": "1000.00",
        "quantity": 50,
        "purchasePricePerUnit": "1012.40",
        "purchaseDate": "2026-10-10",
        "couponRate": "16.80",
        "maturityDate": "2027-05-12",
        "couponSchedule": [
          {
            "date": "2027-05-12",
            "amountPerUnit": "84.00"
          }
        ],
        "includeInNetWorth": true,
        "createdAt": "2026-10-10T11:00:00.000Z",
        "updatedAt": "2026-10-10T11:00:00.000Z"
      }
    ],
    "investmentPositions": [
      {
        "id": "88888888-8888-4888-8888-888888888888",
        "assetType": "foreign_stock",
        "ticker": "VOO",
        "externalId": null,
        "name": "Vanguard S&P 500 ETF",
        "quoteCurrency": "USD",
        "quantity": "4.25000000",
        "averageBuyPrice": "495.50",
        "manualCurrentPrice": null,
        "isManualPricing": false,
        "includeInNetWorth": true,
        "createdAt": "2026-07-01T15:00:00.000Z",
        "updatedAt": "2026-07-01T15:00:00.000Z"
      },
      {
        "id": "99999999-9999-4999-8999-999999999999",
        "assetType": "crypto",
        "ticker": "BTC",
        "externalId": "bitcoin",
        "name": "Bitcoin",
        "quoteCurrency": "USD",
        "quantity": "0.02500000",
        "averageBuyPrice": "82000.00",
        "manualCurrentPrice": null,
        "isManualPricing": false,
        "includeInNetWorth": true,
        "createdAt": "2026-09-20T18:00:00.000Z",
        "updatedAt": "2026-09-20T18:00:00.000Z"
      }
    ],
    "cashFlowEvents": [
      {
        "id": "aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa",
        "title": "Купон ОВДП UA4000227193",
        "type": "income",
        "amount": "4200.00",
        "currencyCode": "UAH",
        "scheduledDate": "2027-05-12",
        "recurrence": "once",
        "status": "planned",
        "sourceType": "ovdp_coupon",
        "sourceEntityId": "77777777-7777-4777-8777-777777777777",
        "targetAccountId": "11111111-1111-4111-8111-111111111111",
        "referenceTaxAmount": null,
        "actualAmount": null,
        "actualDate": null,
        "actualAccountId": null,
        "linkedTransactionId": null,
        "note": null,
        "createdAt": "2026-10-10T11:00:00.000Z",
        "updatedAt": "2026-10-10T11:00:00.000Z"
      }
    ]
  }
}


```

## 5. Сумісність із Flutter Web (Drift Wasm), міграції та ризики CORS

### 5.1. Flutter Web (`package:drift/wasm.dart`)

* **Артефакти у `web/`:** для роботи SQLite у браузері потрібні два файли в директорії `web/`: `sqlite3.wasm` (версія має відповідати мажорній версії пакета `sqlite3`, наприклад `3.x` для `drift >= 2.32.0`) та `drift_worker.dart.js`. Сервер хостингу Web-версії **повинен** віддавати `.wasm` із MIME-типом `Content-Type: application/wasm`.

* **Ланцюжок fallback-сховищ (`WasmDatabase.open`):** Drift автоматично обирає найкращий доступний механізм у такому порядку: `Shared OPFS` → `Locked OPFS` → `Shared IndexedDB` → `IndexedDB` → `In-Memory` ([Drift Web docs](https://drift.simonbinder.eu/platforms/web/)).

* **Взаємодія COOP/COEP та Google Sign-In на Web:**

  * Повноцінний швидкий **OPFS + SharedArrayBuffer** вимагає HTTP-заголовків `Cross-Origin-Opener-Policy: same-origin` і `Cross-Origin-Embedder-Policy: require-corp`.

  * Проте заголовок `COOP: same-origin` може блокувати обмін повідомленнями з OAuth-попапом Google Sign-In (`window.opener`).

  * **Рекомендація для Vlasne Web:** не вмикати жорсткий `COOP: same-origin` (або використовувати `Cross-Origin-Opener-Policy: same-origin-allow-popups`), дозволяючи Drift працювати через **IndexedDB** backend (який підтримується всіма сучасними браузерами без COOP/COEP), а також перевіряти `WasmDatabase.probe()` при старті, попереджаючи користувача у приватних вкладках (де IndexedDB/OPFS можуть бути обмежені).

### 5.2. Стратегія міграцій схеми

У проєкті діють **два незалежні рівні версіонування**:

1. **Міграції локальної БД Drift (`AppDatabase.schemaVersion`):**

   * Використовується step-by-step міграція Drift (`stepByStep`) із генерацією схем (`drift_dev` `schema_versions/`).

   * У `MigrationStrategy.beforeOpen` обов'язково виконується `await customStatement('PRAGMA foreign_keys = ON');`.

   * Починаючи з Drift `2.31+`, спроба відкату версії БД (`downgrade`) явно блокується помилкою, щоб уникнути пошкодження структури.

2. **Міграції JSON-контракту (`VlasneBackupEnvelope.schemaVersion`):**

   * При читанні бекапу з Google Drive або локального файлу перед записом у Drift запускається чистий Dart-мігратор `JsonBackupMigrator.migrateToLatest(rawJson)`.

   * Якщо `remote.schemaVersion > currentSupportedSchemaVersion` (користувач відкрив старий клієнт після оновлення на іншому пристрої), застосунок **не перезаписує Drive** і показує повідомлення з вимогою оновити застосунок.

   * Якщо `remote.schemaVersion < currentSupportedSchemaVersion`, виконується послідовне перетворення `v1 -> v2 -> ...`, після чого всі 9 користувацьких таблиць оновлюються атомарно всередині однієї `db.transaction(() async { ... })` (локальні кеш-таблиці `fx_rates_cache`, `depo_securities_cache`, `market_quotes_cache`, `sync_metadata` не затираються).

### 5.3. Ризики CORS для публічних API на Flutter Web та мітигація

На Android та iOS мережеві запити не підлягають політиці CORS браузера. На **Flutter Web** браузер блокує будь-який `GET`-запит до стороннього домену, якщо сервер не повертає заголовок `Access-Control-Allow-Origin` ([MDN CORS](https://developer.mozilla.org/ru/docs/Web/HTTP/Guides/CORS)).

| API / Джерело | Призначення | Ліміти / Ключі | Ризик CORS на Flutter Web | Стратегія мітигації на Web | 
| ----- | ----- | ----- | ----- | ----- | 
| **Monobank** (`api.monobank.ua/bank/currency`) | Віджет курсів + конвертація | Без ключа; **1 запит / 5 хв** ([Monobank API](https://api.monobank.ua/docs/index.html)) | **Низький:** підтримує CORS у браузері ([обговорення DOU](https://dou.ua/forums/topic/61936/)) | Кешувати у `fx_rates_cache` із TTL ≥ 5 хв. | 
| **ПриватБанк** (`api.privatbank.ua/p24api/pubinfo?json&exchange&coursid=11`) | Віджет курсів | Без ключа | **Високий (блокується):** не повертає `Access-Control-Allow-Origin` ([DOU](https://dou.ua/forums/topic/61936/)) | На Web: або проксування через легкий stateless CORS-воркер (див. нижче), або перемикання на Monobank / НБУ із попередженням у UI. | 
| **НБУ** (`bank.gov.ua/NBUStatService/...`, `bank.gov.ua/depo_securities?json`) | Офіційний курс Net Worth, довідник ОВДП | Без ключа, без жорстких лімітів | **Середній / потребує перевірки:** OpenData-ендпоінти можуть не мати `Access-Control-Allow-Origin: *` у браузері | Перевірити заголовки при ініціалізації Модуля `04_01` / `05_01`; у разі блокування — fallback на stateless CORS-воркер або ручне введення параметрів ОВДП (`AC-3.1.4`). | 
| **Закордонні акції / ETF** (напр. Yahoo Finance) | Котирування акцій/ETF | Неофіційний публічний API | **Високий (блокується):** `query1/query2.finance.yahoo.com` не віддає CORS-заголовків ([StackOverflow](https://stackoverflow.com/questions/74644603/how-to-solve-the-issue-of-blocking-of-access-to-fetch-data-from-yahoo-finance-by)) | Stateless CORS-проксі лише для публічних тікерів + ручне оновлення ціни (`AC-4.1.3`). | 
| **Криптовалюти** (напр. CoinGecko / альтернативи) | Котирування крипто | IP rate-limit (429) на безкоштовному тарифі | **Середній / Високий:** на 429 або без ключа браузер отримує помилку CORS ([CoinGecko Docs](https://docs.coingecko.com/docs/errors-and-rate-limits)) | Пріоритет CORS-сумісного публічного спотового API (напр. Binance `/api/v3/ticker/price` або CoinCap) + TTL-кешування + ручний fallback (`AC-4.3.2`). | 

**Примітка щодо Zero-Backend Privacy:** якщо для Web буде застосовано легкий безсерверний CORS-проксі (наприклад, Cloudflare Worker із білим списком лише публічних URL курсів/котирувань), через нього **ніколи не проходять** дані користувача, токени Google Drive чи транзакції — лише анонімні публічні довідники та котирування. Реалізацію `infra/cors_proxy/worker.js` та інструкцію деплою винесено до модуля `00_03`.
