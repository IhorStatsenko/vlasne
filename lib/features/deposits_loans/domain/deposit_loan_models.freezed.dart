// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deposit_loan_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DepositModel {

 String get id; String get name;@DecimalStringConverter() Decimal get principalAmount; String get currencyCode;@DecimalStringConverter() Decimal get annualRate; String get startDate; String get endDate; DepositPayoutType get payoutType; DepositTaxMode get taxMode;@DecimalStringConverter() Decimal get taxRate; ContractStatus get status; String? get targetAccountId; String? get closedAt; bool get includeInNetWorth; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of DepositModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DepositModelCopyWith<DepositModel> get copyWith => _$DepositModelCopyWithImpl<DepositModel>(this as DepositModel, _$identity);

  /// Serializes this DepositModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DepositModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DepositModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.principalAmount, _this.principalAmount) || other.principalAmount == _this.principalAmount)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.annualRate, _this.annualRate) || other.annualRate == _this.annualRate)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.payoutType, _this.payoutType) || other.payoutType == _this.payoutType)&&(identical(other.taxMode, _this.taxMode) || other.taxMode == _this.taxMode)&&(identical(other.taxRate, _this.taxRate) || other.taxRate == _this.taxRate)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.targetAccountId, _this.targetAccountId) || other.targetAccountId == _this.targetAccountId)&&(identical(other.closedAt, _this.closedAt) || other.closedAt == _this.closedAt)&&(identical(other.includeInNetWorth, _this.includeInNetWorth) || other.includeInNetWorth == _this.includeInNetWorth)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DepositModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.principalAmount,_this.currencyCode,_this.annualRate,_this.startDate,_this.endDate,_this.payoutType,_this.taxMode,_this.taxRate,_this.status,_this.targetAccountId,_this.closedAt,_this.includeInNetWorth,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as DepositModel;
  return 'DepositModel(id: ${_this.id}, name: ${_this.name}, principalAmount: ${_this.principalAmount}, currencyCode: ${_this.currencyCode}, annualRate: ${_this.annualRate}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, payoutType: ${_this.payoutType}, taxMode: ${_this.taxMode}, taxRate: ${_this.taxRate}, status: ${_this.status}, targetAccountId: ${_this.targetAccountId}, closedAt: ${_this.closedAt}, includeInNetWorth: ${_this.includeInNetWorth}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $DepositModelCopyWith<$Res>  {
  factory $DepositModelCopyWith(DepositModel value, $Res Function(DepositModel) _then) = _$DepositModelCopyWithImpl;
@useResult
$Res call({
 String id, String name,@DecimalStringConverter() Decimal principalAmount, String currencyCode,@DecimalStringConverter() Decimal annualRate, String startDate, String endDate, DepositPayoutType payoutType, DepositTaxMode taxMode,@DecimalStringConverter() Decimal taxRate, ContractStatus status, String? targetAccountId, String? closedAt, bool includeInNetWorth, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$DepositModelCopyWithImpl<$Res>
    implements $DepositModelCopyWith<$Res> {
  _$DepositModelCopyWithImpl(this._self, this._then);

  final DepositModel _self;
  final $Res Function(DepositModel) _then;

/// Create a copy of DepositModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? principalAmount = null,Object? currencyCode = null,Object? annualRate = null,Object? startDate = null,Object? endDate = null,Object? payoutType = null,Object? taxMode = null,Object? taxRate = null,Object? status = null,Object? targetAccountId = freezed,Object? closedAt = freezed,Object? includeInNetWorth = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(DepositModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,principalAmount: null == principalAmount ? _self.principalAmount : principalAmount // ignore: cast_nullable_to_non_nullable
as Decimal,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,annualRate: null == annualRate ? _self.annualRate : annualRate // ignore: cast_nullable_to_non_nullable
as Decimal,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String,payoutType: null == payoutType ? _self.payoutType : payoutType // ignore: cast_nullable_to_non_nullable
as DepositPayoutType,taxMode: null == taxMode ? _self.taxMode : taxMode // ignore: cast_nullable_to_non_nullable
as DepositTaxMode,taxRate: null == taxRate ? _self.taxRate : taxRate // ignore: cast_nullable_to_non_nullable
as Decimal,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ContractStatus,targetAccountId: freezed == targetAccountId ? _self.targetAccountId : targetAccountId // ignore: cast_nullable_to_non_nullable
as String?,closedAt: freezed == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as String?,includeInNetWorth: null == includeInNetWorth ? _self.includeInNetWorth : includeInNetWorth // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [DepositModel].
extension DepositModelPatterns on DepositModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DepositModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DepositModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DepositModel value)  $default,){
final _that = this;
switch (_that) {
case _DepositModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DepositModel value)?  $default,){
final _that = this;
switch (_that) {
case _DepositModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @DecimalStringConverter()  Decimal principalAmount,  String currencyCode, @DecimalStringConverter()  Decimal annualRate,  String startDate,  String endDate,  DepositPayoutType payoutType,  DepositTaxMode taxMode, @DecimalStringConverter()  Decimal taxRate,  ContractStatus status,  String? targetAccountId,  String? closedAt,  bool includeInNetWorth,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DepositModel() when $default != null:
return $default(_that.id,_that.name,_that.principalAmount,_that.currencyCode,_that.annualRate,_that.startDate,_that.endDate,_that.payoutType,_that.taxMode,_that.taxRate,_that.status,_that.targetAccountId,_that.closedAt,_that.includeInNetWorth,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @DecimalStringConverter()  Decimal principalAmount,  String currencyCode, @DecimalStringConverter()  Decimal annualRate,  String startDate,  String endDate,  DepositPayoutType payoutType,  DepositTaxMode taxMode, @DecimalStringConverter()  Decimal taxRate,  ContractStatus status,  String? targetAccountId,  String? closedAt,  bool includeInNetWorth,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _DepositModel():
return $default(_that.id,_that.name,_that.principalAmount,_that.currencyCode,_that.annualRate,_that.startDate,_that.endDate,_that.payoutType,_that.taxMode,_that.taxRate,_that.status,_that.targetAccountId,_that.closedAt,_that.includeInNetWorth,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @DecimalStringConverter()  Decimal principalAmount,  String currencyCode, @DecimalStringConverter()  Decimal annualRate,  String startDate,  String endDate,  DepositPayoutType payoutType,  DepositTaxMode taxMode, @DecimalStringConverter()  Decimal taxRate,  ContractStatus status,  String? targetAccountId,  String? closedAt,  bool includeInNetWorth,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _DepositModel() when $default != null:
return $default(_that.id,_that.name,_that.principalAmount,_that.currencyCode,_that.annualRate,_that.startDate,_that.endDate,_that.payoutType,_that.taxMode,_that.taxRate,_that.status,_that.targetAccountId,_that.closedAt,_that.includeInNetWorth,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DepositModel implements DepositModel {
  const _DepositModel({required this.id, required this.name, @DecimalStringConverter() required this.principalAmount, required this.currencyCode, @DecimalStringConverter() required this.annualRate, required this.startDate, required this.endDate, required this.payoutType, this.taxMode = DepositTaxMode.bankTaxAgent, @DecimalStringConverter() required this.taxRate, this.status = ContractStatus.active, this.targetAccountId, this.closedAt, this.includeInNetWorth = true, required this.createdAt, required this.updatedAt});
  factory _DepositModel.fromJson(Map<String, dynamic> json) => _$DepositModelFromJson(json);

@override final  String id;
@override final  String name;
@override@DecimalStringConverter() final  Decimal principalAmount;
@override final  String currencyCode;
@override@DecimalStringConverter() final  Decimal annualRate;
@override final  String startDate;
@override final  String endDate;
@override final  DepositPayoutType payoutType;
@override@JsonKey() final  DepositTaxMode taxMode;
@override@DecimalStringConverter() final  Decimal taxRate;
@override@JsonKey() final  ContractStatus status;
@override final  String? targetAccountId;
@override final  String? closedAt;
@override@JsonKey() final  bool includeInNetWorth;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of DepositModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DepositModelCopyWith<_DepositModel> get copyWith => __$DepositModelCopyWithImpl<_DepositModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DepositModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DepositModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.principalAmount, principalAmount) || other.principalAmount == principalAmount)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.annualRate, annualRate) || other.annualRate == annualRate)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.payoutType, payoutType) || other.payoutType == payoutType)&&(identical(other.taxMode, taxMode) || other.taxMode == taxMode)&&(identical(other.taxRate, taxRate) || other.taxRate == taxRate)&&(identical(other.status, status) || other.status == status)&&(identical(other.targetAccountId, targetAccountId) || other.targetAccountId == targetAccountId)&&(identical(other.closedAt, closedAt) || other.closedAt == closedAt)&&(identical(other.includeInNetWorth, includeInNetWorth) || other.includeInNetWorth == includeInNetWorth)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,principalAmount,currencyCode,annualRate,startDate,endDate,payoutType,taxMode,taxRate,status,targetAccountId,closedAt,includeInNetWorth,createdAt,updatedAt);
}

@override
String toString() {
    return 'DepositModel(id: $id, name: $name, principalAmount: $principalAmount, currencyCode: $currencyCode, annualRate: $annualRate, startDate: $startDate, endDate: $endDate, payoutType: $payoutType, taxMode: $taxMode, taxRate: $taxRate, status: $status, targetAccountId: $targetAccountId, closedAt: $closedAt, includeInNetWorth: $includeInNetWorth, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$DepositModelCopyWith<$Res> implements $DepositModelCopyWith<$Res> {
  factory _$DepositModelCopyWith(_DepositModel value, $Res Function(_DepositModel) _then) = __$DepositModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@DecimalStringConverter() Decimal principalAmount, String currencyCode,@DecimalStringConverter() Decimal annualRate, String startDate, String endDate, DepositPayoutType payoutType, DepositTaxMode taxMode,@DecimalStringConverter() Decimal taxRate, ContractStatus status, String? targetAccountId, String? closedAt, bool includeInNetWorth, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$DepositModelCopyWithImpl<$Res>
    implements _$DepositModelCopyWith<$Res> {
  __$DepositModelCopyWithImpl(this._self, this._then);

  final _DepositModel _self;
  final $Res Function(_DepositModel) _then;

/// Create a copy of DepositModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? principalAmount = null,Object? currencyCode = null,Object? annualRate = null,Object? startDate = null,Object? endDate = null,Object? payoutType = null,Object? taxMode = null,Object? taxRate = null,Object? status = null,Object? targetAccountId = freezed,Object? closedAt = freezed,Object? includeInNetWorth = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_DepositModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,principalAmount: null == principalAmount ? _self.principalAmount : principalAmount // ignore: cast_nullable_to_non_nullable
as Decimal,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,annualRate: null == annualRate ? _self.annualRate : annualRate // ignore: cast_nullable_to_non_nullable
as Decimal,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String,payoutType: null == payoutType ? _self.payoutType : payoutType // ignore: cast_nullable_to_non_nullable
as DepositPayoutType,taxMode: null == taxMode ? _self.taxMode : taxMode // ignore: cast_nullable_to_non_nullable
as DepositTaxMode,taxRate: null == taxRate ? _self.taxRate : taxRate // ignore: cast_nullable_to_non_nullable
as Decimal,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ContractStatus,targetAccountId: freezed == targetAccountId ? _self.targetAccountId : targetAccountId // ignore: cast_nullable_to_non_nullable
as String?,closedAt: freezed == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as String?,includeInNetWorth: null == includeInNetWorth ? _self.includeInNetWorth : includeInNetWorth // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$LoanModel {

 String get id; String get name;@DecimalStringConverter() Decimal get initialAmount;@DecimalStringConverter() Decimal get currentDebt; String get currencyCode; String get startDate; String? get estimatedEndDate;@NullableDecimalStringConverter() Decimal? get monthlyPayment; int? get paymentDay; ContractStatus get status; bool get includeInNetWorth; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of LoanModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoanModelCopyWith<LoanModel> get copyWith => _$LoanModelCopyWithImpl<LoanModel>(this as LoanModel, _$identity);

  /// Serializes this LoanModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LoanModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoanModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.initialAmount, _this.initialAmount) || other.initialAmount == _this.initialAmount)&&(identical(other.currentDebt, _this.currentDebt) || other.currentDebt == _this.currentDebt)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.estimatedEndDate, _this.estimatedEndDate) || other.estimatedEndDate == _this.estimatedEndDate)&&(identical(other.monthlyPayment, _this.monthlyPayment) || other.monthlyPayment == _this.monthlyPayment)&&(identical(other.paymentDay, _this.paymentDay) || other.paymentDay == _this.paymentDay)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.includeInNetWorth, _this.includeInNetWorth) || other.includeInNetWorth == _this.includeInNetWorth)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LoanModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.initialAmount,_this.currentDebt,_this.currencyCode,_this.startDate,_this.estimatedEndDate,_this.monthlyPayment,_this.paymentDay,_this.status,_this.includeInNetWorth,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as LoanModel;
  return 'LoanModel(id: ${_this.id}, name: ${_this.name}, initialAmount: ${_this.initialAmount}, currentDebt: ${_this.currentDebt}, currencyCode: ${_this.currencyCode}, startDate: ${_this.startDate}, estimatedEndDate: ${_this.estimatedEndDate}, monthlyPayment: ${_this.monthlyPayment}, paymentDay: ${_this.paymentDay}, status: ${_this.status}, includeInNetWorth: ${_this.includeInNetWorth}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $LoanModelCopyWith<$Res>  {
  factory $LoanModelCopyWith(LoanModel value, $Res Function(LoanModel) _then) = _$LoanModelCopyWithImpl;
@useResult
$Res call({
 String id, String name,@DecimalStringConverter() Decimal initialAmount,@DecimalStringConverter() Decimal currentDebt, String currencyCode, String startDate, String? estimatedEndDate,@NullableDecimalStringConverter() Decimal? monthlyPayment, int? paymentDay, ContractStatus status, bool includeInNetWorth, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$LoanModelCopyWithImpl<$Res>
    implements $LoanModelCopyWith<$Res> {
  _$LoanModelCopyWithImpl(this._self, this._then);

  final LoanModel _self;
  final $Res Function(LoanModel) _then;

/// Create a copy of LoanModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? initialAmount = null,Object? currentDebt = null,Object? currencyCode = null,Object? startDate = null,Object? estimatedEndDate = freezed,Object? monthlyPayment = freezed,Object? paymentDay = freezed,Object? status = null,Object? includeInNetWorth = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(LoanModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,initialAmount: null == initialAmount ? _self.initialAmount : initialAmount // ignore: cast_nullable_to_non_nullable
as Decimal,currentDebt: null == currentDebt ? _self.currentDebt : currentDebt // ignore: cast_nullable_to_non_nullable
as Decimal,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,estimatedEndDate: freezed == estimatedEndDate ? _self.estimatedEndDate : estimatedEndDate // ignore: cast_nullable_to_non_nullable
as String?,monthlyPayment: freezed == monthlyPayment ? _self.monthlyPayment : monthlyPayment // ignore: cast_nullable_to_non_nullable
as Decimal?,paymentDay: freezed == paymentDay ? _self.paymentDay : paymentDay // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ContractStatus,includeInNetWorth: null == includeInNetWorth ? _self.includeInNetWorth : includeInNetWorth // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [LoanModel].
extension LoanModelPatterns on LoanModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoanModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoanModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoanModel value)  $default,){
final _that = this;
switch (_that) {
case _LoanModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoanModel value)?  $default,){
final _that = this;
switch (_that) {
case _LoanModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @DecimalStringConverter()  Decimal initialAmount, @DecimalStringConverter()  Decimal currentDebt,  String currencyCode,  String startDate,  String? estimatedEndDate, @NullableDecimalStringConverter()  Decimal? monthlyPayment,  int? paymentDay,  ContractStatus status,  bool includeInNetWorth,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoanModel() when $default != null:
return $default(_that.id,_that.name,_that.initialAmount,_that.currentDebt,_that.currencyCode,_that.startDate,_that.estimatedEndDate,_that.monthlyPayment,_that.paymentDay,_that.status,_that.includeInNetWorth,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @DecimalStringConverter()  Decimal initialAmount, @DecimalStringConverter()  Decimal currentDebt,  String currencyCode,  String startDate,  String? estimatedEndDate, @NullableDecimalStringConverter()  Decimal? monthlyPayment,  int? paymentDay,  ContractStatus status,  bool includeInNetWorth,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _LoanModel():
return $default(_that.id,_that.name,_that.initialAmount,_that.currentDebt,_that.currencyCode,_that.startDate,_that.estimatedEndDate,_that.monthlyPayment,_that.paymentDay,_that.status,_that.includeInNetWorth,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @DecimalStringConverter()  Decimal initialAmount, @DecimalStringConverter()  Decimal currentDebt,  String currencyCode,  String startDate,  String? estimatedEndDate, @NullableDecimalStringConverter()  Decimal? monthlyPayment,  int? paymentDay,  ContractStatus status,  bool includeInNetWorth,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _LoanModel() when $default != null:
return $default(_that.id,_that.name,_that.initialAmount,_that.currentDebt,_that.currencyCode,_that.startDate,_that.estimatedEndDate,_that.monthlyPayment,_that.paymentDay,_that.status,_that.includeInNetWorth,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoanModel implements LoanModel {
  const _LoanModel({required this.id, required this.name, @DecimalStringConverter() required this.initialAmount, @DecimalStringConverter() required this.currentDebt, required this.currencyCode, required this.startDate, this.estimatedEndDate, @NullableDecimalStringConverter() this.monthlyPayment, this.paymentDay, this.status = ContractStatus.active, this.includeInNetWorth = true, required this.createdAt, required this.updatedAt});
  factory _LoanModel.fromJson(Map<String, dynamic> json) => _$LoanModelFromJson(json);

@override final  String id;
@override final  String name;
@override@DecimalStringConverter() final  Decimal initialAmount;
@override@DecimalStringConverter() final  Decimal currentDebt;
@override final  String currencyCode;
@override final  String startDate;
@override final  String? estimatedEndDate;
@override@NullableDecimalStringConverter() final  Decimal? monthlyPayment;
@override final  int? paymentDay;
@override@JsonKey() final  ContractStatus status;
@override@JsonKey() final  bool includeInNetWorth;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of LoanModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoanModelCopyWith<_LoanModel> get copyWith => __$LoanModelCopyWithImpl<_LoanModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoanModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoanModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.initialAmount, initialAmount) || other.initialAmount == initialAmount)&&(identical(other.currentDebt, currentDebt) || other.currentDebt == currentDebt)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.estimatedEndDate, estimatedEndDate) || other.estimatedEndDate == estimatedEndDate)&&(identical(other.monthlyPayment, monthlyPayment) || other.monthlyPayment == monthlyPayment)&&(identical(other.paymentDay, paymentDay) || other.paymentDay == paymentDay)&&(identical(other.status, status) || other.status == status)&&(identical(other.includeInNetWorth, includeInNetWorth) || other.includeInNetWorth == includeInNetWorth)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,initialAmount,currentDebt,currencyCode,startDate,estimatedEndDate,monthlyPayment,paymentDay,status,includeInNetWorth,createdAt,updatedAt);
}

@override
String toString() {
    return 'LoanModel(id: $id, name: $name, initialAmount: $initialAmount, currentDebt: $currentDebt, currencyCode: $currencyCode, startDate: $startDate, estimatedEndDate: $estimatedEndDate, monthlyPayment: $monthlyPayment, paymentDay: $paymentDay, status: $status, includeInNetWorth: $includeInNetWorth, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$LoanModelCopyWith<$Res> implements $LoanModelCopyWith<$Res> {
  factory _$LoanModelCopyWith(_LoanModel value, $Res Function(_LoanModel) _then) = __$LoanModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@DecimalStringConverter() Decimal initialAmount,@DecimalStringConverter() Decimal currentDebt, String currencyCode, String startDate, String? estimatedEndDate,@NullableDecimalStringConverter() Decimal? monthlyPayment, int? paymentDay, ContractStatus status, bool includeInNetWorth, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$LoanModelCopyWithImpl<$Res>
    implements _$LoanModelCopyWith<$Res> {
  __$LoanModelCopyWithImpl(this._self, this._then);

  final _LoanModel _self;
  final $Res Function(_LoanModel) _then;

/// Create a copy of LoanModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? initialAmount = null,Object? currentDebt = null,Object? currencyCode = null,Object? startDate = null,Object? estimatedEndDate = freezed,Object? monthlyPayment = freezed,Object? paymentDay = freezed,Object? status = null,Object? includeInNetWorth = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_LoanModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,initialAmount: null == initialAmount ? _self.initialAmount : initialAmount // ignore: cast_nullable_to_non_nullable
as Decimal,currentDebt: null == currentDebt ? _self.currentDebt : currentDebt // ignore: cast_nullable_to_non_nullable
as Decimal,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,estimatedEndDate: freezed == estimatedEndDate ? _self.estimatedEndDate : estimatedEndDate // ignore: cast_nullable_to_non_nullable
as String?,monthlyPayment: freezed == monthlyPayment ? _self.monthlyPayment : monthlyPayment // ignore: cast_nullable_to_non_nullable
as Decimal?,paymentDay: freezed == paymentDay ? _self.paymentDay : paymentDay // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ContractStatus,includeInNetWorth: null == includeInNetWorth ? _self.includeInNetWorth : includeInNetWorth // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
