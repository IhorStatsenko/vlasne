// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'Власне';

  @override
  String get dashboardTitle => 'Огляд';

  @override
  String get offlineReadOnlyBanner =>
      'Офлайн-режим: лише перегляд. Підключіться до інтернету для внесення змін.';

  @override
  String get sessionHijackedBanner =>
      'Активна сесія перехоплена іншим пристроєм. Поточну сесію відключено.';

  @override
  String get reconnectAction => 'Підключити знову';

  @override
  String get closeAction => 'Закрити';

  @override
  String get saveAction => 'Зберегти';

  @override
  String get cancelAction => 'Скасувати';

  @override
  String get navDashboard => 'Огляд';

  @override
  String get navAccounts => 'Рахунки';

  @override
  String get navPlanner => 'Планувальник';

  @override
  String get navAssets => 'Активи';

  @override
  String get navSettings => 'Налаштування';

  @override
  String get themeSystem => 'Системна';

  @override
  String get themeLight => 'Світла';

  @override
  String get themeDark => 'Темна';

  @override
  String get quickActionTitle => 'Швидка дія';

  @override
  String get addOperationAction => 'Додати операцію';

  @override
  String get transferAction => 'Переказ';

  @override
  String get addAccountAction => 'Додати рахунок';

  @override
  String get addShortAction => 'Додати';

  @override
  String get viewAllAction => 'Усі';

  @override
  String get refreshAction => 'Оновити';

  @override
  String get toggleThemeTooltip => 'Змінити тему';

  @override
  String get comingSoonPlaceholder =>
      'Цей розділ з’явиться у наступних модулях.';

  @override
  String get netWorthTitle => 'Власний капітал';

  @override
  String get netWorthSubtitle => 'Консолідований капітал і грошовий потік';

  @override
  String netWorthFilterIndicator(int included, int total) {
    return 'Включено: $included з $total активів';
  }

  @override
  String netWorthAllIncluded(int total) {
    return 'Включено: $total з $total активів';
  }

  @override
  String get filterAssetsAction => 'Фільтр активів';

  @override
  String get filterAssetsModalTitle => 'Склад чистого капіталу';

  @override
  String get filterAssetsModalHint =>
      'Оберіть категорії, які враховуються у загальному капіталі.';

  @override
  String get capitalStructureTitle => 'Структура капіталу';

  @override
  String categoriesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count категорій',
      few: '$count категорії',
      one: '$count категорія',
    );
    return '$_temp0';
  }

  @override
  String get categoryLiquidAccounts => 'Ліквідні рахунки';

  @override
  String get categoryDeposits => 'Депозити';

  @override
  String get categoryOvdp => 'ОВДП';

  @override
  String get categoryStocks => 'Акції та ETF';

  @override
  String get categoryCrypto => 'Криптовалюта';

  @override
  String get categoryLoans => 'Кредити';

  @override
  String get upcomingCashFlowTitle => 'Найближчий Cash Flow';

  @override
  String get pendingConfirmationBadge => 'Очікує підтвердження';

  @override
  String get plannedStatusBadge => 'Заплановано';

  @override
  String get confirmAction => 'Підтвердити';

  @override
  String get recentOperationsTitle => 'Останні операції';

  @override
  String get currencyRatesTitle => 'Курси валют';

  @override
  String get fxSourceNbu => 'НБУ';

  @override
  String get fxSourceMonobank => 'Monobank';

  @override
  String get fxSourcePrivatbank => 'PrivatBank';

  @override
  String get fxOfficialLabel => 'Офіційний';

  @override
  String get fxBuySellLabel => 'Купівля / Продаж';

  @override
  String fxLastUpdated(String time) {
    return 'Оновлено: $time';
  }

  @override
  String get fxCacheBadge => 'З кешу';

  @override
  String get fxFallbackBadge => 'З кешу (помилка оновлення)';

  @override
  String get fxErrorLoadFailed => 'Не вдалося завантажити курси валют.';

  @override
  String get fxRetryAction => 'Спробувати ще';

  @override
  String get fxLoadingRates => 'Завантаження курсів…';

  @override
  String get accountsTitle => 'Рахунки';

  @override
  String accountsSubtitle(String amount, String currency) {
    return 'Ліквідні залишки: готівка, картки, рахунки та інші заощадження. Разом у капіталі: $amount $currency';
  }

  @override
  String get totalIncludedLabel => 'Разом у капіталі';

  @override
  String get accountTypeCash => 'Готівка';

  @override
  String get accountTypeDebitCard => 'Дебетова картка';

  @override
  String get accountTypeCreditCard => 'Кредитна картка';

  @override
  String get accountTypeBankAccount => 'Банківський рахунок';

  @override
  String get accountTypeOther => 'Інше';

  @override
  String get accountNameSuggestionsCash => 'Гаманець,Готівка,Заначка,Сейф';

  @override
  String get accountNameSuggestionsDebitCard =>
      'Зарплатна,Основна,Для витрат,Валютна,Чорна,Біла';

  @override
  String get accountNameSuggestionsCreditCard =>
      'Кредитка,Резервна,Для покупок,Розстрочка';

  @override
  String get accountNameSuggestionsBankAccount =>
      'Поточний,ФОП,Валютний,Ощадний,Накопичувальний';

  @override
  String get accountNameSuggestionsOther =>
      'Конверт на подорож,Банка на дрони,Подарунок,Подушка безпеки,Авто';

  @override
  String get bankServiceLabel => 'Банк / Сервіс';

  @override
  String get cardNumberLabel => 'Номер картки';

  @override
  String get cardNumberHint => 'Останні 4 цифри';

  @override
  String get creditLimitLabel => 'Кредитний ліміт';

  @override
  String get gracePeriodDaysLabel => 'Пільговий період (днів)';

  @override
  String get reminderDaysBeforePrefix => 'Нагадати за';

  @override
  String get reminderDaysBeforeSuffix => 'дн. до кінця пільгового';

  @override
  String get targetAmountLabel => 'Цільова сума';

  @override
  String creditCardInfoPositive(String limit, String currency, int days) {
    return 'Кредитний ліміт $limit $currency · Пільговий період $days дн.';
  }

  @override
  String creditCardInfoLimitOnly(String limit, String currency) {
    return 'Кредитний ліміт $limit $currency';
  }

  @override
  String creditCardInfoGraceUntil(String limit, String currency, String date) {
    return 'Кредитний ліміт $limit $currency · Пільговий період до $date';
  }

  @override
  String creditCardGraceUntilOnly(String date) {
    return 'Пільговий період до $date';
  }

  @override
  String creditLimitProgressLabel(String used, String limit, String pct) {
    return 'Кредитний ліміт $used / $limit · $pct%';
  }

  @override
  String targetAmountProgressLabel(String balance, String target, String pct) {
    return 'Цільова сума $balance / $target · $pct%';
  }

  @override
  String get accountCardTooltip => 'Натисніть, щоб відкрити';

  @override
  String get accountDragHandleTooltip => 'Перетягніть, щоб змінити порядок';

  @override
  String get accountsGroupCash => 'Готівка';

  @override
  String get accountsGroupDebitCards => 'Дебетові картки';

  @override
  String get accountsGroupCreditCards => 'Кредитні картки';

  @override
  String get accountsGroupBankAccounts => 'Банківські рахунки';

  @override
  String get accountsGroupOther => 'Інше';

  @override
  String creditCardReminderTooltip(int days) {
    return 'Нагадати за $days дн. до кінця пільгового';
  }

  @override
  String get includeInNetWorthBadge => 'У капіталі';

  @override
  String get includeInNetWorthTooltip => 'Враховується у Власному капіталі';

  @override
  String get excludedFromNetWorthTooltip =>
      'Не враховується у Власному капіталі';

  @override
  String get excludedFromNetWorthBadge => 'Виключено';

  @override
  String archivedAccountsHeader(int count) {
    return 'Архівні рахунки ($count)';
  }

  @override
  String get noActiveAccounts =>
      'Немає активних рахунків. Додайте перший рахунок.';

  @override
  String get backToAccountsTooltip => 'Назад до рахунків';

  @override
  String get currentBalanceLabel => 'Поточний баланс';

  @override
  String get adjustBalanceAction => 'Коригувати баланс';

  @override
  String get editAccountAction => 'Редагувати рахунок';

  @override
  String get archiveAccountAction => 'Архівувати';

  @override
  String get unarchiveAccountAction => 'Розархівувати';

  @override
  String get archiveNonZeroWarningTitle =>
      'Архівувати рахунок із ненульовим балансом?';

  @override
  String archiveNonZeroWarningBody(String name, String balance) {
    return 'На рахунку «$name» залишок $balance. Архівування приховає його зі списку активних рахунків і виключить із поточного капіталу.';
  }

  @override
  String get archiveConfirmAction => 'Архівувати';

  @override
  String get transactionsSectionTitle => 'Транзакції';

  @override
  String get noTransactionsYet => 'Операцій за цим рахунком ще немає.';

  @override
  String get txTypeIncome => 'Дохід';

  @override
  String get txTypeExpense => 'Витрата';

  @override
  String get txTypeBalanceAdjustment => 'Коригування балансу';

  @override
  String txTypeTransferTo(String account) {
    return 'Переказ на $account';
  }

  @override
  String txTypeTransferFrom(String account) {
    return 'Переказ з $account';
  }

  @override
  String get pairedTransferSubtitle => 'Парний переказ';

  @override
  String feeLabel(String amount) {
    return 'Комісія: $amount';
  }

  @override
  String get accountNameLabel => 'Назва рахунку';

  @override
  String get accountTypeLabel => 'Тип рахунку';

  @override
  String get currencyLabel => 'Валюта';

  @override
  String get initialBalanceLabel => 'Баланс';

  @override
  String get includeInNetWorthToggle => 'Враховувати у Власному капіталі';

  @override
  String get operationModeLabel => 'Тип операції';

  @override
  String get amountLabel => 'Сума';

  @override
  String get newBalanceLabel => 'Фактичний новий баланс';

  @override
  String get deltaPreviewLabel => 'Різниця коригування';

  @override
  String get categoryLabel => 'Категорія';

  @override
  String get noteLabel => 'Примітка';

  @override
  String get sourceAccountLabel => 'Рахунок списання';

  @override
  String get destinationAccountLabel => 'Рахунок зарахування';

  @override
  String get debitAmountLabel => 'Сума списання';

  @override
  String get creditAmountLabel => 'Сума зарахування';

  @override
  String get effectiveExchangeRateLabel => 'Ефективний курс';

  @override
  String get optionalFeeLabel => 'Комісія (необов’язково)';

  @override
  String get multicurrencyTransferTitle => 'Мультивалютний переказ';

  @override
  String get multicurrencyTransferSubtitle =>
      'Переміщення коштів між рахунками з автоматичним розрахунком курсу.';

  @override
  String get validationRequiredField => 'Обов’язкове поле';

  @override
  String get validationInvalidNumber => 'Введіть коректне число';

  @override
  String get validationPositiveAmount => 'Сума має бути більшою за нуль';

  @override
  String get validationNonNegativeFee => 'Комісія не може бути від’ємною';

  @override
  String get validationDifferentAccounts =>
      'Рахунки списання та зарахування мають відрізнятися';

  @override
  String get validationSameAdjustment => 'Новий баланс збігається з поточним';

  @override
  String get validationBalanceNonNegative =>
      'Баланс цього рахунку не може бути від’ємним';

  @override
  String validationCreditLimitExceeded(String limit, String currency) {
    return 'Перевищено кредитний ліміт ($limit $currency)';
  }

  @override
  String get validationCardNumberMinDigits => 'Введіть щонайменше 4 цифри';

  @override
  String get validationNonNegativeNumber => 'Значення не може бути від’ємним';

  @override
  String get validationPositiveInteger => 'Введіть ціле число більше нуля';

  @override
  String get driveDebugTitle => 'Тест Google Drive Sync (03_01)';

  @override
  String get driveDebugSubtitle =>
      'Тимчасовий тестовий віджет для appDataFolder';

  @override
  String get driveAuthSignInAction => 'Увійти через Google';

  @override
  String get driveAuthSignOutAction => 'Вийти';

  @override
  String get driveStatusLabel => 'Статус';

  @override
  String get driveStatusUnauthenticated => 'Не авторизовано';

  @override
  String get driveStatusLoading => 'Авторизація...';

  @override
  String get driveStatusAuthenticated => 'Авторизовано';

  @override
  String get driveStatusError => 'Помилка авторизації';

  @override
  String get driveAccountLabel => 'Акаунт';

  @override
  String get driveAccountTokenOnly => 'Підключено (токен доступу активний)';

  @override
  String get driveAccountNone => '—';

  @override
  String get driveFindReadAction => 'Знайти / Прочитати файл';

  @override
  String get driveWriteTestAction => 'Записати тест JSON';

  @override
  String get driveFileIdLabel => 'File ID';

  @override
  String get driveEtagLabel => 'ETag';

  @override
  String get driveLastActionLabel => 'Остання дія';

  @override
  String get driveJsonPreviewLabel => 'Попередній перегляд JSON';

  @override
  String get driveActionFileNotFound =>
      'Файл vlasne_backup_v1.json не знайдено в appDataFolder.';

  @override
  String get driveActionReadSuccess => 'Файл успішно прочитано.';

  @override
  String get driveActionCreateSuccess =>
      'Тестовий JSON створено в appDataFolder.';

  @override
  String get driveActionUpdateSuccess =>
      'Тестовий JSON оновлено з перевіркою If-Match ETag.';

  @override
  String driveActionError(String message) {
    return 'Помилка: $message';
  }

  @override
  String get driveWebClientIdMissingHint =>
      'Передайте GOOGLE_WEB_CLIENT_ID через --dart-define для Web.';

  @override
  String get syncSectionTitle => 'Синхронізація та бекап';

  @override
  String get syncSectionSubtitle =>
      'Google Drive (один активний пристрій) і ручний JSON-бекап';

  @override
  String get syncStatusLabel => 'Стан синхронізації';

  @override
  String get syncStatusIdle => 'Очікування';

  @override
  String get syncStatusSyncing => 'Синхронізація...';

  @override
  String get syncStatusSynced => 'Синхронізовано';

  @override
  String get syncStatusOfflineReadOnly => 'Офлайн (лише перегляд)';

  @override
  String get syncStatusHijacked => 'Сесія на іншому пристрої';

  @override
  String get syncStatusNeedsAppUpdate => 'Потрібне оновлення додатку';

  @override
  String get syncStatusError => 'Помилка синхронізації';

  @override
  String get syncDeviceIdLabel => 'ID пристрою';

  @override
  String get syncActiveDeviceIdLabel => 'Активний пристрій';

  @override
  String get syncLastSyncedLabel => 'Остання синхронізація';

  @override
  String get syncNeverSynced => 'Ще не синхронізовано';

  @override
  String get syncNowAction => 'Синхронізувати';

  @override
  String get syncPullFromDriveAction => 'Оновити з Drive';

  @override
  String get syncReconnectAndPullAction => 'Підключитися та оновити дані';

  @override
  String get syncLoginModalTitle => 'Увійдіть через Google';

  @override
  String get syncLoginModalBody =>
      'Увійдіть через Google, щоб синхронізувати ваші дані між пристроями через Google Drive. Офлайн-перегляд залишиться доступним без інтернету.';

  @override
  String get syncHijackedModalTitle => 'Ви увійшли на іншому пристрої';

  @override
  String get syncHijackedModalBody =>
      'Сесію перенесено на інший пристрій. Увійдіть знову та оновіть дані з Google Drive, щоб продовжити роботу тут.';

  @override
  String get syncContinueOfflineAction => 'Пізніше';

  @override
  String syncNeedsAppUpdateBanner(int version) {
    return 'Резервна копія створена новішою версією додатку (схема v$version). Запис у Drive заблоковано — оновіть додаток.';
  }

  @override
  String get syncNeedsAppUpdateBannerGeneric =>
      'Резервна копія створена новішою версією додатку. Запис у Drive заблоковано — оновіть додаток.';

  @override
  String get syncManualExportAction => 'Експорт JSON';

  @override
  String get syncManualImportAction => 'Імпорт JSON';

  @override
  String syncExportSuccess(String fileName) {
    return 'Бекап збережено: $fileName';
  }

  @override
  String get syncExportCancelled => 'Експорт скасовано.';

  @override
  String syncImportSuccess(String fileName, int accounts, int transactions) {
    return 'Імпортовано $fileName ($accounts рахунків, $transactions операцій).';
  }

  @override
  String get syncImportCancelled => 'Імпорт скасовано.';

  @override
  String syncImportNeedsAppUpdate(int version) {
    return 'Файл створено новішою схемою v$version. Оновіть додаток перед імпортом.';
  }

  @override
  String get syncErrorChecksumMismatch =>
      'Контрольна сума SHA-256 не збігається — файл пошкоджено.';

  @override
  String get syncErrorInvalidJson => 'Некоректний формат JSON-файлу.';

  @override
  String get syncWriteBlockedOffline =>
      'У режимі офлайн зміни заблоковано (лише перегляд). Підключіться до інтернету, щоб продовжити.';

  @override
  String get syncWriteBlockedHijacked =>
      'Зміни заблоковано: активну сесію перехоплено іншим пристроєм. Підключіться знову, щоб продовжити.';

  @override
  String get syncWriteBlockedNeedsUpdate =>
      'Зміни заблоковано: резервна копія потребує новішої версії додатку.';

  @override
  String get editOperationAction => 'Редагувати операцію';

  @override
  String get editTransferAction => 'Редагувати переказ';

  @override
  String get deleteAction => 'Видалити';

  @override
  String get deleteTransactionTitle => 'Видалити транзакцію?';

  @override
  String get deleteTransactionBody =>
      'Транзакцію буде видалено, а баланс рахунку перераховано.';

  @override
  String get deleteTransferTitle => 'Видалити парний переказ?';

  @override
  String get deleteTransferBody =>
      'Обидва пов’язані записи переказу буде видалено, а баланси обох рахунків — оновлено.';

  @override
  String get noUpcomingCashFlow =>
      'Найближчих запланованих платежів поки немає.';

  @override
  String get noRecentOperations => 'Операцій поки немає.';

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String get settingsSubtitle =>
      'Параметри, курси валют, тема та хмарна синхронізація.';

  @override
  String get settingsPreferencesTitle => 'Параметри';

  @override
  String get settingsLanguageLabel => 'Мова';

  @override
  String get settingsLanguageUk => 'Українська';

  @override
  String get settingsLanguageEn => 'English';

  @override
  String get settingsBaseCurrencyLabel => 'Базова валюта';

  @override
  String get settingsFxSourceLabel => 'Джерело курсів валют';

  @override
  String get settingsThemeLabel => 'Тема оформлення';

  @override
  String get welcomeTitle => 'Ласкаво просимо до Власне';

  @override
  String get welcomeSubtitle =>
      'Оберіть мову та базову валюту перед обліком капіталу у UAH, USD та EUR.';

  @override
  String get welcomeCreateFirstAccountAction => 'Створити перший рахунок';

  @override
  String get welcomeGoToDashboardAction => 'Перейти до дашборду';

  @override
  String get welcomeReadyHint =>
      'Ці параметри можна будь-коли змінити в Налаштуваннях.';

  @override
  String get authWelcomeDescription =>
      'Власне допомагає контролювати всі ваші особисті активи в одному місці — від готівки й карток до депозитів, ОВДП, акцій та криптовалют. Усі дані зберігаються локально на вашому пристрої та синхронізуються напряму через приховану папку appDataFolder вашого Google Drive. Розробник не має доступу до ваших фінансових даних.';

  @override
  String get authPrivacyPolicyLink => 'Політика конфіденційності';

  @override
  String get authPrivacyPolicyTitle => 'Політика конфіденційності';

  @override
  String get authPrivacyPolicyGotIt => 'Зрозуміло';

  @override
  String get authPrivacyPolicyBody =>
      'Політика конфіденційності застосунку «Власне (Vlasne)»\n\nДата набрання чинності: [ДД.ММ.РРРР]\n\nЗастосунок «Власне (Vlasne)» створено за принципом «Власне²» (Zero-Backend Privacy): ми не маємо власних серверів для зберігання або обробки ваших фінансових даних.\n\n1. Які дані ми не збираємо\nРозробник не збирає, не зберігає на своїх серверах і не передає третім особам ваші баланси, транзакції, переліки активів, депозити, кредити, ОВДП, інвестиції чи фінансові плани. У застосунку відсутні рекламні трекери та системи профілювання.\n\n2. Локальне зберігання та синхронізація через Google Drive (appDataFolder)\n• Усі ваші фінансові записи зберігаються локально на вашому пристрої (у базі даних SQLite / браузерному сховищі).\n• Для синхронізації між пристроями застосунок використовує виключно ваш особистий хмарний диск Google Drive через офіційний інтерфейс Google Drive API з мінімальним рівнем доступу (https://www.googleapis.com/auth/drive.appdata).\n• Цей дозвіл надає доступ лише до прихованої системної папки застосунку (appDataFolder) для збереження та читання резервної копії ваших даних (vlasne_backup_v1.json). Застосунок не має доступу до жодних інших ваших файлів, документів або папок на Google Drive.\n• Передача даних між вашим пристроєм і Google Drive відбувається напряму через захищене з\'єднання HTTPS без участі серверів розробника.\n\n3. Отримання публічних ринкових котирувань і курсів валют\n• Для відображення актуальних курсів валют (НБУ, Monobank, ПриватБанк), довідника ОВДП та ринкових котирувань акцій або криптовалют застосунок виконує запити до відкритих публічних API.\n• У вебверсії (Flutter Web) такі запити можуть проходити через безстановий (stateless) CORS-проксі на базі Cloudflare Workers. Через цей проксі передаються виключно анонімні запити публічних тікерів і валют; жодні персональні дані, баланси, транзакції чи токени авторизації Google Drive через проксі ніколи не проходять і не журналюються.\n\n4. Видалення даних та керування доступом\n• Ви в будь-який момент можете експортувати свої дані у локальний файл .json, видалити локальні дані застосунку або відкликати доступ до Google Drive у налаштуваннях безпеки вашого Google-акаунту (https://myaccount.google.com/permissions).\n\n5. Контакти\nЗ питань приватності звертайтеся на адресу: support.vlasne@gmail.com.';

  @override
  String get authDontShowOnStartup => 'Не показувати при вході';

  @override
  String get authContinueAction => 'Продовжити';

  @override
  String get authExitAction => 'Вийти';

  @override
  String get authLoginTitle => 'Вхід до Власне';

  @override
  String get authLoginSubtitle =>
      'Увійдіть через Google, щоб синхронізувати та захистити ваші дані у Google Drive.';

  @override
  String get authLoginNoAccountLink => 'Немає Google-акаунта? Створити';

  @override
  String get authLoginHijackedMessage =>
      'Сесія активна на іншому пристрої. Для продовження виконайте вхід повторно.';

  @override
  String get authLoginOfflineMessage =>
      'Немає підключення до інтернету. Перевірте з\'єднання, щоб увійти';

  @override
  String get authCheckConnectionAction => 'Перевірити з’єднання';

  @override
  String get authFirstAccountPromptTitle =>
      'Чи бажаєте створити ваш перший рахунок?';

  @override
  String get authFirstAccountPromptBody =>
      'Файл резервної копії створено у Google Drive. Додайте перший рахунок зараз або перейдіть до дашборду.';

  @override
  String get settingsShowWelcomeModalLabel =>
      'Показувати вікно привітання при вході';
}
