// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AccountModel {

 String get id; String get name; AccountType get accountType; String get currencyCode;@DecimalStringConverter() Decimal get balance; bool get includeInNetWorth; bool get isArchived; int get sortOrder; String? get cardLast4;@NullableDecimalStringConverter() Decimal? get creditLimit; int? get gracePeriodDays; int? get reminderDaysBefore;@NullableDecimalStringConverter() Decimal? get targetAmount; String? get bankName; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of AccountModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountModelCopyWith<AccountModel> get copyWith => _$AccountModelCopyWithImpl<AccountModel>(this as AccountModel, _$identity);

  /// Serializes this AccountModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AccountModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.accountType, _this.accountType) || other.accountType == _this.accountType)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.balance, _this.balance) || other.balance == _this.balance)&&(identical(other.includeInNetWorth, _this.includeInNetWorth) || other.includeInNetWorth == _this.includeInNetWorth)&&(identical(other.isArchived, _this.isArchived) || other.isArchived == _this.isArchived)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder)&&(identical(other.cardLast4, _this.cardLast4) || other.cardLast4 == _this.cardLast4)&&(identical(other.creditLimit, _this.creditLimit) || other.creditLimit == _this.creditLimit)&&(identical(other.gracePeriodDays, _this.gracePeriodDays) || other.gracePeriodDays == _this.gracePeriodDays)&&(identical(other.reminderDaysBefore, _this.reminderDaysBefore) || other.reminderDaysBefore == _this.reminderDaysBefore)&&(identical(other.targetAmount, _this.targetAmount) || other.targetAmount == _this.targetAmount)&&(identical(other.bankName, _this.bankName) || other.bankName == _this.bankName)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AccountModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.accountType,_this.currencyCode,_this.balance,_this.includeInNetWorth,_this.isArchived,_this.sortOrder,_this.cardLast4,_this.creditLimit,_this.gracePeriodDays,_this.reminderDaysBefore,_this.targetAmount,_this.bankName,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as AccountModel;
  return 'AccountModel(id: ${_this.id}, name: ${_this.name}, accountType: ${_this.accountType}, currencyCode: ${_this.currencyCode}, balance: ${_this.balance}, includeInNetWorth: ${_this.includeInNetWorth}, isArchived: ${_this.isArchived}, sortOrder: ${_this.sortOrder}, cardLast4: ${_this.cardLast4}, creditLimit: ${_this.creditLimit}, gracePeriodDays: ${_this.gracePeriodDays}, reminderDaysBefore: ${_this.reminderDaysBefore}, targetAmount: ${_this.targetAmount}, bankName: ${_this.bankName}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $AccountModelCopyWith<$Res>  {
  factory $AccountModelCopyWith(AccountModel value, $Res Function(AccountModel) _then) = _$AccountModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, AccountType accountType, String currencyCode,@DecimalStringConverter() Decimal balance, bool includeInNetWorth, bool isArchived, int sortOrder, String? cardLast4,@NullableDecimalStringConverter() Decimal? creditLimit, int? gracePeriodDays, int? reminderDaysBefore,@NullableDecimalStringConverter() Decimal? targetAmount, String? bankName, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$AccountModelCopyWithImpl<$Res>
    implements $AccountModelCopyWith<$Res> {
  _$AccountModelCopyWithImpl(this._self, this._then);

  final AccountModel _self;
  final $Res Function(AccountModel) _then;

/// Create a copy of AccountModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? accountType = null,Object? currencyCode = null,Object? balance = null,Object? includeInNetWorth = null,Object? isArchived = null,Object? sortOrder = null,Object? cardLast4 = freezed,Object? creditLimit = freezed,Object? gracePeriodDays = freezed,Object? reminderDaysBefore = freezed,Object? targetAmount = freezed,Object? bankName = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(AccountModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,accountType: null == accountType ? _self.accountType : accountType // ignore: cast_nullable_to_non_nullable
as AccountType,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as Decimal,includeInNetWorth: null == includeInNetWorth ? _self.includeInNetWorth : includeInNetWorth // ignore: cast_nullable_to_non_nullable
as bool,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,cardLast4: freezed == cardLast4 ? _self.cardLast4 : cardLast4 // ignore: cast_nullable_to_non_nullable
as String?,creditLimit: freezed == creditLimit ? _self.creditLimit : creditLimit // ignore: cast_nullable_to_non_nullable
as Decimal?,gracePeriodDays: freezed == gracePeriodDays ? _self.gracePeriodDays : gracePeriodDays // ignore: cast_nullable_to_non_nullable
as int?,reminderDaysBefore: freezed == reminderDaysBefore ? _self.reminderDaysBefore : reminderDaysBefore // ignore: cast_nullable_to_non_nullable
as int?,targetAmount: freezed == targetAmount ? _self.targetAmount : targetAmount // ignore: cast_nullable_to_non_nullable
as Decimal?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountModel].
extension AccountModelPatterns on AccountModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountModel value)  $default,){
final _that = this;
switch (_that) {
case _AccountModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountModel value)?  $default,){
final _that = this;
switch (_that) {
case _AccountModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  AccountType accountType,  String currencyCode, @DecimalStringConverter()  Decimal balance,  bool includeInNetWorth,  bool isArchived,  int sortOrder,  String? cardLast4, @NullableDecimalStringConverter()  Decimal? creditLimit,  int? gracePeriodDays,  int? reminderDaysBefore, @NullableDecimalStringConverter()  Decimal? targetAmount,  String? bankName,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountModel() when $default != null:
return $default(_that.id,_that.name,_that.accountType,_that.currencyCode,_that.balance,_that.includeInNetWorth,_that.isArchived,_that.sortOrder,_that.cardLast4,_that.creditLimit,_that.gracePeriodDays,_that.reminderDaysBefore,_that.targetAmount,_that.bankName,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  AccountType accountType,  String currencyCode, @DecimalStringConverter()  Decimal balance,  bool includeInNetWorth,  bool isArchived,  int sortOrder,  String? cardLast4, @NullableDecimalStringConverter()  Decimal? creditLimit,  int? gracePeriodDays,  int? reminderDaysBefore, @NullableDecimalStringConverter()  Decimal? targetAmount,  String? bankName,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _AccountModel():
return $default(_that.id,_that.name,_that.accountType,_that.currencyCode,_that.balance,_that.includeInNetWorth,_that.isArchived,_that.sortOrder,_that.cardLast4,_that.creditLimit,_that.gracePeriodDays,_that.reminderDaysBefore,_that.targetAmount,_that.bankName,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  AccountType accountType,  String currencyCode, @DecimalStringConverter()  Decimal balance,  bool includeInNetWorth,  bool isArchived,  int sortOrder,  String? cardLast4, @NullableDecimalStringConverter()  Decimal? creditLimit,  int? gracePeriodDays,  int? reminderDaysBefore, @NullableDecimalStringConverter()  Decimal? targetAmount,  String? bankName,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _AccountModel() when $default != null:
return $default(_that.id,_that.name,_that.accountType,_that.currencyCode,_that.balance,_that.includeInNetWorth,_that.isArchived,_that.sortOrder,_that.cardLast4,_that.creditLimit,_that.gracePeriodDays,_that.reminderDaysBefore,_that.targetAmount,_that.bankName,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccountModel implements AccountModel {
  const _AccountModel({required this.id, required this.name, required this.accountType, required this.currencyCode, @DecimalStringConverter() required this.balance, this.includeInNetWorth = true, this.isArchived = false, this.sortOrder = 0, this.cardLast4, @NullableDecimalStringConverter() this.creditLimit, this.gracePeriodDays, this.reminderDaysBefore, @NullableDecimalStringConverter() this.targetAmount, this.bankName, required this.createdAt, required this.updatedAt});
  factory _AccountModel.fromJson(Map<String, dynamic> json) => _$AccountModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  AccountType accountType;
@override final  String currencyCode;
@override@DecimalStringConverter() final  Decimal balance;
@override@JsonKey() final  bool includeInNetWorth;
@override@JsonKey() final  bool isArchived;
@override@JsonKey() final  int sortOrder;
@override final  String? cardLast4;
@override@NullableDecimalStringConverter() final  Decimal? creditLimit;
@override final  int? gracePeriodDays;
@override final  int? reminderDaysBefore;
@override@NullableDecimalStringConverter() final  Decimal? targetAmount;
@override final  String? bankName;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of AccountModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountModelCopyWith<_AccountModel> get copyWith => __$AccountModelCopyWithImpl<_AccountModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.accountType, accountType) || other.accountType == accountType)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.includeInNetWorth, includeInNetWorth) || other.includeInNetWorth == includeInNetWorth)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.cardLast4, cardLast4) || other.cardLast4 == cardLast4)&&(identical(other.creditLimit, creditLimit) || other.creditLimit == creditLimit)&&(identical(other.gracePeriodDays, gracePeriodDays) || other.gracePeriodDays == gracePeriodDays)&&(identical(other.reminderDaysBefore, reminderDaysBefore) || other.reminderDaysBefore == reminderDaysBefore)&&(identical(other.targetAmount, targetAmount) || other.targetAmount == targetAmount)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,accountType,currencyCode,balance,includeInNetWorth,isArchived,sortOrder,cardLast4,creditLimit,gracePeriodDays,reminderDaysBefore,targetAmount,bankName,createdAt,updatedAt);
}

@override
String toString() {
    return 'AccountModel(id: $id, name: $name, accountType: $accountType, currencyCode: $currencyCode, balance: $balance, includeInNetWorth: $includeInNetWorth, isArchived: $isArchived, sortOrder: $sortOrder, cardLast4: $cardLast4, creditLimit: $creditLimit, gracePeriodDays: $gracePeriodDays, reminderDaysBefore: $reminderDaysBefore, targetAmount: $targetAmount, bankName: $bankName, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$AccountModelCopyWith<$Res> implements $AccountModelCopyWith<$Res> {
  factory _$AccountModelCopyWith(_AccountModel value, $Res Function(_AccountModel) _then) = __$AccountModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, AccountType accountType, String currencyCode,@DecimalStringConverter() Decimal balance, bool includeInNetWorth, bool isArchived, int sortOrder, String? cardLast4,@NullableDecimalStringConverter() Decimal? creditLimit, int? gracePeriodDays, int? reminderDaysBefore,@NullableDecimalStringConverter() Decimal? targetAmount, String? bankName, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$AccountModelCopyWithImpl<$Res>
    implements _$AccountModelCopyWith<$Res> {
  __$AccountModelCopyWithImpl(this._self, this._then);

  final _AccountModel _self;
  final $Res Function(_AccountModel) _then;

/// Create a copy of AccountModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? accountType = null,Object? currencyCode = null,Object? balance = null,Object? includeInNetWorth = null,Object? isArchived = null,Object? sortOrder = null,Object? cardLast4 = freezed,Object? creditLimit = freezed,Object? gracePeriodDays = freezed,Object? reminderDaysBefore = freezed,Object? targetAmount = freezed,Object? bankName = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_AccountModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,accountType: null == accountType ? _self.accountType : accountType // ignore: cast_nullable_to_non_nullable
as AccountType,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as Decimal,includeInNetWorth: null == includeInNetWorth ? _self.includeInNetWorth : includeInNetWorth // ignore: cast_nullable_to_non_nullable
as bool,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,cardLast4: freezed == cardLast4 ? _self.cardLast4 : cardLast4 // ignore: cast_nullable_to_non_nullable
as String?,creditLimit: freezed == creditLimit ? _self.creditLimit : creditLimit // ignore: cast_nullable_to_non_nullable
as Decimal?,gracePeriodDays: freezed == gracePeriodDays ? _self.gracePeriodDays : gracePeriodDays // ignore: cast_nullable_to_non_nullable
as int?,reminderDaysBefore: freezed == reminderDaysBefore ? _self.reminderDaysBefore : reminderDaysBefore // ignore: cast_nullable_to_non_nullable
as int?,targetAmount: freezed == targetAmount ? _self.targetAmount : targetAmount // ignore: cast_nullable_to_non_nullable
as Decimal?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$TransactionModel {

 String get id; String get accountId; TransactionType get type;@DecimalStringConverter() Decimal get amount;@DecimalStringConverter() Decimal get signedDelta; String get currencyCode;@DecimalStringConverter() Decimal get fxRateSnapshot; String get baseCurrencyCode; String? get categoryKey; String? get transferGroupId; String? get linkedTransactionId; String? get counterpartyAccountId;@NullableDecimalStringConverter() Decimal? get feeAmount; String? get cashFlowEventId; String? get note; DateTime get occurredAt; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of TransactionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionModelCopyWith<TransactionModel> get copyWith => _$TransactionModelCopyWithImpl<TransactionModel>(this as TransactionModel, _$identity);

  /// Serializes this TransactionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TransactionModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.signedDelta, _this.signedDelta) || other.signedDelta == _this.signedDelta)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.fxRateSnapshot, _this.fxRateSnapshot) || other.fxRateSnapshot == _this.fxRateSnapshot)&&(identical(other.baseCurrencyCode, _this.baseCurrencyCode) || other.baseCurrencyCode == _this.baseCurrencyCode)&&(identical(other.categoryKey, _this.categoryKey) || other.categoryKey == _this.categoryKey)&&(identical(other.transferGroupId, _this.transferGroupId) || other.transferGroupId == _this.transferGroupId)&&(identical(other.linkedTransactionId, _this.linkedTransactionId) || other.linkedTransactionId == _this.linkedTransactionId)&&(identical(other.counterpartyAccountId, _this.counterpartyAccountId) || other.counterpartyAccountId == _this.counterpartyAccountId)&&(identical(other.feeAmount, _this.feeAmount) || other.feeAmount == _this.feeAmount)&&(identical(other.cashFlowEventId, _this.cashFlowEventId) || other.cashFlowEventId == _this.cashFlowEventId)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.occurredAt, _this.occurredAt) || other.occurredAt == _this.occurredAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TransactionModel;
  return Object.hash(runtimeType,_this.id,_this.accountId,_this.type,_this.amount,_this.signedDelta,_this.currencyCode,_this.fxRateSnapshot,_this.baseCurrencyCode,_this.categoryKey,_this.transferGroupId,_this.linkedTransactionId,_this.counterpartyAccountId,_this.feeAmount,_this.cashFlowEventId,_this.note,_this.occurredAt,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as TransactionModel;
  return 'TransactionModel(id: ${_this.id}, accountId: ${_this.accountId}, type: ${_this.type}, amount: ${_this.amount}, signedDelta: ${_this.signedDelta}, currencyCode: ${_this.currencyCode}, fxRateSnapshot: ${_this.fxRateSnapshot}, baseCurrencyCode: ${_this.baseCurrencyCode}, categoryKey: ${_this.categoryKey}, transferGroupId: ${_this.transferGroupId}, linkedTransactionId: ${_this.linkedTransactionId}, counterpartyAccountId: ${_this.counterpartyAccountId}, feeAmount: ${_this.feeAmount}, cashFlowEventId: ${_this.cashFlowEventId}, note: ${_this.note}, occurredAt: ${_this.occurredAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $TransactionModelCopyWith<$Res>  {
  factory $TransactionModelCopyWith(TransactionModel value, $Res Function(TransactionModel) _then) = _$TransactionModelCopyWithImpl;
@useResult
$Res call({
 String id, String accountId, TransactionType type,@DecimalStringConverter() Decimal amount,@DecimalStringConverter() Decimal signedDelta, String currencyCode,@DecimalStringConverter() Decimal fxRateSnapshot, String baseCurrencyCode, String? categoryKey, String? transferGroupId, String? linkedTransactionId, String? counterpartyAccountId,@NullableDecimalStringConverter() Decimal? feeAmount, String? cashFlowEventId, String? note, DateTime occurredAt, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$TransactionModelCopyWithImpl<$Res>
    implements $TransactionModelCopyWith<$Res> {
  _$TransactionModelCopyWithImpl(this._self, this._then);

  final TransactionModel _self;
  final $Res Function(TransactionModel) _then;

/// Create a copy of TransactionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? accountId = null,Object? type = null,Object? amount = null,Object? signedDelta = null,Object? currencyCode = null,Object? fxRateSnapshot = null,Object? baseCurrencyCode = null,Object? categoryKey = freezed,Object? transferGroupId = freezed,Object? linkedTransactionId = freezed,Object? counterpartyAccountId = freezed,Object? feeAmount = freezed,Object? cashFlowEventId = freezed,Object? note = freezed,Object? occurredAt = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(TransactionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Decimal,signedDelta: null == signedDelta ? _self.signedDelta : signedDelta // ignore: cast_nullable_to_non_nullable
as Decimal,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,fxRateSnapshot: null == fxRateSnapshot ? _self.fxRateSnapshot : fxRateSnapshot // ignore: cast_nullable_to_non_nullable
as Decimal,baseCurrencyCode: null == baseCurrencyCode ? _self.baseCurrencyCode : baseCurrencyCode // ignore: cast_nullable_to_non_nullable
as String,categoryKey: freezed == categoryKey ? _self.categoryKey : categoryKey // ignore: cast_nullable_to_non_nullable
as String?,transferGroupId: freezed == transferGroupId ? _self.transferGroupId : transferGroupId // ignore: cast_nullable_to_non_nullable
as String?,linkedTransactionId: freezed == linkedTransactionId ? _self.linkedTransactionId : linkedTransactionId // ignore: cast_nullable_to_non_nullable
as String?,counterpartyAccountId: freezed == counterpartyAccountId ? _self.counterpartyAccountId : counterpartyAccountId // ignore: cast_nullable_to_non_nullable
as String?,feeAmount: freezed == feeAmount ? _self.feeAmount : feeAmount // ignore: cast_nullable_to_non_nullable
as Decimal?,cashFlowEventId: freezed == cashFlowEventId ? _self.cashFlowEventId : cashFlowEventId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionModel].
extension TransactionModelPatterns on TransactionModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionModel value)  $default,){
final _that = this;
switch (_that) {
case _TransactionModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionModel value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String accountId,  TransactionType type, @DecimalStringConverter()  Decimal amount, @DecimalStringConverter()  Decimal signedDelta,  String currencyCode, @DecimalStringConverter()  Decimal fxRateSnapshot,  String baseCurrencyCode,  String? categoryKey,  String? transferGroupId,  String? linkedTransactionId,  String? counterpartyAccountId, @NullableDecimalStringConverter()  Decimal? feeAmount,  String? cashFlowEventId,  String? note,  DateTime occurredAt,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionModel() when $default != null:
return $default(_that.id,_that.accountId,_that.type,_that.amount,_that.signedDelta,_that.currencyCode,_that.fxRateSnapshot,_that.baseCurrencyCode,_that.categoryKey,_that.transferGroupId,_that.linkedTransactionId,_that.counterpartyAccountId,_that.feeAmount,_that.cashFlowEventId,_that.note,_that.occurredAt,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String accountId,  TransactionType type, @DecimalStringConverter()  Decimal amount, @DecimalStringConverter()  Decimal signedDelta,  String currencyCode, @DecimalStringConverter()  Decimal fxRateSnapshot,  String baseCurrencyCode,  String? categoryKey,  String? transferGroupId,  String? linkedTransactionId,  String? counterpartyAccountId, @NullableDecimalStringConverter()  Decimal? feeAmount,  String? cashFlowEventId,  String? note,  DateTime occurredAt,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _TransactionModel():
return $default(_that.id,_that.accountId,_that.type,_that.amount,_that.signedDelta,_that.currencyCode,_that.fxRateSnapshot,_that.baseCurrencyCode,_that.categoryKey,_that.transferGroupId,_that.linkedTransactionId,_that.counterpartyAccountId,_that.feeAmount,_that.cashFlowEventId,_that.note,_that.occurredAt,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String accountId,  TransactionType type, @DecimalStringConverter()  Decimal amount, @DecimalStringConverter()  Decimal signedDelta,  String currencyCode, @DecimalStringConverter()  Decimal fxRateSnapshot,  String baseCurrencyCode,  String? categoryKey,  String? transferGroupId,  String? linkedTransactionId,  String? counterpartyAccountId, @NullableDecimalStringConverter()  Decimal? feeAmount,  String? cashFlowEventId,  String? note,  DateTime occurredAt,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _TransactionModel() when $default != null:
return $default(_that.id,_that.accountId,_that.type,_that.amount,_that.signedDelta,_that.currencyCode,_that.fxRateSnapshot,_that.baseCurrencyCode,_that.categoryKey,_that.transferGroupId,_that.linkedTransactionId,_that.counterpartyAccountId,_that.feeAmount,_that.cashFlowEventId,_that.note,_that.occurredAt,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TransactionModel implements TransactionModel {
  const _TransactionModel({required this.id, required this.accountId, required this.type, @DecimalStringConverter() required this.amount, @DecimalStringConverter() required this.signedDelta, required this.currencyCode, @DecimalStringConverter() required this.fxRateSnapshot, required this.baseCurrencyCode, this.categoryKey, this.transferGroupId, this.linkedTransactionId, this.counterpartyAccountId, @NullableDecimalStringConverter() this.feeAmount, this.cashFlowEventId, this.note, required this.occurredAt, required this.createdAt, required this.updatedAt});
  factory _TransactionModel.fromJson(Map<String, dynamic> json) => _$TransactionModelFromJson(json);

@override final  String id;
@override final  String accountId;
@override final  TransactionType type;
@override@DecimalStringConverter() final  Decimal amount;
@override@DecimalStringConverter() final  Decimal signedDelta;
@override final  String currencyCode;
@override@DecimalStringConverter() final  Decimal fxRateSnapshot;
@override final  String baseCurrencyCode;
@override final  String? categoryKey;
@override final  String? transferGroupId;
@override final  String? linkedTransactionId;
@override final  String? counterpartyAccountId;
@override@NullableDecimalStringConverter() final  Decimal? feeAmount;
@override final  String? cashFlowEventId;
@override final  String? note;
@override final  DateTime occurredAt;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of TransactionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionModelCopyWith<_TransactionModel> get copyWith => __$TransactionModelCopyWithImpl<_TransactionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.signedDelta, signedDelta) || other.signedDelta == signedDelta)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.fxRateSnapshot, fxRateSnapshot) || other.fxRateSnapshot == fxRateSnapshot)&&(identical(other.baseCurrencyCode, baseCurrencyCode) || other.baseCurrencyCode == baseCurrencyCode)&&(identical(other.categoryKey, categoryKey) || other.categoryKey == categoryKey)&&(identical(other.transferGroupId, transferGroupId) || other.transferGroupId == transferGroupId)&&(identical(other.linkedTransactionId, linkedTransactionId) || other.linkedTransactionId == linkedTransactionId)&&(identical(other.counterpartyAccountId, counterpartyAccountId) || other.counterpartyAccountId == counterpartyAccountId)&&(identical(other.feeAmount, feeAmount) || other.feeAmount == feeAmount)&&(identical(other.cashFlowEventId, cashFlowEventId) || other.cashFlowEventId == cashFlowEventId)&&(identical(other.note, note) || other.note == note)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,accountId,type,amount,signedDelta,currencyCode,fxRateSnapshot,baseCurrencyCode,categoryKey,transferGroupId,linkedTransactionId,counterpartyAccountId,feeAmount,cashFlowEventId,note,occurredAt,createdAt,updatedAt);
}

@override
String toString() {
    return 'TransactionModel(id: $id, accountId: $accountId, type: $type, amount: $amount, signedDelta: $signedDelta, currencyCode: $currencyCode, fxRateSnapshot: $fxRateSnapshot, baseCurrencyCode: $baseCurrencyCode, categoryKey: $categoryKey, transferGroupId: $transferGroupId, linkedTransactionId: $linkedTransactionId, counterpartyAccountId: $counterpartyAccountId, feeAmount: $feeAmount, cashFlowEventId: $cashFlowEventId, note: $note, occurredAt: $occurredAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$TransactionModelCopyWith<$Res> implements $TransactionModelCopyWith<$Res> {
  factory _$TransactionModelCopyWith(_TransactionModel value, $Res Function(_TransactionModel) _then) = __$TransactionModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String accountId, TransactionType type,@DecimalStringConverter() Decimal amount,@DecimalStringConverter() Decimal signedDelta, String currencyCode,@DecimalStringConverter() Decimal fxRateSnapshot, String baseCurrencyCode, String? categoryKey, String? transferGroupId, String? linkedTransactionId, String? counterpartyAccountId,@NullableDecimalStringConverter() Decimal? feeAmount, String? cashFlowEventId, String? note, DateTime occurredAt, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$TransactionModelCopyWithImpl<$Res>
    implements _$TransactionModelCopyWith<$Res> {
  __$TransactionModelCopyWithImpl(this._self, this._then);

  final _TransactionModel _self;
  final $Res Function(_TransactionModel) _then;

/// Create a copy of TransactionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? accountId = null,Object? type = null,Object? amount = null,Object? signedDelta = null,Object? currencyCode = null,Object? fxRateSnapshot = null,Object? baseCurrencyCode = null,Object? categoryKey = freezed,Object? transferGroupId = freezed,Object? linkedTransactionId = freezed,Object? counterpartyAccountId = freezed,Object? feeAmount = freezed,Object? cashFlowEventId = freezed,Object? note = freezed,Object? occurredAt = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_TransactionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Decimal,signedDelta: null == signedDelta ? _self.signedDelta : signedDelta // ignore: cast_nullable_to_non_nullable
as Decimal,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,fxRateSnapshot: null == fxRateSnapshot ? _self.fxRateSnapshot : fxRateSnapshot // ignore: cast_nullable_to_non_nullable
as Decimal,baseCurrencyCode: null == baseCurrencyCode ? _self.baseCurrencyCode : baseCurrencyCode // ignore: cast_nullable_to_non_nullable
as String,categoryKey: freezed == categoryKey ? _self.categoryKey : categoryKey // ignore: cast_nullable_to_non_nullable
as String?,transferGroupId: freezed == transferGroupId ? _self.transferGroupId : transferGroupId // ignore: cast_nullable_to_non_nullable
as String?,linkedTransactionId: freezed == linkedTransactionId ? _self.linkedTransactionId : linkedTransactionId // ignore: cast_nullable_to_non_nullable
as String?,counterpartyAccountId: freezed == counterpartyAccountId ? _self.counterpartyAccountId : counterpartyAccountId // ignore: cast_nullable_to_non_nullable
as String?,feeAmount: freezed == feeAmount ? _self.feeAmount : feeAmount // ignore: cast_nullable_to_non_nullable
as Decimal?,cashFlowEventId: freezed == cashFlowEventId ? _self.cashFlowEventId : cashFlowEventId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
