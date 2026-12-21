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
  String get dashboardTitle => 'Дашборд';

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
  String get navDashboard => 'Дашборд';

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
  String get netWorthSubtitle =>
      'Консолідований капітал і грошовий потік у UAH, USD та EUR.';

  @override
  String netWorthFilterIndicator(int included, int total) {
    return 'Фільтр: $included з $total активів включено';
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
    return '$count категорій';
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
  String get upcomingCashFlowTitle => 'Найближчий грошовий потік';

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
  String get accountsSubtitle =>
      'Ліквідні залишки на картках, рахунках, у готівці та конвертах.';

  @override
  String get totalIncludedLabel => 'Разом у капіталі';

  @override
  String get accountTypeCash => 'Готівка';

  @override
  String get accountTypeCard => 'Картка';

  @override
  String get accountTypeBankAccount => 'Банківський рахунок';

  @override
  String get accountTypeEnvelope => 'Конверт';

  @override
  String get includeInNetWorthBadge => 'У капіталі';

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
  String get includeInNetWorthToggle => 'Враховувати в Net Worth';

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
}
