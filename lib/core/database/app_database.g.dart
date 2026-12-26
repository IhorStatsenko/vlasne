// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AccountsTable extends Accounts with TableInfo<$AccountsTable, Account> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<AccountType, String> accountType =
      GeneratedColumn<String>(
        'account_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<AccountType>($AccountsTable.$converteraccountType);
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> balance =
      GeneratedColumn<String>(
        'balance',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('0'),
      ).withConverter<Decimal>($AccountsTable.$converterbalance);
  static const VerificationMeta _includeInNetWorthMeta = const VerificationMeta(
    'includeInNetWorth',
  );
  @override
  late final GeneratedColumn<bool> includeInNetWorth = GeneratedColumn<bool>(
    'include_in_net_worth',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("include_in_net_worth" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _cardLast4Meta = const VerificationMeta(
    'cardLast4',
  );
  @override
  late final GeneratedColumn<String> cardLast4 = GeneratedColumn<String>(
    'card_last4',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Decimal?, String> creditLimit =
      GeneratedColumn<String>(
        'credit_limit',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Decimal?>($AccountsTable.$convertercreditLimit);
  static const VerificationMeta _gracePeriodDaysMeta = const VerificationMeta(
    'gracePeriodDays',
  );
  @override
  late final GeneratedColumn<int> gracePeriodDays = GeneratedColumn<int>(
    'grace_period_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderDaysBeforeMeta =
      const VerificationMeta('reminderDaysBefore');
  @override
  late final GeneratedColumn<int> reminderDaysBefore = GeneratedColumn<int>(
    'reminder_days_before',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Decimal?, String> targetAmount =
      GeneratedColumn<String>(
        'target_amount',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Decimal?>($AccountsTable.$convertertargetAmount);
  static const VerificationMeta _bankNameMeta = const VerificationMeta(
    'bankName',
  );
  @override
  late final GeneratedColumn<String> bankName = GeneratedColumn<String>(
    'bank_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($AccountsTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> updatedAt =
      GeneratedColumn<String>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($AccountsTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    accountType,
    currencyCode,
    balance,
    includeInNetWorth,
    isArchived,
    sortOrder,
    cardLast4,
    creditLimit,
    gracePeriodDays,
    reminderDaysBefore,
    targetAmount,
    bankName,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'accounts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Account> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('include_in_net_worth')) {
      context.handle(
        _includeInNetWorthMeta,
        includeInNetWorth.isAcceptableOrUnknown(
          data['include_in_net_worth']!,
          _includeInNetWorthMeta,
        ),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('card_last4')) {
      context.handle(
        _cardLast4Meta,
        cardLast4.isAcceptableOrUnknown(data['card_last4']!, _cardLast4Meta),
      );
    }
    if (data.containsKey('grace_period_days')) {
      context.handle(
        _gracePeriodDaysMeta,
        gracePeriodDays.isAcceptableOrUnknown(
          data['grace_period_days']!,
          _gracePeriodDaysMeta,
        ),
      );
    }
    if (data.containsKey('reminder_days_before')) {
      context.handle(
        _reminderDaysBeforeMeta,
        reminderDaysBefore.isAcceptableOrUnknown(
          data['reminder_days_before']!,
          _reminderDaysBeforeMeta,
        ),
      );
    }
    if (data.containsKey('bank_name')) {
      context.handle(
        _bankNameMeta,
        bankName.isAcceptableOrUnknown(data['bank_name']!, _bankNameMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Account map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Account(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      accountType: $AccountsTable.$converteraccountType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}account_type'],
        )!,
      ),
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      balance: $AccountsTable.$converterbalance.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}balance'],
        )!,
      ),
      includeInNetWorth: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}include_in_net_worth'],
      )!,
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      cardLast4: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_last4'],
      ),
      creditLimit: $AccountsTable.$convertercreditLimit.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}credit_limit'],
        ),
      ),
      gracePeriodDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}grace_period_days'],
      ),
      reminderDaysBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_days_before'],
      ),
      targetAmount: $AccountsTable.$convertertargetAmount.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}target_amount'],
        ),
      ),
      bankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bank_name'],
      ),
      createdAt: $AccountsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $AccountsTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $AccountsTable createAlias(String alias) {
    return $AccountsTable(attachedDatabase, alias);
  }

  static TypeConverter<AccountType, String> $converteraccountType =
      const AccountTypeConverter();
  static TypeConverter<Decimal, String> $converterbalance =
      const DecimalTextConverter();
  static TypeConverter<Decimal?, String?> $convertercreditLimit =
      const NullableDecimalTextConverter();
  static TypeConverter<Decimal?, String?> $convertertargetAmount =
      const NullableDecimalTextConverter();
  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcDateTimeTextConverter();
  static TypeConverter<DateTime, String> $converterupdatedAt =
      const UtcDateTimeTextConverter();
}

class Account extends DataClass implements Insertable<Account> {
  final String id;
  final String name;
  final AccountType accountType;
  final String currencyCode;
  final Decimal balance;
  final bool includeInNetWorth;
  final bool isArchived;
  final int sortOrder;

  /// Optional last 4 digits of a card number (for debit/credit cards).
  final String? cardLast4;

  /// Optional credit limit stored as exact decimal text (for credit cards).
  final Decimal? creditLimit;

  /// Optional grace period length in days (for credit cards).
  final int? gracePeriodDays;

  /// Optional days before grace period ends to remind the user (`null` = off).
  final int? reminderDaysBefore;

  /// Optional savings goal target amount as exact decimal text (for `other`).
  final Decimal? targetAmount;

  /// Optional bank or financial service name (for cards and bank accounts).
  final String? bankName;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Account({
    required this.id,
    required this.name,
    required this.accountType,
    required this.currencyCode,
    required this.balance,
    required this.includeInNetWorth,
    required this.isArchived,
    required this.sortOrder,
    this.cardLast4,
    this.creditLimit,
    this.gracePeriodDays,
    this.reminderDaysBefore,
    this.targetAmount,
    this.bankName,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    {
      map['account_type'] = Variable<String>(
        $AccountsTable.$converteraccountType.toSql(accountType),
      );
    }
    map['currency_code'] = Variable<String>(currencyCode);
    {
      map['balance'] = Variable<String>(
        $AccountsTable.$converterbalance.toSql(balance),
      );
    }
    map['include_in_net_worth'] = Variable<bool>(includeInNetWorth);
    map['is_archived'] = Variable<bool>(isArchived);
    map['sort_order'] = Variable<int>(sortOrder);
    if (!nullToAbsent || cardLast4 != null) {
      map['card_last4'] = Variable<String>(cardLast4);
    }
    if (!nullToAbsent || creditLimit != null) {
      map['credit_limit'] = Variable<String>(
        $AccountsTable.$convertercreditLimit.toSql(creditLimit),
      );
    }
    if (!nullToAbsent || gracePeriodDays != null) {
      map['grace_period_days'] = Variable<int>(gracePeriodDays);
    }
    if (!nullToAbsent || reminderDaysBefore != null) {
      map['reminder_days_before'] = Variable<int>(reminderDaysBefore);
    }
    if (!nullToAbsent || targetAmount != null) {
      map['target_amount'] = Variable<String>(
        $AccountsTable.$convertertargetAmount.toSql(targetAmount),
      );
    }
    if (!nullToAbsent || bankName != null) {
      map['bank_name'] = Variable<String>(bankName);
    }
    {
      map['created_at'] = Variable<String>(
        $AccountsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<String>(
        $AccountsTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  AccountsCompanion toCompanion(bool nullToAbsent) {
    return AccountsCompanion(
      id: Value(id),
      name: Value(name),
      accountType: Value(accountType),
      currencyCode: Value(currencyCode),
      balance: Value(balance),
      includeInNetWorth: Value(includeInNetWorth),
      isArchived: Value(isArchived),
      sortOrder: Value(sortOrder),
      cardLast4: cardLast4 == null && nullToAbsent
          ? const Value.absent()
          : Value(cardLast4),
      creditLimit: creditLimit == null && nullToAbsent
          ? const Value.absent()
          : Value(creditLimit),
      gracePeriodDays: gracePeriodDays == null && nullToAbsent
          ? const Value.absent()
          : Value(gracePeriodDays),
      reminderDaysBefore: reminderDaysBefore == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderDaysBefore),
      targetAmount: targetAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(targetAmount),
      bankName: bankName == null && nullToAbsent
          ? const Value.absent()
          : Value(bankName),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Account.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Account(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      accountType: serializer.fromJson<AccountType>(json['accountType']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      balance: serializer.fromJson<Decimal>(json['balance']),
      includeInNetWorth: serializer.fromJson<bool>(json['includeInNetWorth']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      cardLast4: serializer.fromJson<String?>(json['cardLast4']),
      creditLimit: serializer.fromJson<Decimal?>(json['creditLimit']),
      gracePeriodDays: serializer.fromJson<int?>(json['gracePeriodDays']),
      reminderDaysBefore: serializer.fromJson<int?>(json['reminderDaysBefore']),
      targetAmount: serializer.fromJson<Decimal?>(json['targetAmount']),
      bankName: serializer.fromJson<String?>(json['bankName']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'accountType': serializer.toJson<AccountType>(accountType),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'balance': serializer.toJson<Decimal>(balance),
      'includeInNetWorth': serializer.toJson<bool>(includeInNetWorth),
      'isArchived': serializer.toJson<bool>(isArchived),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'cardLast4': serializer.toJson<String?>(cardLast4),
      'creditLimit': serializer.toJson<Decimal?>(creditLimit),
      'gracePeriodDays': serializer.toJson<int?>(gracePeriodDays),
      'reminderDaysBefore': serializer.toJson<int?>(reminderDaysBefore),
      'targetAmount': serializer.toJson<Decimal?>(targetAmount),
      'bankName': serializer.toJson<String?>(bankName),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Account copyWith({
    String? id,
    String? name,
    AccountType? accountType,
    String? currencyCode,
    Decimal? balance,
    bool? includeInNetWorth,
    bool? isArchived,
    int? sortOrder,
    Value<String?> cardLast4 = const Value.absent(),
    Value<Decimal?> creditLimit = const Value.absent(),
    Value<int?> gracePeriodDays = const Value.absent(),
    Value<int?> reminderDaysBefore = const Value.absent(),
    Value<Decimal?> targetAmount = const Value.absent(),
    Value<String?> bankName = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Account(
    id: id ?? this.id,
    name: name ?? this.name,
    accountType: accountType ?? this.accountType,
    currencyCode: currencyCode ?? this.currencyCode,
    balance: balance ?? this.balance,
    includeInNetWorth: includeInNetWorth ?? this.includeInNetWorth,
    isArchived: isArchived ?? this.isArchived,
    sortOrder: sortOrder ?? this.sortOrder,
    cardLast4: cardLast4.present ? cardLast4.value : this.cardLast4,
    creditLimit: creditLimit.present ? creditLimit.value : this.creditLimit,
    gracePeriodDays: gracePeriodDays.present
        ? gracePeriodDays.value
        : this.gracePeriodDays,
    reminderDaysBefore: reminderDaysBefore.present
        ? reminderDaysBefore.value
        : this.reminderDaysBefore,
    targetAmount: targetAmount.present ? targetAmount.value : this.targetAmount,
    bankName: bankName.present ? bankName.value : this.bankName,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Account copyWithCompanion(AccountsCompanion data) {
    return Account(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      accountType: data.accountType.present
          ? data.accountType.value
          : this.accountType,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      balance: data.balance.present ? data.balance.value : this.balance,
      includeInNetWorth: data.includeInNetWorth.present
          ? data.includeInNetWorth.value
          : this.includeInNetWorth,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      cardLast4: data.cardLast4.present ? data.cardLast4.value : this.cardLast4,
      creditLimit: data.creditLimit.present
          ? data.creditLimit.value
          : this.creditLimit,
      gracePeriodDays: data.gracePeriodDays.present
          ? data.gracePeriodDays.value
          : this.gracePeriodDays,
      reminderDaysBefore: data.reminderDaysBefore.present
          ? data.reminderDaysBefore.value
          : this.reminderDaysBefore,
      targetAmount: data.targetAmount.present
          ? data.targetAmount.value
          : this.targetAmount,
      bankName: data.bankName.present ? data.bankName.value : this.bankName,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Account(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('accountType: $accountType, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('balance: $balance, ')
          ..write('includeInNetWorth: $includeInNetWorth, ')
          ..write('isArchived: $isArchived, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('cardLast4: $cardLast4, ')
          ..write('creditLimit: $creditLimit, ')
          ..write('gracePeriodDays: $gracePeriodDays, ')
          ..write('reminderDaysBefore: $reminderDaysBefore, ')
          ..write('targetAmount: $targetAmount, ')
          ..write('bankName: $bankName, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    accountType,
    currencyCode,
    balance,
    includeInNetWorth,
    isArchived,
    sortOrder,
    cardLast4,
    creditLimit,
    gracePeriodDays,
    reminderDaysBefore,
    targetAmount,
    bankName,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Account &&
          other.id == this.id &&
          other.name == this.name &&
          other.accountType == this.accountType &&
          other.currencyCode == this.currencyCode &&
          other.balance == this.balance &&
          other.includeInNetWorth == this.includeInNetWorth &&
          other.isArchived == this.isArchived &&
          other.sortOrder == this.sortOrder &&
          other.cardLast4 == this.cardLast4 &&
          other.creditLimit == this.creditLimit &&
          other.gracePeriodDays == this.gracePeriodDays &&
          other.reminderDaysBefore == this.reminderDaysBefore &&
          other.targetAmount == this.targetAmount &&
          other.bankName == this.bankName &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AccountsCompanion extends UpdateCompanion<Account> {
  final Value<String> id;
  final Value<String> name;
  final Value<AccountType> accountType;
  final Value<String> currencyCode;
  final Value<Decimal> balance;
  final Value<bool> includeInNetWorth;
  final Value<bool> isArchived;
  final Value<int> sortOrder;
  final Value<String?> cardLast4;
  final Value<Decimal?> creditLimit;
  final Value<int?> gracePeriodDays;
  final Value<int?> reminderDaysBefore;
  final Value<Decimal?> targetAmount;
  final Value<String?> bankName;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AccountsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.accountType = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.balance = const Value.absent(),
    this.includeInNetWorth = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.cardLast4 = const Value.absent(),
    this.creditLimit = const Value.absent(),
    this.gracePeriodDays = const Value.absent(),
    this.reminderDaysBefore = const Value.absent(),
    this.targetAmount = const Value.absent(),
    this.bankName = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AccountsCompanion.insert({
    required String id,
    required String name,
    required AccountType accountType,
    required String currencyCode,
    this.balance = const Value.absent(),
    this.includeInNetWorth = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.cardLast4 = const Value.absent(),
    this.creditLimit = const Value.absent(),
    this.gracePeriodDays = const Value.absent(),
    this.reminderDaysBefore = const Value.absent(),
    this.targetAmount = const Value.absent(),
    this.bankName = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       accountType = Value(accountType),
       currencyCode = Value(currencyCode),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Account> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? accountType,
    Expression<String>? currencyCode,
    Expression<String>? balance,
    Expression<bool>? includeInNetWorth,
    Expression<bool>? isArchived,
    Expression<int>? sortOrder,
    Expression<String>? cardLast4,
    Expression<String>? creditLimit,
    Expression<int>? gracePeriodDays,
    Expression<int>? reminderDaysBefore,
    Expression<String>? targetAmount,
    Expression<String>? bankName,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (accountType != null) 'account_type': accountType,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (balance != null) 'balance': balance,
      if (includeInNetWorth != null) 'include_in_net_worth': includeInNetWorth,
      if (isArchived != null) 'is_archived': isArchived,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (cardLast4 != null) 'card_last4': cardLast4,
      if (creditLimit != null) 'credit_limit': creditLimit,
      if (gracePeriodDays != null) 'grace_period_days': gracePeriodDays,
      if (reminderDaysBefore != null)
        'reminder_days_before': reminderDaysBefore,
      if (targetAmount != null) 'target_amount': targetAmount,
      if (bankName != null) 'bank_name': bankName,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AccountsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<AccountType>? accountType,
    Value<String>? currencyCode,
    Value<Decimal>? balance,
    Value<bool>? includeInNetWorth,
    Value<bool>? isArchived,
    Value<int>? sortOrder,
    Value<String?>? cardLast4,
    Value<Decimal?>? creditLimit,
    Value<int?>? gracePeriodDays,
    Value<int?>? reminderDaysBefore,
    Value<Decimal?>? targetAmount,
    Value<String?>? bankName,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return AccountsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      accountType: accountType ?? this.accountType,
      currencyCode: currencyCode ?? this.currencyCode,
      balance: balance ?? this.balance,
      includeInNetWorth: includeInNetWorth ?? this.includeInNetWorth,
      isArchived: isArchived ?? this.isArchived,
      sortOrder: sortOrder ?? this.sortOrder,
      cardLast4: cardLast4 ?? this.cardLast4,
      creditLimit: creditLimit ?? this.creditLimit,
      gracePeriodDays: gracePeriodDays ?? this.gracePeriodDays,
      reminderDaysBefore: reminderDaysBefore ?? this.reminderDaysBefore,
      targetAmount: targetAmount ?? this.targetAmount,
      bankName: bankName ?? this.bankName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (accountType.present) {
      map['account_type'] = Variable<String>(
        $AccountsTable.$converteraccountType.toSql(accountType.value),
      );
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (balance.present) {
      map['balance'] = Variable<String>(
        $AccountsTable.$converterbalance.toSql(balance.value),
      );
    }
    if (includeInNetWorth.present) {
      map['include_in_net_worth'] = Variable<bool>(includeInNetWorth.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (cardLast4.present) {
      map['card_last4'] = Variable<String>(cardLast4.value);
    }
    if (creditLimit.present) {
      map['credit_limit'] = Variable<String>(
        $AccountsTable.$convertercreditLimit.toSql(creditLimit.value),
      );
    }
    if (gracePeriodDays.present) {
      map['grace_period_days'] = Variable<int>(gracePeriodDays.value);
    }
    if (reminderDaysBefore.present) {
      map['reminder_days_before'] = Variable<int>(reminderDaysBefore.value);
    }
    if (targetAmount.present) {
      map['target_amount'] = Variable<String>(
        $AccountsTable.$convertertargetAmount.toSql(targetAmount.value),
      );
    }
    if (bankName.present) {
      map['bank_name'] = Variable<String>(bankName.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $AccountsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(
        $AccountsTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('accountType: $accountType, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('balance: $balance, ')
          ..write('includeInNetWorth: $includeInNetWorth, ')
          ..write('isArchived: $isArchived, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('cardLast4: $cardLast4, ')
          ..write('creditLimit: $creditLimit, ')
          ..write('gracePeriodDays: $gracePeriodDays, ')
          ..write('reminderDaysBefore: $reminderDaysBefore, ')
          ..write('targetAmount: $targetAmount, ')
          ..write('bankName: $bankName, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CashFlowEventsTable extends CashFlowEvents
    with TableInfo<$CashFlowEventsTable, CashFlowEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CashFlowEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CashFlowType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<CashFlowType>($CashFlowEventsTable.$convertertype);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> amount =
      GeneratedColumn<String>(
        'amount',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Decimal>($CashFlowEventsTable.$converteramount);
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduledDateMeta = const VerificationMeta(
    'scheduledDate',
  );
  @override
  late final GeneratedColumn<String> scheduledDate = GeneratedColumn<String>(
    'scheduled_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CashFlowRecurrence, String>
  recurrence =
      GeneratedColumn<String>(
        'recurrence',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('once'),
      ).withConverter<CashFlowRecurrence>(
        $CashFlowEventsTable.$converterrecurrence,
      );
  @override
  late final GeneratedColumnWithTypeConverter<CashFlowStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('planned'),
      ).withConverter<CashFlowStatus>($CashFlowEventsTable.$converterstatus);
  @override
  late final GeneratedColumnWithTypeConverter<CashFlowSourceType, String>
  sourceType =
      GeneratedColumn<String>(
        'source_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('manual'),
      ).withConverter<CashFlowSourceType>(
        $CashFlowEventsTable.$convertersourceType,
      );
  static const VerificationMeta _sourceEntityIdMeta = const VerificationMeta(
    'sourceEntityId',
  );
  @override
  late final GeneratedColumn<String> sourceEntityId = GeneratedColumn<String>(
    'source_entity_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _targetAccountIdMeta = const VerificationMeta(
    'targetAccountId',
  );
  @override
  late final GeneratedColumn<String> targetAccountId = GeneratedColumn<String>(
    'target_account_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id) ON DELETE SET NULL',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Decimal?, String>
  referenceTaxAmount = GeneratedColumn<String>(
    'reference_tax_amount',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<Decimal?>($CashFlowEventsTable.$converterreferenceTaxAmount);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal?, String> actualAmount =
      GeneratedColumn<String>(
        'actual_amount',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Decimal?>($CashFlowEventsTable.$converteractualAmount);
  static const VerificationMeta _actualDateMeta = const VerificationMeta(
    'actualDate',
  );
  @override
  late final GeneratedColumn<String> actualDate = GeneratedColumn<String>(
    'actual_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _actualAccountIdMeta = const VerificationMeta(
    'actualAccountId',
  );
  @override
  late final GeneratedColumn<String> actualAccountId = GeneratedColumn<String>(
    'actual_account_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _linkedTransactionIdMeta =
      const VerificationMeta('linkedTransactionId');
  @override
  late final GeneratedColumn<String> linkedTransactionId =
      GeneratedColumn<String>(
        'linked_transaction_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($CashFlowEventsTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> updatedAt =
      GeneratedColumn<String>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($CashFlowEventsTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    type,
    amount,
    currencyCode,
    scheduledDate,
    recurrence,
    status,
    sourceType,
    sourceEntityId,
    targetAccountId,
    referenceTaxAmount,
    actualAmount,
    actualDate,
    actualAccountId,
    linkedTransactionId,
    note,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cash_flow_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<CashFlowEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('scheduled_date')) {
      context.handle(
        _scheduledDateMeta,
        scheduledDate.isAcceptableOrUnknown(
          data['scheduled_date']!,
          _scheduledDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduledDateMeta);
    }
    if (data.containsKey('source_entity_id')) {
      context.handle(
        _sourceEntityIdMeta,
        sourceEntityId.isAcceptableOrUnknown(
          data['source_entity_id']!,
          _sourceEntityIdMeta,
        ),
      );
    }
    if (data.containsKey('target_account_id')) {
      context.handle(
        _targetAccountIdMeta,
        targetAccountId.isAcceptableOrUnknown(
          data['target_account_id']!,
          _targetAccountIdMeta,
        ),
      );
    }
    if (data.containsKey('actual_date')) {
      context.handle(
        _actualDateMeta,
        actualDate.isAcceptableOrUnknown(data['actual_date']!, _actualDateMeta),
      );
    }
    if (data.containsKey('actual_account_id')) {
      context.handle(
        _actualAccountIdMeta,
        actualAccountId.isAcceptableOrUnknown(
          data['actual_account_id']!,
          _actualAccountIdMeta,
        ),
      );
    }
    if (data.containsKey('linked_transaction_id')) {
      context.handle(
        _linkedTransactionIdMeta,
        linkedTransactionId.isAcceptableOrUnknown(
          data['linked_transaction_id']!,
          _linkedTransactionIdMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CashFlowEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CashFlowEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      type: $CashFlowEventsTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      amount: $CashFlowEventsTable.$converteramount.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}amount'],
        )!,
      ),
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      scheduledDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scheduled_date'],
      )!,
      recurrence: $CashFlowEventsTable.$converterrecurrence.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}recurrence'],
        )!,
      ),
      status: $CashFlowEventsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      sourceType: $CashFlowEventsTable.$convertersourceType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}source_type'],
        )!,
      ),
      sourceEntityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_entity_id'],
      ),
      targetAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_account_id'],
      ),
      referenceTaxAmount: $CashFlowEventsTable.$converterreferenceTaxAmount
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}reference_tax_amount'],
            ),
          ),
      actualAmount: $CashFlowEventsTable.$converteractualAmount.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}actual_amount'],
        ),
      ),
      actualDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actual_date'],
      ),
      actualAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actual_account_id'],
      ),
      linkedTransactionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_transaction_id'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: $CashFlowEventsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $CashFlowEventsTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $CashFlowEventsTable createAlias(String alias) {
    return $CashFlowEventsTable(attachedDatabase, alias);
  }

  static TypeConverter<CashFlowType, String> $convertertype =
      const CashFlowTypeConverter();
  static TypeConverter<Decimal, String> $converteramount =
      const DecimalTextConverter();
  static TypeConverter<CashFlowRecurrence, String> $converterrecurrence =
      const CashFlowRecurrenceConverter();
  static TypeConverter<CashFlowStatus, String> $converterstatus =
      const CashFlowStatusConverter();
  static TypeConverter<CashFlowSourceType, String> $convertersourceType =
      const CashFlowSourceTypeConverter();
  static TypeConverter<Decimal?, String?> $converterreferenceTaxAmount =
      const NullableDecimalTextConverter();
  static TypeConverter<Decimal?, String?> $converteractualAmount =
      const NullableDecimalTextConverter();
  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcDateTimeTextConverter();
  static TypeConverter<DateTime, String> $converterupdatedAt =
      const UtcDateTimeTextConverter();
}

class CashFlowEvent extends DataClass implements Insertable<CashFlowEvent> {
  final String id;
  final String title;
  final CashFlowType type;
  final Decimal amount;
  final String currencyCode;
  final String scheduledDate;
  final CashFlowRecurrence recurrence;
  final CashFlowStatus status;
  final CashFlowSourceType sourceType;
  final String? sourceEntityId;
  final String? targetAccountId;
  final Decimal? referenceTaxAmount;
  final Decimal? actualAmount;
  final String? actualDate;
  final String? actualAccountId;
  final String? linkedTransactionId;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CashFlowEvent({
    required this.id,
    required this.title,
    required this.type,
    required this.amount,
    required this.currencyCode,
    required this.scheduledDate,
    required this.recurrence,
    required this.status,
    required this.sourceType,
    this.sourceEntityId,
    this.targetAccountId,
    this.referenceTaxAmount,
    this.actualAmount,
    this.actualDate,
    this.actualAccountId,
    this.linkedTransactionId,
    this.note,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    {
      map['type'] = Variable<String>(
        $CashFlowEventsTable.$convertertype.toSql(type),
      );
    }
    {
      map['amount'] = Variable<String>(
        $CashFlowEventsTable.$converteramount.toSql(amount),
      );
    }
    map['currency_code'] = Variable<String>(currencyCode);
    map['scheduled_date'] = Variable<String>(scheduledDate);
    {
      map['recurrence'] = Variable<String>(
        $CashFlowEventsTable.$converterrecurrence.toSql(recurrence),
      );
    }
    {
      map['status'] = Variable<String>(
        $CashFlowEventsTable.$converterstatus.toSql(status),
      );
    }
    {
      map['source_type'] = Variable<String>(
        $CashFlowEventsTable.$convertersourceType.toSql(sourceType),
      );
    }
    if (!nullToAbsent || sourceEntityId != null) {
      map['source_entity_id'] = Variable<String>(sourceEntityId);
    }
    if (!nullToAbsent || targetAccountId != null) {
      map['target_account_id'] = Variable<String>(targetAccountId);
    }
    if (!nullToAbsent || referenceTaxAmount != null) {
      map['reference_tax_amount'] = Variable<String>(
        $CashFlowEventsTable.$converterreferenceTaxAmount.toSql(
          referenceTaxAmount,
        ),
      );
    }
    if (!nullToAbsent || actualAmount != null) {
      map['actual_amount'] = Variable<String>(
        $CashFlowEventsTable.$converteractualAmount.toSql(actualAmount),
      );
    }
    if (!nullToAbsent || actualDate != null) {
      map['actual_date'] = Variable<String>(actualDate);
    }
    if (!nullToAbsent || actualAccountId != null) {
      map['actual_account_id'] = Variable<String>(actualAccountId);
    }
    if (!nullToAbsent || linkedTransactionId != null) {
      map['linked_transaction_id'] = Variable<String>(linkedTransactionId);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    {
      map['created_at'] = Variable<String>(
        $CashFlowEventsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<String>(
        $CashFlowEventsTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  CashFlowEventsCompanion toCompanion(bool nullToAbsent) {
    return CashFlowEventsCompanion(
      id: Value(id),
      title: Value(title),
      type: Value(type),
      amount: Value(amount),
      currencyCode: Value(currencyCode),
      scheduledDate: Value(scheduledDate),
      recurrence: Value(recurrence),
      status: Value(status),
      sourceType: Value(sourceType),
      sourceEntityId: sourceEntityId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceEntityId),
      targetAccountId: targetAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(targetAccountId),
      referenceTaxAmount: referenceTaxAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceTaxAmount),
      actualAmount: actualAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(actualAmount),
      actualDate: actualDate == null && nullToAbsent
          ? const Value.absent()
          : Value(actualDate),
      actualAccountId: actualAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(actualAccountId),
      linkedTransactionId: linkedTransactionId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedTransactionId),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CashFlowEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CashFlowEvent(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      type: serializer.fromJson<CashFlowType>(json['type']),
      amount: serializer.fromJson<Decimal>(json['amount']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      scheduledDate: serializer.fromJson<String>(json['scheduledDate']),
      recurrence: serializer.fromJson<CashFlowRecurrence>(json['recurrence']),
      status: serializer.fromJson<CashFlowStatus>(json['status']),
      sourceType: serializer.fromJson<CashFlowSourceType>(json['sourceType']),
      sourceEntityId: serializer.fromJson<String?>(json['sourceEntityId']),
      targetAccountId: serializer.fromJson<String?>(json['targetAccountId']),
      referenceTaxAmount: serializer.fromJson<Decimal?>(
        json['referenceTaxAmount'],
      ),
      actualAmount: serializer.fromJson<Decimal?>(json['actualAmount']),
      actualDate: serializer.fromJson<String?>(json['actualDate']),
      actualAccountId: serializer.fromJson<String?>(json['actualAccountId']),
      linkedTransactionId: serializer.fromJson<String?>(
        json['linkedTransactionId'],
      ),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'type': serializer.toJson<CashFlowType>(type),
      'amount': serializer.toJson<Decimal>(amount),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'scheduledDate': serializer.toJson<String>(scheduledDate),
      'recurrence': serializer.toJson<CashFlowRecurrence>(recurrence),
      'status': serializer.toJson<CashFlowStatus>(status),
      'sourceType': serializer.toJson<CashFlowSourceType>(sourceType),
      'sourceEntityId': serializer.toJson<String?>(sourceEntityId),
      'targetAccountId': serializer.toJson<String?>(targetAccountId),
      'referenceTaxAmount': serializer.toJson<Decimal?>(referenceTaxAmount),
      'actualAmount': serializer.toJson<Decimal?>(actualAmount),
      'actualDate': serializer.toJson<String?>(actualDate),
      'actualAccountId': serializer.toJson<String?>(actualAccountId),
      'linkedTransactionId': serializer.toJson<String?>(linkedTransactionId),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CashFlowEvent copyWith({
    String? id,
    String? title,
    CashFlowType? type,
    Decimal? amount,
    String? currencyCode,
    String? scheduledDate,
    CashFlowRecurrence? recurrence,
    CashFlowStatus? status,
    CashFlowSourceType? sourceType,
    Value<String?> sourceEntityId = const Value.absent(),
    Value<String?> targetAccountId = const Value.absent(),
    Value<Decimal?> referenceTaxAmount = const Value.absent(),
    Value<Decimal?> actualAmount = const Value.absent(),
    Value<String?> actualDate = const Value.absent(),
    Value<String?> actualAccountId = const Value.absent(),
    Value<String?> linkedTransactionId = const Value.absent(),
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => CashFlowEvent(
    id: id ?? this.id,
    title: title ?? this.title,
    type: type ?? this.type,
    amount: amount ?? this.amount,
    currencyCode: currencyCode ?? this.currencyCode,
    scheduledDate: scheduledDate ?? this.scheduledDate,
    recurrence: recurrence ?? this.recurrence,
    status: status ?? this.status,
    sourceType: sourceType ?? this.sourceType,
    sourceEntityId: sourceEntityId.present
        ? sourceEntityId.value
        : this.sourceEntityId,
    targetAccountId: targetAccountId.present
        ? targetAccountId.value
        : this.targetAccountId,
    referenceTaxAmount: referenceTaxAmount.present
        ? referenceTaxAmount.value
        : this.referenceTaxAmount,
    actualAmount: actualAmount.present ? actualAmount.value : this.actualAmount,
    actualDate: actualDate.present ? actualDate.value : this.actualDate,
    actualAccountId: actualAccountId.present
        ? actualAccountId.value
        : this.actualAccountId,
    linkedTransactionId: linkedTransactionId.present
        ? linkedTransactionId.value
        : this.linkedTransactionId,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CashFlowEvent copyWithCompanion(CashFlowEventsCompanion data) {
    return CashFlowEvent(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      type: data.type.present ? data.type.value : this.type,
      amount: data.amount.present ? data.amount.value : this.amount,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      scheduledDate: data.scheduledDate.present
          ? data.scheduledDate.value
          : this.scheduledDate,
      recurrence: data.recurrence.present
          ? data.recurrence.value
          : this.recurrence,
      status: data.status.present ? data.status.value : this.status,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      sourceEntityId: data.sourceEntityId.present
          ? data.sourceEntityId.value
          : this.sourceEntityId,
      targetAccountId: data.targetAccountId.present
          ? data.targetAccountId.value
          : this.targetAccountId,
      referenceTaxAmount: data.referenceTaxAmount.present
          ? data.referenceTaxAmount.value
          : this.referenceTaxAmount,
      actualAmount: data.actualAmount.present
          ? data.actualAmount.value
          : this.actualAmount,
      actualDate: data.actualDate.present
          ? data.actualDate.value
          : this.actualDate,
      actualAccountId: data.actualAccountId.present
          ? data.actualAccountId.value
          : this.actualAccountId,
      linkedTransactionId: data.linkedTransactionId.present
          ? data.linkedTransactionId.value
          : this.linkedTransactionId,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CashFlowEvent(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('type: $type, ')
          ..write('amount: $amount, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('scheduledDate: $scheduledDate, ')
          ..write('recurrence: $recurrence, ')
          ..write('status: $status, ')
          ..write('sourceType: $sourceType, ')
          ..write('sourceEntityId: $sourceEntityId, ')
          ..write('targetAccountId: $targetAccountId, ')
          ..write('referenceTaxAmount: $referenceTaxAmount, ')
          ..write('actualAmount: $actualAmount, ')
          ..write('actualDate: $actualDate, ')
          ..write('actualAccountId: $actualAccountId, ')
          ..write('linkedTransactionId: $linkedTransactionId, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    type,
    amount,
    currencyCode,
    scheduledDate,
    recurrence,
    status,
    sourceType,
    sourceEntityId,
    targetAccountId,
    referenceTaxAmount,
    actualAmount,
    actualDate,
    actualAccountId,
    linkedTransactionId,
    note,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CashFlowEvent &&
          other.id == this.id &&
          other.title == this.title &&
          other.type == this.type &&
          other.amount == this.amount &&
          other.currencyCode == this.currencyCode &&
          other.scheduledDate == this.scheduledDate &&
          other.recurrence == this.recurrence &&
          other.status == this.status &&
          other.sourceType == this.sourceType &&
          other.sourceEntityId == this.sourceEntityId &&
          other.targetAccountId == this.targetAccountId &&
          other.referenceTaxAmount == this.referenceTaxAmount &&
          other.actualAmount == this.actualAmount &&
          other.actualDate == this.actualDate &&
          other.actualAccountId == this.actualAccountId &&
          other.linkedTransactionId == this.linkedTransactionId &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CashFlowEventsCompanion extends UpdateCompanion<CashFlowEvent> {
  final Value<String> id;
  final Value<String> title;
  final Value<CashFlowType> type;
  final Value<Decimal> amount;
  final Value<String> currencyCode;
  final Value<String> scheduledDate;
  final Value<CashFlowRecurrence> recurrence;
  final Value<CashFlowStatus> status;
  final Value<CashFlowSourceType> sourceType;
  final Value<String?> sourceEntityId;
  final Value<String?> targetAccountId;
  final Value<Decimal?> referenceTaxAmount;
  final Value<Decimal?> actualAmount;
  final Value<String?> actualDate;
  final Value<String?> actualAccountId;
  final Value<String?> linkedTransactionId;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CashFlowEventsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.type = const Value.absent(),
    this.amount = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.scheduledDate = const Value.absent(),
    this.recurrence = const Value.absent(),
    this.status = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.sourceEntityId = const Value.absent(),
    this.targetAccountId = const Value.absent(),
    this.referenceTaxAmount = const Value.absent(),
    this.actualAmount = const Value.absent(),
    this.actualDate = const Value.absent(),
    this.actualAccountId = const Value.absent(),
    this.linkedTransactionId = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CashFlowEventsCompanion.insert({
    required String id,
    required String title,
    required CashFlowType type,
    required Decimal amount,
    required String currencyCode,
    required String scheduledDate,
    this.recurrence = const Value.absent(),
    this.status = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.sourceEntityId = const Value.absent(),
    this.targetAccountId = const Value.absent(),
    this.referenceTaxAmount = const Value.absent(),
    this.actualAmount = const Value.absent(),
    this.actualDate = const Value.absent(),
    this.actualAccountId = const Value.absent(),
    this.linkedTransactionId = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       type = Value(type),
       amount = Value(amount),
       currencyCode = Value(currencyCode),
       scheduledDate = Value(scheduledDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<CashFlowEvent> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? type,
    Expression<String>? amount,
    Expression<String>? currencyCode,
    Expression<String>? scheduledDate,
    Expression<String>? recurrence,
    Expression<String>? status,
    Expression<String>? sourceType,
    Expression<String>? sourceEntityId,
    Expression<String>? targetAccountId,
    Expression<String>? referenceTaxAmount,
    Expression<String>? actualAmount,
    Expression<String>? actualDate,
    Expression<String>? actualAccountId,
    Expression<String>? linkedTransactionId,
    Expression<String>? note,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (type != null) 'type': type,
      if (amount != null) 'amount': amount,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (scheduledDate != null) 'scheduled_date': scheduledDate,
      if (recurrence != null) 'recurrence': recurrence,
      if (status != null) 'status': status,
      if (sourceType != null) 'source_type': sourceType,
      if (sourceEntityId != null) 'source_entity_id': sourceEntityId,
      if (targetAccountId != null) 'target_account_id': targetAccountId,
      if (referenceTaxAmount != null)
        'reference_tax_amount': referenceTaxAmount,
      if (actualAmount != null) 'actual_amount': actualAmount,
      if (actualDate != null) 'actual_date': actualDate,
      if (actualAccountId != null) 'actual_account_id': actualAccountId,
      if (linkedTransactionId != null)
        'linked_transaction_id': linkedTransactionId,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CashFlowEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<CashFlowType>? type,
    Value<Decimal>? amount,
    Value<String>? currencyCode,
    Value<String>? scheduledDate,
    Value<CashFlowRecurrence>? recurrence,
    Value<CashFlowStatus>? status,
    Value<CashFlowSourceType>? sourceType,
    Value<String?>? sourceEntityId,
    Value<String?>? targetAccountId,
    Value<Decimal?>? referenceTaxAmount,
    Value<Decimal?>? actualAmount,
    Value<String?>? actualDate,
    Value<String?>? actualAccountId,
    Value<String?>? linkedTransactionId,
    Value<String?>? note,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return CashFlowEventsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      type: type ?? this.type,
      amount: amount ?? this.amount,
      currencyCode: currencyCode ?? this.currencyCode,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      recurrence: recurrence ?? this.recurrence,
      status: status ?? this.status,
      sourceType: sourceType ?? this.sourceType,
      sourceEntityId: sourceEntityId ?? this.sourceEntityId,
      targetAccountId: targetAccountId ?? this.targetAccountId,
      referenceTaxAmount: referenceTaxAmount ?? this.referenceTaxAmount,
      actualAmount: actualAmount ?? this.actualAmount,
      actualDate: actualDate ?? this.actualDate,
      actualAccountId: actualAccountId ?? this.actualAccountId,
      linkedTransactionId: linkedTransactionId ?? this.linkedTransactionId,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $CashFlowEventsTable.$convertertype.toSql(type.value),
      );
    }
    if (amount.present) {
      map['amount'] = Variable<String>(
        $CashFlowEventsTable.$converteramount.toSql(amount.value),
      );
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (scheduledDate.present) {
      map['scheduled_date'] = Variable<String>(scheduledDate.value);
    }
    if (recurrence.present) {
      map['recurrence'] = Variable<String>(
        $CashFlowEventsTable.$converterrecurrence.toSql(recurrence.value),
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $CashFlowEventsTable.$converterstatus.toSql(status.value),
      );
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(
        $CashFlowEventsTable.$convertersourceType.toSql(sourceType.value),
      );
    }
    if (sourceEntityId.present) {
      map['source_entity_id'] = Variable<String>(sourceEntityId.value);
    }
    if (targetAccountId.present) {
      map['target_account_id'] = Variable<String>(targetAccountId.value);
    }
    if (referenceTaxAmount.present) {
      map['reference_tax_amount'] = Variable<String>(
        $CashFlowEventsTable.$converterreferenceTaxAmount.toSql(
          referenceTaxAmount.value,
        ),
      );
    }
    if (actualAmount.present) {
      map['actual_amount'] = Variable<String>(
        $CashFlowEventsTable.$converteractualAmount.toSql(actualAmount.value),
      );
    }
    if (actualDate.present) {
      map['actual_date'] = Variable<String>(actualDate.value);
    }
    if (actualAccountId.present) {
      map['actual_account_id'] = Variable<String>(actualAccountId.value);
    }
    if (linkedTransactionId.present) {
      map['linked_transaction_id'] = Variable<String>(
        linkedTransactionId.value,
      );
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $CashFlowEventsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(
        $CashFlowEventsTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CashFlowEventsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('type: $type, ')
          ..write('amount: $amount, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('scheduledDate: $scheduledDate, ')
          ..write('recurrence: $recurrence, ')
          ..write('status: $status, ')
          ..write('sourceType: $sourceType, ')
          ..write('sourceEntityId: $sourceEntityId, ')
          ..write('targetAccountId: $targetAccountId, ')
          ..write('referenceTaxAmount: $referenceTaxAmount, ')
          ..write('actualAmount: $actualAmount, ')
          ..write('actualDate: $actualDate, ')
          ..write('actualAccountId: $actualAccountId, ')
          ..write('linkedTransactionId: $linkedTransactionId, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TransactionsTable extends Transactions
    with TableInfo<$TransactionsTable, Transaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id) ON DELETE RESTRICT',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<TransactionType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TransactionType>($TransactionsTable.$convertertype);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> amount =
      GeneratedColumn<String>(
        'amount',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Decimal>($TransactionsTable.$converteramount);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> signedDelta =
      GeneratedColumn<String>(
        'signed_delta',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Decimal>($TransactionsTable.$convertersignedDelta);
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> fxRateSnapshot =
      GeneratedColumn<String>(
        'fx_rate_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Decimal>($TransactionsTable.$converterfxRateSnapshot);
  static const VerificationMeta _baseCurrencyCodeMeta = const VerificationMeta(
    'baseCurrencyCode',
  );
  @override
  late final GeneratedColumn<String> baseCurrencyCode = GeneratedColumn<String>(
    'base_currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryKeyMeta = const VerificationMeta(
    'categoryKey',
  );
  @override
  late final GeneratedColumn<String> categoryKey = GeneratedColumn<String>(
    'category_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transferGroupIdMeta = const VerificationMeta(
    'transferGroupId',
  );
  @override
  late final GeneratedColumn<String> transferGroupId = GeneratedColumn<String>(
    'transfer_group_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _linkedTransactionIdMeta =
      const VerificationMeta('linkedTransactionId');
  @override
  late final GeneratedColumn<String> linkedTransactionId =
      GeneratedColumn<String>(
        'linked_transaction_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _counterpartyAccountIdMeta =
      const VerificationMeta('counterpartyAccountId');
  @override
  late final GeneratedColumn<String> counterpartyAccountId =
      GeneratedColumn<String>(
        'counterparty_account_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES accounts (id) ON DELETE SET NULL',
        ),
      );
  @override
  late final GeneratedColumnWithTypeConverter<Decimal?, String> feeAmount =
      GeneratedColumn<String>(
        'fee_amount',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Decimal?>($TransactionsTable.$converterfeeAmount);
  static const VerificationMeta _cashFlowEventIdMeta = const VerificationMeta(
    'cashFlowEventId',
  );
  @override
  late final GeneratedColumn<String> cashFlowEventId = GeneratedColumn<String>(
    'cash_flow_event_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cash_flow_events (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> occurredAt =
      GeneratedColumn<String>(
        'occurred_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($TransactionsTable.$converteroccurredAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($TransactionsTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> updatedAt =
      GeneratedColumn<String>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($TransactionsTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    accountId,
    type,
    amount,
    signedDelta,
    currencyCode,
    fxRateSnapshot,
    baseCurrencyCode,
    categoryKey,
    transferGroupId,
    linkedTransactionId,
    counterpartyAccountId,
    feeAmount,
    cashFlowEventId,
    note,
    occurredAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Transaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('base_currency_code')) {
      context.handle(
        _baseCurrencyCodeMeta,
        baseCurrencyCode.isAcceptableOrUnknown(
          data['base_currency_code']!,
          _baseCurrencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_baseCurrencyCodeMeta);
    }
    if (data.containsKey('category_key')) {
      context.handle(
        _categoryKeyMeta,
        categoryKey.isAcceptableOrUnknown(
          data['category_key']!,
          _categoryKeyMeta,
        ),
      );
    }
    if (data.containsKey('transfer_group_id')) {
      context.handle(
        _transferGroupIdMeta,
        transferGroupId.isAcceptableOrUnknown(
          data['transfer_group_id']!,
          _transferGroupIdMeta,
        ),
      );
    }
    if (data.containsKey('linked_transaction_id')) {
      context.handle(
        _linkedTransactionIdMeta,
        linkedTransactionId.isAcceptableOrUnknown(
          data['linked_transaction_id']!,
          _linkedTransactionIdMeta,
        ),
      );
    }
    if (data.containsKey('counterparty_account_id')) {
      context.handle(
        _counterpartyAccountIdMeta,
        counterpartyAccountId.isAcceptableOrUnknown(
          data['counterparty_account_id']!,
          _counterpartyAccountIdMeta,
        ),
      );
    }
    if (data.containsKey('cash_flow_event_id')) {
      context.handle(
        _cashFlowEventIdMeta,
        cashFlowEventId.isAcceptableOrUnknown(
          data['cash_flow_event_id']!,
          _cashFlowEventIdMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Transaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Transaction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      type: $TransactionsTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      amount: $TransactionsTable.$converteramount.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}amount'],
        )!,
      ),
      signedDelta: $TransactionsTable.$convertersignedDelta.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}signed_delta'],
        )!,
      ),
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      fxRateSnapshot: $TransactionsTable.$converterfxRateSnapshot.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}fx_rate_snapshot'],
        )!,
      ),
      baseCurrencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}base_currency_code'],
      )!,
      categoryKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_key'],
      ),
      transferGroupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transfer_group_id'],
      ),
      linkedTransactionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_transaction_id'],
      ),
      counterpartyAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}counterparty_account_id'],
      ),
      feeAmount: $TransactionsTable.$converterfeeAmount.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}fee_amount'],
        ),
      ),
      cashFlowEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cash_flow_event_id'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      occurredAt: $TransactionsTable.$converteroccurredAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}occurred_at'],
        )!,
      ),
      createdAt: $TransactionsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $TransactionsTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }

  static TypeConverter<TransactionType, String> $convertertype =
      const TransactionTypeConverter();
  static TypeConverter<Decimal, String> $converteramount =
      const DecimalTextConverter();
  static TypeConverter<Decimal, String> $convertersignedDelta =
      const DecimalTextConverter();
  static TypeConverter<Decimal, String> $converterfxRateSnapshot =
      const DecimalTextConverter();
  static TypeConverter<Decimal?, String?> $converterfeeAmount =
      const NullableDecimalTextConverter();
  static TypeConverter<DateTime, String> $converteroccurredAt =
      const UtcDateTimeTextConverter();
  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcDateTimeTextConverter();
  static TypeConverter<DateTime, String> $converterupdatedAt =
      const UtcDateTimeTextConverter();
}

class Transaction extends DataClass implements Insertable<Transaction> {
  final String id;
  final String accountId;
  final TransactionType type;
  final Decimal amount;
  final Decimal signedDelta;
  final String currencyCode;
  final Decimal fxRateSnapshot;
  final String baseCurrencyCode;
  final String? categoryKey;
  final String? transferGroupId;
  final String? linkedTransactionId;
  final String? counterpartyAccountId;
  final Decimal? feeAmount;
  final String? cashFlowEventId;
  final String? note;
  final DateTime occurredAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Transaction({
    required this.id,
    required this.accountId,
    required this.type,
    required this.amount,
    required this.signedDelta,
    required this.currencyCode,
    required this.fxRateSnapshot,
    required this.baseCurrencyCode,
    this.categoryKey,
    this.transferGroupId,
    this.linkedTransactionId,
    this.counterpartyAccountId,
    this.feeAmount,
    this.cashFlowEventId,
    this.note,
    required this.occurredAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['account_id'] = Variable<String>(accountId);
    {
      map['type'] = Variable<String>(
        $TransactionsTable.$convertertype.toSql(type),
      );
    }
    {
      map['amount'] = Variable<String>(
        $TransactionsTable.$converteramount.toSql(amount),
      );
    }
    {
      map['signed_delta'] = Variable<String>(
        $TransactionsTable.$convertersignedDelta.toSql(signedDelta),
      );
    }
    map['currency_code'] = Variable<String>(currencyCode);
    {
      map['fx_rate_snapshot'] = Variable<String>(
        $TransactionsTable.$converterfxRateSnapshot.toSql(fxRateSnapshot),
      );
    }
    map['base_currency_code'] = Variable<String>(baseCurrencyCode);
    if (!nullToAbsent || categoryKey != null) {
      map['category_key'] = Variable<String>(categoryKey);
    }
    if (!nullToAbsent || transferGroupId != null) {
      map['transfer_group_id'] = Variable<String>(transferGroupId);
    }
    if (!nullToAbsent || linkedTransactionId != null) {
      map['linked_transaction_id'] = Variable<String>(linkedTransactionId);
    }
    if (!nullToAbsent || counterpartyAccountId != null) {
      map['counterparty_account_id'] = Variable<String>(counterpartyAccountId);
    }
    if (!nullToAbsent || feeAmount != null) {
      map['fee_amount'] = Variable<String>(
        $TransactionsTable.$converterfeeAmount.toSql(feeAmount),
      );
    }
    if (!nullToAbsent || cashFlowEventId != null) {
      map['cash_flow_event_id'] = Variable<String>(cashFlowEventId);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    {
      map['occurred_at'] = Variable<String>(
        $TransactionsTable.$converteroccurredAt.toSql(occurredAt),
      );
    }
    {
      map['created_at'] = Variable<String>(
        $TransactionsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<String>(
        $TransactionsTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      id: Value(id),
      accountId: Value(accountId),
      type: Value(type),
      amount: Value(amount),
      signedDelta: Value(signedDelta),
      currencyCode: Value(currencyCode),
      fxRateSnapshot: Value(fxRateSnapshot),
      baseCurrencyCode: Value(baseCurrencyCode),
      categoryKey: categoryKey == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryKey),
      transferGroupId: transferGroupId == null && nullToAbsent
          ? const Value.absent()
          : Value(transferGroupId),
      linkedTransactionId: linkedTransactionId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedTransactionId),
      counterpartyAccountId: counterpartyAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(counterpartyAccountId),
      feeAmount: feeAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(feeAmount),
      cashFlowEventId: cashFlowEventId == null && nullToAbsent
          ? const Value.absent()
          : Value(cashFlowEventId),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      occurredAt: Value(occurredAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Transaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Transaction(
      id: serializer.fromJson<String>(json['id']),
      accountId: serializer.fromJson<String>(json['accountId']),
      type: serializer.fromJson<TransactionType>(json['type']),
      amount: serializer.fromJson<Decimal>(json['amount']),
      signedDelta: serializer.fromJson<Decimal>(json['signedDelta']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      fxRateSnapshot: serializer.fromJson<Decimal>(json['fxRateSnapshot']),
      baseCurrencyCode: serializer.fromJson<String>(json['baseCurrencyCode']),
      categoryKey: serializer.fromJson<String?>(json['categoryKey']),
      transferGroupId: serializer.fromJson<String?>(json['transferGroupId']),
      linkedTransactionId: serializer.fromJson<String?>(
        json['linkedTransactionId'],
      ),
      counterpartyAccountId: serializer.fromJson<String?>(
        json['counterpartyAccountId'],
      ),
      feeAmount: serializer.fromJson<Decimal?>(json['feeAmount']),
      cashFlowEventId: serializer.fromJson<String?>(json['cashFlowEventId']),
      note: serializer.fromJson<String?>(json['note']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'accountId': serializer.toJson<String>(accountId),
      'type': serializer.toJson<TransactionType>(type),
      'amount': serializer.toJson<Decimal>(amount),
      'signedDelta': serializer.toJson<Decimal>(signedDelta),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'fxRateSnapshot': serializer.toJson<Decimal>(fxRateSnapshot),
      'baseCurrencyCode': serializer.toJson<String>(baseCurrencyCode),
      'categoryKey': serializer.toJson<String?>(categoryKey),
      'transferGroupId': serializer.toJson<String?>(transferGroupId),
      'linkedTransactionId': serializer.toJson<String?>(linkedTransactionId),
      'counterpartyAccountId': serializer.toJson<String?>(
        counterpartyAccountId,
      ),
      'feeAmount': serializer.toJson<Decimal?>(feeAmount),
      'cashFlowEventId': serializer.toJson<String?>(cashFlowEventId),
      'note': serializer.toJson<String?>(note),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Transaction copyWith({
    String? id,
    String? accountId,
    TransactionType? type,
    Decimal? amount,
    Decimal? signedDelta,
    String? currencyCode,
    Decimal? fxRateSnapshot,
    String? baseCurrencyCode,
    Value<String?> categoryKey = const Value.absent(),
    Value<String?> transferGroupId = const Value.absent(),
    Value<String?> linkedTransactionId = const Value.absent(),
    Value<String?> counterpartyAccountId = const Value.absent(),
    Value<Decimal?> feeAmount = const Value.absent(),
    Value<String?> cashFlowEventId = const Value.absent(),
    Value<String?> note = const Value.absent(),
    DateTime? occurredAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Transaction(
    id: id ?? this.id,
    accountId: accountId ?? this.accountId,
    type: type ?? this.type,
    amount: amount ?? this.amount,
    signedDelta: signedDelta ?? this.signedDelta,
    currencyCode: currencyCode ?? this.currencyCode,
    fxRateSnapshot: fxRateSnapshot ?? this.fxRateSnapshot,
    baseCurrencyCode: baseCurrencyCode ?? this.baseCurrencyCode,
    categoryKey: categoryKey.present ? categoryKey.value : this.categoryKey,
    transferGroupId: transferGroupId.present
        ? transferGroupId.value
        : this.transferGroupId,
    linkedTransactionId: linkedTransactionId.present
        ? linkedTransactionId.value
        : this.linkedTransactionId,
    counterpartyAccountId: counterpartyAccountId.present
        ? counterpartyAccountId.value
        : this.counterpartyAccountId,
    feeAmount: feeAmount.present ? feeAmount.value : this.feeAmount,
    cashFlowEventId: cashFlowEventId.present
        ? cashFlowEventId.value
        : this.cashFlowEventId,
    note: note.present ? note.value : this.note,
    occurredAt: occurredAt ?? this.occurredAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Transaction copyWithCompanion(TransactionsCompanion data) {
    return Transaction(
      id: data.id.present ? data.id.value : this.id,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      type: data.type.present ? data.type.value : this.type,
      amount: data.amount.present ? data.amount.value : this.amount,
      signedDelta: data.signedDelta.present
          ? data.signedDelta.value
          : this.signedDelta,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      fxRateSnapshot: data.fxRateSnapshot.present
          ? data.fxRateSnapshot.value
          : this.fxRateSnapshot,
      baseCurrencyCode: data.baseCurrencyCode.present
          ? data.baseCurrencyCode.value
          : this.baseCurrencyCode,
      categoryKey: data.categoryKey.present
          ? data.categoryKey.value
          : this.categoryKey,
      transferGroupId: data.transferGroupId.present
          ? data.transferGroupId.value
          : this.transferGroupId,
      linkedTransactionId: data.linkedTransactionId.present
          ? data.linkedTransactionId.value
          : this.linkedTransactionId,
      counterpartyAccountId: data.counterpartyAccountId.present
          ? data.counterpartyAccountId.value
          : this.counterpartyAccountId,
      feeAmount: data.feeAmount.present ? data.feeAmount.value : this.feeAmount,
      cashFlowEventId: data.cashFlowEventId.present
          ? data.cashFlowEventId.value
          : this.cashFlowEventId,
      note: data.note.present ? data.note.value : this.note,
      occurredAt: data.occurredAt.present
          ? data.occurredAt.value
          : this.occurredAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Transaction(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('type: $type, ')
          ..write('amount: $amount, ')
          ..write('signedDelta: $signedDelta, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('fxRateSnapshot: $fxRateSnapshot, ')
          ..write('baseCurrencyCode: $baseCurrencyCode, ')
          ..write('categoryKey: $categoryKey, ')
          ..write('transferGroupId: $transferGroupId, ')
          ..write('linkedTransactionId: $linkedTransactionId, ')
          ..write('counterpartyAccountId: $counterpartyAccountId, ')
          ..write('feeAmount: $feeAmount, ')
          ..write('cashFlowEventId: $cashFlowEventId, ')
          ..write('note: $note, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    accountId,
    type,
    amount,
    signedDelta,
    currencyCode,
    fxRateSnapshot,
    baseCurrencyCode,
    categoryKey,
    transferGroupId,
    linkedTransactionId,
    counterpartyAccountId,
    feeAmount,
    cashFlowEventId,
    note,
    occurredAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transaction &&
          other.id == this.id &&
          other.accountId == this.accountId &&
          other.type == this.type &&
          other.amount == this.amount &&
          other.signedDelta == this.signedDelta &&
          other.currencyCode == this.currencyCode &&
          other.fxRateSnapshot == this.fxRateSnapshot &&
          other.baseCurrencyCode == this.baseCurrencyCode &&
          other.categoryKey == this.categoryKey &&
          other.transferGroupId == this.transferGroupId &&
          other.linkedTransactionId == this.linkedTransactionId &&
          other.counterpartyAccountId == this.counterpartyAccountId &&
          other.feeAmount == this.feeAmount &&
          other.cashFlowEventId == this.cashFlowEventId &&
          other.note == this.note &&
          other.occurredAt == this.occurredAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TransactionsCompanion extends UpdateCompanion<Transaction> {
  final Value<String> id;
  final Value<String> accountId;
  final Value<TransactionType> type;
  final Value<Decimal> amount;
  final Value<Decimal> signedDelta;
  final Value<String> currencyCode;
  final Value<Decimal> fxRateSnapshot;
  final Value<String> baseCurrencyCode;
  final Value<String?> categoryKey;
  final Value<String?> transferGroupId;
  final Value<String?> linkedTransactionId;
  final Value<String?> counterpartyAccountId;
  final Value<Decimal?> feeAmount;
  final Value<String?> cashFlowEventId;
  final Value<String?> note;
  final Value<DateTime> occurredAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const TransactionsCompanion({
    this.id = const Value.absent(),
    this.accountId = const Value.absent(),
    this.type = const Value.absent(),
    this.amount = const Value.absent(),
    this.signedDelta = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.fxRateSnapshot = const Value.absent(),
    this.baseCurrencyCode = const Value.absent(),
    this.categoryKey = const Value.absent(),
    this.transferGroupId = const Value.absent(),
    this.linkedTransactionId = const Value.absent(),
    this.counterpartyAccountId = const Value.absent(),
    this.feeAmount = const Value.absent(),
    this.cashFlowEventId = const Value.absent(),
    this.note = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransactionsCompanion.insert({
    required String id,
    required String accountId,
    required TransactionType type,
    required Decimal amount,
    required Decimal signedDelta,
    required String currencyCode,
    required Decimal fxRateSnapshot,
    required String baseCurrencyCode,
    this.categoryKey = const Value.absent(),
    this.transferGroupId = const Value.absent(),
    this.linkedTransactionId = const Value.absent(),
    this.counterpartyAccountId = const Value.absent(),
    this.feeAmount = const Value.absent(),
    this.cashFlowEventId = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime occurredAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       accountId = Value(accountId),
       type = Value(type),
       amount = Value(amount),
       signedDelta = Value(signedDelta),
       currencyCode = Value(currencyCode),
       fxRateSnapshot = Value(fxRateSnapshot),
       baseCurrencyCode = Value(baseCurrencyCode),
       occurredAt = Value(occurredAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Transaction> custom({
    Expression<String>? id,
    Expression<String>? accountId,
    Expression<String>? type,
    Expression<String>? amount,
    Expression<String>? signedDelta,
    Expression<String>? currencyCode,
    Expression<String>? fxRateSnapshot,
    Expression<String>? baseCurrencyCode,
    Expression<String>? categoryKey,
    Expression<String>? transferGroupId,
    Expression<String>? linkedTransactionId,
    Expression<String>? counterpartyAccountId,
    Expression<String>? feeAmount,
    Expression<String>? cashFlowEventId,
    Expression<String>? note,
    Expression<String>? occurredAt,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountId != null) 'account_id': accountId,
      if (type != null) 'type': type,
      if (amount != null) 'amount': amount,
      if (signedDelta != null) 'signed_delta': signedDelta,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (fxRateSnapshot != null) 'fx_rate_snapshot': fxRateSnapshot,
      if (baseCurrencyCode != null) 'base_currency_code': baseCurrencyCode,
      if (categoryKey != null) 'category_key': categoryKey,
      if (transferGroupId != null) 'transfer_group_id': transferGroupId,
      if (linkedTransactionId != null)
        'linked_transaction_id': linkedTransactionId,
      if (counterpartyAccountId != null)
        'counterparty_account_id': counterpartyAccountId,
      if (feeAmount != null) 'fee_amount': feeAmount,
      if (cashFlowEventId != null) 'cash_flow_event_id': cashFlowEventId,
      if (note != null) 'note': note,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransactionsCompanion copyWith({
    Value<String>? id,
    Value<String>? accountId,
    Value<TransactionType>? type,
    Value<Decimal>? amount,
    Value<Decimal>? signedDelta,
    Value<String>? currencyCode,
    Value<Decimal>? fxRateSnapshot,
    Value<String>? baseCurrencyCode,
    Value<String?>? categoryKey,
    Value<String?>? transferGroupId,
    Value<String?>? linkedTransactionId,
    Value<String?>? counterpartyAccountId,
    Value<Decimal?>? feeAmount,
    Value<String?>? cashFlowEventId,
    Value<String?>? note,
    Value<DateTime>? occurredAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return TransactionsCompanion(
      id: id ?? this.id,
      accountId: accountId ?? this.accountId,
      type: type ?? this.type,
      amount: amount ?? this.amount,
      signedDelta: signedDelta ?? this.signedDelta,
      currencyCode: currencyCode ?? this.currencyCode,
      fxRateSnapshot: fxRateSnapshot ?? this.fxRateSnapshot,
      baseCurrencyCode: baseCurrencyCode ?? this.baseCurrencyCode,
      categoryKey: categoryKey ?? this.categoryKey,
      transferGroupId: transferGroupId ?? this.transferGroupId,
      linkedTransactionId: linkedTransactionId ?? this.linkedTransactionId,
      counterpartyAccountId:
          counterpartyAccountId ?? this.counterpartyAccountId,
      feeAmount: feeAmount ?? this.feeAmount,
      cashFlowEventId: cashFlowEventId ?? this.cashFlowEventId,
      note: note ?? this.note,
      occurredAt: occurredAt ?? this.occurredAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $TransactionsTable.$convertertype.toSql(type.value),
      );
    }
    if (amount.present) {
      map['amount'] = Variable<String>(
        $TransactionsTable.$converteramount.toSql(amount.value),
      );
    }
    if (signedDelta.present) {
      map['signed_delta'] = Variable<String>(
        $TransactionsTable.$convertersignedDelta.toSql(signedDelta.value),
      );
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (fxRateSnapshot.present) {
      map['fx_rate_snapshot'] = Variable<String>(
        $TransactionsTable.$converterfxRateSnapshot.toSql(fxRateSnapshot.value),
      );
    }
    if (baseCurrencyCode.present) {
      map['base_currency_code'] = Variable<String>(baseCurrencyCode.value);
    }
    if (categoryKey.present) {
      map['category_key'] = Variable<String>(categoryKey.value);
    }
    if (transferGroupId.present) {
      map['transfer_group_id'] = Variable<String>(transferGroupId.value);
    }
    if (linkedTransactionId.present) {
      map['linked_transaction_id'] = Variable<String>(
        linkedTransactionId.value,
      );
    }
    if (counterpartyAccountId.present) {
      map['counterparty_account_id'] = Variable<String>(
        counterpartyAccountId.value,
      );
    }
    if (feeAmount.present) {
      map['fee_amount'] = Variable<String>(
        $TransactionsTable.$converterfeeAmount.toSql(feeAmount.value),
      );
    }
    if (cashFlowEventId.present) {
      map['cash_flow_event_id'] = Variable<String>(cashFlowEventId.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<String>(
        $TransactionsTable.$converteroccurredAt.toSql(occurredAt.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $TransactionsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(
        $TransactionsTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('type: $type, ')
          ..write('amount: $amount, ')
          ..write('signedDelta: $signedDelta, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('fxRateSnapshot: $fxRateSnapshot, ')
          ..write('baseCurrencyCode: $baseCurrencyCode, ')
          ..write('categoryKey: $categoryKey, ')
          ..write('transferGroupId: $transferGroupId, ')
          ..write('linkedTransactionId: $linkedTransactionId, ')
          ..write('counterpartyAccountId: $counterpartyAccountId, ')
          ..write('feeAmount: $feeAmount, ')
          ..write('cashFlowEventId: $cashFlowEventId, ')
          ..write('note: $note, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DepositsTable extends Deposits with TableInfo<$DepositsTable, Deposit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DepositsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> principalAmount =
      GeneratedColumn<String>(
        'principal_amount',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Decimal>($DepositsTable.$converterprincipalAmount);
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> annualRate =
      GeneratedColumn<String>(
        'annual_rate',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Decimal>($DepositsTable.$converterannualRate);
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<String> endDate = GeneratedColumn<String>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DepositPayoutType, String>
  payoutType = GeneratedColumn<String>(
    'payout_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<DepositPayoutType>($DepositsTable.$converterpayoutType);
  @override
  late final GeneratedColumnWithTypeConverter<DepositTaxMode, String> taxMode =
      GeneratedColumn<String>(
        'tax_mode',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('bank_tax_agent'),
      ).withConverter<DepositTaxMode>($DepositsTable.$convertertaxMode);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> taxRate =
      GeneratedColumn<String>(
        'tax_rate',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('23.00'),
      ).withConverter<Decimal>($DepositsTable.$convertertaxRate);
  @override
  late final GeneratedColumnWithTypeConverter<ContractStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('active'),
      ).withConverter<ContractStatus>($DepositsTable.$converterstatus);
  static const VerificationMeta _targetAccountIdMeta = const VerificationMeta(
    'targetAccountId',
  );
  @override
  late final GeneratedColumn<String> targetAccountId = GeneratedColumn<String>(
    'target_account_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _closedAtMeta = const VerificationMeta(
    'closedAt',
  );
  @override
  late final GeneratedColumn<String> closedAt = GeneratedColumn<String>(
    'closed_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _includeInNetWorthMeta = const VerificationMeta(
    'includeInNetWorth',
  );
  @override
  late final GeneratedColumn<bool> includeInNetWorth = GeneratedColumn<bool>(
    'include_in_net_worth',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("include_in_net_worth" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($DepositsTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> updatedAt =
      GeneratedColumn<String>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($DepositsTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    principalAmount,
    currencyCode,
    annualRate,
    startDate,
    endDate,
    payoutType,
    taxMode,
    taxRate,
    status,
    targetAccountId,
    closedAt,
    includeInNetWorth,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'deposits';
  @override
  VerificationContext validateIntegrity(
    Insertable<Deposit> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('target_account_id')) {
      context.handle(
        _targetAccountIdMeta,
        targetAccountId.isAcceptableOrUnknown(
          data['target_account_id']!,
          _targetAccountIdMeta,
        ),
      );
    }
    if (data.containsKey('closed_at')) {
      context.handle(
        _closedAtMeta,
        closedAt.isAcceptableOrUnknown(data['closed_at']!, _closedAtMeta),
      );
    }
    if (data.containsKey('include_in_net_worth')) {
      context.handle(
        _includeInNetWorthMeta,
        includeInNetWorth.isAcceptableOrUnknown(
          data['include_in_net_worth']!,
          _includeInNetWorthMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Deposit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Deposit(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      principalAmount: $DepositsTable.$converterprincipalAmount.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}principal_amount'],
        )!,
      ),
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      annualRate: $DepositsTable.$converterannualRate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}annual_rate'],
        )!,
      ),
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_date'],
      )!,
      payoutType: $DepositsTable.$converterpayoutType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}payout_type'],
        )!,
      ),
      taxMode: $DepositsTable.$convertertaxMode.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tax_mode'],
        )!,
      ),
      taxRate: $DepositsTable.$convertertaxRate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tax_rate'],
        )!,
      ),
      status: $DepositsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      targetAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_account_id'],
      ),
      closedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}closed_at'],
      ),
      includeInNetWorth: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}include_in_net_worth'],
      )!,
      createdAt: $DepositsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $DepositsTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $DepositsTable createAlias(String alias) {
    return $DepositsTable(attachedDatabase, alias);
  }

  static TypeConverter<Decimal, String> $converterprincipalAmount =
      const DecimalTextConverter();
  static TypeConverter<Decimal, String> $converterannualRate =
      const DecimalTextConverter();
  static TypeConverter<DepositPayoutType, String> $converterpayoutType =
      const DepositPayoutTypeConverter();
  static TypeConverter<DepositTaxMode, String> $convertertaxMode =
      const DepositTaxModeConverter();
  static TypeConverter<Decimal, String> $convertertaxRate =
      const DecimalTextConverter();
  static TypeConverter<ContractStatus, String> $converterstatus =
      const ContractStatusConverter();
  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcDateTimeTextConverter();
  static TypeConverter<DateTime, String> $converterupdatedAt =
      const UtcDateTimeTextConverter();
}

class Deposit extends DataClass implements Insertable<Deposit> {
  final String id;
  final String name;
  final Decimal principalAmount;
  final String currencyCode;
  final Decimal annualRate;
  final String startDate;
  final String endDate;
  final DepositPayoutType payoutType;
  final DepositTaxMode taxMode;
  final Decimal taxRate;
  final ContractStatus status;
  final String? targetAccountId;
  final String? closedAt;
  final bool includeInNetWorth;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Deposit({
    required this.id,
    required this.name,
    required this.principalAmount,
    required this.currencyCode,
    required this.annualRate,
    required this.startDate,
    required this.endDate,
    required this.payoutType,
    required this.taxMode,
    required this.taxRate,
    required this.status,
    this.targetAccountId,
    this.closedAt,
    required this.includeInNetWorth,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    {
      map['principal_amount'] = Variable<String>(
        $DepositsTable.$converterprincipalAmount.toSql(principalAmount),
      );
    }
    map['currency_code'] = Variable<String>(currencyCode);
    {
      map['annual_rate'] = Variable<String>(
        $DepositsTable.$converterannualRate.toSql(annualRate),
      );
    }
    map['start_date'] = Variable<String>(startDate);
    map['end_date'] = Variable<String>(endDate);
    {
      map['payout_type'] = Variable<String>(
        $DepositsTable.$converterpayoutType.toSql(payoutType),
      );
    }
    {
      map['tax_mode'] = Variable<String>(
        $DepositsTable.$convertertaxMode.toSql(taxMode),
      );
    }
    {
      map['tax_rate'] = Variable<String>(
        $DepositsTable.$convertertaxRate.toSql(taxRate),
      );
    }
    {
      map['status'] = Variable<String>(
        $DepositsTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || targetAccountId != null) {
      map['target_account_id'] = Variable<String>(targetAccountId);
    }
    if (!nullToAbsent || closedAt != null) {
      map['closed_at'] = Variable<String>(closedAt);
    }
    map['include_in_net_worth'] = Variable<bool>(includeInNetWorth);
    {
      map['created_at'] = Variable<String>(
        $DepositsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<String>(
        $DepositsTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  DepositsCompanion toCompanion(bool nullToAbsent) {
    return DepositsCompanion(
      id: Value(id),
      name: Value(name),
      principalAmount: Value(principalAmount),
      currencyCode: Value(currencyCode),
      annualRate: Value(annualRate),
      startDate: Value(startDate),
      endDate: Value(endDate),
      payoutType: Value(payoutType),
      taxMode: Value(taxMode),
      taxRate: Value(taxRate),
      status: Value(status),
      targetAccountId: targetAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(targetAccountId),
      closedAt: closedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(closedAt),
      includeInNetWorth: Value(includeInNetWorth),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Deposit.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Deposit(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      principalAmount: serializer.fromJson<Decimal>(json['principalAmount']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      annualRate: serializer.fromJson<Decimal>(json['annualRate']),
      startDate: serializer.fromJson<String>(json['startDate']),
      endDate: serializer.fromJson<String>(json['endDate']),
      payoutType: serializer.fromJson<DepositPayoutType>(json['payoutType']),
      taxMode: serializer.fromJson<DepositTaxMode>(json['taxMode']),
      taxRate: serializer.fromJson<Decimal>(json['taxRate']),
      status: serializer.fromJson<ContractStatus>(json['status']),
      targetAccountId: serializer.fromJson<String?>(json['targetAccountId']),
      closedAt: serializer.fromJson<String?>(json['closedAt']),
      includeInNetWorth: serializer.fromJson<bool>(json['includeInNetWorth']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'principalAmount': serializer.toJson<Decimal>(principalAmount),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'annualRate': serializer.toJson<Decimal>(annualRate),
      'startDate': serializer.toJson<String>(startDate),
      'endDate': serializer.toJson<String>(endDate),
      'payoutType': serializer.toJson<DepositPayoutType>(payoutType),
      'taxMode': serializer.toJson<DepositTaxMode>(taxMode),
      'taxRate': serializer.toJson<Decimal>(taxRate),
      'status': serializer.toJson<ContractStatus>(status),
      'targetAccountId': serializer.toJson<String?>(targetAccountId),
      'closedAt': serializer.toJson<String?>(closedAt),
      'includeInNetWorth': serializer.toJson<bool>(includeInNetWorth),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Deposit copyWith({
    String? id,
    String? name,
    Decimal? principalAmount,
    String? currencyCode,
    Decimal? annualRate,
    String? startDate,
    String? endDate,
    DepositPayoutType? payoutType,
    DepositTaxMode? taxMode,
    Decimal? taxRate,
    ContractStatus? status,
    Value<String?> targetAccountId = const Value.absent(),
    Value<String?> closedAt = const Value.absent(),
    bool? includeInNetWorth,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Deposit(
    id: id ?? this.id,
    name: name ?? this.name,
    principalAmount: principalAmount ?? this.principalAmount,
    currencyCode: currencyCode ?? this.currencyCode,
    annualRate: annualRate ?? this.annualRate,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    payoutType: payoutType ?? this.payoutType,
    taxMode: taxMode ?? this.taxMode,
    taxRate: taxRate ?? this.taxRate,
    status: status ?? this.status,
    targetAccountId: targetAccountId.present
        ? targetAccountId.value
        : this.targetAccountId,
    closedAt: closedAt.present ? closedAt.value : this.closedAt,
    includeInNetWorth: includeInNetWorth ?? this.includeInNetWorth,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Deposit copyWithCompanion(DepositsCompanion data) {
    return Deposit(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      principalAmount: data.principalAmount.present
          ? data.principalAmount.value
          : this.principalAmount,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      annualRate: data.annualRate.present
          ? data.annualRate.value
          : this.annualRate,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      payoutType: data.payoutType.present
          ? data.payoutType.value
          : this.payoutType,
      taxMode: data.taxMode.present ? data.taxMode.value : this.taxMode,
      taxRate: data.taxRate.present ? data.taxRate.value : this.taxRate,
      status: data.status.present ? data.status.value : this.status,
      targetAccountId: data.targetAccountId.present
          ? data.targetAccountId.value
          : this.targetAccountId,
      closedAt: data.closedAt.present ? data.closedAt.value : this.closedAt,
      includeInNetWorth: data.includeInNetWorth.present
          ? data.includeInNetWorth.value
          : this.includeInNetWorth,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Deposit(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('principalAmount: $principalAmount, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('annualRate: $annualRate, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('payoutType: $payoutType, ')
          ..write('taxMode: $taxMode, ')
          ..write('taxRate: $taxRate, ')
          ..write('status: $status, ')
          ..write('targetAccountId: $targetAccountId, ')
          ..write('closedAt: $closedAt, ')
          ..write('includeInNetWorth: $includeInNetWorth, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    principalAmount,
    currencyCode,
    annualRate,
    startDate,
    endDate,
    payoutType,
    taxMode,
    taxRate,
    status,
    targetAccountId,
    closedAt,
    includeInNetWorth,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Deposit &&
          other.id == this.id &&
          other.name == this.name &&
          other.principalAmount == this.principalAmount &&
          other.currencyCode == this.currencyCode &&
          other.annualRate == this.annualRate &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.payoutType == this.payoutType &&
          other.taxMode == this.taxMode &&
          other.taxRate == this.taxRate &&
          other.status == this.status &&
          other.targetAccountId == this.targetAccountId &&
          other.closedAt == this.closedAt &&
          other.includeInNetWorth == this.includeInNetWorth &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DepositsCompanion extends UpdateCompanion<Deposit> {
  final Value<String> id;
  final Value<String> name;
  final Value<Decimal> principalAmount;
  final Value<String> currencyCode;
  final Value<Decimal> annualRate;
  final Value<String> startDate;
  final Value<String> endDate;
  final Value<DepositPayoutType> payoutType;
  final Value<DepositTaxMode> taxMode;
  final Value<Decimal> taxRate;
  final Value<ContractStatus> status;
  final Value<String?> targetAccountId;
  final Value<String?> closedAt;
  final Value<bool> includeInNetWorth;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const DepositsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.principalAmount = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.annualRate = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.payoutType = const Value.absent(),
    this.taxMode = const Value.absent(),
    this.taxRate = const Value.absent(),
    this.status = const Value.absent(),
    this.targetAccountId = const Value.absent(),
    this.closedAt = const Value.absent(),
    this.includeInNetWorth = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DepositsCompanion.insert({
    required String id,
    required String name,
    required Decimal principalAmount,
    required String currencyCode,
    required Decimal annualRate,
    required String startDate,
    required String endDate,
    required DepositPayoutType payoutType,
    this.taxMode = const Value.absent(),
    this.taxRate = const Value.absent(),
    this.status = const Value.absent(),
    this.targetAccountId = const Value.absent(),
    this.closedAt = const Value.absent(),
    this.includeInNetWorth = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       principalAmount = Value(principalAmount),
       currencyCode = Value(currencyCode),
       annualRate = Value(annualRate),
       startDate = Value(startDate),
       endDate = Value(endDate),
       payoutType = Value(payoutType),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Deposit> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? principalAmount,
    Expression<String>? currencyCode,
    Expression<String>? annualRate,
    Expression<String>? startDate,
    Expression<String>? endDate,
    Expression<String>? payoutType,
    Expression<String>? taxMode,
    Expression<String>? taxRate,
    Expression<String>? status,
    Expression<String>? targetAccountId,
    Expression<String>? closedAt,
    Expression<bool>? includeInNetWorth,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (principalAmount != null) 'principal_amount': principalAmount,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (annualRate != null) 'annual_rate': annualRate,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (payoutType != null) 'payout_type': payoutType,
      if (taxMode != null) 'tax_mode': taxMode,
      if (taxRate != null) 'tax_rate': taxRate,
      if (status != null) 'status': status,
      if (targetAccountId != null) 'target_account_id': targetAccountId,
      if (closedAt != null) 'closed_at': closedAt,
      if (includeInNetWorth != null) 'include_in_net_worth': includeInNetWorth,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DepositsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<Decimal>? principalAmount,
    Value<String>? currencyCode,
    Value<Decimal>? annualRate,
    Value<String>? startDate,
    Value<String>? endDate,
    Value<DepositPayoutType>? payoutType,
    Value<DepositTaxMode>? taxMode,
    Value<Decimal>? taxRate,
    Value<ContractStatus>? status,
    Value<String?>? targetAccountId,
    Value<String?>? closedAt,
    Value<bool>? includeInNetWorth,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return DepositsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      principalAmount: principalAmount ?? this.principalAmount,
      currencyCode: currencyCode ?? this.currencyCode,
      annualRate: annualRate ?? this.annualRate,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      payoutType: payoutType ?? this.payoutType,
      taxMode: taxMode ?? this.taxMode,
      taxRate: taxRate ?? this.taxRate,
      status: status ?? this.status,
      targetAccountId: targetAccountId ?? this.targetAccountId,
      closedAt: closedAt ?? this.closedAt,
      includeInNetWorth: includeInNetWorth ?? this.includeInNetWorth,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (principalAmount.present) {
      map['principal_amount'] = Variable<String>(
        $DepositsTable.$converterprincipalAmount.toSql(principalAmount.value),
      );
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (annualRate.present) {
      map['annual_rate'] = Variable<String>(
        $DepositsTable.$converterannualRate.toSql(annualRate.value),
      );
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<String>(endDate.value);
    }
    if (payoutType.present) {
      map['payout_type'] = Variable<String>(
        $DepositsTable.$converterpayoutType.toSql(payoutType.value),
      );
    }
    if (taxMode.present) {
      map['tax_mode'] = Variable<String>(
        $DepositsTable.$convertertaxMode.toSql(taxMode.value),
      );
    }
    if (taxRate.present) {
      map['tax_rate'] = Variable<String>(
        $DepositsTable.$convertertaxRate.toSql(taxRate.value),
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $DepositsTable.$converterstatus.toSql(status.value),
      );
    }
    if (targetAccountId.present) {
      map['target_account_id'] = Variable<String>(targetAccountId.value);
    }
    if (closedAt.present) {
      map['closed_at'] = Variable<String>(closedAt.value);
    }
    if (includeInNetWorth.present) {
      map['include_in_net_worth'] = Variable<bool>(includeInNetWorth.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $DepositsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(
        $DepositsTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DepositsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('principalAmount: $principalAmount, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('annualRate: $annualRate, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('payoutType: $payoutType, ')
          ..write('taxMode: $taxMode, ')
          ..write('taxRate: $taxRate, ')
          ..write('status: $status, ')
          ..write('targetAccountId: $targetAccountId, ')
          ..write('closedAt: $closedAt, ')
          ..write('includeInNetWorth: $includeInNetWorth, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LoansTable extends Loans with TableInfo<$LoansTable, Loan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LoansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> initialAmount =
      GeneratedColumn<String>(
        'initial_amount',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Decimal>($LoansTable.$converterinitialAmount);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> currentDebt =
      GeneratedColumn<String>(
        'current_debt',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Decimal>($LoansTable.$convertercurrentDebt);
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estimatedEndDateMeta = const VerificationMeta(
    'estimatedEndDate',
  );
  @override
  late final GeneratedColumn<String> estimatedEndDate = GeneratedColumn<String>(
    'estimated_end_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Decimal?, String> monthlyPayment =
      GeneratedColumn<String>(
        'monthly_payment',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Decimal?>($LoansTable.$convertermonthlyPayment);
  static const VerificationMeta _paymentDayMeta = const VerificationMeta(
    'paymentDay',
  );
  @override
  late final GeneratedColumn<int> paymentDay = GeneratedColumn<int>(
    'payment_day',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ContractStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('active'),
      ).withConverter<ContractStatus>($LoansTable.$converterstatus);
  static const VerificationMeta _includeInNetWorthMeta = const VerificationMeta(
    'includeInNetWorth',
  );
  @override
  late final GeneratedColumn<bool> includeInNetWorth = GeneratedColumn<bool>(
    'include_in_net_worth',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("include_in_net_worth" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($LoansTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> updatedAt =
      GeneratedColumn<String>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($LoansTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    initialAmount,
    currentDebt,
    currencyCode,
    startDate,
    estimatedEndDate,
    monthlyPayment,
    paymentDay,
    status,
    includeInNetWorth,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'loans';
  @override
  VerificationContext validateIntegrity(
    Insertable<Loan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('estimated_end_date')) {
      context.handle(
        _estimatedEndDateMeta,
        estimatedEndDate.isAcceptableOrUnknown(
          data['estimated_end_date']!,
          _estimatedEndDateMeta,
        ),
      );
    }
    if (data.containsKey('payment_day')) {
      context.handle(
        _paymentDayMeta,
        paymentDay.isAcceptableOrUnknown(data['payment_day']!, _paymentDayMeta),
      );
    }
    if (data.containsKey('include_in_net_worth')) {
      context.handle(
        _includeInNetWorthMeta,
        includeInNetWorth.isAcceptableOrUnknown(
          data['include_in_net_worth']!,
          _includeInNetWorthMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Loan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Loan(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      initialAmount: $LoansTable.$converterinitialAmount.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}initial_amount'],
        )!,
      ),
      currentDebt: $LoansTable.$convertercurrentDebt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}current_debt'],
        )!,
      ),
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date'],
      )!,
      estimatedEndDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estimated_end_date'],
      ),
      monthlyPayment: $LoansTable.$convertermonthlyPayment.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}monthly_payment'],
        ),
      ),
      paymentDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}payment_day'],
      ),
      status: $LoansTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      includeInNetWorth: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}include_in_net_worth'],
      )!,
      createdAt: $LoansTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $LoansTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $LoansTable createAlias(String alias) {
    return $LoansTable(attachedDatabase, alias);
  }

  static TypeConverter<Decimal, String> $converterinitialAmount =
      const DecimalTextConverter();
  static TypeConverter<Decimal, String> $convertercurrentDebt =
      const DecimalTextConverter();
  static TypeConverter<Decimal?, String?> $convertermonthlyPayment =
      const NullableDecimalTextConverter();
  static TypeConverter<ContractStatus, String> $converterstatus =
      const ContractStatusConverter();
  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcDateTimeTextConverter();
  static TypeConverter<DateTime, String> $converterupdatedAt =
      const UtcDateTimeTextConverter();
}

class Loan extends DataClass implements Insertable<Loan> {
  final String id;
  final String name;
  final Decimal initialAmount;
  final Decimal currentDebt;
  final String currencyCode;
  final String startDate;
  final String? estimatedEndDate;
  final Decimal? monthlyPayment;
  final int? paymentDay;
  final ContractStatus status;
  final bool includeInNetWorth;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Loan({
    required this.id,
    required this.name,
    required this.initialAmount,
    required this.currentDebt,
    required this.currencyCode,
    required this.startDate,
    this.estimatedEndDate,
    this.monthlyPayment,
    this.paymentDay,
    required this.status,
    required this.includeInNetWorth,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    {
      map['initial_amount'] = Variable<String>(
        $LoansTable.$converterinitialAmount.toSql(initialAmount),
      );
    }
    {
      map['current_debt'] = Variable<String>(
        $LoansTable.$convertercurrentDebt.toSql(currentDebt),
      );
    }
    map['currency_code'] = Variable<String>(currencyCode);
    map['start_date'] = Variable<String>(startDate);
    if (!nullToAbsent || estimatedEndDate != null) {
      map['estimated_end_date'] = Variable<String>(estimatedEndDate);
    }
    if (!nullToAbsent || monthlyPayment != null) {
      map['monthly_payment'] = Variable<String>(
        $LoansTable.$convertermonthlyPayment.toSql(monthlyPayment),
      );
    }
    if (!nullToAbsent || paymentDay != null) {
      map['payment_day'] = Variable<int>(paymentDay);
    }
    {
      map['status'] = Variable<String>(
        $LoansTable.$converterstatus.toSql(status),
      );
    }
    map['include_in_net_worth'] = Variable<bool>(includeInNetWorth);
    {
      map['created_at'] = Variable<String>(
        $LoansTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<String>(
        $LoansTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  LoansCompanion toCompanion(bool nullToAbsent) {
    return LoansCompanion(
      id: Value(id),
      name: Value(name),
      initialAmount: Value(initialAmount),
      currentDebt: Value(currentDebt),
      currencyCode: Value(currencyCode),
      startDate: Value(startDate),
      estimatedEndDate: estimatedEndDate == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedEndDate),
      monthlyPayment: monthlyPayment == null && nullToAbsent
          ? const Value.absent()
          : Value(monthlyPayment),
      paymentDay: paymentDay == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentDay),
      status: Value(status),
      includeInNetWorth: Value(includeInNetWorth),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Loan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Loan(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      initialAmount: serializer.fromJson<Decimal>(json['initialAmount']),
      currentDebt: serializer.fromJson<Decimal>(json['currentDebt']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      startDate: serializer.fromJson<String>(json['startDate']),
      estimatedEndDate: serializer.fromJson<String?>(json['estimatedEndDate']),
      monthlyPayment: serializer.fromJson<Decimal?>(json['monthlyPayment']),
      paymentDay: serializer.fromJson<int?>(json['paymentDay']),
      status: serializer.fromJson<ContractStatus>(json['status']),
      includeInNetWorth: serializer.fromJson<bool>(json['includeInNetWorth']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'initialAmount': serializer.toJson<Decimal>(initialAmount),
      'currentDebt': serializer.toJson<Decimal>(currentDebt),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'startDate': serializer.toJson<String>(startDate),
      'estimatedEndDate': serializer.toJson<String?>(estimatedEndDate),
      'monthlyPayment': serializer.toJson<Decimal?>(monthlyPayment),
      'paymentDay': serializer.toJson<int?>(paymentDay),
      'status': serializer.toJson<ContractStatus>(status),
      'includeInNetWorth': serializer.toJson<bool>(includeInNetWorth),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Loan copyWith({
    String? id,
    String? name,
    Decimal? initialAmount,
    Decimal? currentDebt,
    String? currencyCode,
    String? startDate,
    Value<String?> estimatedEndDate = const Value.absent(),
    Value<Decimal?> monthlyPayment = const Value.absent(),
    Value<int?> paymentDay = const Value.absent(),
    ContractStatus? status,
    bool? includeInNetWorth,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Loan(
    id: id ?? this.id,
    name: name ?? this.name,
    initialAmount: initialAmount ?? this.initialAmount,
    currentDebt: currentDebt ?? this.currentDebt,
    currencyCode: currencyCode ?? this.currencyCode,
    startDate: startDate ?? this.startDate,
    estimatedEndDate: estimatedEndDate.present
        ? estimatedEndDate.value
        : this.estimatedEndDate,
    monthlyPayment: monthlyPayment.present
        ? monthlyPayment.value
        : this.monthlyPayment,
    paymentDay: paymentDay.present ? paymentDay.value : this.paymentDay,
    status: status ?? this.status,
    includeInNetWorth: includeInNetWorth ?? this.includeInNetWorth,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Loan copyWithCompanion(LoansCompanion data) {
    return Loan(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      initialAmount: data.initialAmount.present
          ? data.initialAmount.value
          : this.initialAmount,
      currentDebt: data.currentDebt.present
          ? data.currentDebt.value
          : this.currentDebt,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      estimatedEndDate: data.estimatedEndDate.present
          ? data.estimatedEndDate.value
          : this.estimatedEndDate,
      monthlyPayment: data.monthlyPayment.present
          ? data.monthlyPayment.value
          : this.monthlyPayment,
      paymentDay: data.paymentDay.present
          ? data.paymentDay.value
          : this.paymentDay,
      status: data.status.present ? data.status.value : this.status,
      includeInNetWorth: data.includeInNetWorth.present
          ? data.includeInNetWorth.value
          : this.includeInNetWorth,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Loan(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('initialAmount: $initialAmount, ')
          ..write('currentDebt: $currentDebt, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('startDate: $startDate, ')
          ..write('estimatedEndDate: $estimatedEndDate, ')
          ..write('monthlyPayment: $monthlyPayment, ')
          ..write('paymentDay: $paymentDay, ')
          ..write('status: $status, ')
          ..write('includeInNetWorth: $includeInNetWorth, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    initialAmount,
    currentDebt,
    currencyCode,
    startDate,
    estimatedEndDate,
    monthlyPayment,
    paymentDay,
    status,
    includeInNetWorth,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Loan &&
          other.id == this.id &&
          other.name == this.name &&
          other.initialAmount == this.initialAmount &&
          other.currentDebt == this.currentDebt &&
          other.currencyCode == this.currencyCode &&
          other.startDate == this.startDate &&
          other.estimatedEndDate == this.estimatedEndDate &&
          other.monthlyPayment == this.monthlyPayment &&
          other.paymentDay == this.paymentDay &&
          other.status == this.status &&
          other.includeInNetWorth == this.includeInNetWorth &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LoansCompanion extends UpdateCompanion<Loan> {
  final Value<String> id;
  final Value<String> name;
  final Value<Decimal> initialAmount;
  final Value<Decimal> currentDebt;
  final Value<String> currencyCode;
  final Value<String> startDate;
  final Value<String?> estimatedEndDate;
  final Value<Decimal?> monthlyPayment;
  final Value<int?> paymentDay;
  final Value<ContractStatus> status;
  final Value<bool> includeInNetWorth;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LoansCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.initialAmount = const Value.absent(),
    this.currentDebt = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.startDate = const Value.absent(),
    this.estimatedEndDate = const Value.absent(),
    this.monthlyPayment = const Value.absent(),
    this.paymentDay = const Value.absent(),
    this.status = const Value.absent(),
    this.includeInNetWorth = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LoansCompanion.insert({
    required String id,
    required String name,
    required Decimal initialAmount,
    required Decimal currentDebt,
    required String currencyCode,
    required String startDate,
    this.estimatedEndDate = const Value.absent(),
    this.monthlyPayment = const Value.absent(),
    this.paymentDay = const Value.absent(),
    this.status = const Value.absent(),
    this.includeInNetWorth = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       initialAmount = Value(initialAmount),
       currentDebt = Value(currentDebt),
       currencyCode = Value(currencyCode),
       startDate = Value(startDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Loan> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? initialAmount,
    Expression<String>? currentDebt,
    Expression<String>? currencyCode,
    Expression<String>? startDate,
    Expression<String>? estimatedEndDate,
    Expression<String>? monthlyPayment,
    Expression<int>? paymentDay,
    Expression<String>? status,
    Expression<bool>? includeInNetWorth,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (initialAmount != null) 'initial_amount': initialAmount,
      if (currentDebt != null) 'current_debt': currentDebt,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (startDate != null) 'start_date': startDate,
      if (estimatedEndDate != null) 'estimated_end_date': estimatedEndDate,
      if (monthlyPayment != null) 'monthly_payment': monthlyPayment,
      if (paymentDay != null) 'payment_day': paymentDay,
      if (status != null) 'status': status,
      if (includeInNetWorth != null) 'include_in_net_worth': includeInNetWorth,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LoansCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<Decimal>? initialAmount,
    Value<Decimal>? currentDebt,
    Value<String>? currencyCode,
    Value<String>? startDate,
    Value<String?>? estimatedEndDate,
    Value<Decimal?>? monthlyPayment,
    Value<int?>? paymentDay,
    Value<ContractStatus>? status,
    Value<bool>? includeInNetWorth,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return LoansCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      initialAmount: initialAmount ?? this.initialAmount,
      currentDebt: currentDebt ?? this.currentDebt,
      currencyCode: currencyCode ?? this.currencyCode,
      startDate: startDate ?? this.startDate,
      estimatedEndDate: estimatedEndDate ?? this.estimatedEndDate,
      monthlyPayment: monthlyPayment ?? this.monthlyPayment,
      paymentDay: paymentDay ?? this.paymentDay,
      status: status ?? this.status,
      includeInNetWorth: includeInNetWorth ?? this.includeInNetWorth,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (initialAmount.present) {
      map['initial_amount'] = Variable<String>(
        $LoansTable.$converterinitialAmount.toSql(initialAmount.value),
      );
    }
    if (currentDebt.present) {
      map['current_debt'] = Variable<String>(
        $LoansTable.$convertercurrentDebt.toSql(currentDebt.value),
      );
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (estimatedEndDate.present) {
      map['estimated_end_date'] = Variable<String>(estimatedEndDate.value);
    }
    if (monthlyPayment.present) {
      map['monthly_payment'] = Variable<String>(
        $LoansTable.$convertermonthlyPayment.toSql(monthlyPayment.value),
      );
    }
    if (paymentDay.present) {
      map['payment_day'] = Variable<int>(paymentDay.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $LoansTable.$converterstatus.toSql(status.value),
      );
    }
    if (includeInNetWorth.present) {
      map['include_in_net_worth'] = Variable<bool>(includeInNetWorth.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $LoansTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(
        $LoansTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LoansCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('initialAmount: $initialAmount, ')
          ..write('currentDebt: $currentDebt, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('startDate: $startDate, ')
          ..write('estimatedEndDate: $estimatedEndDate, ')
          ..write('monthlyPayment: $monthlyPayment, ')
          ..write('paymentDay: $paymentDay, ')
          ..write('status: $status, ')
          ..write('includeInNetWorth: $includeInNetWorth, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OvdpPositionsTable extends OvdpPositions
    with TableInfo<$OvdpPositionsTable, OvdpPosition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OvdpPositionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isinMeta = const VerificationMeta('isin');
  @override
  late final GeneratedColumn<String> isin = GeneratedColumn<String>(
    'isin',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> nominalPerUnit =
      GeneratedColumn<String>(
        'nominal_per_unit',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Decimal>($OvdpPositionsTable.$converternominalPerUnit);
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String>
  purchasePricePerUnit = GeneratedColumn<String>(
    'purchase_price_per_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<Decimal>($OvdpPositionsTable.$converterpurchasePricePerUnit);
  static const VerificationMeta _purchaseDateMeta = const VerificationMeta(
    'purchaseDate',
  );
  @override
  late final GeneratedColumn<String> purchaseDate = GeneratedColumn<String>(
    'purchase_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> couponRate =
      GeneratedColumn<String>(
        'coupon_rate',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Decimal>($OvdpPositionsTable.$convertercouponRate);
  static const VerificationMeta _maturityDateMeta = const VerificationMeta(
    'maturityDate',
  );
  @override
  late final GeneratedColumn<String> maturityDate = GeneratedColumn<String>(
    'maturity_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _couponScheduleJsonMeta =
      const VerificationMeta('couponScheduleJson');
  @override
  late final GeneratedColumn<String> couponScheduleJson =
      GeneratedColumn<String>(
        'coupon_schedule_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _includeInNetWorthMeta = const VerificationMeta(
    'includeInNetWorth',
  );
  @override
  late final GeneratedColumn<bool> includeInNetWorth = GeneratedColumn<bool>(
    'include_in_net_worth',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("include_in_net_worth" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($OvdpPositionsTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> updatedAt =
      GeneratedColumn<String>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($OvdpPositionsTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    isin,
    title,
    currencyCode,
    nominalPerUnit,
    quantity,
    purchasePricePerUnit,
    purchaseDate,
    couponRate,
    maturityDate,
    couponScheduleJson,
    includeInNetWorth,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ovdp_positions';
  @override
  VerificationContext validateIntegrity(
    Insertable<OvdpPosition> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('isin')) {
      context.handle(
        _isinMeta,
        isin.isAcceptableOrUnknown(data['isin']!, _isinMeta),
      );
    } else if (isInserting) {
      context.missing(_isinMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
        _purchaseDateMeta,
        purchaseDate.isAcceptableOrUnknown(
          data['purchase_date']!,
          _purchaseDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_purchaseDateMeta);
    }
    if (data.containsKey('maturity_date')) {
      context.handle(
        _maturityDateMeta,
        maturityDate.isAcceptableOrUnknown(
          data['maturity_date']!,
          _maturityDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maturityDateMeta);
    }
    if (data.containsKey('coupon_schedule_json')) {
      context.handle(
        _couponScheduleJsonMeta,
        couponScheduleJson.isAcceptableOrUnknown(
          data['coupon_schedule_json']!,
          _couponScheduleJsonMeta,
        ),
      );
    }
    if (data.containsKey('include_in_net_worth')) {
      context.handle(
        _includeInNetWorthMeta,
        includeInNetWorth.isAcceptableOrUnknown(
          data['include_in_net_worth']!,
          _includeInNetWorthMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OvdpPosition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OvdpPosition(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      isin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}isin'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      nominalPerUnit: $OvdpPositionsTable.$converternominalPerUnit.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}nominal_per_unit'],
        )!,
      ),
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      purchasePricePerUnit: $OvdpPositionsTable.$converterpurchasePricePerUnit
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}purchase_price_per_unit'],
            )!,
          ),
      purchaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purchase_date'],
      )!,
      couponRate: $OvdpPositionsTable.$convertercouponRate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}coupon_rate'],
        )!,
      ),
      maturityDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}maturity_date'],
      )!,
      couponScheduleJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}coupon_schedule_json'],
      )!,
      includeInNetWorth: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}include_in_net_worth'],
      )!,
      createdAt: $OvdpPositionsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $OvdpPositionsTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $OvdpPositionsTable createAlias(String alias) {
    return $OvdpPositionsTable(attachedDatabase, alias);
  }

  static TypeConverter<Decimal, String> $converternominalPerUnit =
      const DecimalTextConverter();
  static TypeConverter<Decimal, String> $converterpurchasePricePerUnit =
      const DecimalTextConverter();
  static TypeConverter<Decimal, String> $convertercouponRate =
      const DecimalTextConverter();
  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcDateTimeTextConverter();
  static TypeConverter<DateTime, String> $converterupdatedAt =
      const UtcDateTimeTextConverter();
}

class OvdpPosition extends DataClass implements Insertable<OvdpPosition> {
  final String id;
  final String isin;
  final String title;
  final String currencyCode;
  final Decimal nominalPerUnit;
  final int quantity;
  final Decimal purchasePricePerUnit;
  final String purchaseDate;
  final Decimal couponRate;
  final String maturityDate;
  final String couponScheduleJson;
  final bool includeInNetWorth;
  final DateTime createdAt;
  final DateTime updatedAt;
  const OvdpPosition({
    required this.id,
    required this.isin,
    required this.title,
    required this.currencyCode,
    required this.nominalPerUnit,
    required this.quantity,
    required this.purchasePricePerUnit,
    required this.purchaseDate,
    required this.couponRate,
    required this.maturityDate,
    required this.couponScheduleJson,
    required this.includeInNetWorth,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['isin'] = Variable<String>(isin);
    map['title'] = Variable<String>(title);
    map['currency_code'] = Variable<String>(currencyCode);
    {
      map['nominal_per_unit'] = Variable<String>(
        $OvdpPositionsTable.$converternominalPerUnit.toSql(nominalPerUnit),
      );
    }
    map['quantity'] = Variable<int>(quantity);
    {
      map['purchase_price_per_unit'] = Variable<String>(
        $OvdpPositionsTable.$converterpurchasePricePerUnit.toSql(
          purchasePricePerUnit,
        ),
      );
    }
    map['purchase_date'] = Variable<String>(purchaseDate);
    {
      map['coupon_rate'] = Variable<String>(
        $OvdpPositionsTable.$convertercouponRate.toSql(couponRate),
      );
    }
    map['maturity_date'] = Variable<String>(maturityDate);
    map['coupon_schedule_json'] = Variable<String>(couponScheduleJson);
    map['include_in_net_worth'] = Variable<bool>(includeInNetWorth);
    {
      map['created_at'] = Variable<String>(
        $OvdpPositionsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<String>(
        $OvdpPositionsTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  OvdpPositionsCompanion toCompanion(bool nullToAbsent) {
    return OvdpPositionsCompanion(
      id: Value(id),
      isin: Value(isin),
      title: Value(title),
      currencyCode: Value(currencyCode),
      nominalPerUnit: Value(nominalPerUnit),
      quantity: Value(quantity),
      purchasePricePerUnit: Value(purchasePricePerUnit),
      purchaseDate: Value(purchaseDate),
      couponRate: Value(couponRate),
      maturityDate: Value(maturityDate),
      couponScheduleJson: Value(couponScheduleJson),
      includeInNetWorth: Value(includeInNetWorth),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory OvdpPosition.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OvdpPosition(
      id: serializer.fromJson<String>(json['id']),
      isin: serializer.fromJson<String>(json['isin']),
      title: serializer.fromJson<String>(json['title']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      nominalPerUnit: serializer.fromJson<Decimal>(json['nominalPerUnit']),
      quantity: serializer.fromJson<int>(json['quantity']),
      purchasePricePerUnit: serializer.fromJson<Decimal>(
        json['purchasePricePerUnit'],
      ),
      purchaseDate: serializer.fromJson<String>(json['purchaseDate']),
      couponRate: serializer.fromJson<Decimal>(json['couponRate']),
      maturityDate: serializer.fromJson<String>(json['maturityDate']),
      couponScheduleJson: serializer.fromJson<String>(
        json['couponScheduleJson'],
      ),
      includeInNetWorth: serializer.fromJson<bool>(json['includeInNetWorth']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'isin': serializer.toJson<String>(isin),
      'title': serializer.toJson<String>(title),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'nominalPerUnit': serializer.toJson<Decimal>(nominalPerUnit),
      'quantity': serializer.toJson<int>(quantity),
      'purchasePricePerUnit': serializer.toJson<Decimal>(purchasePricePerUnit),
      'purchaseDate': serializer.toJson<String>(purchaseDate),
      'couponRate': serializer.toJson<Decimal>(couponRate),
      'maturityDate': serializer.toJson<String>(maturityDate),
      'couponScheduleJson': serializer.toJson<String>(couponScheduleJson),
      'includeInNetWorth': serializer.toJson<bool>(includeInNetWorth),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  OvdpPosition copyWith({
    String? id,
    String? isin,
    String? title,
    String? currencyCode,
    Decimal? nominalPerUnit,
    int? quantity,
    Decimal? purchasePricePerUnit,
    String? purchaseDate,
    Decimal? couponRate,
    String? maturityDate,
    String? couponScheduleJson,
    bool? includeInNetWorth,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => OvdpPosition(
    id: id ?? this.id,
    isin: isin ?? this.isin,
    title: title ?? this.title,
    currencyCode: currencyCode ?? this.currencyCode,
    nominalPerUnit: nominalPerUnit ?? this.nominalPerUnit,
    quantity: quantity ?? this.quantity,
    purchasePricePerUnit: purchasePricePerUnit ?? this.purchasePricePerUnit,
    purchaseDate: purchaseDate ?? this.purchaseDate,
    couponRate: couponRate ?? this.couponRate,
    maturityDate: maturityDate ?? this.maturityDate,
    couponScheduleJson: couponScheduleJson ?? this.couponScheduleJson,
    includeInNetWorth: includeInNetWorth ?? this.includeInNetWorth,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  OvdpPosition copyWithCompanion(OvdpPositionsCompanion data) {
    return OvdpPosition(
      id: data.id.present ? data.id.value : this.id,
      isin: data.isin.present ? data.isin.value : this.isin,
      title: data.title.present ? data.title.value : this.title,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      nominalPerUnit: data.nominalPerUnit.present
          ? data.nominalPerUnit.value
          : this.nominalPerUnit,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      purchasePricePerUnit: data.purchasePricePerUnit.present
          ? data.purchasePricePerUnit.value
          : this.purchasePricePerUnit,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      couponRate: data.couponRate.present
          ? data.couponRate.value
          : this.couponRate,
      maturityDate: data.maturityDate.present
          ? data.maturityDate.value
          : this.maturityDate,
      couponScheduleJson: data.couponScheduleJson.present
          ? data.couponScheduleJson.value
          : this.couponScheduleJson,
      includeInNetWorth: data.includeInNetWorth.present
          ? data.includeInNetWorth.value
          : this.includeInNetWorth,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OvdpPosition(')
          ..write('id: $id, ')
          ..write('isin: $isin, ')
          ..write('title: $title, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('nominalPerUnit: $nominalPerUnit, ')
          ..write('quantity: $quantity, ')
          ..write('purchasePricePerUnit: $purchasePricePerUnit, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('couponRate: $couponRate, ')
          ..write('maturityDate: $maturityDate, ')
          ..write('couponScheduleJson: $couponScheduleJson, ')
          ..write('includeInNetWorth: $includeInNetWorth, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    isin,
    title,
    currencyCode,
    nominalPerUnit,
    quantity,
    purchasePricePerUnit,
    purchaseDate,
    couponRate,
    maturityDate,
    couponScheduleJson,
    includeInNetWorth,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OvdpPosition &&
          other.id == this.id &&
          other.isin == this.isin &&
          other.title == this.title &&
          other.currencyCode == this.currencyCode &&
          other.nominalPerUnit == this.nominalPerUnit &&
          other.quantity == this.quantity &&
          other.purchasePricePerUnit == this.purchasePricePerUnit &&
          other.purchaseDate == this.purchaseDate &&
          other.couponRate == this.couponRate &&
          other.maturityDate == this.maturityDate &&
          other.couponScheduleJson == this.couponScheduleJson &&
          other.includeInNetWorth == this.includeInNetWorth &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class OvdpPositionsCompanion extends UpdateCompanion<OvdpPosition> {
  final Value<String> id;
  final Value<String> isin;
  final Value<String> title;
  final Value<String> currencyCode;
  final Value<Decimal> nominalPerUnit;
  final Value<int> quantity;
  final Value<Decimal> purchasePricePerUnit;
  final Value<String> purchaseDate;
  final Value<Decimal> couponRate;
  final Value<String> maturityDate;
  final Value<String> couponScheduleJson;
  final Value<bool> includeInNetWorth;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const OvdpPositionsCompanion({
    this.id = const Value.absent(),
    this.isin = const Value.absent(),
    this.title = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.nominalPerUnit = const Value.absent(),
    this.quantity = const Value.absent(),
    this.purchasePricePerUnit = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.couponRate = const Value.absent(),
    this.maturityDate = const Value.absent(),
    this.couponScheduleJson = const Value.absent(),
    this.includeInNetWorth = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OvdpPositionsCompanion.insert({
    required String id,
    required String isin,
    required String title,
    required String currencyCode,
    required Decimal nominalPerUnit,
    required int quantity,
    required Decimal purchasePricePerUnit,
    required String purchaseDate,
    required Decimal couponRate,
    required String maturityDate,
    this.couponScheduleJson = const Value.absent(),
    this.includeInNetWorth = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       isin = Value(isin),
       title = Value(title),
       currencyCode = Value(currencyCode),
       nominalPerUnit = Value(nominalPerUnit),
       quantity = Value(quantity),
       purchasePricePerUnit = Value(purchasePricePerUnit),
       purchaseDate = Value(purchaseDate),
       couponRate = Value(couponRate),
       maturityDate = Value(maturityDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<OvdpPosition> custom({
    Expression<String>? id,
    Expression<String>? isin,
    Expression<String>? title,
    Expression<String>? currencyCode,
    Expression<String>? nominalPerUnit,
    Expression<int>? quantity,
    Expression<String>? purchasePricePerUnit,
    Expression<String>? purchaseDate,
    Expression<String>? couponRate,
    Expression<String>? maturityDate,
    Expression<String>? couponScheduleJson,
    Expression<bool>? includeInNetWorth,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (isin != null) 'isin': isin,
      if (title != null) 'title': title,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (nominalPerUnit != null) 'nominal_per_unit': nominalPerUnit,
      if (quantity != null) 'quantity': quantity,
      if (purchasePricePerUnit != null)
        'purchase_price_per_unit': purchasePricePerUnit,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (couponRate != null) 'coupon_rate': couponRate,
      if (maturityDate != null) 'maturity_date': maturityDate,
      if (couponScheduleJson != null)
        'coupon_schedule_json': couponScheduleJson,
      if (includeInNetWorth != null) 'include_in_net_worth': includeInNetWorth,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OvdpPositionsCompanion copyWith({
    Value<String>? id,
    Value<String>? isin,
    Value<String>? title,
    Value<String>? currencyCode,
    Value<Decimal>? nominalPerUnit,
    Value<int>? quantity,
    Value<Decimal>? purchasePricePerUnit,
    Value<String>? purchaseDate,
    Value<Decimal>? couponRate,
    Value<String>? maturityDate,
    Value<String>? couponScheduleJson,
    Value<bool>? includeInNetWorth,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return OvdpPositionsCompanion(
      id: id ?? this.id,
      isin: isin ?? this.isin,
      title: title ?? this.title,
      currencyCode: currencyCode ?? this.currencyCode,
      nominalPerUnit: nominalPerUnit ?? this.nominalPerUnit,
      quantity: quantity ?? this.quantity,
      purchasePricePerUnit: purchasePricePerUnit ?? this.purchasePricePerUnit,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      couponRate: couponRate ?? this.couponRate,
      maturityDate: maturityDate ?? this.maturityDate,
      couponScheduleJson: couponScheduleJson ?? this.couponScheduleJson,
      includeInNetWorth: includeInNetWorth ?? this.includeInNetWorth,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (isin.present) {
      map['isin'] = Variable<String>(isin.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (nominalPerUnit.present) {
      map['nominal_per_unit'] = Variable<String>(
        $OvdpPositionsTable.$converternominalPerUnit.toSql(
          nominalPerUnit.value,
        ),
      );
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (purchasePricePerUnit.present) {
      map['purchase_price_per_unit'] = Variable<String>(
        $OvdpPositionsTable.$converterpurchasePricePerUnit.toSql(
          purchasePricePerUnit.value,
        ),
      );
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<String>(purchaseDate.value);
    }
    if (couponRate.present) {
      map['coupon_rate'] = Variable<String>(
        $OvdpPositionsTable.$convertercouponRate.toSql(couponRate.value),
      );
    }
    if (maturityDate.present) {
      map['maturity_date'] = Variable<String>(maturityDate.value);
    }
    if (couponScheduleJson.present) {
      map['coupon_schedule_json'] = Variable<String>(couponScheduleJson.value);
    }
    if (includeInNetWorth.present) {
      map['include_in_net_worth'] = Variable<bool>(includeInNetWorth.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $OvdpPositionsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(
        $OvdpPositionsTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OvdpPositionsCompanion(')
          ..write('id: $id, ')
          ..write('isin: $isin, ')
          ..write('title: $title, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('nominalPerUnit: $nominalPerUnit, ')
          ..write('quantity: $quantity, ')
          ..write('purchasePricePerUnit: $purchasePricePerUnit, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('couponRate: $couponRate, ')
          ..write('maturityDate: $maturityDate, ')
          ..write('couponScheduleJson: $couponScheduleJson, ')
          ..write('includeInNetWorth: $includeInNetWorth, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InvestmentPositionsTable extends InvestmentPositions
    with TableInfo<$InvestmentPositionsTable, InvestmentPosition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InvestmentPositionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<InvestmentAssetType, String>
  assetType =
      GeneratedColumn<String>(
        'asset_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<InvestmentAssetType>(
        $InvestmentPositionsTable.$converterassetType,
      );
  static const VerificationMeta _tickerMeta = const VerificationMeta('ticker');
  @override
  late final GeneratedColumn<String> ticker = GeneratedColumn<String>(
    'ticker',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _externalIdMeta = const VerificationMeta(
    'externalId',
  );
  @override
  late final GeneratedColumn<String> externalId = GeneratedColumn<String>(
    'external_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quoteCurrencyMeta = const VerificationMeta(
    'quoteCurrency',
  );
  @override
  late final GeneratedColumn<String> quoteCurrency = GeneratedColumn<String>(
    'quote_currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> quantity =
      GeneratedColumn<String>(
        'quantity',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Decimal>($InvestmentPositionsTable.$converterquantity);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal?, String>
  averageBuyPrice =
      GeneratedColumn<String>(
        'average_buy_price',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Decimal?>(
        $InvestmentPositionsTable.$converteraverageBuyPrice,
      );
  @override
  late final GeneratedColumnWithTypeConverter<Decimal?, String>
  manualCurrentPrice =
      GeneratedColumn<String>(
        'manual_current_price',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Decimal?>(
        $InvestmentPositionsTable.$convertermanualCurrentPrice,
      );
  static const VerificationMeta _isManualPricingMeta = const VerificationMeta(
    'isManualPricing',
  );
  @override
  late final GeneratedColumn<bool> isManualPricing = GeneratedColumn<bool>(
    'is_manual_pricing',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_manual_pricing" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _includeInNetWorthMeta = const VerificationMeta(
    'includeInNetWorth',
  );
  @override
  late final GeneratedColumn<bool> includeInNetWorth = GeneratedColumn<bool>(
    'include_in_net_worth',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("include_in_net_worth" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($InvestmentPositionsTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> updatedAt =
      GeneratedColumn<String>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($InvestmentPositionsTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    assetType,
    ticker,
    externalId,
    name,
    quoteCurrency,
    quantity,
    averageBuyPrice,
    manualCurrentPrice,
    isManualPricing,
    includeInNetWorth,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'investment_positions';
  @override
  VerificationContext validateIntegrity(
    Insertable<InvestmentPosition> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('ticker')) {
      context.handle(
        _tickerMeta,
        ticker.isAcceptableOrUnknown(data['ticker']!, _tickerMeta),
      );
    } else if (isInserting) {
      context.missing(_tickerMeta);
    }
    if (data.containsKey('external_id')) {
      context.handle(
        _externalIdMeta,
        externalId.isAcceptableOrUnknown(data['external_id']!, _externalIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('quote_currency')) {
      context.handle(
        _quoteCurrencyMeta,
        quoteCurrency.isAcceptableOrUnknown(
          data['quote_currency']!,
          _quoteCurrencyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_quoteCurrencyMeta);
    }
    if (data.containsKey('is_manual_pricing')) {
      context.handle(
        _isManualPricingMeta,
        isManualPricing.isAcceptableOrUnknown(
          data['is_manual_pricing']!,
          _isManualPricingMeta,
        ),
      );
    }
    if (data.containsKey('include_in_net_worth')) {
      context.handle(
        _includeInNetWorthMeta,
        includeInNetWorth.isAcceptableOrUnknown(
          data['include_in_net_worth']!,
          _includeInNetWorthMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InvestmentPosition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InvestmentPosition(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      assetType: $InvestmentPositionsTable.$converterassetType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}asset_type'],
        )!,
      ),
      ticker: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ticker'],
      )!,
      externalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}external_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      quoteCurrency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quote_currency'],
      )!,
      quantity: $InvestmentPositionsTable.$converterquantity.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}quantity'],
        )!,
      ),
      averageBuyPrice: $InvestmentPositionsTable.$converteraverageBuyPrice
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}average_buy_price'],
            ),
          ),
      manualCurrentPrice: $InvestmentPositionsTable.$convertermanualCurrentPrice
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}manual_current_price'],
            ),
          ),
      isManualPricing: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_manual_pricing'],
      )!,
      includeInNetWorth: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}include_in_net_worth'],
      )!,
      createdAt: $InvestmentPositionsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $InvestmentPositionsTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $InvestmentPositionsTable createAlias(String alias) {
    return $InvestmentPositionsTable(attachedDatabase, alias);
  }

  static TypeConverter<InvestmentAssetType, String> $converterassetType =
      const InvestmentAssetTypeConverter();
  static TypeConverter<Decimal, String> $converterquantity =
      const DecimalTextConverter();
  static TypeConverter<Decimal?, String?> $converteraverageBuyPrice =
      const NullableDecimalTextConverter();
  static TypeConverter<Decimal?, String?> $convertermanualCurrentPrice =
      const NullableDecimalTextConverter();
  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcDateTimeTextConverter();
  static TypeConverter<DateTime, String> $converterupdatedAt =
      const UtcDateTimeTextConverter();
}

class InvestmentPosition extends DataClass
    implements Insertable<InvestmentPosition> {
  final String id;
  final InvestmentAssetType assetType;
  final String ticker;
  final String? externalId;
  final String name;
  final String quoteCurrency;
  final Decimal quantity;
  final Decimal? averageBuyPrice;
  final Decimal? manualCurrentPrice;
  final bool isManualPricing;
  final bool includeInNetWorth;
  final DateTime createdAt;
  final DateTime updatedAt;
  const InvestmentPosition({
    required this.id,
    required this.assetType,
    required this.ticker,
    this.externalId,
    required this.name,
    required this.quoteCurrency,
    required this.quantity,
    this.averageBuyPrice,
    this.manualCurrentPrice,
    required this.isManualPricing,
    required this.includeInNetWorth,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    {
      map['asset_type'] = Variable<String>(
        $InvestmentPositionsTable.$converterassetType.toSql(assetType),
      );
    }
    map['ticker'] = Variable<String>(ticker);
    if (!nullToAbsent || externalId != null) {
      map['external_id'] = Variable<String>(externalId);
    }
    map['name'] = Variable<String>(name);
    map['quote_currency'] = Variable<String>(quoteCurrency);
    {
      map['quantity'] = Variable<String>(
        $InvestmentPositionsTable.$converterquantity.toSql(quantity),
      );
    }
    if (!nullToAbsent || averageBuyPrice != null) {
      map['average_buy_price'] = Variable<String>(
        $InvestmentPositionsTable.$converteraverageBuyPrice.toSql(
          averageBuyPrice,
        ),
      );
    }
    if (!nullToAbsent || manualCurrentPrice != null) {
      map['manual_current_price'] = Variable<String>(
        $InvestmentPositionsTable.$convertermanualCurrentPrice.toSql(
          manualCurrentPrice,
        ),
      );
    }
    map['is_manual_pricing'] = Variable<bool>(isManualPricing);
    map['include_in_net_worth'] = Variable<bool>(includeInNetWorth);
    {
      map['created_at'] = Variable<String>(
        $InvestmentPositionsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<String>(
        $InvestmentPositionsTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  InvestmentPositionsCompanion toCompanion(bool nullToAbsent) {
    return InvestmentPositionsCompanion(
      id: Value(id),
      assetType: Value(assetType),
      ticker: Value(ticker),
      externalId: externalId == null && nullToAbsent
          ? const Value.absent()
          : Value(externalId),
      name: Value(name),
      quoteCurrency: Value(quoteCurrency),
      quantity: Value(quantity),
      averageBuyPrice: averageBuyPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(averageBuyPrice),
      manualCurrentPrice: manualCurrentPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(manualCurrentPrice),
      isManualPricing: Value(isManualPricing),
      includeInNetWorth: Value(includeInNetWorth),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory InvestmentPosition.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InvestmentPosition(
      id: serializer.fromJson<String>(json['id']),
      assetType: serializer.fromJson<InvestmentAssetType>(json['assetType']),
      ticker: serializer.fromJson<String>(json['ticker']),
      externalId: serializer.fromJson<String?>(json['externalId']),
      name: serializer.fromJson<String>(json['name']),
      quoteCurrency: serializer.fromJson<String>(json['quoteCurrency']),
      quantity: serializer.fromJson<Decimal>(json['quantity']),
      averageBuyPrice: serializer.fromJson<Decimal?>(json['averageBuyPrice']),
      manualCurrentPrice: serializer.fromJson<Decimal?>(
        json['manualCurrentPrice'],
      ),
      isManualPricing: serializer.fromJson<bool>(json['isManualPricing']),
      includeInNetWorth: serializer.fromJson<bool>(json['includeInNetWorth']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'assetType': serializer.toJson<InvestmentAssetType>(assetType),
      'ticker': serializer.toJson<String>(ticker),
      'externalId': serializer.toJson<String?>(externalId),
      'name': serializer.toJson<String>(name),
      'quoteCurrency': serializer.toJson<String>(quoteCurrency),
      'quantity': serializer.toJson<Decimal>(quantity),
      'averageBuyPrice': serializer.toJson<Decimal?>(averageBuyPrice),
      'manualCurrentPrice': serializer.toJson<Decimal?>(manualCurrentPrice),
      'isManualPricing': serializer.toJson<bool>(isManualPricing),
      'includeInNetWorth': serializer.toJson<bool>(includeInNetWorth),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  InvestmentPosition copyWith({
    String? id,
    InvestmentAssetType? assetType,
    String? ticker,
    Value<String?> externalId = const Value.absent(),
    String? name,
    String? quoteCurrency,
    Decimal? quantity,
    Value<Decimal?> averageBuyPrice = const Value.absent(),
    Value<Decimal?> manualCurrentPrice = const Value.absent(),
    bool? isManualPricing,
    bool? includeInNetWorth,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => InvestmentPosition(
    id: id ?? this.id,
    assetType: assetType ?? this.assetType,
    ticker: ticker ?? this.ticker,
    externalId: externalId.present ? externalId.value : this.externalId,
    name: name ?? this.name,
    quoteCurrency: quoteCurrency ?? this.quoteCurrency,
    quantity: quantity ?? this.quantity,
    averageBuyPrice: averageBuyPrice.present
        ? averageBuyPrice.value
        : this.averageBuyPrice,
    manualCurrentPrice: manualCurrentPrice.present
        ? manualCurrentPrice.value
        : this.manualCurrentPrice,
    isManualPricing: isManualPricing ?? this.isManualPricing,
    includeInNetWorth: includeInNetWorth ?? this.includeInNetWorth,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  InvestmentPosition copyWithCompanion(InvestmentPositionsCompanion data) {
    return InvestmentPosition(
      id: data.id.present ? data.id.value : this.id,
      assetType: data.assetType.present ? data.assetType.value : this.assetType,
      ticker: data.ticker.present ? data.ticker.value : this.ticker,
      externalId: data.externalId.present
          ? data.externalId.value
          : this.externalId,
      name: data.name.present ? data.name.value : this.name,
      quoteCurrency: data.quoteCurrency.present
          ? data.quoteCurrency.value
          : this.quoteCurrency,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      averageBuyPrice: data.averageBuyPrice.present
          ? data.averageBuyPrice.value
          : this.averageBuyPrice,
      manualCurrentPrice: data.manualCurrentPrice.present
          ? data.manualCurrentPrice.value
          : this.manualCurrentPrice,
      isManualPricing: data.isManualPricing.present
          ? data.isManualPricing.value
          : this.isManualPricing,
      includeInNetWorth: data.includeInNetWorth.present
          ? data.includeInNetWorth.value
          : this.includeInNetWorth,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InvestmentPosition(')
          ..write('id: $id, ')
          ..write('assetType: $assetType, ')
          ..write('ticker: $ticker, ')
          ..write('externalId: $externalId, ')
          ..write('name: $name, ')
          ..write('quoteCurrency: $quoteCurrency, ')
          ..write('quantity: $quantity, ')
          ..write('averageBuyPrice: $averageBuyPrice, ')
          ..write('manualCurrentPrice: $manualCurrentPrice, ')
          ..write('isManualPricing: $isManualPricing, ')
          ..write('includeInNetWorth: $includeInNetWorth, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    assetType,
    ticker,
    externalId,
    name,
    quoteCurrency,
    quantity,
    averageBuyPrice,
    manualCurrentPrice,
    isManualPricing,
    includeInNetWorth,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InvestmentPosition &&
          other.id == this.id &&
          other.assetType == this.assetType &&
          other.ticker == this.ticker &&
          other.externalId == this.externalId &&
          other.name == this.name &&
          other.quoteCurrency == this.quoteCurrency &&
          other.quantity == this.quantity &&
          other.averageBuyPrice == this.averageBuyPrice &&
          other.manualCurrentPrice == this.manualCurrentPrice &&
          other.isManualPricing == this.isManualPricing &&
          other.includeInNetWorth == this.includeInNetWorth &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class InvestmentPositionsCompanion extends UpdateCompanion<InvestmentPosition> {
  final Value<String> id;
  final Value<InvestmentAssetType> assetType;
  final Value<String> ticker;
  final Value<String?> externalId;
  final Value<String> name;
  final Value<String> quoteCurrency;
  final Value<Decimal> quantity;
  final Value<Decimal?> averageBuyPrice;
  final Value<Decimal?> manualCurrentPrice;
  final Value<bool> isManualPricing;
  final Value<bool> includeInNetWorth;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const InvestmentPositionsCompanion({
    this.id = const Value.absent(),
    this.assetType = const Value.absent(),
    this.ticker = const Value.absent(),
    this.externalId = const Value.absent(),
    this.name = const Value.absent(),
    this.quoteCurrency = const Value.absent(),
    this.quantity = const Value.absent(),
    this.averageBuyPrice = const Value.absent(),
    this.manualCurrentPrice = const Value.absent(),
    this.isManualPricing = const Value.absent(),
    this.includeInNetWorth = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InvestmentPositionsCompanion.insert({
    required String id,
    required InvestmentAssetType assetType,
    required String ticker,
    this.externalId = const Value.absent(),
    required String name,
    required String quoteCurrency,
    required Decimal quantity,
    this.averageBuyPrice = const Value.absent(),
    this.manualCurrentPrice = const Value.absent(),
    this.isManualPricing = const Value.absent(),
    this.includeInNetWorth = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       assetType = Value(assetType),
       ticker = Value(ticker),
       name = Value(name),
       quoteCurrency = Value(quoteCurrency),
       quantity = Value(quantity),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<InvestmentPosition> custom({
    Expression<String>? id,
    Expression<String>? assetType,
    Expression<String>? ticker,
    Expression<String>? externalId,
    Expression<String>? name,
    Expression<String>? quoteCurrency,
    Expression<String>? quantity,
    Expression<String>? averageBuyPrice,
    Expression<String>? manualCurrentPrice,
    Expression<bool>? isManualPricing,
    Expression<bool>? includeInNetWorth,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (assetType != null) 'asset_type': assetType,
      if (ticker != null) 'ticker': ticker,
      if (externalId != null) 'external_id': externalId,
      if (name != null) 'name': name,
      if (quoteCurrency != null) 'quote_currency': quoteCurrency,
      if (quantity != null) 'quantity': quantity,
      if (averageBuyPrice != null) 'average_buy_price': averageBuyPrice,
      if (manualCurrentPrice != null)
        'manual_current_price': manualCurrentPrice,
      if (isManualPricing != null) 'is_manual_pricing': isManualPricing,
      if (includeInNetWorth != null) 'include_in_net_worth': includeInNetWorth,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InvestmentPositionsCompanion copyWith({
    Value<String>? id,
    Value<InvestmentAssetType>? assetType,
    Value<String>? ticker,
    Value<String?>? externalId,
    Value<String>? name,
    Value<String>? quoteCurrency,
    Value<Decimal>? quantity,
    Value<Decimal?>? averageBuyPrice,
    Value<Decimal?>? manualCurrentPrice,
    Value<bool>? isManualPricing,
    Value<bool>? includeInNetWorth,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return InvestmentPositionsCompanion(
      id: id ?? this.id,
      assetType: assetType ?? this.assetType,
      ticker: ticker ?? this.ticker,
      externalId: externalId ?? this.externalId,
      name: name ?? this.name,
      quoteCurrency: quoteCurrency ?? this.quoteCurrency,
      quantity: quantity ?? this.quantity,
      averageBuyPrice: averageBuyPrice ?? this.averageBuyPrice,
      manualCurrentPrice: manualCurrentPrice ?? this.manualCurrentPrice,
      isManualPricing: isManualPricing ?? this.isManualPricing,
      includeInNetWorth: includeInNetWorth ?? this.includeInNetWorth,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (assetType.present) {
      map['asset_type'] = Variable<String>(
        $InvestmentPositionsTable.$converterassetType.toSql(assetType.value),
      );
    }
    if (ticker.present) {
      map['ticker'] = Variable<String>(ticker.value);
    }
    if (externalId.present) {
      map['external_id'] = Variable<String>(externalId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (quoteCurrency.present) {
      map['quote_currency'] = Variable<String>(quoteCurrency.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<String>(
        $InvestmentPositionsTable.$converterquantity.toSql(quantity.value),
      );
    }
    if (averageBuyPrice.present) {
      map['average_buy_price'] = Variable<String>(
        $InvestmentPositionsTable.$converteraverageBuyPrice.toSql(
          averageBuyPrice.value,
        ),
      );
    }
    if (manualCurrentPrice.present) {
      map['manual_current_price'] = Variable<String>(
        $InvestmentPositionsTable.$convertermanualCurrentPrice.toSql(
          manualCurrentPrice.value,
        ),
      );
    }
    if (isManualPricing.present) {
      map['is_manual_pricing'] = Variable<bool>(isManualPricing.value);
    }
    if (includeInNetWorth.present) {
      map['include_in_net_worth'] = Variable<bool>(includeInNetWorth.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $InvestmentPositionsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(
        $InvestmentPositionsTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InvestmentPositionsCompanion(')
          ..write('id: $id, ')
          ..write('assetType: $assetType, ')
          ..write('ticker: $ticker, ')
          ..write('externalId: $externalId, ')
          ..write('name: $name, ')
          ..write('quoteCurrency: $quoteCurrency, ')
          ..write('quantity: $quantity, ')
          ..write('averageBuyPrice: $averageBuyPrice, ')
          ..write('manualCurrentPrice: $manualCurrentPrice, ')
          ..write('isManualPricing: $isManualPricing, ')
          ..write('includeInNetWorth: $includeInNetWorth, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserSettingsTable extends UserSettings
    with TableInfo<$UserSettingsTable, UserSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<BaseCurrency, String>
  baseCurrency = GeneratedColumn<String>(
    'base_currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('UAH'),
  ).withConverter<BaseCurrency>($UserSettingsTable.$converterbaseCurrency);
  @override
  late final GeneratedColumnWithTypeConverter<AppLocale, String> locale =
      GeneratedColumn<String>(
        'locale',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('uk'),
      ).withConverter<AppLocale>($UserSettingsTable.$converterlocale);
  @override
  late final GeneratedColumnWithTypeConverter<FxRateSource, String>
  fxRateSource = GeneratedColumn<String>(
    'fx_rate_source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('nbu'),
  ).withConverter<FxRateSource>($UserSettingsTable.$converterfxRateSource);
  static const VerificationMeta _showWelcomeModalMeta = const VerificationMeta(
    'showWelcomeModal',
  );
  @override
  late final GeneratedColumn<bool> showWelcomeModal = GeneratedColumn<bool>(
    'show_welcome_modal',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("show_welcome_modal" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> updatedAt =
      GeneratedColumn<String>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($UserSettingsTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    baseCurrency,
    locale,
    fxRateSource,
    showWelcomeModal,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('show_welcome_modal')) {
      context.handle(
        _showWelcomeModalMeta,
        showWelcomeModal.isAcceptableOrUnknown(
          data['show_welcome_modal']!,
          _showWelcomeModalMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserSetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      baseCurrency: $UserSettingsTable.$converterbaseCurrency.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}base_currency'],
        )!,
      ),
      locale: $UserSettingsTable.$converterlocale.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}locale'],
        )!,
      ),
      fxRateSource: $UserSettingsTable.$converterfxRateSource.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}fx_rate_source'],
        )!,
      ),
      showWelcomeModal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_welcome_modal'],
      )!,
      updatedAt: $UserSettingsTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $UserSettingsTable createAlias(String alias) {
    return $UserSettingsTable(attachedDatabase, alias);
  }

  static TypeConverter<BaseCurrency, String> $converterbaseCurrency =
      const BaseCurrencyConverter();
  static TypeConverter<AppLocale, String> $converterlocale =
      const AppLocaleConverter();
  static TypeConverter<FxRateSource, String> $converterfxRateSource =
      const FxRateSourceConverter();
  static TypeConverter<DateTime, String> $converterupdatedAt =
      const UtcDateTimeTextConverter();
}

class UserSetting extends DataClass implements Insertable<UserSetting> {
  final String id;
  final BaseCurrency baseCurrency;
  final AppLocale locale;
  final FxRateSource fxRateSource;
  final bool showWelcomeModal;
  final DateTime updatedAt;
  const UserSetting({
    required this.id,
    required this.baseCurrency,
    required this.locale,
    required this.fxRateSource,
    required this.showWelcomeModal,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    {
      map['base_currency'] = Variable<String>(
        $UserSettingsTable.$converterbaseCurrency.toSql(baseCurrency),
      );
    }
    {
      map['locale'] = Variable<String>(
        $UserSettingsTable.$converterlocale.toSql(locale),
      );
    }
    {
      map['fx_rate_source'] = Variable<String>(
        $UserSettingsTable.$converterfxRateSource.toSql(fxRateSource),
      );
    }
    map['show_welcome_modal'] = Variable<bool>(showWelcomeModal);
    {
      map['updated_at'] = Variable<String>(
        $UserSettingsTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  UserSettingsCompanion toCompanion(bool nullToAbsent) {
    return UserSettingsCompanion(
      id: Value(id),
      baseCurrency: Value(baseCurrency),
      locale: Value(locale),
      fxRateSource: Value(fxRateSource),
      showWelcomeModal: Value(showWelcomeModal),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserSetting(
      id: serializer.fromJson<String>(json['id']),
      baseCurrency: serializer.fromJson<BaseCurrency>(json['baseCurrency']),
      locale: serializer.fromJson<AppLocale>(json['locale']),
      fxRateSource: serializer.fromJson<FxRateSource>(json['fxRateSource']),
      showWelcomeModal: serializer.fromJson<bool>(json['showWelcomeModal']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'baseCurrency': serializer.toJson<BaseCurrency>(baseCurrency),
      'locale': serializer.toJson<AppLocale>(locale),
      'fxRateSource': serializer.toJson<FxRateSource>(fxRateSource),
      'showWelcomeModal': serializer.toJson<bool>(showWelcomeModal),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserSetting copyWith({
    String? id,
    BaseCurrency? baseCurrency,
    AppLocale? locale,
    FxRateSource? fxRateSource,
    bool? showWelcomeModal,
    DateTime? updatedAt,
  }) => UserSetting(
    id: id ?? this.id,
    baseCurrency: baseCurrency ?? this.baseCurrency,
    locale: locale ?? this.locale,
    fxRateSource: fxRateSource ?? this.fxRateSource,
    showWelcomeModal: showWelcomeModal ?? this.showWelcomeModal,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserSetting copyWithCompanion(UserSettingsCompanion data) {
    return UserSetting(
      id: data.id.present ? data.id.value : this.id,
      baseCurrency: data.baseCurrency.present
          ? data.baseCurrency.value
          : this.baseCurrency,
      locale: data.locale.present ? data.locale.value : this.locale,
      fxRateSource: data.fxRateSource.present
          ? data.fxRateSource.value
          : this.fxRateSource,
      showWelcomeModal: data.showWelcomeModal.present
          ? data.showWelcomeModal.value
          : this.showWelcomeModal,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserSetting(')
          ..write('id: $id, ')
          ..write('baseCurrency: $baseCurrency, ')
          ..write('locale: $locale, ')
          ..write('fxRateSource: $fxRateSource, ')
          ..write('showWelcomeModal: $showWelcomeModal, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    baseCurrency,
    locale,
    fxRateSource,
    showWelcomeModal,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserSetting &&
          other.id == this.id &&
          other.baseCurrency == this.baseCurrency &&
          other.locale == this.locale &&
          other.fxRateSource == this.fxRateSource &&
          other.showWelcomeModal == this.showWelcomeModal &&
          other.updatedAt == this.updatedAt);
}

class UserSettingsCompanion extends UpdateCompanion<UserSetting> {
  final Value<String> id;
  final Value<BaseCurrency> baseCurrency;
  final Value<AppLocale> locale;
  final Value<FxRateSource> fxRateSource;
  final Value<bool> showWelcomeModal;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UserSettingsCompanion({
    this.id = const Value.absent(),
    this.baseCurrency = const Value.absent(),
    this.locale = const Value.absent(),
    this.fxRateSource = const Value.absent(),
    this.showWelcomeModal = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserSettingsCompanion.insert({
    required String id,
    this.baseCurrency = const Value.absent(),
    this.locale = const Value.absent(),
    this.fxRateSource = const Value.absent(),
    this.showWelcomeModal = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt);
  static Insertable<UserSetting> custom({
    Expression<String>? id,
    Expression<String>? baseCurrency,
    Expression<String>? locale,
    Expression<String>? fxRateSource,
    Expression<bool>? showWelcomeModal,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (baseCurrency != null) 'base_currency': baseCurrency,
      if (locale != null) 'locale': locale,
      if (fxRateSource != null) 'fx_rate_source': fxRateSource,
      if (showWelcomeModal != null) 'show_welcome_modal': showWelcomeModal,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserSettingsCompanion copyWith({
    Value<String>? id,
    Value<BaseCurrency>? baseCurrency,
    Value<AppLocale>? locale,
    Value<FxRateSource>? fxRateSource,
    Value<bool>? showWelcomeModal,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UserSettingsCompanion(
      id: id ?? this.id,
      baseCurrency: baseCurrency ?? this.baseCurrency,
      locale: locale ?? this.locale,
      fxRateSource: fxRateSource ?? this.fxRateSource,
      showWelcomeModal: showWelcomeModal ?? this.showWelcomeModal,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (baseCurrency.present) {
      map['base_currency'] = Variable<String>(
        $UserSettingsTable.$converterbaseCurrency.toSql(baseCurrency.value),
      );
    }
    if (locale.present) {
      map['locale'] = Variable<String>(
        $UserSettingsTable.$converterlocale.toSql(locale.value),
      );
    }
    if (fxRateSource.present) {
      map['fx_rate_source'] = Variable<String>(
        $UserSettingsTable.$converterfxRateSource.toSql(fxRateSource.value),
      );
    }
    if (showWelcomeModal.present) {
      map['show_welcome_modal'] = Variable<bool>(showWelcomeModal.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(
        $UserSettingsTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserSettingsCompanion(')
          ..write('id: $id, ')
          ..write('baseCurrency: $baseCurrency, ')
          ..write('locale: $locale, ')
          ..write('fxRateSource: $fxRateSource, ')
          ..write('showWelcomeModal: $showWelcomeModal, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FxRatesCacheTable extends FxRatesCache
    with TableInfo<$FxRatesCacheTable, FxRatesCacheData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FxRatesCacheTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<FxRateSource, String> source =
      GeneratedColumn<String>(
        'source',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<FxRateSource>($FxRatesCacheTable.$convertersource);
  static const VerificationMeta _baseCurrencyMeta = const VerificationMeta(
    'baseCurrency',
  );
  @override
  late final GeneratedColumn<String> baseCurrency = GeneratedColumn<String>(
    'base_currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quoteCurrencyMeta = const VerificationMeta(
    'quoteCurrency',
  );
  @override
  late final GeneratedColumn<String> quoteCurrency = GeneratedColumn<String>(
    'quote_currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Decimal?, String> officialRate =
      GeneratedColumn<String>(
        'official_rate',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Decimal?>($FxRatesCacheTable.$converterofficialRate);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal?, String> buyRate =
      GeneratedColumn<String>(
        'buy_rate',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Decimal?>($FxRatesCacheTable.$converterbuyRate);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal?, String> sellRate =
      GeneratedColumn<String>(
        'sell_rate',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Decimal?>($FxRatesCacheTable.$convertersellRate);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> lastUpdatedAt =
      GeneratedColumn<String>(
        'last_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($FxRatesCacheTable.$converterlastUpdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    source,
    baseCurrency,
    quoteCurrency,
    officialRate,
    buyRate,
    sellRate,
    lastUpdatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fx_rates_cache';
  @override
  VerificationContext validateIntegrity(
    Insertable<FxRatesCacheData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('base_currency')) {
      context.handle(
        _baseCurrencyMeta,
        baseCurrency.isAcceptableOrUnknown(
          data['base_currency']!,
          _baseCurrencyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_baseCurrencyMeta);
    }
    if (data.containsKey('quote_currency')) {
      context.handle(
        _quoteCurrencyMeta,
        quoteCurrency.isAcceptableOrUnknown(
          data['quote_currency']!,
          _quoteCurrencyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_quoteCurrencyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FxRatesCacheData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FxRatesCacheData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      source: $FxRatesCacheTable.$convertersource.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}source'],
        )!,
      ),
      baseCurrency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}base_currency'],
      )!,
      quoteCurrency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quote_currency'],
      )!,
      officialRate: $FxRatesCacheTable.$converterofficialRate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}official_rate'],
        ),
      ),
      buyRate: $FxRatesCacheTable.$converterbuyRate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}buy_rate'],
        ),
      ),
      sellRate: $FxRatesCacheTable.$convertersellRate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}sell_rate'],
        ),
      ),
      lastUpdatedAt: $FxRatesCacheTable.$converterlastUpdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}last_updated_at'],
        )!,
      ),
    );
  }

  @override
  $FxRatesCacheTable createAlias(String alias) {
    return $FxRatesCacheTable(attachedDatabase, alias);
  }

  static TypeConverter<FxRateSource, String> $convertersource =
      const FxRateSourceConverter();
  static TypeConverter<Decimal?, String?> $converterofficialRate =
      const NullableDecimalTextConverter();
  static TypeConverter<Decimal?, String?> $converterbuyRate =
      const NullableDecimalTextConverter();
  static TypeConverter<Decimal?, String?> $convertersellRate =
      const NullableDecimalTextConverter();
  static TypeConverter<DateTime, String> $converterlastUpdatedAt =
      const UtcDateTimeTextConverter();
}

class FxRatesCacheData extends DataClass
    implements Insertable<FxRatesCacheData> {
  final String id;
  final FxRateSource source;
  final String baseCurrency;
  final String quoteCurrency;
  final Decimal? officialRate;
  final Decimal? buyRate;
  final Decimal? sellRate;
  final DateTime lastUpdatedAt;
  const FxRatesCacheData({
    required this.id,
    required this.source,
    required this.baseCurrency,
    required this.quoteCurrency,
    this.officialRate,
    this.buyRate,
    this.sellRate,
    required this.lastUpdatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    {
      map['source'] = Variable<String>(
        $FxRatesCacheTable.$convertersource.toSql(source),
      );
    }
    map['base_currency'] = Variable<String>(baseCurrency);
    map['quote_currency'] = Variable<String>(quoteCurrency);
    if (!nullToAbsent || officialRate != null) {
      map['official_rate'] = Variable<String>(
        $FxRatesCacheTable.$converterofficialRate.toSql(officialRate),
      );
    }
    if (!nullToAbsent || buyRate != null) {
      map['buy_rate'] = Variable<String>(
        $FxRatesCacheTable.$converterbuyRate.toSql(buyRate),
      );
    }
    if (!nullToAbsent || sellRate != null) {
      map['sell_rate'] = Variable<String>(
        $FxRatesCacheTable.$convertersellRate.toSql(sellRate),
      );
    }
    {
      map['last_updated_at'] = Variable<String>(
        $FxRatesCacheTable.$converterlastUpdatedAt.toSql(lastUpdatedAt),
      );
    }
    return map;
  }

  FxRatesCacheCompanion toCompanion(bool nullToAbsent) {
    return FxRatesCacheCompanion(
      id: Value(id),
      source: Value(source),
      baseCurrency: Value(baseCurrency),
      quoteCurrency: Value(quoteCurrency),
      officialRate: officialRate == null && nullToAbsent
          ? const Value.absent()
          : Value(officialRate),
      buyRate: buyRate == null && nullToAbsent
          ? const Value.absent()
          : Value(buyRate),
      sellRate: sellRate == null && nullToAbsent
          ? const Value.absent()
          : Value(sellRate),
      lastUpdatedAt: Value(lastUpdatedAt),
    );
  }

  factory FxRatesCacheData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FxRatesCacheData(
      id: serializer.fromJson<String>(json['id']),
      source: serializer.fromJson<FxRateSource>(json['source']),
      baseCurrency: serializer.fromJson<String>(json['baseCurrency']),
      quoteCurrency: serializer.fromJson<String>(json['quoteCurrency']),
      officialRate: serializer.fromJson<Decimal?>(json['officialRate']),
      buyRate: serializer.fromJson<Decimal?>(json['buyRate']),
      sellRate: serializer.fromJson<Decimal?>(json['sellRate']),
      lastUpdatedAt: serializer.fromJson<DateTime>(json['lastUpdatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'source': serializer.toJson<FxRateSource>(source),
      'baseCurrency': serializer.toJson<String>(baseCurrency),
      'quoteCurrency': serializer.toJson<String>(quoteCurrency),
      'officialRate': serializer.toJson<Decimal?>(officialRate),
      'buyRate': serializer.toJson<Decimal?>(buyRate),
      'sellRate': serializer.toJson<Decimal?>(sellRate),
      'lastUpdatedAt': serializer.toJson<DateTime>(lastUpdatedAt),
    };
  }

  FxRatesCacheData copyWith({
    String? id,
    FxRateSource? source,
    String? baseCurrency,
    String? quoteCurrency,
    Value<Decimal?> officialRate = const Value.absent(),
    Value<Decimal?> buyRate = const Value.absent(),
    Value<Decimal?> sellRate = const Value.absent(),
    DateTime? lastUpdatedAt,
  }) => FxRatesCacheData(
    id: id ?? this.id,
    source: source ?? this.source,
    baseCurrency: baseCurrency ?? this.baseCurrency,
    quoteCurrency: quoteCurrency ?? this.quoteCurrency,
    officialRate: officialRate.present ? officialRate.value : this.officialRate,
    buyRate: buyRate.present ? buyRate.value : this.buyRate,
    sellRate: sellRate.present ? sellRate.value : this.sellRate,
    lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
  );
  FxRatesCacheData copyWithCompanion(FxRatesCacheCompanion data) {
    return FxRatesCacheData(
      id: data.id.present ? data.id.value : this.id,
      source: data.source.present ? data.source.value : this.source,
      baseCurrency: data.baseCurrency.present
          ? data.baseCurrency.value
          : this.baseCurrency,
      quoteCurrency: data.quoteCurrency.present
          ? data.quoteCurrency.value
          : this.quoteCurrency,
      officialRate: data.officialRate.present
          ? data.officialRate.value
          : this.officialRate,
      buyRate: data.buyRate.present ? data.buyRate.value : this.buyRate,
      sellRate: data.sellRate.present ? data.sellRate.value : this.sellRate,
      lastUpdatedAt: data.lastUpdatedAt.present
          ? data.lastUpdatedAt.value
          : this.lastUpdatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FxRatesCacheData(')
          ..write('id: $id, ')
          ..write('source: $source, ')
          ..write('baseCurrency: $baseCurrency, ')
          ..write('quoteCurrency: $quoteCurrency, ')
          ..write('officialRate: $officialRate, ')
          ..write('buyRate: $buyRate, ')
          ..write('sellRate: $sellRate, ')
          ..write('lastUpdatedAt: $lastUpdatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    source,
    baseCurrency,
    quoteCurrency,
    officialRate,
    buyRate,
    sellRate,
    lastUpdatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FxRatesCacheData &&
          other.id == this.id &&
          other.source == this.source &&
          other.baseCurrency == this.baseCurrency &&
          other.quoteCurrency == this.quoteCurrency &&
          other.officialRate == this.officialRate &&
          other.buyRate == this.buyRate &&
          other.sellRate == this.sellRate &&
          other.lastUpdatedAt == this.lastUpdatedAt);
}

class FxRatesCacheCompanion extends UpdateCompanion<FxRatesCacheData> {
  final Value<String> id;
  final Value<FxRateSource> source;
  final Value<String> baseCurrency;
  final Value<String> quoteCurrency;
  final Value<Decimal?> officialRate;
  final Value<Decimal?> buyRate;
  final Value<Decimal?> sellRate;
  final Value<DateTime> lastUpdatedAt;
  final Value<int> rowid;
  const FxRatesCacheCompanion({
    this.id = const Value.absent(),
    this.source = const Value.absent(),
    this.baseCurrency = const Value.absent(),
    this.quoteCurrency = const Value.absent(),
    this.officialRate = const Value.absent(),
    this.buyRate = const Value.absent(),
    this.sellRate = const Value.absent(),
    this.lastUpdatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FxRatesCacheCompanion.insert({
    required String id,
    required FxRateSource source,
    required String baseCurrency,
    required String quoteCurrency,
    this.officialRate = const Value.absent(),
    this.buyRate = const Value.absent(),
    this.sellRate = const Value.absent(),
    required DateTime lastUpdatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       source = Value(source),
       baseCurrency = Value(baseCurrency),
       quoteCurrency = Value(quoteCurrency),
       lastUpdatedAt = Value(lastUpdatedAt);
  static Insertable<FxRatesCacheData> custom({
    Expression<String>? id,
    Expression<String>? source,
    Expression<String>? baseCurrency,
    Expression<String>? quoteCurrency,
    Expression<String>? officialRate,
    Expression<String>? buyRate,
    Expression<String>? sellRate,
    Expression<String>? lastUpdatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (source != null) 'source': source,
      if (baseCurrency != null) 'base_currency': baseCurrency,
      if (quoteCurrency != null) 'quote_currency': quoteCurrency,
      if (officialRate != null) 'official_rate': officialRate,
      if (buyRate != null) 'buy_rate': buyRate,
      if (sellRate != null) 'sell_rate': sellRate,
      if (lastUpdatedAt != null) 'last_updated_at': lastUpdatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FxRatesCacheCompanion copyWith({
    Value<String>? id,
    Value<FxRateSource>? source,
    Value<String>? baseCurrency,
    Value<String>? quoteCurrency,
    Value<Decimal?>? officialRate,
    Value<Decimal?>? buyRate,
    Value<Decimal?>? sellRate,
    Value<DateTime>? lastUpdatedAt,
    Value<int>? rowid,
  }) {
    return FxRatesCacheCompanion(
      id: id ?? this.id,
      source: source ?? this.source,
      baseCurrency: baseCurrency ?? this.baseCurrency,
      quoteCurrency: quoteCurrency ?? this.quoteCurrency,
      officialRate: officialRate ?? this.officialRate,
      buyRate: buyRate ?? this.buyRate,
      sellRate: sellRate ?? this.sellRate,
      lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(
        $FxRatesCacheTable.$convertersource.toSql(source.value),
      );
    }
    if (baseCurrency.present) {
      map['base_currency'] = Variable<String>(baseCurrency.value);
    }
    if (quoteCurrency.present) {
      map['quote_currency'] = Variable<String>(quoteCurrency.value);
    }
    if (officialRate.present) {
      map['official_rate'] = Variable<String>(
        $FxRatesCacheTable.$converterofficialRate.toSql(officialRate.value),
      );
    }
    if (buyRate.present) {
      map['buy_rate'] = Variable<String>(
        $FxRatesCacheTable.$converterbuyRate.toSql(buyRate.value),
      );
    }
    if (sellRate.present) {
      map['sell_rate'] = Variable<String>(
        $FxRatesCacheTable.$convertersellRate.toSql(sellRate.value),
      );
    }
    if (lastUpdatedAt.present) {
      map['last_updated_at'] = Variable<String>(
        $FxRatesCacheTable.$converterlastUpdatedAt.toSql(lastUpdatedAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FxRatesCacheCompanion(')
          ..write('id: $id, ')
          ..write('source: $source, ')
          ..write('baseCurrency: $baseCurrency, ')
          ..write('quoteCurrency: $quoteCurrency, ')
          ..write('officialRate: $officialRate, ')
          ..write('buyRate: $buyRate, ')
          ..write('sellRate: $sellRate, ')
          ..write('lastUpdatedAt: $lastUpdatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DepoSecuritiesCacheTable extends DepoSecuritiesCache
    with TableInfo<$DepoSecuritiesCacheTable, DepoSecuritiesCacheData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DepoSecuritiesCacheTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _isinMeta = const VerificationMeta('isin');
  @override
  late final GeneratedColumn<String> isin = GeneratedColumn<String>(
    'isin',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isinSuffix6Meta = const VerificationMeta(
    'isinSuffix6',
  );
  @override
  late final GeneratedColumn<String> isinSuffix6 = GeneratedColumn<String>(
    'isin_suffix_6',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isinSuffix4Meta = const VerificationMeta(
    'isinSuffix4',
  );
  @override
  late final GeneratedColumn<String> isinSuffix4 = GeneratedColumn<String>(
    'isin_suffix_4',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _issuerNameMeta = const VerificationMeta(
    'issuerName',
  );
  @override
  late final GeneratedColumn<String> issuerName = GeneratedColumn<String>(
    'issuer_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> nominal =
      GeneratedColumn<String>(
        'nominal',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Decimal>($DepoSecuritiesCacheTable.$converternominal);
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> couponRate =
      GeneratedColumn<String>(
        'coupon_rate',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Decimal>($DepoSecuritiesCacheTable.$convertercouponRate);
  static const VerificationMeta _maturityDateMeta = const VerificationMeta(
    'maturityDate',
  );
  @override
  late final GeneratedColumn<String> maturityDate = GeneratedColumn<String>(
    'maturity_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _couponsJsonMeta = const VerificationMeta(
    'couponsJson',
  );
  @override
  late final GeneratedColumn<String> couponsJson = GeneratedColumn<String>(
    'coupons_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> lastUpdatedAt =
      GeneratedColumn<String>(
        'last_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>(
        $DepoSecuritiesCacheTable.$converterlastUpdatedAt,
      );
  @override
  List<GeneratedColumn> get $columns => [
    isin,
    isinSuffix6,
    isinSuffix4,
    issuerName,
    currencyCode,
    nominal,
    couponRate,
    maturityDate,
    couponsJson,
    lastUpdatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'depo_securities_cache';
  @override
  VerificationContext validateIntegrity(
    Insertable<DepoSecuritiesCacheData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('isin')) {
      context.handle(
        _isinMeta,
        isin.isAcceptableOrUnknown(data['isin']!, _isinMeta),
      );
    } else if (isInserting) {
      context.missing(_isinMeta);
    }
    if (data.containsKey('isin_suffix_6')) {
      context.handle(
        _isinSuffix6Meta,
        isinSuffix6.isAcceptableOrUnknown(
          data['isin_suffix_6']!,
          _isinSuffix6Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isinSuffix6Meta);
    }
    if (data.containsKey('isin_suffix_4')) {
      context.handle(
        _isinSuffix4Meta,
        isinSuffix4.isAcceptableOrUnknown(
          data['isin_suffix_4']!,
          _isinSuffix4Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isinSuffix4Meta);
    }
    if (data.containsKey('issuer_name')) {
      context.handle(
        _issuerNameMeta,
        issuerName.isAcceptableOrUnknown(data['issuer_name']!, _issuerNameMeta),
      );
    } else if (isInserting) {
      context.missing(_issuerNameMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('maturity_date')) {
      context.handle(
        _maturityDateMeta,
        maturityDate.isAcceptableOrUnknown(
          data['maturity_date']!,
          _maturityDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maturityDateMeta);
    }
    if (data.containsKey('coupons_json')) {
      context.handle(
        _couponsJsonMeta,
        couponsJson.isAcceptableOrUnknown(
          data['coupons_json']!,
          _couponsJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {isin};
  @override
  DepoSecuritiesCacheData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DepoSecuritiesCacheData(
      isin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}isin'],
      )!,
      isinSuffix6: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}isin_suffix_6'],
      )!,
      isinSuffix4: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}isin_suffix_4'],
      )!,
      issuerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}issuer_name'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      nominal: $DepoSecuritiesCacheTable.$converternominal.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}nominal'],
        )!,
      ),
      couponRate: $DepoSecuritiesCacheTable.$convertercouponRate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}coupon_rate'],
        )!,
      ),
      maturityDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}maturity_date'],
      )!,
      couponsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}coupons_json'],
      )!,
      lastUpdatedAt: $DepoSecuritiesCacheTable.$converterlastUpdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}last_updated_at'],
        )!,
      ),
    );
  }

  @override
  $DepoSecuritiesCacheTable createAlias(String alias) {
    return $DepoSecuritiesCacheTable(attachedDatabase, alias);
  }

  static TypeConverter<Decimal, String> $converternominal =
      const DecimalTextConverter();
  static TypeConverter<Decimal, String> $convertercouponRate =
      const DecimalTextConverter();
  static TypeConverter<DateTime, String> $converterlastUpdatedAt =
      const UtcDateTimeTextConverter();
}

class DepoSecuritiesCacheData extends DataClass
    implements Insertable<DepoSecuritiesCacheData> {
  final String isin;
  final String isinSuffix6;
  final String isinSuffix4;
  final String issuerName;
  final String currencyCode;
  final Decimal nominal;
  final Decimal couponRate;
  final String maturityDate;
  final String couponsJson;
  final DateTime lastUpdatedAt;
  const DepoSecuritiesCacheData({
    required this.isin,
    required this.isinSuffix6,
    required this.isinSuffix4,
    required this.issuerName,
    required this.currencyCode,
    required this.nominal,
    required this.couponRate,
    required this.maturityDate,
    required this.couponsJson,
    required this.lastUpdatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['isin'] = Variable<String>(isin);
    map['isin_suffix_6'] = Variable<String>(isinSuffix6);
    map['isin_suffix_4'] = Variable<String>(isinSuffix4);
    map['issuer_name'] = Variable<String>(issuerName);
    map['currency_code'] = Variable<String>(currencyCode);
    {
      map['nominal'] = Variable<String>(
        $DepoSecuritiesCacheTable.$converternominal.toSql(nominal),
      );
    }
    {
      map['coupon_rate'] = Variable<String>(
        $DepoSecuritiesCacheTable.$convertercouponRate.toSql(couponRate),
      );
    }
    map['maturity_date'] = Variable<String>(maturityDate);
    map['coupons_json'] = Variable<String>(couponsJson);
    {
      map['last_updated_at'] = Variable<String>(
        $DepoSecuritiesCacheTable.$converterlastUpdatedAt.toSql(lastUpdatedAt),
      );
    }
    return map;
  }

  DepoSecuritiesCacheCompanion toCompanion(bool nullToAbsent) {
    return DepoSecuritiesCacheCompanion(
      isin: Value(isin),
      isinSuffix6: Value(isinSuffix6),
      isinSuffix4: Value(isinSuffix4),
      issuerName: Value(issuerName),
      currencyCode: Value(currencyCode),
      nominal: Value(nominal),
      couponRate: Value(couponRate),
      maturityDate: Value(maturityDate),
      couponsJson: Value(couponsJson),
      lastUpdatedAt: Value(lastUpdatedAt),
    );
  }

  factory DepoSecuritiesCacheData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DepoSecuritiesCacheData(
      isin: serializer.fromJson<String>(json['isin']),
      isinSuffix6: serializer.fromJson<String>(json['isinSuffix6']),
      isinSuffix4: serializer.fromJson<String>(json['isinSuffix4']),
      issuerName: serializer.fromJson<String>(json['issuerName']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      nominal: serializer.fromJson<Decimal>(json['nominal']),
      couponRate: serializer.fromJson<Decimal>(json['couponRate']),
      maturityDate: serializer.fromJson<String>(json['maturityDate']),
      couponsJson: serializer.fromJson<String>(json['couponsJson']),
      lastUpdatedAt: serializer.fromJson<DateTime>(json['lastUpdatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'isin': serializer.toJson<String>(isin),
      'isinSuffix6': serializer.toJson<String>(isinSuffix6),
      'isinSuffix4': serializer.toJson<String>(isinSuffix4),
      'issuerName': serializer.toJson<String>(issuerName),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'nominal': serializer.toJson<Decimal>(nominal),
      'couponRate': serializer.toJson<Decimal>(couponRate),
      'maturityDate': serializer.toJson<String>(maturityDate),
      'couponsJson': serializer.toJson<String>(couponsJson),
      'lastUpdatedAt': serializer.toJson<DateTime>(lastUpdatedAt),
    };
  }

  DepoSecuritiesCacheData copyWith({
    String? isin,
    String? isinSuffix6,
    String? isinSuffix4,
    String? issuerName,
    String? currencyCode,
    Decimal? nominal,
    Decimal? couponRate,
    String? maturityDate,
    String? couponsJson,
    DateTime? lastUpdatedAt,
  }) => DepoSecuritiesCacheData(
    isin: isin ?? this.isin,
    isinSuffix6: isinSuffix6 ?? this.isinSuffix6,
    isinSuffix4: isinSuffix4 ?? this.isinSuffix4,
    issuerName: issuerName ?? this.issuerName,
    currencyCode: currencyCode ?? this.currencyCode,
    nominal: nominal ?? this.nominal,
    couponRate: couponRate ?? this.couponRate,
    maturityDate: maturityDate ?? this.maturityDate,
    couponsJson: couponsJson ?? this.couponsJson,
    lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
  );
  DepoSecuritiesCacheData copyWithCompanion(DepoSecuritiesCacheCompanion data) {
    return DepoSecuritiesCacheData(
      isin: data.isin.present ? data.isin.value : this.isin,
      isinSuffix6: data.isinSuffix6.present
          ? data.isinSuffix6.value
          : this.isinSuffix6,
      isinSuffix4: data.isinSuffix4.present
          ? data.isinSuffix4.value
          : this.isinSuffix4,
      issuerName: data.issuerName.present
          ? data.issuerName.value
          : this.issuerName,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      nominal: data.nominal.present ? data.nominal.value : this.nominal,
      couponRate: data.couponRate.present
          ? data.couponRate.value
          : this.couponRate,
      maturityDate: data.maturityDate.present
          ? data.maturityDate.value
          : this.maturityDate,
      couponsJson: data.couponsJson.present
          ? data.couponsJson.value
          : this.couponsJson,
      lastUpdatedAt: data.lastUpdatedAt.present
          ? data.lastUpdatedAt.value
          : this.lastUpdatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DepoSecuritiesCacheData(')
          ..write('isin: $isin, ')
          ..write('isinSuffix6: $isinSuffix6, ')
          ..write('isinSuffix4: $isinSuffix4, ')
          ..write('issuerName: $issuerName, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('nominal: $nominal, ')
          ..write('couponRate: $couponRate, ')
          ..write('maturityDate: $maturityDate, ')
          ..write('couponsJson: $couponsJson, ')
          ..write('lastUpdatedAt: $lastUpdatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    isin,
    isinSuffix6,
    isinSuffix4,
    issuerName,
    currencyCode,
    nominal,
    couponRate,
    maturityDate,
    couponsJson,
    lastUpdatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DepoSecuritiesCacheData &&
          other.isin == this.isin &&
          other.isinSuffix6 == this.isinSuffix6 &&
          other.isinSuffix4 == this.isinSuffix4 &&
          other.issuerName == this.issuerName &&
          other.currencyCode == this.currencyCode &&
          other.nominal == this.nominal &&
          other.couponRate == this.couponRate &&
          other.maturityDate == this.maturityDate &&
          other.couponsJson == this.couponsJson &&
          other.lastUpdatedAt == this.lastUpdatedAt);
}

class DepoSecuritiesCacheCompanion
    extends UpdateCompanion<DepoSecuritiesCacheData> {
  final Value<String> isin;
  final Value<String> isinSuffix6;
  final Value<String> isinSuffix4;
  final Value<String> issuerName;
  final Value<String> currencyCode;
  final Value<Decimal> nominal;
  final Value<Decimal> couponRate;
  final Value<String> maturityDate;
  final Value<String> couponsJson;
  final Value<DateTime> lastUpdatedAt;
  final Value<int> rowid;
  const DepoSecuritiesCacheCompanion({
    this.isin = const Value.absent(),
    this.isinSuffix6 = const Value.absent(),
    this.isinSuffix4 = const Value.absent(),
    this.issuerName = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.nominal = const Value.absent(),
    this.couponRate = const Value.absent(),
    this.maturityDate = const Value.absent(),
    this.couponsJson = const Value.absent(),
    this.lastUpdatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DepoSecuritiesCacheCompanion.insert({
    required String isin,
    required String isinSuffix6,
    required String isinSuffix4,
    required String issuerName,
    required String currencyCode,
    required Decimal nominal,
    required Decimal couponRate,
    required String maturityDate,
    this.couponsJson = const Value.absent(),
    required DateTime lastUpdatedAt,
    this.rowid = const Value.absent(),
  }) : isin = Value(isin),
       isinSuffix6 = Value(isinSuffix6),
       isinSuffix4 = Value(isinSuffix4),
       issuerName = Value(issuerName),
       currencyCode = Value(currencyCode),
       nominal = Value(nominal),
       couponRate = Value(couponRate),
       maturityDate = Value(maturityDate),
       lastUpdatedAt = Value(lastUpdatedAt);
  static Insertable<DepoSecuritiesCacheData> custom({
    Expression<String>? isin,
    Expression<String>? isinSuffix6,
    Expression<String>? isinSuffix4,
    Expression<String>? issuerName,
    Expression<String>? currencyCode,
    Expression<String>? nominal,
    Expression<String>? couponRate,
    Expression<String>? maturityDate,
    Expression<String>? couponsJson,
    Expression<String>? lastUpdatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (isin != null) 'isin': isin,
      if (isinSuffix6 != null) 'isin_suffix_6': isinSuffix6,
      if (isinSuffix4 != null) 'isin_suffix_4': isinSuffix4,
      if (issuerName != null) 'issuer_name': issuerName,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (nominal != null) 'nominal': nominal,
      if (couponRate != null) 'coupon_rate': couponRate,
      if (maturityDate != null) 'maturity_date': maturityDate,
      if (couponsJson != null) 'coupons_json': couponsJson,
      if (lastUpdatedAt != null) 'last_updated_at': lastUpdatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DepoSecuritiesCacheCompanion copyWith({
    Value<String>? isin,
    Value<String>? isinSuffix6,
    Value<String>? isinSuffix4,
    Value<String>? issuerName,
    Value<String>? currencyCode,
    Value<Decimal>? nominal,
    Value<Decimal>? couponRate,
    Value<String>? maturityDate,
    Value<String>? couponsJson,
    Value<DateTime>? lastUpdatedAt,
    Value<int>? rowid,
  }) {
    return DepoSecuritiesCacheCompanion(
      isin: isin ?? this.isin,
      isinSuffix6: isinSuffix6 ?? this.isinSuffix6,
      isinSuffix4: isinSuffix4 ?? this.isinSuffix4,
      issuerName: issuerName ?? this.issuerName,
      currencyCode: currencyCode ?? this.currencyCode,
      nominal: nominal ?? this.nominal,
      couponRate: couponRate ?? this.couponRate,
      maturityDate: maturityDate ?? this.maturityDate,
      couponsJson: couponsJson ?? this.couponsJson,
      lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (isin.present) {
      map['isin'] = Variable<String>(isin.value);
    }
    if (isinSuffix6.present) {
      map['isin_suffix_6'] = Variable<String>(isinSuffix6.value);
    }
    if (isinSuffix4.present) {
      map['isin_suffix_4'] = Variable<String>(isinSuffix4.value);
    }
    if (issuerName.present) {
      map['issuer_name'] = Variable<String>(issuerName.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (nominal.present) {
      map['nominal'] = Variable<String>(
        $DepoSecuritiesCacheTable.$converternominal.toSql(nominal.value),
      );
    }
    if (couponRate.present) {
      map['coupon_rate'] = Variable<String>(
        $DepoSecuritiesCacheTable.$convertercouponRate.toSql(couponRate.value),
      );
    }
    if (maturityDate.present) {
      map['maturity_date'] = Variable<String>(maturityDate.value);
    }
    if (couponsJson.present) {
      map['coupons_json'] = Variable<String>(couponsJson.value);
    }
    if (lastUpdatedAt.present) {
      map['last_updated_at'] = Variable<String>(
        $DepoSecuritiesCacheTable.$converterlastUpdatedAt.toSql(
          lastUpdatedAt.value,
        ),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DepoSecuritiesCacheCompanion(')
          ..write('isin: $isin, ')
          ..write('isinSuffix6: $isinSuffix6, ')
          ..write('isinSuffix4: $isinSuffix4, ')
          ..write('issuerName: $issuerName, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('nominal: $nominal, ')
          ..write('couponRate: $couponRate, ')
          ..write('maturityDate: $maturityDate, ')
          ..write('couponsJson: $couponsJson, ')
          ..write('lastUpdatedAt: $lastUpdatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MarketQuotesCacheTable extends MarketQuotesCache
    with TableInfo<$MarketQuotesCacheTable, MarketQuotesCacheData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MarketQuotesCacheTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _symbolKeyMeta = const VerificationMeta(
    'symbolKey',
  );
  @override
  late final GeneratedColumn<String> symbolKey = GeneratedColumn<String>(
    'symbol_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<InvestmentAssetType, String>
  assetType =
      GeneratedColumn<String>(
        'asset_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<InvestmentAssetType>(
        $MarketQuotesCacheTable.$converterassetType,
      );
  static const VerificationMeta _tickerMeta = const VerificationMeta('ticker');
  @override
  late final GeneratedColumn<String> ticker = GeneratedColumn<String>(
    'ticker',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quoteCurrencyMeta = const VerificationMeta(
    'quoteCurrency',
  );
  @override
  late final GeneratedColumn<String> quoteCurrency = GeneratedColumn<String>(
    'quote_currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Decimal, String> price =
      GeneratedColumn<String>(
        'price',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Decimal>($MarketQuotesCacheTable.$converterprice);
  static const VerificationMeta _providerMeta = const VerificationMeta(
    'provider',
  );
  @override
  late final GeneratedColumn<String> provider = GeneratedColumn<String>(
    'provider',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> lastUpdatedAt =
      GeneratedColumn<String>(
        'last_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>(
        $MarketQuotesCacheTable.$converterlastUpdatedAt,
      );
  @override
  List<GeneratedColumn> get $columns => [
    symbolKey,
    assetType,
    ticker,
    quoteCurrency,
    price,
    provider,
    lastUpdatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'market_quotes_cache';
  @override
  VerificationContext validateIntegrity(
    Insertable<MarketQuotesCacheData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('symbol_key')) {
      context.handle(
        _symbolKeyMeta,
        symbolKey.isAcceptableOrUnknown(data['symbol_key']!, _symbolKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_symbolKeyMeta);
    }
    if (data.containsKey('ticker')) {
      context.handle(
        _tickerMeta,
        ticker.isAcceptableOrUnknown(data['ticker']!, _tickerMeta),
      );
    } else if (isInserting) {
      context.missing(_tickerMeta);
    }
    if (data.containsKey('quote_currency')) {
      context.handle(
        _quoteCurrencyMeta,
        quoteCurrency.isAcceptableOrUnknown(
          data['quote_currency']!,
          _quoteCurrencyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_quoteCurrencyMeta);
    }
    if (data.containsKey('provider')) {
      context.handle(
        _providerMeta,
        provider.isAcceptableOrUnknown(data['provider']!, _providerMeta),
      );
    } else if (isInserting) {
      context.missing(_providerMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {symbolKey};
  @override
  MarketQuotesCacheData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MarketQuotesCacheData(
      symbolKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symbol_key'],
      )!,
      assetType: $MarketQuotesCacheTable.$converterassetType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}asset_type'],
        )!,
      ),
      ticker: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ticker'],
      )!,
      quoteCurrency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quote_currency'],
      )!,
      price: $MarketQuotesCacheTable.$converterprice.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}price'],
        )!,
      ),
      provider: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider'],
      )!,
      lastUpdatedAt: $MarketQuotesCacheTable.$converterlastUpdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}last_updated_at'],
        )!,
      ),
    );
  }

  @override
  $MarketQuotesCacheTable createAlias(String alias) {
    return $MarketQuotesCacheTable(attachedDatabase, alias);
  }

  static TypeConverter<InvestmentAssetType, String> $converterassetType =
      const InvestmentAssetTypeConverter();
  static TypeConverter<Decimal, String> $converterprice =
      const DecimalTextConverter();
  static TypeConverter<DateTime, String> $converterlastUpdatedAt =
      const UtcDateTimeTextConverter();
}

class MarketQuotesCacheData extends DataClass
    implements Insertable<MarketQuotesCacheData> {
  final String symbolKey;
  final InvestmentAssetType assetType;
  final String ticker;
  final String quoteCurrency;
  final Decimal price;
  final String provider;
  final DateTime lastUpdatedAt;
  const MarketQuotesCacheData({
    required this.symbolKey,
    required this.assetType,
    required this.ticker,
    required this.quoteCurrency,
    required this.price,
    required this.provider,
    required this.lastUpdatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['symbol_key'] = Variable<String>(symbolKey);
    {
      map['asset_type'] = Variable<String>(
        $MarketQuotesCacheTable.$converterassetType.toSql(assetType),
      );
    }
    map['ticker'] = Variable<String>(ticker);
    map['quote_currency'] = Variable<String>(quoteCurrency);
    {
      map['price'] = Variable<String>(
        $MarketQuotesCacheTable.$converterprice.toSql(price),
      );
    }
    map['provider'] = Variable<String>(provider);
    {
      map['last_updated_at'] = Variable<String>(
        $MarketQuotesCacheTable.$converterlastUpdatedAt.toSql(lastUpdatedAt),
      );
    }
    return map;
  }

  MarketQuotesCacheCompanion toCompanion(bool nullToAbsent) {
    return MarketQuotesCacheCompanion(
      symbolKey: Value(symbolKey),
      assetType: Value(assetType),
      ticker: Value(ticker),
      quoteCurrency: Value(quoteCurrency),
      price: Value(price),
      provider: Value(provider),
      lastUpdatedAt: Value(lastUpdatedAt),
    );
  }

  factory MarketQuotesCacheData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MarketQuotesCacheData(
      symbolKey: serializer.fromJson<String>(json['symbolKey']),
      assetType: serializer.fromJson<InvestmentAssetType>(json['assetType']),
      ticker: serializer.fromJson<String>(json['ticker']),
      quoteCurrency: serializer.fromJson<String>(json['quoteCurrency']),
      price: serializer.fromJson<Decimal>(json['price']),
      provider: serializer.fromJson<String>(json['provider']),
      lastUpdatedAt: serializer.fromJson<DateTime>(json['lastUpdatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'symbolKey': serializer.toJson<String>(symbolKey),
      'assetType': serializer.toJson<InvestmentAssetType>(assetType),
      'ticker': serializer.toJson<String>(ticker),
      'quoteCurrency': serializer.toJson<String>(quoteCurrency),
      'price': serializer.toJson<Decimal>(price),
      'provider': serializer.toJson<String>(provider),
      'lastUpdatedAt': serializer.toJson<DateTime>(lastUpdatedAt),
    };
  }

  MarketQuotesCacheData copyWith({
    String? symbolKey,
    InvestmentAssetType? assetType,
    String? ticker,
    String? quoteCurrency,
    Decimal? price,
    String? provider,
    DateTime? lastUpdatedAt,
  }) => MarketQuotesCacheData(
    symbolKey: symbolKey ?? this.symbolKey,
    assetType: assetType ?? this.assetType,
    ticker: ticker ?? this.ticker,
    quoteCurrency: quoteCurrency ?? this.quoteCurrency,
    price: price ?? this.price,
    provider: provider ?? this.provider,
    lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
  );
  MarketQuotesCacheData copyWithCompanion(MarketQuotesCacheCompanion data) {
    return MarketQuotesCacheData(
      symbolKey: data.symbolKey.present ? data.symbolKey.value : this.symbolKey,
      assetType: data.assetType.present ? data.assetType.value : this.assetType,
      ticker: data.ticker.present ? data.ticker.value : this.ticker,
      quoteCurrency: data.quoteCurrency.present
          ? data.quoteCurrency.value
          : this.quoteCurrency,
      price: data.price.present ? data.price.value : this.price,
      provider: data.provider.present ? data.provider.value : this.provider,
      lastUpdatedAt: data.lastUpdatedAt.present
          ? data.lastUpdatedAt.value
          : this.lastUpdatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MarketQuotesCacheData(')
          ..write('symbolKey: $symbolKey, ')
          ..write('assetType: $assetType, ')
          ..write('ticker: $ticker, ')
          ..write('quoteCurrency: $quoteCurrency, ')
          ..write('price: $price, ')
          ..write('provider: $provider, ')
          ..write('lastUpdatedAt: $lastUpdatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    symbolKey,
    assetType,
    ticker,
    quoteCurrency,
    price,
    provider,
    lastUpdatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MarketQuotesCacheData &&
          other.symbolKey == this.symbolKey &&
          other.assetType == this.assetType &&
          other.ticker == this.ticker &&
          other.quoteCurrency == this.quoteCurrency &&
          other.price == this.price &&
          other.provider == this.provider &&
          other.lastUpdatedAt == this.lastUpdatedAt);
}

class MarketQuotesCacheCompanion
    extends UpdateCompanion<MarketQuotesCacheData> {
  final Value<String> symbolKey;
  final Value<InvestmentAssetType> assetType;
  final Value<String> ticker;
  final Value<String> quoteCurrency;
  final Value<Decimal> price;
  final Value<String> provider;
  final Value<DateTime> lastUpdatedAt;
  final Value<int> rowid;
  const MarketQuotesCacheCompanion({
    this.symbolKey = const Value.absent(),
    this.assetType = const Value.absent(),
    this.ticker = const Value.absent(),
    this.quoteCurrency = const Value.absent(),
    this.price = const Value.absent(),
    this.provider = const Value.absent(),
    this.lastUpdatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MarketQuotesCacheCompanion.insert({
    required String symbolKey,
    required InvestmentAssetType assetType,
    required String ticker,
    required String quoteCurrency,
    required Decimal price,
    required String provider,
    required DateTime lastUpdatedAt,
    this.rowid = const Value.absent(),
  }) : symbolKey = Value(symbolKey),
       assetType = Value(assetType),
       ticker = Value(ticker),
       quoteCurrency = Value(quoteCurrency),
       price = Value(price),
       provider = Value(provider),
       lastUpdatedAt = Value(lastUpdatedAt);
  static Insertable<MarketQuotesCacheData> custom({
    Expression<String>? symbolKey,
    Expression<String>? assetType,
    Expression<String>? ticker,
    Expression<String>? quoteCurrency,
    Expression<String>? price,
    Expression<String>? provider,
    Expression<String>? lastUpdatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (symbolKey != null) 'symbol_key': symbolKey,
      if (assetType != null) 'asset_type': assetType,
      if (ticker != null) 'ticker': ticker,
      if (quoteCurrency != null) 'quote_currency': quoteCurrency,
      if (price != null) 'price': price,
      if (provider != null) 'provider': provider,
      if (lastUpdatedAt != null) 'last_updated_at': lastUpdatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MarketQuotesCacheCompanion copyWith({
    Value<String>? symbolKey,
    Value<InvestmentAssetType>? assetType,
    Value<String>? ticker,
    Value<String>? quoteCurrency,
    Value<Decimal>? price,
    Value<String>? provider,
    Value<DateTime>? lastUpdatedAt,
    Value<int>? rowid,
  }) {
    return MarketQuotesCacheCompanion(
      symbolKey: symbolKey ?? this.symbolKey,
      assetType: assetType ?? this.assetType,
      ticker: ticker ?? this.ticker,
      quoteCurrency: quoteCurrency ?? this.quoteCurrency,
      price: price ?? this.price,
      provider: provider ?? this.provider,
      lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (symbolKey.present) {
      map['symbol_key'] = Variable<String>(symbolKey.value);
    }
    if (assetType.present) {
      map['asset_type'] = Variable<String>(
        $MarketQuotesCacheTable.$converterassetType.toSql(assetType.value),
      );
    }
    if (ticker.present) {
      map['ticker'] = Variable<String>(ticker.value);
    }
    if (quoteCurrency.present) {
      map['quote_currency'] = Variable<String>(quoteCurrency.value);
    }
    if (price.present) {
      map['price'] = Variable<String>(
        $MarketQuotesCacheTable.$converterprice.toSql(price.value),
      );
    }
    if (provider.present) {
      map['provider'] = Variable<String>(provider.value);
    }
    if (lastUpdatedAt.present) {
      map['last_updated_at'] = Variable<String>(
        $MarketQuotesCacheTable.$converterlastUpdatedAt.toSql(
          lastUpdatedAt.value,
        ),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MarketQuotesCacheCompanion(')
          ..write('symbolKey: $symbolKey, ')
          ..write('assetType: $assetType, ')
          ..write('ticker: $ticker, ')
          ..write('quoteCurrency: $quoteCurrency, ')
          ..write('price: $price, ')
          ..write('provider: $provider, ')
          ..write('lastUpdatedAt: $lastUpdatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncMetadataTable extends SyncMetadata
    with TableInfo<$SyncMetadataTable, SyncMetadataData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncMetadataTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeDeviceIdMeta = const VerificationMeta(
    'activeDeviceId',
  );
  @override
  late final GeneratedColumn<String> activeDeviceId = GeneratedColumn<String>(
    'active_device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _driveFileIdMeta = const VerificationMeta(
    'driveFileId',
  );
  @override
  late final GeneratedColumn<String> driveFileId = GeneratedColumn<String>(
    'drive_file_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastEtagMeta = const VerificationMeta(
    'lastEtag',
  );
  @override
  late final GeneratedColumn<String> lastEtag = GeneratedColumn<String>(
    'last_etag',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastChecksumMeta = const VerificationMeta(
    'lastChecksum',
  );
  @override
  late final GeneratedColumn<String> lastChecksum = GeneratedColumn<String>(
    'last_checksum',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String> lastSyncedAt =
      GeneratedColumn<String>(
        'last_synced_at',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>($SyncMetadataTable.$converterlastSyncedAt);
  @override
  late final GeneratedColumnWithTypeConverter<SyncSessionStatus, String>
  sessionStatus =
      GeneratedColumn<String>(
        'session_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('unauthenticated'),
      ).withConverter<SyncSessionStatus>(
        $SyncMetadataTable.$convertersessionStatus,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    deviceId,
    activeDeviceId,
    driveFileId,
    lastEtag,
    lastChecksum,
    lastSyncedAt,
    sessionStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_metadata';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncMetadataData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('active_device_id')) {
      context.handle(
        _activeDeviceIdMeta,
        activeDeviceId.isAcceptableOrUnknown(
          data['active_device_id']!,
          _activeDeviceIdMeta,
        ),
      );
    }
    if (data.containsKey('drive_file_id')) {
      context.handle(
        _driveFileIdMeta,
        driveFileId.isAcceptableOrUnknown(
          data['drive_file_id']!,
          _driveFileIdMeta,
        ),
      );
    }
    if (data.containsKey('last_etag')) {
      context.handle(
        _lastEtagMeta,
        lastEtag.isAcceptableOrUnknown(data['last_etag']!, _lastEtagMeta),
      );
    }
    if (data.containsKey('last_checksum')) {
      context.handle(
        _lastChecksumMeta,
        lastChecksum.isAcceptableOrUnknown(
          data['last_checksum']!,
          _lastChecksumMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncMetadataData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncMetadataData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      activeDeviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}active_device_id'],
      ),
      driveFileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}drive_file_id'],
      ),
      lastEtag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_etag'],
      ),
      lastChecksum: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_checksum'],
      ),
      lastSyncedAt: $SyncMetadataTable.$converterlastSyncedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}last_synced_at'],
        ),
      ),
      sessionStatus: $SyncMetadataTable.$convertersessionStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}session_status'],
        )!,
      ),
    );
  }

  @override
  $SyncMetadataTable createAlias(String alias) {
    return $SyncMetadataTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime?, String?> $converterlastSyncedAt =
      const NullableUtcDateTimeTextConverter();
  static TypeConverter<SyncSessionStatus, String> $convertersessionStatus =
      const SyncSessionStatusConverter();
}

class SyncMetadataData extends DataClass
    implements Insertable<SyncMetadataData> {
  final String id;
  final String deviceId;
  final String? activeDeviceId;
  final String? driveFileId;
  final String? lastEtag;
  final String? lastChecksum;
  final DateTime? lastSyncedAt;
  final SyncSessionStatus sessionStatus;
  const SyncMetadataData({
    required this.id,
    required this.deviceId,
    this.activeDeviceId,
    this.driveFileId,
    this.lastEtag,
    this.lastChecksum,
    this.lastSyncedAt,
    required this.sessionStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['device_id'] = Variable<String>(deviceId);
    if (!nullToAbsent || activeDeviceId != null) {
      map['active_device_id'] = Variable<String>(activeDeviceId);
    }
    if (!nullToAbsent || driveFileId != null) {
      map['drive_file_id'] = Variable<String>(driveFileId);
    }
    if (!nullToAbsent || lastEtag != null) {
      map['last_etag'] = Variable<String>(lastEtag);
    }
    if (!nullToAbsent || lastChecksum != null) {
      map['last_checksum'] = Variable<String>(lastChecksum);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<String>(
        $SyncMetadataTable.$converterlastSyncedAt.toSql(lastSyncedAt),
      );
    }
    {
      map['session_status'] = Variable<String>(
        $SyncMetadataTable.$convertersessionStatus.toSql(sessionStatus),
      );
    }
    return map;
  }

  SyncMetadataCompanion toCompanion(bool nullToAbsent) {
    return SyncMetadataCompanion(
      id: Value(id),
      deviceId: Value(deviceId),
      activeDeviceId: activeDeviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(activeDeviceId),
      driveFileId: driveFileId == null && nullToAbsent
          ? const Value.absent()
          : Value(driveFileId),
      lastEtag: lastEtag == null && nullToAbsent
          ? const Value.absent()
          : Value(lastEtag),
      lastChecksum: lastChecksum == null && nullToAbsent
          ? const Value.absent()
          : Value(lastChecksum),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      sessionStatus: Value(sessionStatus),
    );
  }

  factory SyncMetadataData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncMetadataData(
      id: serializer.fromJson<String>(json['id']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      activeDeviceId: serializer.fromJson<String?>(json['activeDeviceId']),
      driveFileId: serializer.fromJson<String?>(json['driveFileId']),
      lastEtag: serializer.fromJson<String?>(json['lastEtag']),
      lastChecksum: serializer.fromJson<String?>(json['lastChecksum']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
      sessionStatus: serializer.fromJson<SyncSessionStatus>(
        json['sessionStatus'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'deviceId': serializer.toJson<String>(deviceId),
      'activeDeviceId': serializer.toJson<String?>(activeDeviceId),
      'driveFileId': serializer.toJson<String?>(driveFileId),
      'lastEtag': serializer.toJson<String?>(lastEtag),
      'lastChecksum': serializer.toJson<String?>(lastChecksum),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
      'sessionStatus': serializer.toJson<SyncSessionStatus>(sessionStatus),
    };
  }

  SyncMetadataData copyWith({
    String? id,
    String? deviceId,
    Value<String?> activeDeviceId = const Value.absent(),
    Value<String?> driveFileId = const Value.absent(),
    Value<String?> lastEtag = const Value.absent(),
    Value<String?> lastChecksum = const Value.absent(),
    Value<DateTime?> lastSyncedAt = const Value.absent(),
    SyncSessionStatus? sessionStatus,
  }) => SyncMetadataData(
    id: id ?? this.id,
    deviceId: deviceId ?? this.deviceId,
    activeDeviceId: activeDeviceId.present
        ? activeDeviceId.value
        : this.activeDeviceId,
    driveFileId: driveFileId.present ? driveFileId.value : this.driveFileId,
    lastEtag: lastEtag.present ? lastEtag.value : this.lastEtag,
    lastChecksum: lastChecksum.present ? lastChecksum.value : this.lastChecksum,
    lastSyncedAt: lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
    sessionStatus: sessionStatus ?? this.sessionStatus,
  );
  SyncMetadataData copyWithCompanion(SyncMetadataCompanion data) {
    return SyncMetadataData(
      id: data.id.present ? data.id.value : this.id,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      activeDeviceId: data.activeDeviceId.present
          ? data.activeDeviceId.value
          : this.activeDeviceId,
      driveFileId: data.driveFileId.present
          ? data.driveFileId.value
          : this.driveFileId,
      lastEtag: data.lastEtag.present ? data.lastEtag.value : this.lastEtag,
      lastChecksum: data.lastChecksum.present
          ? data.lastChecksum.value
          : this.lastChecksum,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      sessionStatus: data.sessionStatus.present
          ? data.sessionStatus.value
          : this.sessionStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncMetadataData(')
          ..write('id: $id, ')
          ..write('deviceId: $deviceId, ')
          ..write('activeDeviceId: $activeDeviceId, ')
          ..write('driveFileId: $driveFileId, ')
          ..write('lastEtag: $lastEtag, ')
          ..write('lastChecksum: $lastChecksum, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('sessionStatus: $sessionStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    deviceId,
    activeDeviceId,
    driveFileId,
    lastEtag,
    lastChecksum,
    lastSyncedAt,
    sessionStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncMetadataData &&
          other.id == this.id &&
          other.deviceId == this.deviceId &&
          other.activeDeviceId == this.activeDeviceId &&
          other.driveFileId == this.driveFileId &&
          other.lastEtag == this.lastEtag &&
          other.lastChecksum == this.lastChecksum &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.sessionStatus == this.sessionStatus);
}

class SyncMetadataCompanion extends UpdateCompanion<SyncMetadataData> {
  final Value<String> id;
  final Value<String> deviceId;
  final Value<String?> activeDeviceId;
  final Value<String?> driveFileId;
  final Value<String?> lastEtag;
  final Value<String?> lastChecksum;
  final Value<DateTime?> lastSyncedAt;
  final Value<SyncSessionStatus> sessionStatus;
  final Value<int> rowid;
  const SyncMetadataCompanion({
    this.id = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.activeDeviceId = const Value.absent(),
    this.driveFileId = const Value.absent(),
    this.lastEtag = const Value.absent(),
    this.lastChecksum = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.sessionStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncMetadataCompanion.insert({
    required String id,
    required String deviceId,
    this.activeDeviceId = const Value.absent(),
    this.driveFileId = const Value.absent(),
    this.lastEtag = const Value.absent(),
    this.lastChecksum = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.sessionStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       deviceId = Value(deviceId);
  static Insertable<SyncMetadataData> custom({
    Expression<String>? id,
    Expression<String>? deviceId,
    Expression<String>? activeDeviceId,
    Expression<String>? driveFileId,
    Expression<String>? lastEtag,
    Expression<String>? lastChecksum,
    Expression<String>? lastSyncedAt,
    Expression<String>? sessionStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deviceId != null) 'device_id': deviceId,
      if (activeDeviceId != null) 'active_device_id': activeDeviceId,
      if (driveFileId != null) 'drive_file_id': driveFileId,
      if (lastEtag != null) 'last_etag': lastEtag,
      if (lastChecksum != null) 'last_checksum': lastChecksum,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (sessionStatus != null) 'session_status': sessionStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncMetadataCompanion copyWith({
    Value<String>? id,
    Value<String>? deviceId,
    Value<String?>? activeDeviceId,
    Value<String?>? driveFileId,
    Value<String?>? lastEtag,
    Value<String?>? lastChecksum,
    Value<DateTime?>? lastSyncedAt,
    Value<SyncSessionStatus>? sessionStatus,
    Value<int>? rowid,
  }) {
    return SyncMetadataCompanion(
      id: id ?? this.id,
      deviceId: deviceId ?? this.deviceId,
      activeDeviceId: activeDeviceId ?? this.activeDeviceId,
      driveFileId: driveFileId ?? this.driveFileId,
      lastEtag: lastEtag ?? this.lastEtag,
      lastChecksum: lastChecksum ?? this.lastChecksum,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      sessionStatus: sessionStatus ?? this.sessionStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (activeDeviceId.present) {
      map['active_device_id'] = Variable<String>(activeDeviceId.value);
    }
    if (driveFileId.present) {
      map['drive_file_id'] = Variable<String>(driveFileId.value);
    }
    if (lastEtag.present) {
      map['last_etag'] = Variable<String>(lastEtag.value);
    }
    if (lastChecksum.present) {
      map['last_checksum'] = Variable<String>(lastChecksum.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<String>(
        $SyncMetadataTable.$converterlastSyncedAt.toSql(lastSyncedAt.value),
      );
    }
    if (sessionStatus.present) {
      map['session_status'] = Variable<String>(
        $SyncMetadataTable.$convertersessionStatus.toSql(sessionStatus.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncMetadataCompanion(')
          ..write('id: $id, ')
          ..write('deviceId: $deviceId, ')
          ..write('activeDeviceId: $activeDeviceId, ')
          ..write('driveFileId: $driveFileId, ')
          ..write('lastEtag: $lastEtag, ')
          ..write('lastChecksum: $lastChecksum, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('sessionStatus: $sessionStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AccountsTable accounts = $AccountsTable(this);
  late final $CashFlowEventsTable cashFlowEvents = $CashFlowEventsTable(this);
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $DepositsTable deposits = $DepositsTable(this);
  late final $LoansTable loans = $LoansTable(this);
  late final $OvdpPositionsTable ovdpPositions = $OvdpPositionsTable(this);
  late final $InvestmentPositionsTable investmentPositions =
      $InvestmentPositionsTable(this);
  late final $UserSettingsTable userSettings = $UserSettingsTable(this);
  late final $FxRatesCacheTable fxRatesCache = $FxRatesCacheTable(this);
  late final $DepoSecuritiesCacheTable depoSecuritiesCache =
      $DepoSecuritiesCacheTable(this);
  late final $MarketQuotesCacheTable marketQuotesCache =
      $MarketQuotesCacheTable(this);
  late final $SyncMetadataTable syncMetadata = $SyncMetadataTable(this);
  late final Index idxAccountsActiveSort = Index(
    'idx_accounts_active_sort',
    'CREATE INDEX idx_accounts_active_sort ON accounts (is_archived, sort_order)',
  );
  late final Index idxTransactionsRecent = Index(
    'idx_transactions_recent',
    'CREATE INDEX idx_transactions_recent ON transactions (occurred_at DESC, created_at DESC)',
  );
  late final Index idxTransactionsAccountDate = Index(
    'idx_transactions_account_date',
    'CREATE INDEX idx_transactions_account_date ON transactions (account_id, occurred_at DESC)',
  );
  late final Index idxTransactionsTransferGroup = Index(
    'idx_transactions_transfer_group',
    'CREATE INDEX idx_transactions_transfer_group ON transactions (transfer_group_id)',
  );
  late final Index idxDepositsStatus = Index(
    'idx_deposits_status',
    'CREATE INDEX idx_deposits_status ON deposits (status, end_date)',
  );
  late final Index idxLoansStatus = Index(
    'idx_loans_status',
    'CREATE INDEX idx_loans_status ON loans (status)',
  );
  late final Index idxOvdpIsin = Index(
    'idx_ovdp_isin',
    'CREATE INDEX idx_ovdp_isin ON ovdp_positions (isin)',
  );
  late final Index idxOvdpMaturity = Index(
    'idx_ovdp_maturity',
    'CREATE INDEX idx_ovdp_maturity ON ovdp_positions (maturity_date)',
  );
  late final Index idxInvestmentsTypeTicker = Index(
    'idx_investments_type_ticker',
    'CREATE INDEX idx_investments_type_ticker ON investment_positions (asset_type, ticker)',
  );
  late final Index idxCashFlowUpcoming = Index(
    'idx_cash_flow_upcoming',
    'CREATE INDEX idx_cash_flow_upcoming ON cash_flow_events (status, scheduled_date ASC)',
  );
  late final Index idxCashFlowSource = Index(
    'idx_cash_flow_source',
    'CREATE INDEX idx_cash_flow_source ON cash_flow_events (source_type, source_entity_id, status)',
  );
  late final Index idxFxRatesSource = Index(
    'idx_fx_rates_source',
    'CREATE INDEX idx_fx_rates_source ON fx_rates_cache (source, base_currency, quote_currency)',
  );
  late final Index idxDepoSuffix6 = Index(
    'idx_depo_suffix_6',
    'CREATE INDEX idx_depo_suffix_6 ON depo_securities_cache (isin_suffix_6)',
  );
  late final Index idxDepoSuffix4 = Index(
    'idx_depo_suffix_4',
    'CREATE INDEX idx_depo_suffix_4 ON depo_securities_cache (isin_suffix_4)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    accounts,
    cashFlowEvents,
    transactions,
    deposits,
    loans,
    ovdpPositions,
    investmentPositions,
    userSettings,
    fxRatesCache,
    depoSecuritiesCache,
    marketQuotesCache,
    syncMetadata,
    idxAccountsActiveSort,
    idxTransactionsRecent,
    idxTransactionsAccountDate,
    idxTransactionsTransferGroup,
    idxDepositsStatus,
    idxLoansStatus,
    idxOvdpIsin,
    idxOvdpMaturity,
    idxInvestmentsTypeTicker,
    idxCashFlowUpcoming,
    idxCashFlowSource,
    idxFxRatesSource,
    idxDepoSuffix6,
    idxDepoSuffix4,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accounts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('cash_flow_events', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accounts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('cash_flow_events', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accounts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('transactions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cash_flow_events',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('transactions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accounts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('deposits', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$AccountsTableCreateCompanionBuilder = AccountsCompanion Function({
  required String id,
  required String name,
  required AccountType accountType,
  required String currencyCode,
  Value<Decimal> balance,
  Value<bool> includeInNetWorth,
  Value<bool> isArchived,
  Value<int> sortOrder,
  Value<String?> cardLast4,
  Value<Decimal?> creditLimit,
  Value<int?> gracePeriodDays,
  Value<int?> reminderDaysBefore,
  Value<Decimal?> targetAmount,
  Value<String?> bankName,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$AccountsTableUpdateCompanionBuilder = AccountsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<AccountType> accountType,
  Value<String> currencyCode,
  Value<Decimal> balance,
  Value<bool> includeInNetWorth,
  Value<bool> isArchived,
  Value<int> sortOrder,
  Value<String?> cardLast4,
  Value<Decimal?> creditLimit,
  Value<int?> gracePeriodDays,
  Value<int?> reminderDaysBefore,
  Value<Decimal?> targetAmount,
  Value<String?> bankName,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$AccountsTableReferences
    extends BaseReferences<_$AppDatabase, $AccountsTable, Account> {
  $$AccountsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CashFlowEventsTable, List<CashFlowEvent>>
  _targetCashFlowEventsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.cashFlowEvents,
    aliasName: 'accounts__id__cash_flow_events__target_account_id',
  );

  $$CashFlowEventsTableProcessedTableManager get targetCashFlowEvents {
    final manager = $$CashFlowEventsTableTableManager($_db, $_db.cashFlowEvents)
        .filter(
          (f) => f.targetAccountId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _targetCashFlowEventsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CashFlowEventsTable, List<CashFlowEvent>>
  _actualCashFlowEventsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.cashFlowEvents,
    aliasName: 'accounts__id__cash_flow_events__actual_account_id',
  );

  $$CashFlowEventsTableProcessedTableManager get actualCashFlowEvents {
    final manager = $$CashFlowEventsTableTableManager($_db, $_db.cashFlowEvents)
        .filter(
          (f) => f.actualAccountId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _actualCashFlowEventsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TransactionsTable, List<Transaction>>
  _transactionsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: 'accounts__id__transactions__account_id',
  );

  $$TransactionsTableProcessedTableManager get transactions {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TransactionsTable, List<Transaction>>
  _counterpartyTransactionsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transactions,
        aliasName: 'accounts__id__transactions__counterparty_account_id',
      );

  $$TransactionsTableProcessedTableManager get counterpartyTransactions {
    final manager = $$TransactionsTableTableManager($_db, $_db.transactions)
        .filter(
          (f) =>
              f.counterpartyAccountId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _counterpartyTransactionsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DepositsTable, List<Deposit>> _depositsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.deposits,
    aliasName: 'accounts__id__deposits__target_account_id',
  );

  $$DepositsTableProcessedTableManager get depositsRefs {
    final manager = $$DepositsTableTableManager($_db, $_db.deposits).filter(
      (f) => f.targetAccountId.id.sqlEquals($_itemColumn<String>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_depositsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AccountsTableFilterComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<AccountType, AccountType, String>
  get accountType => $composableBuilder(
    column: $table.accountType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get balance =>
      $composableBuilder(
        column: $table.balance,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<bool> get includeInNetWorth => $composableBuilder(
    column: $table.includeInNetWorth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cardLast4 => $composableBuilder(
    column: $table.cardLast4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal?, Decimal, String> get creditLimit =>
      $composableBuilder(
        column: $table.creditLimit,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get gracePeriodDays => $composableBuilder(
    column: $table.gracePeriodDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderDaysBefore => $composableBuilder(
    column: $table.reminderDaysBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal?, Decimal, String> get targetAmount =>
      $composableBuilder(
        column: $table.targetAmount,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get bankName => $composableBuilder(
    column: $table.bankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  Expression<bool> targetCashFlowEvents(
    Expression<bool> Function($$CashFlowEventsTableFilterComposer f) f,
  ) {
    final $$CashFlowEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cashFlowEvents,
      getReferencedColumn: (t) => t.targetAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashFlowEventsTableFilterComposer(
            $db: $db,
            $table: $db.cashFlowEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> actualCashFlowEvents(
    Expression<bool> Function($$CashFlowEventsTableFilterComposer f) f,
  ) {
    final $$CashFlowEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cashFlowEvents,
      getReferencedColumn: (t) => t.actualAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashFlowEventsTableFilterComposer(
            $db: $db,
            $table: $db.cashFlowEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> transactions(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> counterpartyTransactions(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.counterpartyAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> depositsRefs(
    Expression<bool> Function($$DepositsTableFilterComposer f) f,
  ) {
    final $$DepositsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.deposits,
      getReferencedColumn: (t) => t.targetAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DepositsTableFilterComposer(
            $db: $db,
            $table: $db.deposits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AccountsTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountType => $composableBuilder(
    column: $table.accountType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get balance => $composableBuilder(
    column: $table.balance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get includeInNetWorth => $composableBuilder(
    column: $table.includeInNetWorth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cardLast4 => $composableBuilder(
    column: $table.cardLast4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creditLimit => $composableBuilder(
    column: $table.creditLimit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get gracePeriodDays => $composableBuilder(
    column: $table.gracePeriodDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderDaysBefore => $composableBuilder(
    column: $table.reminderDaysBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetAmount => $composableBuilder(
    column: $table.targetAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bankName => $composableBuilder(
    column: $table.bankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AccountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AccountType, String> get accountType =>
      $composableBuilder(
        column: $table.accountType,
        builder: (column) => column,
      );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Decimal, String> get balance =>
      $composableBuilder(column: $table.balance, builder: (column) => column);

  GeneratedColumn<bool> get includeInNetWorth => $composableBuilder(
    column: $table.includeInNetWorth,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get cardLast4 =>
      $composableBuilder(column: $table.cardLast4, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal?, String> get creditLimit =>
      $composableBuilder(
        column: $table.creditLimit,
        builder: (column) => column,
      );

  GeneratedColumn<int> get gracePeriodDays => $composableBuilder(
    column: $table.gracePeriodDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderDaysBefore => $composableBuilder(
    column: $table.reminderDaysBefore,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Decimal?, String> get targetAmount =>
      $composableBuilder(
        column: $table.targetAmount,
        builder: (column) => column,
      );

  GeneratedColumn<String> get bankName =>
      $composableBuilder(column: $table.bankName, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> targetCashFlowEvents<T extends Object>(
    Expression<T> Function($$CashFlowEventsTableAnnotationComposer a) f,
  ) {
    final $$CashFlowEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cashFlowEvents,
      getReferencedColumn: (t) => t.targetAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashFlowEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.cashFlowEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> actualCashFlowEvents<T extends Object>(
    Expression<T> Function($$CashFlowEventsTableAnnotationComposer a) f,
  ) {
    final $$CashFlowEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cashFlowEvents,
      getReferencedColumn: (t) => t.actualAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashFlowEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.cashFlowEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> transactions<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> counterpartyTransactions<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.counterpartyAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> depositsRefs<T extends Object>(
    Expression<T> Function($$DepositsTableAnnotationComposer a) f,
  ) {
    final $$DepositsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.deposits,
      getReferencedColumn: (t) => t.targetAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DepositsTableAnnotationComposer(
            $db: $db,
            $table: $db.deposits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AccountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AccountsTable,
          Account,
          $$AccountsTableFilterComposer,
          $$AccountsTableOrderingComposer,
          $$AccountsTableAnnotationComposer,
          $$AccountsTableCreateCompanionBuilder,
          $$AccountsTableUpdateCompanionBuilder,
          (Account, $$AccountsTableReferences),
          Account,
          PrefetchHooks Function({
            bool targetCashFlowEvents,
            bool actualCashFlowEvents,
            bool transactions,
            bool counterpartyTransactions,
            bool depositsRefs,
          })
        > {
  $$AccountsTableTableManager(_$AppDatabase db, $AccountsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<AccountType> accountType = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<Decimal> balance = const Value.absent(),
                Value<bool> includeInNetWorth = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String?> cardLast4 = const Value.absent(),
                Value<Decimal?> creditLimit = const Value.absent(),
                Value<int?> gracePeriodDays = const Value.absent(),
                Value<int?> reminderDaysBefore = const Value.absent(),
                Value<Decimal?> targetAmount = const Value.absent(),
                Value<String?> bankName = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AccountsCompanion(
                id: id,
                name: name,
                accountType: accountType,
                currencyCode: currencyCode,
                balance: balance,
                includeInNetWorth: includeInNetWorth,
                isArchived: isArchived,
                sortOrder: sortOrder,
                cardLast4: cardLast4,
                creditLimit: creditLimit,
                gracePeriodDays: gracePeriodDays,
                reminderDaysBefore: reminderDaysBefore,
                targetAmount: targetAmount,
                bankName: bankName,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required AccountType accountType,
                required String currencyCode,
                Value<Decimal> balance = const Value.absent(),
                Value<bool> includeInNetWorth = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String?> cardLast4 = const Value.absent(),
                Value<Decimal?> creditLimit = const Value.absent(),
                Value<int?> gracePeriodDays = const Value.absent(),
                Value<int?> reminderDaysBefore = const Value.absent(),
                Value<Decimal?> targetAmount = const Value.absent(),
                Value<String?> bankName = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AccountsCompanion.insert(
                id: id,
                name: name,
                accountType: accountType,
                currencyCode: currencyCode,
                balance: balance,
                includeInNetWorth: includeInNetWorth,
                isArchived: isArchived,
                sortOrder: sortOrder,
                cardLast4: cardLast4,
                creditLimit: creditLimit,
                gracePeriodDays: gracePeriodDays,
                reminderDaysBefore: reminderDaysBefore,
                targetAmount: targetAmount,
                bankName: bankName,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AccountsTable, Account>(table),
                  $$AccountsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                targetCashFlowEvents = false,
                actualCashFlowEvents = false,
                transactions = false,
                counterpartyTransactions = false,
                depositsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (targetCashFlowEvents) db.cashFlowEvents,
                    if (actualCashFlowEvents) db.cashFlowEvents,
                    if (transactions) db.transactions,
                    if (counterpartyTransactions) db.transactions,
                    if (depositsRefs) db.deposits,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (targetCashFlowEvents)
                        await $_getPrefetchedDataByColumns<
                          Account,
                          $AccountsTable,
                          CashFlowEvent,
                          $CashFlowEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._targetCashFlowEventsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).targetCashFlowEvents,
                          currentColumn: 'id',
                          referencedColumn: 'target_account_id',
                          typedResults: items,
                        ),
                      if (actualCashFlowEvents)
                        await $_getPrefetchedDataByColumns<
                          Account,
                          $AccountsTable,
                          CashFlowEvent,
                          $CashFlowEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._actualCashFlowEventsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).actualCashFlowEvents,
                          currentColumn: 'id',
                          referencedColumn: 'actual_account_id',
                          typedResults: items,
                        ),
                      if (transactions)
                        await $_getPrefetchedDataByColumns<
                          Account,
                          $AccountsTable,
                          Transaction,
                          $TransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._transactionsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).transactions,
                          currentColumn: 'id',
                          referencedColumn: 'account_id',
                          typedResults: items,
                        ),
                      if (counterpartyTransactions)
                        await $_getPrefetchedDataByColumns<
                          Account,
                          $AccountsTable,
                          Transaction,
                          $TransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._counterpartyTransactionsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).counterpartyTransactions,
                          currentColumn: 'id',
                          referencedColumn: 'counterparty_account_id',
                          typedResults: items,
                        ),
                      if (depositsRefs)
                        await $_getPrefetchedDataByColumns<
                          Account,
                          $AccountsTable,
                          Deposit,
                          $DepositsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._depositsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).depositsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'target_account_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$AccountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AccountsTable,
      Account,
      $$AccountsTableFilterComposer,
      $$AccountsTableOrderingComposer,
      $$AccountsTableAnnotationComposer,
      $$AccountsTableCreateCompanionBuilder,
      $$AccountsTableUpdateCompanionBuilder,
      (Account, $$AccountsTableReferences),
      Account,
      PrefetchHooks Function({
        bool targetCashFlowEvents,
        bool actualCashFlowEvents,
        bool transactions,
        bool counterpartyTransactions,
        bool depositsRefs,
      })
    >;
typedef $$CashFlowEventsTableCreateCompanionBuilder =
    CashFlowEventsCompanion Function({
      required String id,
      required String title,
      required CashFlowType type,
      required Decimal amount,
      required String currencyCode,
      required String scheduledDate,
      Value<CashFlowRecurrence> recurrence,
      Value<CashFlowStatus> status,
      Value<CashFlowSourceType> sourceType,
      Value<String?> sourceEntityId,
      Value<String?> targetAccountId,
      Value<Decimal?> referenceTaxAmount,
      Value<Decimal?> actualAmount,
      Value<String?> actualDate,
      Value<String?> actualAccountId,
      Value<String?> linkedTransactionId,
      Value<String?> note,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$CashFlowEventsTableUpdateCompanionBuilder =
    CashFlowEventsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<CashFlowType> type,
      Value<Decimal> amount,
      Value<String> currencyCode,
      Value<String> scheduledDate,
      Value<CashFlowRecurrence> recurrence,
      Value<CashFlowStatus> status,
      Value<CashFlowSourceType> sourceType,
      Value<String?> sourceEntityId,
      Value<String?> targetAccountId,
      Value<Decimal?> referenceTaxAmount,
      Value<Decimal?> actualAmount,
      Value<String?> actualDate,
      Value<String?> actualAccountId,
      Value<String?> linkedTransactionId,
      Value<String?> note,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$CashFlowEventsTableReferences
    extends BaseReferences<_$AppDatabase, $CashFlowEventsTable, CashFlowEvent> {
  $$CashFlowEventsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AccountsTable _targetAccountIdTable(_$AppDatabase db) => db.accounts
      .createAlias('cash_flow_events__target_account_id__accounts__id');

  $$AccountsTableProcessedTableManager? get targetAccountId {
    final $_column = $_itemColumn<String>('target_account_id');
    if ($_column == null) return null;
    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_targetAccountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AccountsTable _actualAccountIdTable(_$AppDatabase db) => db.accounts
      .createAlias('cash_flow_events__actual_account_id__accounts__id');

  $$AccountsTableProcessedTableManager? get actualAccountId {
    final $_column = $_itemColumn<String>('actual_account_id');
    if ($_column == null) return null;
    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_actualAccountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TransactionsTable, List<Transaction>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: 'cash_flow_events__id__transactions__cash_flow_event_id',
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager($_db, $_db.transactions)
        .filter(
          (f) => f.cashFlowEventId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CashFlowEventsTableFilterComposer
    extends Composer<_$AppDatabase, $CashFlowEventsTable> {
  $$CashFlowEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CashFlowType, CashFlowType, String> get type =>
      $composableBuilder(
        column: $table.type,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get amount =>
      $composableBuilder(
        column: $table.amount,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduledDate => $composableBuilder(
    column: $table.scheduledDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CashFlowRecurrence, CashFlowRecurrence, String>
  get recurrence => $composableBuilder(
    column: $table.recurrence,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<CashFlowStatus, CashFlowStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<CashFlowSourceType, CashFlowSourceType, String>
  get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get sourceEntityId => $composableBuilder(
    column: $table.sourceEntityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal?, Decimal, String>
  get referenceTaxAmount => $composableBuilder(
    column: $table.referenceTaxAmount,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal?, Decimal, String> get actualAmount =>
      $composableBuilder(
        column: $table.actualAmount,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get actualDate => $composableBuilder(
    column: $table.actualDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedTransactionId => $composableBuilder(
    column: $table.linkedTransactionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$AccountsTableFilterComposer get targetAccountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableFilterComposer get actualAccountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actualAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.cashFlowEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CashFlowEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $CashFlowEventsTable> {
  $$CashFlowEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduledDate => $composableBuilder(
    column: $table.scheduledDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recurrence => $composableBuilder(
    column: $table.recurrence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceEntityId => $composableBuilder(
    column: $table.sourceEntityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenceTaxAmount => $composableBuilder(
    column: $table.referenceTaxAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualAmount => $composableBuilder(
    column: $table.actualAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualDate => $composableBuilder(
    column: $table.actualDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedTransactionId => $composableBuilder(
    column: $table.linkedTransactionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get targetAccountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableOrderingComposer get actualAccountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actualAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CashFlowEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CashFlowEventsTable> {
  $$CashFlowEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CashFlowType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal, String> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scheduledDate => $composableBuilder(
    column: $table.scheduledDate,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<CashFlowRecurrence, String> get recurrence =>
      $composableBuilder(
        column: $table.recurrence,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<CashFlowStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CashFlowSourceType, String> get sourceType =>
      $composableBuilder(
        column: $table.sourceType,
        builder: (column) => column,
      );

  GeneratedColumn<String> get sourceEntityId => $composableBuilder(
    column: $table.sourceEntityId,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Decimal?, String> get referenceTaxAmount =>
      $composableBuilder(
        column: $table.referenceTaxAmount,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<Decimal?, String> get actualAmount =>
      $composableBuilder(
        column: $table.actualAmount,
        builder: (column) => column,
      );

  GeneratedColumn<String> get actualDate => $composableBuilder(
    column: $table.actualDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linkedTransactionId => $composableBuilder(
    column: $table.linkedTransactionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$AccountsTableAnnotationComposer get targetAccountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableAnnotationComposer get actualAccountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actualAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.cashFlowEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CashFlowEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CashFlowEventsTable,
          CashFlowEvent,
          $$CashFlowEventsTableFilterComposer,
          $$CashFlowEventsTableOrderingComposer,
          $$CashFlowEventsTableAnnotationComposer,
          $$CashFlowEventsTableCreateCompanionBuilder,
          $$CashFlowEventsTableUpdateCompanionBuilder,
          (CashFlowEvent, $$CashFlowEventsTableReferences),
          CashFlowEvent,
          PrefetchHooks Function({
            bool targetAccountId,
            bool actualAccountId,
            bool transactionsRefs,
          })
        > {
  $$CashFlowEventsTableTableManager(
    _$AppDatabase db,
    $CashFlowEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CashFlowEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CashFlowEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CashFlowEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<CashFlowType> type = const Value.absent(),
                Value<Decimal> amount = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String> scheduledDate = const Value.absent(),
                Value<CashFlowRecurrence> recurrence = const Value.absent(),
                Value<CashFlowStatus> status = const Value.absent(),
                Value<CashFlowSourceType> sourceType = const Value.absent(),
                Value<String?> sourceEntityId = const Value.absent(),
                Value<String?> targetAccountId = const Value.absent(),
                Value<Decimal?> referenceTaxAmount = const Value.absent(),
                Value<Decimal?> actualAmount = const Value.absent(),
                Value<String?> actualDate = const Value.absent(),
                Value<String?> actualAccountId = const Value.absent(),
                Value<String?> linkedTransactionId = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CashFlowEventsCompanion(
                id: id,
                title: title,
                type: type,
                amount: amount,
                currencyCode: currencyCode,
                scheduledDate: scheduledDate,
                recurrence: recurrence,
                status: status,
                sourceType: sourceType,
                sourceEntityId: sourceEntityId,
                targetAccountId: targetAccountId,
                referenceTaxAmount: referenceTaxAmount,
                actualAmount: actualAmount,
                actualDate: actualDate,
                actualAccountId: actualAccountId,
                linkedTransactionId: linkedTransactionId,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required CashFlowType type,
                required Decimal amount,
                required String currencyCode,
                required String scheduledDate,
                Value<CashFlowRecurrence> recurrence = const Value.absent(),
                Value<CashFlowStatus> status = const Value.absent(),
                Value<CashFlowSourceType> sourceType = const Value.absent(),
                Value<String?> sourceEntityId = const Value.absent(),
                Value<String?> targetAccountId = const Value.absent(),
                Value<Decimal?> referenceTaxAmount = const Value.absent(),
                Value<Decimal?> actualAmount = const Value.absent(),
                Value<String?> actualDate = const Value.absent(),
                Value<String?> actualAccountId = const Value.absent(),
                Value<String?> linkedTransactionId = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => CashFlowEventsCompanion.insert(
                id: id,
                title: title,
                type: type,
                amount: amount,
                currencyCode: currencyCode,
                scheduledDate: scheduledDate,
                recurrence: recurrence,
                status: status,
                sourceType: sourceType,
                sourceEntityId: sourceEntityId,
                targetAccountId: targetAccountId,
                referenceTaxAmount: referenceTaxAmount,
                actualAmount: actualAmount,
                actualDate: actualDate,
                actualAccountId: actualAccountId,
                linkedTransactionId: linkedTransactionId,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CashFlowEventsTable, CashFlowEvent>(table),
                  $$CashFlowEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                targetAccountId = false,
                actualAccountId = false,
                transactionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transactionsRefs) db.transactions,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (targetAccountId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.targetAccountId,
                            referencedTable: $$CashFlowEventsTableReferences
                                ._targetAccountIdTable(db),
                            referencedColumn: $$CashFlowEventsTableReferences
                                ._targetAccountIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (actualAccountId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.actualAccountId,
                            referencedTable: $$CashFlowEventsTableReferences
                                ._actualAccountIdTable(db),
                            referencedColumn: $$CashFlowEventsTableReferences
                                ._actualAccountIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          CashFlowEvent,
                          $CashFlowEventsTable,
                          Transaction,
                          $TransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CashFlowEventsTableReferences
                              ._transactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CashFlowEventsTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cash_flow_event_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CashFlowEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CashFlowEventsTable,
      CashFlowEvent,
      $$CashFlowEventsTableFilterComposer,
      $$CashFlowEventsTableOrderingComposer,
      $$CashFlowEventsTableAnnotationComposer,
      $$CashFlowEventsTableCreateCompanionBuilder,
      $$CashFlowEventsTableUpdateCompanionBuilder,
      (CashFlowEvent, $$CashFlowEventsTableReferences),
      CashFlowEvent,
      PrefetchHooks Function({
        bool targetAccountId,
        bool actualAccountId,
        bool transactionsRefs,
      })
    >;
typedef $$TransactionsTableCreateCompanionBuilder =
    TransactionsCompanion Function({
      required String id,
      required String accountId,
      required TransactionType type,
      required Decimal amount,
      required Decimal signedDelta,
      required String currencyCode,
      required Decimal fxRateSnapshot,
      required String baseCurrencyCode,
      Value<String?> categoryKey,
      Value<String?> transferGroupId,
      Value<String?> linkedTransactionId,
      Value<String?> counterpartyAccountId,
      Value<Decimal?> feeAmount,
      Value<String?> cashFlowEventId,
      Value<String?> note,
      required DateTime occurredAt,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$TransactionsTableUpdateCompanionBuilder =
    TransactionsCompanion Function({
      Value<String> id,
      Value<String> accountId,
      Value<TransactionType> type,
      Value<Decimal> amount,
      Value<Decimal> signedDelta,
      Value<String> currencyCode,
      Value<Decimal> fxRateSnapshot,
      Value<String> baseCurrencyCode,
      Value<String?> categoryKey,
      Value<String?> transferGroupId,
      Value<String?> linkedTransactionId,
      Value<String?> counterpartyAccountId,
      Value<Decimal?> feeAmount,
      Value<String?> cashFlowEventId,
      Value<String?> note,
      Value<DateTime> occurredAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$TransactionsTableReferences
    extends BaseReferences<_$AppDatabase, $TransactionsTable, Transaction> {
  $$TransactionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AccountsTable _accountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias('transactions__account_id__accounts__id');

  $$AccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<String>('account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AccountsTable _counterpartyAccountIdTable(_$AppDatabase db) => db
      .accounts
      .createAlias('transactions__counterparty_account_id__accounts__id');

  $$AccountsTableProcessedTableManager? get counterpartyAccountId {
    final $_column = $_itemColumn<String>('counterparty_account_id');
    if ($_column == null) return null;
    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _counterpartyAccountIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CashFlowEventsTable _cashFlowEventIdTable(_$AppDatabase db) => db
      .cashFlowEvents
      .createAlias('transactions__cash_flow_event_id__cash_flow_events__id');

  $$CashFlowEventsTableProcessedTableManager? get cashFlowEventId {
    final $_column = $_itemColumn<String>('cash_flow_event_id');
    if ($_column == null) return null;
    final manager = $$CashFlowEventsTableTableManager(
      $_db,
      $_db.cashFlowEvents,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cashFlowEventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TransactionType, TransactionType, String>
  get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get amount =>
      $composableBuilder(
        column: $table.amount,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get signedDelta =>
      $composableBuilder(
        column: $table.signedDelta,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get fxRateSnapshot =>
      $composableBuilder(
        column: $table.fxRateSnapshot,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get baseCurrencyCode => $composableBuilder(
    column: $table.baseCurrencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryKey => $composableBuilder(
    column: $table.categoryKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transferGroupId => $composableBuilder(
    column: $table.transferGroupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedTransactionId => $composableBuilder(
    column: $table.linkedTransactionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal?, Decimal, String> get feeAmount =>
      $composableBuilder(
        column: $table.feeAmount,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get occurredAt =>
      $composableBuilder(
        column: $table.occurredAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableFilterComposer get counterpartyAccountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.counterpartyAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CashFlowEventsTableFilterComposer get cashFlowEventId {
    final $$CashFlowEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cashFlowEventId,
      referencedTable: $db.cashFlowEvents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashFlowEventsTableFilterComposer(
            $db: $db,
            $table: $db.cashFlowEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get signedDelta => $composableBuilder(
    column: $table.signedDelta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fxRateSnapshot => $composableBuilder(
    column: $table.fxRateSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get baseCurrencyCode => $composableBuilder(
    column: $table.baseCurrencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryKey => $composableBuilder(
    column: $table.categoryKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transferGroupId => $composableBuilder(
    column: $table.transferGroupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedTransactionId => $composableBuilder(
    column: $table.linkedTransactionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get feeAmount => $composableBuilder(
    column: $table.feeAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableOrderingComposer get counterpartyAccountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.counterpartyAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CashFlowEventsTableOrderingComposer get cashFlowEventId {
    final $$CashFlowEventsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cashFlowEventId,
      referencedTable: $db.cashFlowEvents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashFlowEventsTableOrderingComposer(
            $db: $db,
            $table: $db.cashFlowEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TransactionType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal, String> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal, String> get signedDelta =>
      $composableBuilder(
        column: $table.signedDelta,
        builder: (column) => column,
      );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Decimal, String> get fxRateSnapshot =>
      $composableBuilder(
        column: $table.fxRateSnapshot,
        builder: (column) => column,
      );

  GeneratedColumn<String> get baseCurrencyCode => $composableBuilder(
    column: $table.baseCurrencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get categoryKey => $composableBuilder(
    column: $table.categoryKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transferGroupId => $composableBuilder(
    column: $table.transferGroupId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linkedTransactionId => $composableBuilder(
    column: $table.linkedTransactionId,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Decimal?, String> get feeAmount =>
      $composableBuilder(column: $table.feeAmount, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get occurredAt =>
      $composableBuilder(
        column: $table.occurredAt,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableAnnotationComposer get counterpartyAccountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.counterpartyAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CashFlowEventsTableAnnotationComposer get cashFlowEventId {
    final $$CashFlowEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cashFlowEventId,
      referencedTable: $db.cashFlowEvents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashFlowEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.cashFlowEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionsTable,
          Transaction,
          $$TransactionsTableFilterComposer,
          $$TransactionsTableOrderingComposer,
          $$TransactionsTableAnnotationComposer,
          $$TransactionsTableCreateCompanionBuilder,
          $$TransactionsTableUpdateCompanionBuilder,
          (Transaction, $$TransactionsTableReferences),
          Transaction,
          PrefetchHooks Function({
            bool accountId,
            bool counterpartyAccountId,
            bool cashFlowEventId,
          })
        > {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> accountId = const Value.absent(),
                Value<TransactionType> type = const Value.absent(),
                Value<Decimal> amount = const Value.absent(),
                Value<Decimal> signedDelta = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<Decimal> fxRateSnapshot = const Value.absent(),
                Value<String> baseCurrencyCode = const Value.absent(),
                Value<String?> categoryKey = const Value.absent(),
                Value<String?> transferGroupId = const Value.absent(),
                Value<String?> linkedTransactionId = const Value.absent(),
                Value<String?> counterpartyAccountId = const Value.absent(),
                Value<Decimal?> feeAmount = const Value.absent(),
                Value<String?> cashFlowEventId = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransactionsCompanion(
                id: id,
                accountId: accountId,
                type: type,
                amount: amount,
                signedDelta: signedDelta,
                currencyCode: currencyCode,
                fxRateSnapshot: fxRateSnapshot,
                baseCurrencyCode: baseCurrencyCode,
                categoryKey: categoryKey,
                transferGroupId: transferGroupId,
                linkedTransactionId: linkedTransactionId,
                counterpartyAccountId: counterpartyAccountId,
                feeAmount: feeAmount,
                cashFlowEventId: cashFlowEventId,
                note: note,
                occurredAt: occurredAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String accountId,
                required TransactionType type,
                required Decimal amount,
                required Decimal signedDelta,
                required String currencyCode,
                required Decimal fxRateSnapshot,
                required String baseCurrencyCode,
                Value<String?> categoryKey = const Value.absent(),
                Value<String?> transferGroupId = const Value.absent(),
                Value<String?> linkedTransactionId = const Value.absent(),
                Value<String?> counterpartyAccountId = const Value.absent(),
                Value<Decimal?> feeAmount = const Value.absent(),
                Value<String?> cashFlowEventId = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required DateTime occurredAt,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => TransactionsCompanion.insert(
                id: id,
                accountId: accountId,
                type: type,
                amount: amount,
                signedDelta: signedDelta,
                currencyCode: currencyCode,
                fxRateSnapshot: fxRateSnapshot,
                baseCurrencyCode: baseCurrencyCode,
                categoryKey: categoryKey,
                transferGroupId: transferGroupId,
                linkedTransactionId: linkedTransactionId,
                counterpartyAccountId: counterpartyAccountId,
                feeAmount: feeAmount,
                cashFlowEventId: cashFlowEventId,
                note: note,
                occurredAt: occurredAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TransactionsTable, Transaction>(table),
                  $$TransactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                accountId = false,
                counterpartyAccountId = false,
                cashFlowEventId = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (accountId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.accountId,
                            referencedTable: $$TransactionsTableReferences
                                ._accountIdTable(db),
                            referencedColumn: $$TransactionsTableReferences
                                ._accountIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (counterpartyAccountId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.counterpartyAccountId,
                            referencedTable: $$TransactionsTableReferences
                                ._counterpartyAccountIdTable(db),
                            referencedColumn: $$TransactionsTableReferences
                                ._counterpartyAccountIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (cashFlowEventId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.cashFlowEventId,
                            referencedTable: $$TransactionsTableReferences
                                ._cashFlowEventIdTable(db),
                            referencedColumn: $$TransactionsTableReferences
                                ._cashFlowEventIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$TransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionsTable,
      Transaction,
      $$TransactionsTableFilterComposer,
      $$TransactionsTableOrderingComposer,
      $$TransactionsTableAnnotationComposer,
      $$TransactionsTableCreateCompanionBuilder,
      $$TransactionsTableUpdateCompanionBuilder,
      (Transaction, $$TransactionsTableReferences),
      Transaction,
      PrefetchHooks Function({
        bool accountId,
        bool counterpartyAccountId,
        bool cashFlowEventId,
      })
    >;
typedef $$DepositsTableCreateCompanionBuilder = DepositsCompanion Function({
  required String id,
  required String name,
  required Decimal principalAmount,
  required String currencyCode,
  required Decimal annualRate,
  required String startDate,
  required String endDate,
  required DepositPayoutType payoutType,
  Value<DepositTaxMode> taxMode,
  Value<Decimal> taxRate,
  Value<ContractStatus> status,
  Value<String?> targetAccountId,
  Value<String?> closedAt,
  Value<bool> includeInNetWorth,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$DepositsTableUpdateCompanionBuilder = DepositsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<Decimal> principalAmount,
  Value<String> currencyCode,
  Value<Decimal> annualRate,
  Value<String> startDate,
  Value<String> endDate,
  Value<DepositPayoutType> payoutType,
  Value<DepositTaxMode> taxMode,
  Value<Decimal> taxRate,
  Value<ContractStatus> status,
  Value<String?> targetAccountId,
  Value<String?> closedAt,
  Value<bool> includeInNetWorth,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$DepositsTableReferences
    extends BaseReferences<_$AppDatabase, $DepositsTable, Deposit> {
  $$DepositsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AccountsTable _targetAccountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias('deposits__target_account_id__accounts__id');

  $$AccountsTableProcessedTableManager? get targetAccountId {
    final $_column = $_itemColumn<String>('target_account_id');
    if ($_column == null) return null;
    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_targetAccountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DepositsTableFilterComposer
    extends Composer<_$AppDatabase, $DepositsTable> {
  $$DepositsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal, Decimal, String>
  get principalAmount => $composableBuilder(
    column: $table.principalAmount,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get annualRate =>
      $composableBuilder(
        column: $table.annualRate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DepositPayoutType, DepositPayoutType, String>
  get payoutType => $composableBuilder(
    column: $table.payoutType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<DepositTaxMode, DepositTaxMode, String>
  get taxMode => $composableBuilder(
    column: $table.taxMode,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get taxRate =>
      $composableBuilder(
        column: $table.taxRate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<ContractStatus, ContractStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get closedAt => $composableBuilder(
    column: $table.closedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get includeInNetWorth => $composableBuilder(
    column: $table.includeInNetWorth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$AccountsTableFilterComposer get targetAccountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DepositsTableOrderingComposer
    extends Composer<_$AppDatabase, $DepositsTable> {
  $$DepositsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get principalAmount => $composableBuilder(
    column: $table.principalAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get annualRate => $composableBuilder(
    column: $table.annualRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payoutType => $composableBuilder(
    column: $table.payoutType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taxMode => $composableBuilder(
    column: $table.taxMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taxRate => $composableBuilder(
    column: $table.taxRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get closedAt => $composableBuilder(
    column: $table.closedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get includeInNetWorth => $composableBuilder(
    column: $table.includeInNetWorth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get targetAccountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DepositsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DepositsTable> {
  $$DepositsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal, String> get principalAmount =>
      $composableBuilder(
        column: $table.principalAmount,
        builder: (column) => column,
      );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Decimal, String> get annualRate =>
      $composableBuilder(
        column: $table.annualRate,
        builder: (column) => column,
      );

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DepositPayoutType, String> get payoutType =>
      $composableBuilder(
        column: $table.payoutType,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<DepositTaxMode, String> get taxMode =>
      $composableBuilder(column: $table.taxMode, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal, String> get taxRate =>
      $composableBuilder(column: $table.taxRate, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ContractStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get closedAt =>
      $composableBuilder(column: $table.closedAt, builder: (column) => column);

  GeneratedColumn<bool> get includeInNetWorth => $composableBuilder(
    column: $table.includeInNetWorth,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$AccountsTableAnnotationComposer get targetAccountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DepositsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DepositsTable,
          Deposit,
          $$DepositsTableFilterComposer,
          $$DepositsTableOrderingComposer,
          $$DepositsTableAnnotationComposer,
          $$DepositsTableCreateCompanionBuilder,
          $$DepositsTableUpdateCompanionBuilder,
          (Deposit, $$DepositsTableReferences),
          Deposit,
          PrefetchHooks Function({bool targetAccountId})
        > {
  $$DepositsTableTableManager(_$AppDatabase db, $DepositsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DepositsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DepositsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DepositsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<Decimal> principalAmount = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<Decimal> annualRate = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String> endDate = const Value.absent(),
                Value<DepositPayoutType> payoutType = const Value.absent(),
                Value<DepositTaxMode> taxMode = const Value.absent(),
                Value<Decimal> taxRate = const Value.absent(),
                Value<ContractStatus> status = const Value.absent(),
                Value<String?> targetAccountId = const Value.absent(),
                Value<String?> closedAt = const Value.absent(),
                Value<bool> includeInNetWorth = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DepositsCompanion(
                id: id,
                name: name,
                principalAmount: principalAmount,
                currencyCode: currencyCode,
                annualRate: annualRate,
                startDate: startDate,
                endDate: endDate,
                payoutType: payoutType,
                taxMode: taxMode,
                taxRate: taxRate,
                status: status,
                targetAccountId: targetAccountId,
                closedAt: closedAt,
                includeInNetWorth: includeInNetWorth,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required Decimal principalAmount,
                required String currencyCode,
                required Decimal annualRate,
                required String startDate,
                required String endDate,
                required DepositPayoutType payoutType,
                Value<DepositTaxMode> taxMode = const Value.absent(),
                Value<Decimal> taxRate = const Value.absent(),
                Value<ContractStatus> status = const Value.absent(),
                Value<String?> targetAccountId = const Value.absent(),
                Value<String?> closedAt = const Value.absent(),
                Value<bool> includeInNetWorth = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => DepositsCompanion.insert(
                id: id,
                name: name,
                principalAmount: principalAmount,
                currencyCode: currencyCode,
                annualRate: annualRate,
                startDate: startDate,
                endDate: endDate,
                payoutType: payoutType,
                taxMode: taxMode,
                taxRate: taxRate,
                status: status,
                targetAccountId: targetAccountId,
                closedAt: closedAt,
                includeInNetWorth: includeInNetWorth,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DepositsTable, Deposit>(table),
                  $$DepositsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({targetAccountId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (targetAccountId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.targetAccountId,
                        referencedTable: $$DepositsTableReferences
                            ._targetAccountIdTable(db),
                        referencedColumn: $$DepositsTableReferences
                            ._targetAccountIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DepositsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DepositsTable,
      Deposit,
      $$DepositsTableFilterComposer,
      $$DepositsTableOrderingComposer,
      $$DepositsTableAnnotationComposer,
      $$DepositsTableCreateCompanionBuilder,
      $$DepositsTableUpdateCompanionBuilder,
      (Deposit, $$DepositsTableReferences),
      Deposit,
      PrefetchHooks Function({bool targetAccountId})
    >;
typedef $$LoansTableCreateCompanionBuilder = LoansCompanion Function({
  required String id,
  required String name,
  required Decimal initialAmount,
  required Decimal currentDebt,
  required String currencyCode,
  required String startDate,
  Value<String?> estimatedEndDate,
  Value<Decimal?> monthlyPayment,
  Value<int?> paymentDay,
  Value<ContractStatus> status,
  Value<bool> includeInNetWorth,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$LoansTableUpdateCompanionBuilder = LoansCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<Decimal> initialAmount,
  Value<Decimal> currentDebt,
  Value<String> currencyCode,
  Value<String> startDate,
  Value<String?> estimatedEndDate,
  Value<Decimal?> monthlyPayment,
  Value<int?> paymentDay,
  Value<ContractStatus> status,
  Value<bool> includeInNetWorth,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$LoansTableFilterComposer extends Composer<_$AppDatabase, $LoansTable> {
  $$LoansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get initialAmount =>
      $composableBuilder(
        column: $table.initialAmount,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get currentDebt =>
      $composableBuilder(
        column: $table.currentDebt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estimatedEndDate => $composableBuilder(
    column: $table.estimatedEndDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal?, Decimal, String>
  get monthlyPayment => $composableBuilder(
    column: $table.monthlyPayment,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get paymentDay => $composableBuilder(
    column: $table.paymentDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ContractStatus, ContractStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get includeInNetWorth => $composableBuilder(
    column: $table.includeInNetWorth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$LoansTableOrderingComposer
    extends Composer<_$AppDatabase, $LoansTable> {
  $$LoansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get initialAmount => $composableBuilder(
    column: $table.initialAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currentDebt => $composableBuilder(
    column: $table.currentDebt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estimatedEndDate => $composableBuilder(
    column: $table.estimatedEndDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get monthlyPayment => $composableBuilder(
    column: $table.monthlyPayment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paymentDay => $composableBuilder(
    column: $table.paymentDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get includeInNetWorth => $composableBuilder(
    column: $table.includeInNetWorth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LoansTableAnnotationComposer
    extends Composer<_$AppDatabase, $LoansTable> {
  $$LoansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal, String> get initialAmount =>
      $composableBuilder(
        column: $table.initialAmount,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<Decimal, String> get currentDebt =>
      $composableBuilder(
        column: $table.currentDebt,
        builder: (column) => column,
      );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get estimatedEndDate => $composableBuilder(
    column: $table.estimatedEndDate,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Decimal?, String> get monthlyPayment =>
      $composableBuilder(
        column: $table.monthlyPayment,
        builder: (column) => column,
      );

  GeneratedColumn<int> get paymentDay => $composableBuilder(
    column: $table.paymentDay,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<ContractStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get includeInNetWorth => $composableBuilder(
    column: $table.includeInNetWorth,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LoansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LoansTable,
          Loan,
          $$LoansTableFilterComposer,
          $$LoansTableOrderingComposer,
          $$LoansTableAnnotationComposer,
          $$LoansTableCreateCompanionBuilder,
          $$LoansTableUpdateCompanionBuilder,
          (Loan, BaseReferences<_$AppDatabase, $LoansTable, Loan>),
          Loan,
          PrefetchHooks Function()
        > {
  $$LoansTableTableManager(_$AppDatabase db, $LoansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LoansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LoansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LoansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<Decimal> initialAmount = const Value.absent(),
                Value<Decimal> currentDebt = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String?> estimatedEndDate = const Value.absent(),
                Value<Decimal?> monthlyPayment = const Value.absent(),
                Value<int?> paymentDay = const Value.absent(),
                Value<ContractStatus> status = const Value.absent(),
                Value<bool> includeInNetWorth = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LoansCompanion(
                id: id,
                name: name,
                initialAmount: initialAmount,
                currentDebt: currentDebt,
                currencyCode: currencyCode,
                startDate: startDate,
                estimatedEndDate: estimatedEndDate,
                monthlyPayment: monthlyPayment,
                paymentDay: paymentDay,
                status: status,
                includeInNetWorth: includeInNetWorth,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required Decimal initialAmount,
                required Decimal currentDebt,
                required String currencyCode,
                required String startDate,
                Value<String?> estimatedEndDate = const Value.absent(),
                Value<Decimal?> monthlyPayment = const Value.absent(),
                Value<int?> paymentDay = const Value.absent(),
                Value<ContractStatus> status = const Value.absent(),
                Value<bool> includeInNetWorth = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => LoansCompanion.insert(
                id: id,
                name: name,
                initialAmount: initialAmount,
                currentDebt: currentDebt,
                currencyCode: currencyCode,
                startDate: startDate,
                estimatedEndDate: estimatedEndDate,
                monthlyPayment: monthlyPayment,
                paymentDay: paymentDay,
                status: status,
                includeInNetWorth: includeInNetWorth,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LoansTable, Loan>(table),
                  BaseReferences<_$AppDatabase, $LoansTable, Loan>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LoansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LoansTable,
      Loan,
      $$LoansTableFilterComposer,
      $$LoansTableOrderingComposer,
      $$LoansTableAnnotationComposer,
      $$LoansTableCreateCompanionBuilder,
      $$LoansTableUpdateCompanionBuilder,
      (Loan, BaseReferences<_$AppDatabase, $LoansTable, Loan>),
      Loan,
      PrefetchHooks Function()
    >;
typedef $$OvdpPositionsTableCreateCompanionBuilder =
    OvdpPositionsCompanion Function({
      required String id,
      required String isin,
      required String title,
      required String currencyCode,
      required Decimal nominalPerUnit,
      required int quantity,
      required Decimal purchasePricePerUnit,
      required String purchaseDate,
      required Decimal couponRate,
      required String maturityDate,
      Value<String> couponScheduleJson,
      Value<bool> includeInNetWorth,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$OvdpPositionsTableUpdateCompanionBuilder =
    OvdpPositionsCompanion Function({
      Value<String> id,
      Value<String> isin,
      Value<String> title,
      Value<String> currencyCode,
      Value<Decimal> nominalPerUnit,
      Value<int> quantity,
      Value<Decimal> purchasePricePerUnit,
      Value<String> purchaseDate,
      Value<Decimal> couponRate,
      Value<String> maturityDate,
      Value<String> couponScheduleJson,
      Value<bool> includeInNetWorth,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$OvdpPositionsTableFilterComposer
    extends Composer<_$AppDatabase, $OvdpPositionsTable> {
  $$OvdpPositionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get isin => $composableBuilder(
    column: $table.isin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get nominalPerUnit =>
      $composableBuilder(
        column: $table.nominalPerUnit,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal, Decimal, String>
  get purchasePricePerUnit => $composableBuilder(
    column: $table.purchasePricePerUnit,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get couponRate =>
      $composableBuilder(
        column: $table.couponRate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get couponScheduleJson => $composableBuilder(
    column: $table.couponScheduleJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get includeInNetWorth => $composableBuilder(
    column: $table.includeInNetWorth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$OvdpPositionsTableOrderingComposer
    extends Composer<_$AppDatabase, $OvdpPositionsTable> {
  $$OvdpPositionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get isin => $composableBuilder(
    column: $table.isin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nominalPerUnit => $composableBuilder(
    column: $table.nominalPerUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get purchasePricePerUnit => $composableBuilder(
    column: $table.purchasePricePerUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get couponRate => $composableBuilder(
    column: $table.couponRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get couponScheduleJson => $composableBuilder(
    column: $table.couponScheduleJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get includeInNetWorth => $composableBuilder(
    column: $table.includeInNetWorth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OvdpPositionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OvdpPositionsTable> {
  $$OvdpPositionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get isin =>
      $composableBuilder(column: $table.isin, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Decimal, String> get nominalPerUnit =>
      $composableBuilder(
        column: $table.nominalPerUnit,
        builder: (column) => column,
      );

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal, String> get purchasePricePerUnit =>
      $composableBuilder(
        column: $table.purchasePricePerUnit,
        builder: (column) => column,
      );

  GeneratedColumn<String> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Decimal, String> get couponRate =>
      $composableBuilder(
        column: $table.couponRate,
        builder: (column) => column,
      );

  GeneratedColumn<String> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get couponScheduleJson => $composableBuilder(
    column: $table.couponScheduleJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get includeInNetWorth => $composableBuilder(
    column: $table.includeInNetWorth,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$OvdpPositionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OvdpPositionsTable,
          OvdpPosition,
          $$OvdpPositionsTableFilterComposer,
          $$OvdpPositionsTableOrderingComposer,
          $$OvdpPositionsTableAnnotationComposer,
          $$OvdpPositionsTableCreateCompanionBuilder,
          $$OvdpPositionsTableUpdateCompanionBuilder,
          (
            OvdpPosition,
            BaseReferences<_$AppDatabase, $OvdpPositionsTable, OvdpPosition>,
          ),
          OvdpPosition,
          PrefetchHooks Function()
        > {
  $$OvdpPositionsTableTableManager(_$AppDatabase db, $OvdpPositionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OvdpPositionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OvdpPositionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OvdpPositionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> isin = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<Decimal> nominalPerUnit = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<Decimal> purchasePricePerUnit = const Value.absent(),
                Value<String> purchaseDate = const Value.absent(),
                Value<Decimal> couponRate = const Value.absent(),
                Value<String> maturityDate = const Value.absent(),
                Value<String> couponScheduleJson = const Value.absent(),
                Value<bool> includeInNetWorth = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OvdpPositionsCompanion(
                id: id,
                isin: isin,
                title: title,
                currencyCode: currencyCode,
                nominalPerUnit: nominalPerUnit,
                quantity: quantity,
                purchasePricePerUnit: purchasePricePerUnit,
                purchaseDate: purchaseDate,
                couponRate: couponRate,
                maturityDate: maturityDate,
                couponScheduleJson: couponScheduleJson,
                includeInNetWorth: includeInNetWorth,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String isin,
                required String title,
                required String currencyCode,
                required Decimal nominalPerUnit,
                required int quantity,
                required Decimal purchasePricePerUnit,
                required String purchaseDate,
                required Decimal couponRate,
                required String maturityDate,
                Value<String> couponScheduleJson = const Value.absent(),
                Value<bool> includeInNetWorth = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => OvdpPositionsCompanion.insert(
                id: id,
                isin: isin,
                title: title,
                currencyCode: currencyCode,
                nominalPerUnit: nominalPerUnit,
                quantity: quantity,
                purchasePricePerUnit: purchasePricePerUnit,
                purchaseDate: purchaseDate,
                couponRate: couponRate,
                maturityDate: maturityDate,
                couponScheduleJson: couponScheduleJson,
                includeInNetWorth: includeInNetWorth,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OvdpPositionsTable, OvdpPosition>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $OvdpPositionsTable,
                    OvdpPosition
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OvdpPositionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OvdpPositionsTable,
      OvdpPosition,
      $$OvdpPositionsTableFilterComposer,
      $$OvdpPositionsTableOrderingComposer,
      $$OvdpPositionsTableAnnotationComposer,
      $$OvdpPositionsTableCreateCompanionBuilder,
      $$OvdpPositionsTableUpdateCompanionBuilder,
      (
        OvdpPosition,
        BaseReferences<_$AppDatabase, $OvdpPositionsTable, OvdpPosition>,
      ),
      OvdpPosition,
      PrefetchHooks Function()
    >;
typedef $$InvestmentPositionsTableCreateCompanionBuilder =
    InvestmentPositionsCompanion Function({
      required String id,
      required InvestmentAssetType assetType,
      required String ticker,
      Value<String?> externalId,
      required String name,
      required String quoteCurrency,
      required Decimal quantity,
      Value<Decimal?> averageBuyPrice,
      Value<Decimal?> manualCurrentPrice,
      Value<bool> isManualPricing,
      Value<bool> includeInNetWorth,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$InvestmentPositionsTableUpdateCompanionBuilder =
    InvestmentPositionsCompanion Function({
      Value<String> id,
      Value<InvestmentAssetType> assetType,
      Value<String> ticker,
      Value<String?> externalId,
      Value<String> name,
      Value<String> quoteCurrency,
      Value<Decimal> quantity,
      Value<Decimal?> averageBuyPrice,
      Value<Decimal?> manualCurrentPrice,
      Value<bool> isManualPricing,
      Value<bool> includeInNetWorth,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$InvestmentPositionsTableFilterComposer
    extends Composer<_$AppDatabase, $InvestmentPositionsTable> {
  $$InvestmentPositionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    InvestmentAssetType,
    InvestmentAssetType,
    String
  >
  get assetType => $composableBuilder(
    column: $table.assetType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get ticker => $composableBuilder(
    column: $table.ticker,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quoteCurrency => $composableBuilder(
    column: $table.quoteCurrency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get quantity =>
      $composableBuilder(
        column: $table.quantity,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<Decimal?, Decimal, String>
  get averageBuyPrice => $composableBuilder(
    column: $table.averageBuyPrice,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal?, Decimal, String>
  get manualCurrentPrice => $composableBuilder(
    column: $table.manualCurrentPrice,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get isManualPricing => $composableBuilder(
    column: $table.isManualPricing,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get includeInNetWorth => $composableBuilder(
    column: $table.includeInNetWorth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$InvestmentPositionsTableOrderingComposer
    extends Composer<_$AppDatabase, $InvestmentPositionsTable> {
  $$InvestmentPositionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assetType => $composableBuilder(
    column: $table.assetType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ticker => $composableBuilder(
    column: $table.ticker,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quoteCurrency => $composableBuilder(
    column: $table.quoteCurrency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get averageBuyPrice => $composableBuilder(
    column: $table.averageBuyPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manualCurrentPrice => $composableBuilder(
    column: $table.manualCurrentPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isManualPricing => $composableBuilder(
    column: $table.isManualPricing,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get includeInNetWorth => $composableBuilder(
    column: $table.includeInNetWorth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InvestmentPositionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InvestmentPositionsTable> {
  $$InvestmentPositionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<InvestmentAssetType, String> get assetType =>
      $composableBuilder(column: $table.assetType, builder: (column) => column);

  GeneratedColumn<String> get ticker =>
      $composableBuilder(column: $table.ticker, builder: (column) => column);

  GeneratedColumn<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get quoteCurrency => $composableBuilder(
    column: $table.quoteCurrency,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Decimal, String> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal?, String> get averageBuyPrice =>
      $composableBuilder(
        column: $table.averageBuyPrice,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<Decimal?, String> get manualCurrentPrice =>
      $composableBuilder(
        column: $table.manualCurrentPrice,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get isManualPricing => $composableBuilder(
    column: $table.isManualPricing,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get includeInNetWorth => $composableBuilder(
    column: $table.includeInNetWorth,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$InvestmentPositionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InvestmentPositionsTable,
          InvestmentPosition,
          $$InvestmentPositionsTableFilterComposer,
          $$InvestmentPositionsTableOrderingComposer,
          $$InvestmentPositionsTableAnnotationComposer,
          $$InvestmentPositionsTableCreateCompanionBuilder,
          $$InvestmentPositionsTableUpdateCompanionBuilder,
          (
            InvestmentPosition,
            BaseReferences<
              _$AppDatabase,
              $InvestmentPositionsTable,
              InvestmentPosition
            >,
          ),
          InvestmentPosition,
          PrefetchHooks Function()
        > {
  $$InvestmentPositionsTableTableManager(
    _$AppDatabase db,
    $InvestmentPositionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InvestmentPositionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InvestmentPositionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$InvestmentPositionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<InvestmentAssetType> assetType = const Value.absent(),
                Value<String> ticker = const Value.absent(),
                Value<String?> externalId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> quoteCurrency = const Value.absent(),
                Value<Decimal> quantity = const Value.absent(),
                Value<Decimal?> averageBuyPrice = const Value.absent(),
                Value<Decimal?> manualCurrentPrice = const Value.absent(),
                Value<bool> isManualPricing = const Value.absent(),
                Value<bool> includeInNetWorth = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InvestmentPositionsCompanion(
                id: id,
                assetType: assetType,
                ticker: ticker,
                externalId: externalId,
                name: name,
                quoteCurrency: quoteCurrency,
                quantity: quantity,
                averageBuyPrice: averageBuyPrice,
                manualCurrentPrice: manualCurrentPrice,
                isManualPricing: isManualPricing,
                includeInNetWorth: includeInNetWorth,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required InvestmentAssetType assetType,
                required String ticker,
                Value<String?> externalId = const Value.absent(),
                required String name,
                required String quoteCurrency,
                required Decimal quantity,
                Value<Decimal?> averageBuyPrice = const Value.absent(),
                Value<Decimal?> manualCurrentPrice = const Value.absent(),
                Value<bool> isManualPricing = const Value.absent(),
                Value<bool> includeInNetWorth = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => InvestmentPositionsCompanion.insert(
                id: id,
                assetType: assetType,
                ticker: ticker,
                externalId: externalId,
                name: name,
                quoteCurrency: quoteCurrency,
                quantity: quantity,
                averageBuyPrice: averageBuyPrice,
                manualCurrentPrice: manualCurrentPrice,
                isManualPricing: isManualPricing,
                includeInNetWorth: includeInNetWorth,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InvestmentPositionsTable, InvestmentPosition>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $InvestmentPositionsTable,
                    InvestmentPosition
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InvestmentPositionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InvestmentPositionsTable,
      InvestmentPosition,
      $$InvestmentPositionsTableFilterComposer,
      $$InvestmentPositionsTableOrderingComposer,
      $$InvestmentPositionsTableAnnotationComposer,
      $$InvestmentPositionsTableCreateCompanionBuilder,
      $$InvestmentPositionsTableUpdateCompanionBuilder,
      (
        InvestmentPosition,
        BaseReferences<
          _$AppDatabase,
          $InvestmentPositionsTable,
          InvestmentPosition
        >,
      ),
      InvestmentPosition,
      PrefetchHooks Function()
    >;
typedef $$UserSettingsTableCreateCompanionBuilder =
    UserSettingsCompanion Function({
      required String id,
      Value<BaseCurrency> baseCurrency,
      Value<AppLocale> locale,
      Value<FxRateSource> fxRateSource,
      Value<bool> showWelcomeModal,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$UserSettingsTableUpdateCompanionBuilder =
    UserSettingsCompanion Function({
      Value<String> id,
      Value<BaseCurrency> baseCurrency,
      Value<AppLocale> locale,
      Value<FxRateSource> fxRateSource,
      Value<bool> showWelcomeModal,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$UserSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $UserSettingsTable> {
  $$UserSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<BaseCurrency, BaseCurrency, String>
  get baseCurrency => $composableBuilder(
    column: $table.baseCurrency,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<AppLocale, AppLocale, String> get locale =>
      $composableBuilder(
        column: $table.locale,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<FxRateSource, FxRateSource, String>
  get fxRateSource => $composableBuilder(
    column: $table.fxRateSource,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get showWelcomeModal => $composableBuilder(
    column: $table.showWelcomeModal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$UserSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $UserSettingsTable> {
  $$UserSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get baseCurrency => $composableBuilder(
    column: $table.baseCurrency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get locale => $composableBuilder(
    column: $table.locale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fxRateSource => $composableBuilder(
    column: $table.fxRateSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showWelcomeModal => $composableBuilder(
    column: $table.showWelcomeModal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserSettingsTable> {
  $$UserSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<BaseCurrency, String> get baseCurrency =>
      $composableBuilder(
        column: $table.baseCurrency,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<AppLocale, String> get locale =>
      $composableBuilder(column: $table.locale, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FxRateSource, String> get fxRateSource =>
      $composableBuilder(
        column: $table.fxRateSource,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get showWelcomeModal => $composableBuilder(
    column: $table.showWelcomeModal,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserSettingsTable,
          UserSetting,
          $$UserSettingsTableFilterComposer,
          $$UserSettingsTableOrderingComposer,
          $$UserSettingsTableAnnotationComposer,
          $$UserSettingsTableCreateCompanionBuilder,
          $$UserSettingsTableUpdateCompanionBuilder,
          (
            UserSetting,
            BaseReferences<_$AppDatabase, $UserSettingsTable, UserSetting>,
          ),
          UserSetting,
          PrefetchHooks Function()
        > {
  $$UserSettingsTableTableManager(_$AppDatabase db, $UserSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<BaseCurrency> baseCurrency = const Value.absent(),
                Value<AppLocale> locale = const Value.absent(),
                Value<FxRateSource> fxRateSource = const Value.absent(),
                Value<bool> showWelcomeModal = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserSettingsCompanion(
                id: id,
                baseCurrency: baseCurrency,
                locale: locale,
                fxRateSource: fxRateSource,
                showWelcomeModal: showWelcomeModal,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<BaseCurrency> baseCurrency = const Value.absent(),
                Value<AppLocale> locale = const Value.absent(),
                Value<FxRateSource> fxRateSource = const Value.absent(),
                Value<bool> showWelcomeModal = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => UserSettingsCompanion.insert(
                id: id,
                baseCurrency: baseCurrency,
                locale: locale,
                fxRateSource: fxRateSource,
                showWelcomeModal: showWelcomeModal,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserSettingsTable, UserSetting>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $UserSettingsTable,
                    UserSetting
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserSettingsTable,
      UserSetting,
      $$UserSettingsTableFilterComposer,
      $$UserSettingsTableOrderingComposer,
      $$UserSettingsTableAnnotationComposer,
      $$UserSettingsTableCreateCompanionBuilder,
      $$UserSettingsTableUpdateCompanionBuilder,
      (
        UserSetting,
        BaseReferences<_$AppDatabase, $UserSettingsTable, UserSetting>,
      ),
      UserSetting,
      PrefetchHooks Function()
    >;
typedef $$FxRatesCacheTableCreateCompanionBuilder =
    FxRatesCacheCompanion Function({
      required String id,
      required FxRateSource source,
      required String baseCurrency,
      required String quoteCurrency,
      Value<Decimal?> officialRate,
      Value<Decimal?> buyRate,
      Value<Decimal?> sellRate,
      required DateTime lastUpdatedAt,
      Value<int> rowid,
    });
typedef $$FxRatesCacheTableUpdateCompanionBuilder =
    FxRatesCacheCompanion Function({
      Value<String> id,
      Value<FxRateSource> source,
      Value<String> baseCurrency,
      Value<String> quoteCurrency,
      Value<Decimal?> officialRate,
      Value<Decimal?> buyRate,
      Value<Decimal?> sellRate,
      Value<DateTime> lastUpdatedAt,
      Value<int> rowid,
    });

class $$FxRatesCacheTableFilterComposer
    extends Composer<_$AppDatabase, $FxRatesCacheTable> {
  $$FxRatesCacheTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<FxRateSource, FxRateSource, String>
  get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get baseCurrency => $composableBuilder(
    column: $table.baseCurrency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quoteCurrency => $composableBuilder(
    column: $table.quoteCurrency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal?, Decimal, String> get officialRate =>
      $composableBuilder(
        column: $table.officialRate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<Decimal?, Decimal, String> get buyRate =>
      $composableBuilder(
        column: $table.buyRate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<Decimal?, Decimal, String> get sellRate =>
      $composableBuilder(
        column: $table.sellRate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String>
  get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$FxRatesCacheTableOrderingComposer
    extends Composer<_$AppDatabase, $FxRatesCacheTable> {
  $$FxRatesCacheTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get baseCurrency => $composableBuilder(
    column: $table.baseCurrency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quoteCurrency => $composableBuilder(
    column: $table.quoteCurrency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get officialRate => $composableBuilder(
    column: $table.officialRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get buyRate => $composableBuilder(
    column: $table.buyRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sellRate => $composableBuilder(
    column: $table.sellRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FxRatesCacheTableAnnotationComposer
    extends Composer<_$AppDatabase, $FxRatesCacheTable> {
  $$FxRatesCacheTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FxRateSource, String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get baseCurrency => $composableBuilder(
    column: $table.baseCurrency,
    builder: (column) => column,
  );

  GeneratedColumn<String> get quoteCurrency => $composableBuilder(
    column: $table.quoteCurrency,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Decimal?, String> get officialRate =>
      $composableBuilder(
        column: $table.officialRate,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<Decimal?, String> get buyRate =>
      $composableBuilder(column: $table.buyRate, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal?, String> get sellRate =>
      $composableBuilder(column: $table.sellRate, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get lastUpdatedAt =>
      $composableBuilder(
        column: $table.lastUpdatedAt,
        builder: (column) => column,
      );
}

class $$FxRatesCacheTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FxRatesCacheTable,
          FxRatesCacheData,
          $$FxRatesCacheTableFilterComposer,
          $$FxRatesCacheTableOrderingComposer,
          $$FxRatesCacheTableAnnotationComposer,
          $$FxRatesCacheTableCreateCompanionBuilder,
          $$FxRatesCacheTableUpdateCompanionBuilder,
          (
            FxRatesCacheData,
            BaseReferences<_$AppDatabase, $FxRatesCacheTable, FxRatesCacheData>,
          ),
          FxRatesCacheData,
          PrefetchHooks Function()
        > {
  $$FxRatesCacheTableTableManager(_$AppDatabase db, $FxRatesCacheTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FxRatesCacheTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FxRatesCacheTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FxRatesCacheTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<FxRateSource> source = const Value.absent(),
                Value<String> baseCurrency = const Value.absent(),
                Value<String> quoteCurrency = const Value.absent(),
                Value<Decimal?> officialRate = const Value.absent(),
                Value<Decimal?> buyRate = const Value.absent(),
                Value<Decimal?> sellRate = const Value.absent(),
                Value<DateTime> lastUpdatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FxRatesCacheCompanion(
                id: id,
                source: source,
                baseCurrency: baseCurrency,
                quoteCurrency: quoteCurrency,
                officialRate: officialRate,
                buyRate: buyRate,
                sellRate: sellRate,
                lastUpdatedAt: lastUpdatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required FxRateSource source,
                required String baseCurrency,
                required String quoteCurrency,
                Value<Decimal?> officialRate = const Value.absent(),
                Value<Decimal?> buyRate = const Value.absent(),
                Value<Decimal?> sellRate = const Value.absent(),
                required DateTime lastUpdatedAt,
                Value<int> rowid = const Value.absent(),
              }) => FxRatesCacheCompanion.insert(
                id: id,
                source: source,
                baseCurrency: baseCurrency,
                quoteCurrency: quoteCurrency,
                officialRate: officialRate,
                buyRate: buyRate,
                sellRate: sellRate,
                lastUpdatedAt: lastUpdatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FxRatesCacheTable, FxRatesCacheData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $FxRatesCacheTable,
                    FxRatesCacheData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FxRatesCacheTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FxRatesCacheTable,
      FxRatesCacheData,
      $$FxRatesCacheTableFilterComposer,
      $$FxRatesCacheTableOrderingComposer,
      $$FxRatesCacheTableAnnotationComposer,
      $$FxRatesCacheTableCreateCompanionBuilder,
      $$FxRatesCacheTableUpdateCompanionBuilder,
      (
        FxRatesCacheData,
        BaseReferences<_$AppDatabase, $FxRatesCacheTable, FxRatesCacheData>,
      ),
      FxRatesCacheData,
      PrefetchHooks Function()
    >;
typedef $$DepoSecuritiesCacheTableCreateCompanionBuilder =
    DepoSecuritiesCacheCompanion Function({
      required String isin,
      required String isinSuffix6,
      required String isinSuffix4,
      required String issuerName,
      required String currencyCode,
      required Decimal nominal,
      required Decimal couponRate,
      required String maturityDate,
      Value<String> couponsJson,
      required DateTime lastUpdatedAt,
      Value<int> rowid,
    });
typedef $$DepoSecuritiesCacheTableUpdateCompanionBuilder =
    DepoSecuritiesCacheCompanion Function({
      Value<String> isin,
      Value<String> isinSuffix6,
      Value<String> isinSuffix4,
      Value<String> issuerName,
      Value<String> currencyCode,
      Value<Decimal> nominal,
      Value<Decimal> couponRate,
      Value<String> maturityDate,
      Value<String> couponsJson,
      Value<DateTime> lastUpdatedAt,
      Value<int> rowid,
    });

class $$DepoSecuritiesCacheTableFilterComposer
    extends Composer<_$AppDatabase, $DepoSecuritiesCacheTable> {
  $$DepoSecuritiesCacheTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get isin => $composableBuilder(
    column: $table.isin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get isinSuffix6 => $composableBuilder(
    column: $table.isinSuffix6,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get isinSuffix4 => $composableBuilder(
    column: $table.isinSuffix4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get issuerName => $composableBuilder(
    column: $table.issuerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get nominal =>
      $composableBuilder(
        column: $table.nominal,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get couponRate =>
      $composableBuilder(
        column: $table.couponRate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get couponsJson => $composableBuilder(
    column: $table.couponsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String>
  get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$DepoSecuritiesCacheTableOrderingComposer
    extends Composer<_$AppDatabase, $DepoSecuritiesCacheTable> {
  $$DepoSecuritiesCacheTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get isin => $composableBuilder(
    column: $table.isin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get isinSuffix6 => $composableBuilder(
    column: $table.isinSuffix6,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get isinSuffix4 => $composableBuilder(
    column: $table.isinSuffix4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get issuerName => $composableBuilder(
    column: $table.issuerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nominal => $composableBuilder(
    column: $table.nominal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get couponRate => $composableBuilder(
    column: $table.couponRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get couponsJson => $composableBuilder(
    column: $table.couponsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DepoSecuritiesCacheTableAnnotationComposer
    extends Composer<_$AppDatabase, $DepoSecuritiesCacheTable> {
  $$DepoSecuritiesCacheTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get isin =>
      $composableBuilder(column: $table.isin, builder: (column) => column);

  GeneratedColumn<String> get isinSuffix6 => $composableBuilder(
    column: $table.isinSuffix6,
    builder: (column) => column,
  );

  GeneratedColumn<String> get isinSuffix4 => $composableBuilder(
    column: $table.isinSuffix4,
    builder: (column) => column,
  );

  GeneratedColumn<String> get issuerName => $composableBuilder(
    column: $table.issuerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Decimal, String> get nominal =>
      $composableBuilder(column: $table.nominal, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Decimal, String> get couponRate =>
      $composableBuilder(
        column: $table.couponRate,
        builder: (column) => column,
      );

  GeneratedColumn<String> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get couponsJson => $composableBuilder(
    column: $table.couponsJson,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, String> get lastUpdatedAt =>
      $composableBuilder(
        column: $table.lastUpdatedAt,
        builder: (column) => column,
      );
}

class $$DepoSecuritiesCacheTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DepoSecuritiesCacheTable,
          DepoSecuritiesCacheData,
          $$DepoSecuritiesCacheTableFilterComposer,
          $$DepoSecuritiesCacheTableOrderingComposer,
          $$DepoSecuritiesCacheTableAnnotationComposer,
          $$DepoSecuritiesCacheTableCreateCompanionBuilder,
          $$DepoSecuritiesCacheTableUpdateCompanionBuilder,
          (
            DepoSecuritiesCacheData,
            BaseReferences<
              _$AppDatabase,
              $DepoSecuritiesCacheTable,
              DepoSecuritiesCacheData
            >,
          ),
          DepoSecuritiesCacheData,
          PrefetchHooks Function()
        > {
  $$DepoSecuritiesCacheTableTableManager(
    _$AppDatabase db,
    $DepoSecuritiesCacheTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DepoSecuritiesCacheTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DepoSecuritiesCacheTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$DepoSecuritiesCacheTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> isin = const Value.absent(),
                Value<String> isinSuffix6 = const Value.absent(),
                Value<String> isinSuffix4 = const Value.absent(),
                Value<String> issuerName = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<Decimal> nominal = const Value.absent(),
                Value<Decimal> couponRate = const Value.absent(),
                Value<String> maturityDate = const Value.absent(),
                Value<String> couponsJson = const Value.absent(),
                Value<DateTime> lastUpdatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DepoSecuritiesCacheCompanion(
                isin: isin,
                isinSuffix6: isinSuffix6,
                isinSuffix4: isinSuffix4,
                issuerName: issuerName,
                currencyCode: currencyCode,
                nominal: nominal,
                couponRate: couponRate,
                maturityDate: maturityDate,
                couponsJson: couponsJson,
                lastUpdatedAt: lastUpdatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String isin,
                required String isinSuffix6,
                required String isinSuffix4,
                required String issuerName,
                required String currencyCode,
                required Decimal nominal,
                required Decimal couponRate,
                required String maturityDate,
                Value<String> couponsJson = const Value.absent(),
                required DateTime lastUpdatedAt,
                Value<int> rowid = const Value.absent(),
              }) => DepoSecuritiesCacheCompanion.insert(
                isin: isin,
                isinSuffix6: isinSuffix6,
                isinSuffix4: isinSuffix4,
                issuerName: issuerName,
                currencyCode: currencyCode,
                nominal: nominal,
                couponRate: couponRate,
                maturityDate: maturityDate,
                couponsJson: couponsJson,
                lastUpdatedAt: lastUpdatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $DepoSecuritiesCacheTable,
                    DepoSecuritiesCacheData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DepoSecuritiesCacheTable,
                    DepoSecuritiesCacheData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DepoSecuritiesCacheTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DepoSecuritiesCacheTable,
      DepoSecuritiesCacheData,
      $$DepoSecuritiesCacheTableFilterComposer,
      $$DepoSecuritiesCacheTableOrderingComposer,
      $$DepoSecuritiesCacheTableAnnotationComposer,
      $$DepoSecuritiesCacheTableCreateCompanionBuilder,
      $$DepoSecuritiesCacheTableUpdateCompanionBuilder,
      (
        DepoSecuritiesCacheData,
        BaseReferences<
          _$AppDatabase,
          $DepoSecuritiesCacheTable,
          DepoSecuritiesCacheData
        >,
      ),
      DepoSecuritiesCacheData,
      PrefetchHooks Function()
    >;
typedef $$MarketQuotesCacheTableCreateCompanionBuilder =
    MarketQuotesCacheCompanion Function({
      required String symbolKey,
      required InvestmentAssetType assetType,
      required String ticker,
      required String quoteCurrency,
      required Decimal price,
      required String provider,
      required DateTime lastUpdatedAt,
      Value<int> rowid,
    });
typedef $$MarketQuotesCacheTableUpdateCompanionBuilder =
    MarketQuotesCacheCompanion Function({
      Value<String> symbolKey,
      Value<InvestmentAssetType> assetType,
      Value<String> ticker,
      Value<String> quoteCurrency,
      Value<Decimal> price,
      Value<String> provider,
      Value<DateTime> lastUpdatedAt,
      Value<int> rowid,
    });

class $$MarketQuotesCacheTableFilterComposer
    extends Composer<_$AppDatabase, $MarketQuotesCacheTable> {
  $$MarketQuotesCacheTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get symbolKey => $composableBuilder(
    column: $table.symbolKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    InvestmentAssetType,
    InvestmentAssetType,
    String
  >
  get assetType => $composableBuilder(
    column: $table.assetType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get ticker => $composableBuilder(
    column: $table.ticker,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quoteCurrency => $composableBuilder(
    column: $table.quoteCurrency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Decimal, Decimal, String> get price =>
      $composableBuilder(
        column: $table.price,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String>
  get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$MarketQuotesCacheTableOrderingComposer
    extends Composer<_$AppDatabase, $MarketQuotesCacheTable> {
  $$MarketQuotesCacheTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get symbolKey => $composableBuilder(
    column: $table.symbolKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assetType => $composableBuilder(
    column: $table.assetType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ticker => $composableBuilder(
    column: $table.ticker,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quoteCurrency => $composableBuilder(
    column: $table.quoteCurrency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MarketQuotesCacheTableAnnotationComposer
    extends Composer<_$AppDatabase, $MarketQuotesCacheTable> {
  $$MarketQuotesCacheTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get symbolKey =>
      $composableBuilder(column: $table.symbolKey, builder: (column) => column);

  GeneratedColumnWithTypeConverter<InvestmentAssetType, String> get assetType =>
      $composableBuilder(column: $table.assetType, builder: (column) => column);

  GeneratedColumn<String> get ticker =>
      $composableBuilder(column: $table.ticker, builder: (column) => column);

  GeneratedColumn<String> get quoteCurrency => $composableBuilder(
    column: $table.quoteCurrency,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Decimal, String> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<String> get provider =>
      $composableBuilder(column: $table.provider, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get lastUpdatedAt =>
      $composableBuilder(
        column: $table.lastUpdatedAt,
        builder: (column) => column,
      );
}

class $$MarketQuotesCacheTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MarketQuotesCacheTable,
          MarketQuotesCacheData,
          $$MarketQuotesCacheTableFilterComposer,
          $$MarketQuotesCacheTableOrderingComposer,
          $$MarketQuotesCacheTableAnnotationComposer,
          $$MarketQuotesCacheTableCreateCompanionBuilder,
          $$MarketQuotesCacheTableUpdateCompanionBuilder,
          (
            MarketQuotesCacheData,
            BaseReferences<
              _$AppDatabase,
              $MarketQuotesCacheTable,
              MarketQuotesCacheData
            >,
          ),
          MarketQuotesCacheData,
          PrefetchHooks Function()
        > {
  $$MarketQuotesCacheTableTableManager(
    _$AppDatabase db,
    $MarketQuotesCacheTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MarketQuotesCacheTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MarketQuotesCacheTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MarketQuotesCacheTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> symbolKey = const Value.absent(),
                Value<InvestmentAssetType> assetType = const Value.absent(),
                Value<String> ticker = const Value.absent(),
                Value<String> quoteCurrency = const Value.absent(),
                Value<Decimal> price = const Value.absent(),
                Value<String> provider = const Value.absent(),
                Value<DateTime> lastUpdatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MarketQuotesCacheCompanion(
                symbolKey: symbolKey,
                assetType: assetType,
                ticker: ticker,
                quoteCurrency: quoteCurrency,
                price: price,
                provider: provider,
                lastUpdatedAt: lastUpdatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String symbolKey,
                required InvestmentAssetType assetType,
                required String ticker,
                required String quoteCurrency,
                required Decimal price,
                required String provider,
                required DateTime lastUpdatedAt,
                Value<int> rowid = const Value.absent(),
              }) => MarketQuotesCacheCompanion.insert(
                symbolKey: symbolKey,
                assetType: assetType,
                ticker: ticker,
                quoteCurrency: quoteCurrency,
                price: price,
                provider: provider,
                lastUpdatedAt: lastUpdatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MarketQuotesCacheTable, MarketQuotesCacheData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $MarketQuotesCacheTable,
                    MarketQuotesCacheData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MarketQuotesCacheTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MarketQuotesCacheTable,
      MarketQuotesCacheData,
      $$MarketQuotesCacheTableFilterComposer,
      $$MarketQuotesCacheTableOrderingComposer,
      $$MarketQuotesCacheTableAnnotationComposer,
      $$MarketQuotesCacheTableCreateCompanionBuilder,
      $$MarketQuotesCacheTableUpdateCompanionBuilder,
      (
        MarketQuotesCacheData,
        BaseReferences<
          _$AppDatabase,
          $MarketQuotesCacheTable,
          MarketQuotesCacheData
        >,
      ),
      MarketQuotesCacheData,
      PrefetchHooks Function()
    >;
typedef $$SyncMetadataTableCreateCompanionBuilder =
    SyncMetadataCompanion Function({
      required String id,
      required String deviceId,
      Value<String?> activeDeviceId,
      Value<String?> driveFileId,
      Value<String?> lastEtag,
      Value<String?> lastChecksum,
      Value<DateTime?> lastSyncedAt,
      Value<SyncSessionStatus> sessionStatus,
      Value<int> rowid,
    });
typedef $$SyncMetadataTableUpdateCompanionBuilder =
    SyncMetadataCompanion Function({
      Value<String> id,
      Value<String> deviceId,
      Value<String?> activeDeviceId,
      Value<String?> driveFileId,
      Value<String?> lastEtag,
      Value<String?> lastChecksum,
      Value<DateTime?> lastSyncedAt,
      Value<SyncSessionStatus> sessionStatus,
      Value<int> rowid,
    });

class $$SyncMetadataTableFilterComposer
    extends Composer<_$AppDatabase, $SyncMetadataTable> {
  $$SyncMetadataTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get activeDeviceId => $composableBuilder(
    column: $table.activeDeviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get driveFileId => $composableBuilder(
    column: $table.driveFileId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastEtag => $composableBuilder(
    column: $table.lastEtag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastChecksum => $composableBuilder(
    column: $table.lastChecksum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String>
  get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<SyncSessionStatus, SyncSessionStatus, String>
  get sessionStatus => $composableBuilder(
    column: $table.sessionStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$SyncMetadataTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncMetadataTable> {
  $$SyncMetadataTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activeDeviceId => $composableBuilder(
    column: $table.activeDeviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get driveFileId => $composableBuilder(
    column: $table.driveFileId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastEtag => $composableBuilder(
    column: $table.lastEtag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastChecksum => $composableBuilder(
    column: $table.lastChecksum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionStatus => $composableBuilder(
    column: $table.sessionStatus,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncMetadataTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncMetadataTable> {
  $$SyncMetadataTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get activeDeviceId => $composableBuilder(
    column: $table.activeDeviceId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get driveFileId => $composableBuilder(
    column: $table.driveFileId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastEtag =>
      $composableBuilder(column: $table.lastEtag, builder: (column) => column);

  GeneratedColumn<String> get lastChecksum => $composableBuilder(
    column: $table.lastChecksum,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime?, String> get lastSyncedAt =>
      $composableBuilder(
        column: $table.lastSyncedAt,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<SyncSessionStatus, String>
  get sessionStatus => $composableBuilder(
    column: $table.sessionStatus,
    builder: (column) => column,
  );
}

class $$SyncMetadataTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncMetadataTable,
          SyncMetadataData,
          $$SyncMetadataTableFilterComposer,
          $$SyncMetadataTableOrderingComposer,
          $$SyncMetadataTableAnnotationComposer,
          $$SyncMetadataTableCreateCompanionBuilder,
          $$SyncMetadataTableUpdateCompanionBuilder,
          (
            SyncMetadataData,
            BaseReferences<_$AppDatabase, $SyncMetadataTable, SyncMetadataData>,
          ),
          SyncMetadataData,
          PrefetchHooks Function()
        > {
  $$SyncMetadataTableTableManager(_$AppDatabase db, $SyncMetadataTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncMetadataTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncMetadataTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncMetadataTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String?> activeDeviceId = const Value.absent(),
                Value<String?> driveFileId = const Value.absent(),
                Value<String?> lastEtag = const Value.absent(),
                Value<String?> lastChecksum = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
                Value<SyncSessionStatus> sessionStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncMetadataCompanion(
                id: id,
                deviceId: deviceId,
                activeDeviceId: activeDeviceId,
                driveFileId: driveFileId,
                lastEtag: lastEtag,
                lastChecksum: lastChecksum,
                lastSyncedAt: lastSyncedAt,
                sessionStatus: sessionStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String deviceId,
                Value<String?> activeDeviceId = const Value.absent(),
                Value<String?> driveFileId = const Value.absent(),
                Value<String?> lastEtag = const Value.absent(),
                Value<String?> lastChecksum = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
                Value<SyncSessionStatus> sessionStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncMetadataCompanion.insert(
                id: id,
                deviceId: deviceId,
                activeDeviceId: activeDeviceId,
                driveFileId: driveFileId,
                lastEtag: lastEtag,
                lastChecksum: lastChecksum,
                lastSyncedAt: lastSyncedAt,
                sessionStatus: sessionStatus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncMetadataTable, SyncMetadataData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SyncMetadataTable,
                    SyncMetadataData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncMetadataTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncMetadataTable,
      SyncMetadataData,
      $$SyncMetadataTableFilterComposer,
      $$SyncMetadataTableOrderingComposer,
      $$SyncMetadataTableAnnotationComposer,
      $$SyncMetadataTableCreateCompanionBuilder,
      $$SyncMetadataTableUpdateCompanionBuilder,
      (
        SyncMetadataData,
        BaseReferences<_$AppDatabase, $SyncMetadataTable, SyncMetadataData>,
      ),
      SyncMetadataData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AccountsTableTableManager get accounts =>
      $$AccountsTableTableManager(_db, _db.accounts);
  $$CashFlowEventsTableTableManager get cashFlowEvents =>
      $$CashFlowEventsTableTableManager(_db, _db.cashFlowEvents);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
  $$DepositsTableTableManager get deposits =>
      $$DepositsTableTableManager(_db, _db.deposits);
  $$LoansTableTableManager get loans =>
      $$LoansTableTableManager(_db, _db.loans);
  $$OvdpPositionsTableTableManager get ovdpPositions =>
      $$OvdpPositionsTableTableManager(_db, _db.ovdpPositions);
  $$InvestmentPositionsTableTableManager get investmentPositions =>
      $$InvestmentPositionsTableTableManager(_db, _db.investmentPositions);
  $$UserSettingsTableTableManager get userSettings =>
      $$UserSettingsTableTableManager(_db, _db.userSettings);
  $$FxRatesCacheTableTableManager get fxRatesCache =>
      $$FxRatesCacheTableTableManager(_db, _db.fxRatesCache);
  $$DepoSecuritiesCacheTableTableManager get depoSecuritiesCache =>
      $$DepoSecuritiesCacheTableTableManager(_db, _db.depoSecuritiesCache);
  $$MarketQuotesCacheTableTableManager get marketQuotesCache =>
      $$MarketQuotesCacheTableTableManager(_db, _db.marketQuotesCache);
  $$SyncMetadataTableTableManager get syncMetadata =>
      $$SyncMetadataTableTableManager(_db, _db.syncMetadata);
}
