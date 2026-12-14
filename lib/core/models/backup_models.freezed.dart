// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backup_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VlasneBackupData {

 UserSettingsModel get settings; List<AccountModel> get accounts; List<TransactionModel> get transactions; List<DepositModel> get deposits; List<LoanModel> get loans; List<OvdpPositionModel> get ovdpPositions; List<InvestmentPositionModel> get investmentPositions; List<CashFlowEventModel> get cashFlowEvents;
/// Create a copy of VlasneBackupData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VlasneBackupDataCopyWith<VlasneBackupData> get copyWith => _$VlasneBackupDataCopyWithImpl<VlasneBackupData>(this as VlasneBackupData, _$identity);

  /// Serializes this VlasneBackupData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VlasneBackupData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VlasneBackupData&&(identical(other.settings, _this.settings) || other.settings == _this.settings)&&const DeepCollectionEquality().equals(other.accounts, _this.accounts)&&const DeepCollectionEquality().equals(other.transactions, _this.transactions)&&const DeepCollectionEquality().equals(other.deposits, _this.deposits)&&const DeepCollectionEquality().equals(other.loans, _this.loans)&&const DeepCollectionEquality().equals(other.ovdpPositions, _this.ovdpPositions)&&const DeepCollectionEquality().equals(other.investmentPositions, _this.investmentPositions)&&const DeepCollectionEquality().equals(other.cashFlowEvents, _this.cashFlowEvents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VlasneBackupData;
  return Object.hash(runtimeType,_this.settings,const DeepCollectionEquality().hash(_this.accounts),const DeepCollectionEquality().hash(_this.transactions),const DeepCollectionEquality().hash(_this.deposits),const DeepCollectionEquality().hash(_this.loans),const DeepCollectionEquality().hash(_this.ovdpPositions),const DeepCollectionEquality().hash(_this.investmentPositions),const DeepCollectionEquality().hash(_this.cashFlowEvents));
}

@override
String toString() {
  final _this = this as VlasneBackupData;
  return 'VlasneBackupData(settings: ${_this.settings}, accounts: ${_this.accounts}, transactions: ${_this.transactions}, deposits: ${_this.deposits}, loans: ${_this.loans}, ovdpPositions: ${_this.ovdpPositions}, investmentPositions: ${_this.investmentPositions}, cashFlowEvents: ${_this.cashFlowEvents})';
}


}

/// @nodoc
abstract mixin class $VlasneBackupDataCopyWith<$Res>  {
  factory $VlasneBackupDataCopyWith(VlasneBackupData value, $Res Function(VlasneBackupData) _then) = _$VlasneBackupDataCopyWithImpl;
@useResult
$Res call({
 UserSettingsModel settings, List<AccountModel> accounts, List<TransactionModel> transactions, List<DepositModel> deposits, List<LoanModel> loans, List<OvdpPositionModel> ovdpPositions, List<InvestmentPositionModel> investmentPositions, List<CashFlowEventModel> cashFlowEvents
});


$UserSettingsModelCopyWith<$Res> get settings;

}
/// @nodoc
class _$VlasneBackupDataCopyWithImpl<$Res>
    implements $VlasneBackupDataCopyWith<$Res> {
  _$VlasneBackupDataCopyWithImpl(this._self, this._then);

  final VlasneBackupData _self;
  final $Res Function(VlasneBackupData) _then;

/// Create a copy of VlasneBackupData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? settings = null,Object? accounts = null,Object? transactions = null,Object? deposits = null,Object? loans = null,Object? ovdpPositions = null,Object? investmentPositions = null,Object? cashFlowEvents = null,}) {
  return _then(VlasneBackupData(
settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as UserSettingsModel,accounts: null == accounts ? _self.accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<AccountModel>,transactions: null == transactions ? _self.transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionModel>,deposits: null == deposits ? _self.deposits : deposits // ignore: cast_nullable_to_non_nullable
as List<DepositModel>,loans: null == loans ? _self.loans : loans // ignore: cast_nullable_to_non_nullable
as List<LoanModel>,ovdpPositions: null == ovdpPositions ? _self.ovdpPositions : ovdpPositions // ignore: cast_nullable_to_non_nullable
as List<OvdpPositionModel>,investmentPositions: null == investmentPositions ? _self.investmentPositions : investmentPositions // ignore: cast_nullable_to_non_nullable
as List<InvestmentPositionModel>,cashFlowEvents: null == cashFlowEvents ? _self.cashFlowEvents : cashFlowEvents // ignore: cast_nullable_to_non_nullable
as List<CashFlowEventModel>,
  ));
}
/// Create a copy of VlasneBackupData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserSettingsModelCopyWith<$Res> get settings {
  
  return $UserSettingsModelCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [VlasneBackupData].
extension VlasneBackupDataPatterns on VlasneBackupData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VlasneBackupData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VlasneBackupData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VlasneBackupData value)  $default,){
final _that = this;
switch (_that) {
case _VlasneBackupData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VlasneBackupData value)?  $default,){
final _that = this;
switch (_that) {
case _VlasneBackupData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UserSettingsModel settings,  List<AccountModel> accounts,  List<TransactionModel> transactions,  List<DepositModel> deposits,  List<LoanModel> loans,  List<OvdpPositionModel> ovdpPositions,  List<InvestmentPositionModel> investmentPositions,  List<CashFlowEventModel> cashFlowEvents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VlasneBackupData() when $default != null:
return $default(_that.settings,_that.accounts,_that.transactions,_that.deposits,_that.loans,_that.ovdpPositions,_that.investmentPositions,_that.cashFlowEvents);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UserSettingsModel settings,  List<AccountModel> accounts,  List<TransactionModel> transactions,  List<DepositModel> deposits,  List<LoanModel> loans,  List<OvdpPositionModel> ovdpPositions,  List<InvestmentPositionModel> investmentPositions,  List<CashFlowEventModel> cashFlowEvents)  $default,) {final _that = this;
switch (_that) {
case _VlasneBackupData():
return $default(_that.settings,_that.accounts,_that.transactions,_that.deposits,_that.loans,_that.ovdpPositions,_that.investmentPositions,_that.cashFlowEvents);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UserSettingsModel settings,  List<AccountModel> accounts,  List<TransactionModel> transactions,  List<DepositModel> deposits,  List<LoanModel> loans,  List<OvdpPositionModel> ovdpPositions,  List<InvestmentPositionModel> investmentPositions,  List<CashFlowEventModel> cashFlowEvents)?  $default,) {final _that = this;
switch (_that) {
case _VlasneBackupData() when $default != null:
return $default(_that.settings,_that.accounts,_that.transactions,_that.deposits,_that.loans,_that.ovdpPositions,_that.investmentPositions,_that.cashFlowEvents);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VlasneBackupData implements VlasneBackupData {
  const _VlasneBackupData({required this.settings,  List<AccountModel> accounts = const [],  List<TransactionModel> transactions = const [],  List<DepositModel> deposits = const [],  List<LoanModel> loans = const [],  List<OvdpPositionModel> ovdpPositions = const [],  List<InvestmentPositionModel> investmentPositions = const [],  List<CashFlowEventModel> cashFlowEvents = const []}): _accounts = accounts,_transactions = transactions,_deposits = deposits,_loans = loans,_ovdpPositions = ovdpPositions,_investmentPositions = investmentPositions,_cashFlowEvents = cashFlowEvents;
  factory _VlasneBackupData.fromJson(Map<String, dynamic> json) => _$VlasneBackupDataFromJson(json);

@override final  UserSettingsModel settings;
 final  List<AccountModel> _accounts;
@override@JsonKey() List<AccountModel> get accounts {
  if (_accounts is EqualUnmodifiableListView) return _accounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accounts);
}

 final  List<TransactionModel> _transactions;
@override@JsonKey() List<TransactionModel> get transactions {
  if (_transactions is EqualUnmodifiableListView) return _transactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transactions);
}

 final  List<DepositModel> _deposits;
@override@JsonKey() List<DepositModel> get deposits {
  if (_deposits is EqualUnmodifiableListView) return _deposits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_deposits);
}

 final  List<LoanModel> _loans;
@override@JsonKey() List<LoanModel> get loans {
  if (_loans is EqualUnmodifiableListView) return _loans;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_loans);
}

 final  List<OvdpPositionModel> _ovdpPositions;
@override@JsonKey() List<OvdpPositionModel> get ovdpPositions {
  if (_ovdpPositions is EqualUnmodifiableListView) return _ovdpPositions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ovdpPositions);
}

 final  List<InvestmentPositionModel> _investmentPositions;
@override@JsonKey() List<InvestmentPositionModel> get investmentPositions {
  if (_investmentPositions is EqualUnmodifiableListView) return _investmentPositions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_investmentPositions);
}

 final  List<CashFlowEventModel> _cashFlowEvents;
@override@JsonKey() List<CashFlowEventModel> get cashFlowEvents {
  if (_cashFlowEvents is EqualUnmodifiableListView) return _cashFlowEvents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cashFlowEvents);
}


/// Create a copy of VlasneBackupData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VlasneBackupDataCopyWith<_VlasneBackupData> get copyWith => __$VlasneBackupDataCopyWithImpl<_VlasneBackupData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VlasneBackupDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VlasneBackupData&&(identical(other.settings, settings) || other.settings == settings)&&const DeepCollectionEquality().equals(other.accounts, _accounts)&&const DeepCollectionEquality().equals(other.transactions, _transactions)&&const DeepCollectionEquality().equals(other.deposits, _deposits)&&const DeepCollectionEquality().equals(other.loans, _loans)&&const DeepCollectionEquality().equals(other.ovdpPositions, _ovdpPositions)&&const DeepCollectionEquality().equals(other.investmentPositions, _investmentPositions)&&const DeepCollectionEquality().equals(other.cashFlowEvents, _cashFlowEvents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,settings,const DeepCollectionEquality().hash(_accounts),const DeepCollectionEquality().hash(_transactions),const DeepCollectionEquality().hash(_deposits),const DeepCollectionEquality().hash(_loans),const DeepCollectionEquality().hash(_ovdpPositions),const DeepCollectionEquality().hash(_investmentPositions),const DeepCollectionEquality().hash(_cashFlowEvents));
}

@override
String toString() {
    return 'VlasneBackupData(settings: $settings, accounts: $accounts, transactions: $transactions, deposits: $deposits, loans: $loans, ovdpPositions: $ovdpPositions, investmentPositions: $investmentPositions, cashFlowEvents: $cashFlowEvents)';
}


}

/// @nodoc
abstract mixin class _$VlasneBackupDataCopyWith<$Res> implements $VlasneBackupDataCopyWith<$Res> {
  factory _$VlasneBackupDataCopyWith(_VlasneBackupData value, $Res Function(_VlasneBackupData) _then) = __$VlasneBackupDataCopyWithImpl;
@override @useResult
$Res call({
 UserSettingsModel settings, List<AccountModel> accounts, List<TransactionModel> transactions, List<DepositModel> deposits, List<LoanModel> loans, List<OvdpPositionModel> ovdpPositions, List<InvestmentPositionModel> investmentPositions, List<CashFlowEventModel> cashFlowEvents
});


@override $UserSettingsModelCopyWith<$Res> get settings;

}
/// @nodoc
class __$VlasneBackupDataCopyWithImpl<$Res>
    implements _$VlasneBackupDataCopyWith<$Res> {
  __$VlasneBackupDataCopyWithImpl(this._self, this._then);

  final _VlasneBackupData _self;
  final $Res Function(_VlasneBackupData) _then;

/// Create a copy of VlasneBackupData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? settings = null,Object? accounts = null,Object? transactions = null,Object? deposits = null,Object? loans = null,Object? ovdpPositions = null,Object? investmentPositions = null,Object? cashFlowEvents = null,}) {
  return _then(_VlasneBackupData(
settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as UserSettingsModel,accounts: null == accounts ? _self._accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<AccountModel>,transactions: null == transactions ? _self._transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionModel>,deposits: null == deposits ? _self._deposits : deposits // ignore: cast_nullable_to_non_nullable
as List<DepositModel>,loans: null == loans ? _self._loans : loans // ignore: cast_nullable_to_non_nullable
as List<LoanModel>,ovdpPositions: null == ovdpPositions ? _self._ovdpPositions : ovdpPositions // ignore: cast_nullable_to_non_nullable
as List<OvdpPositionModel>,investmentPositions: null == investmentPositions ? _self._investmentPositions : investmentPositions // ignore: cast_nullable_to_non_nullable
as List<InvestmentPositionModel>,cashFlowEvents: null == cashFlowEvents ? _self._cashFlowEvents : cashFlowEvents // ignore: cast_nullable_to_non_nullable
as List<CashFlowEventModel>,
  ));
}

/// Create a copy of VlasneBackupData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserSettingsModelCopyWith<$Res> get settings {
  
  return $UserSettingsModelCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// @nodoc
mixin _$VlasneBackupEnvelope {

 int get schemaVersion; DateTime get exportedAt; String get activeDeviceId; String get checksum; VlasneBackupData get data;
/// Create a copy of VlasneBackupEnvelope
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VlasneBackupEnvelopeCopyWith<VlasneBackupEnvelope> get copyWith => _$VlasneBackupEnvelopeCopyWithImpl<VlasneBackupEnvelope>(this as VlasneBackupEnvelope, _$identity);

  /// Serializes this VlasneBackupEnvelope to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VlasneBackupEnvelope;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VlasneBackupEnvelope&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion)&&(identical(other.exportedAt, _this.exportedAt) || other.exportedAt == _this.exportedAt)&&(identical(other.activeDeviceId, _this.activeDeviceId) || other.activeDeviceId == _this.activeDeviceId)&&(identical(other.checksum, _this.checksum) || other.checksum == _this.checksum)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VlasneBackupEnvelope;
  return Object.hash(runtimeType,_this.schemaVersion,_this.exportedAt,_this.activeDeviceId,_this.checksum,_this.data);
}

@override
String toString() {
  final _this = this as VlasneBackupEnvelope;
  return 'VlasneBackupEnvelope(schemaVersion: ${_this.schemaVersion}, exportedAt: ${_this.exportedAt}, activeDeviceId: ${_this.activeDeviceId}, checksum: ${_this.checksum}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $VlasneBackupEnvelopeCopyWith<$Res>  {
  factory $VlasneBackupEnvelopeCopyWith(VlasneBackupEnvelope value, $Res Function(VlasneBackupEnvelope) _then) = _$VlasneBackupEnvelopeCopyWithImpl;
@useResult
$Res call({
 int schemaVersion, DateTime exportedAt, String activeDeviceId, String checksum, VlasneBackupData data
});


$VlasneBackupDataCopyWith<$Res> get data;

}
/// @nodoc
class _$VlasneBackupEnvelopeCopyWithImpl<$Res>
    implements $VlasneBackupEnvelopeCopyWith<$Res> {
  _$VlasneBackupEnvelopeCopyWithImpl(this._self, this._then);

  final VlasneBackupEnvelope _self;
  final $Res Function(VlasneBackupEnvelope) _then;

/// Create a copy of VlasneBackupEnvelope
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? exportedAt = null,Object? activeDeviceId = null,Object? checksum = null,Object? data = null,}) {
  return _then(VlasneBackupEnvelope(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,exportedAt: null == exportedAt ? _self.exportedAt : exportedAt // ignore: cast_nullable_to_non_nullable
as DateTime,activeDeviceId: null == activeDeviceId ? _self.activeDeviceId : activeDeviceId // ignore: cast_nullable_to_non_nullable
as String,checksum: null == checksum ? _self.checksum : checksum // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as VlasneBackupData,
  ));
}
/// Create a copy of VlasneBackupEnvelope
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VlasneBackupDataCopyWith<$Res> get data {
  
  return $VlasneBackupDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [VlasneBackupEnvelope].
extension VlasneBackupEnvelopePatterns on VlasneBackupEnvelope {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VlasneBackupEnvelope value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VlasneBackupEnvelope() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VlasneBackupEnvelope value)  $default,){
final _that = this;
switch (_that) {
case _VlasneBackupEnvelope():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VlasneBackupEnvelope value)?  $default,){
final _that = this;
switch (_that) {
case _VlasneBackupEnvelope() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int schemaVersion,  DateTime exportedAt,  String activeDeviceId,  String checksum,  VlasneBackupData data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VlasneBackupEnvelope() when $default != null:
return $default(_that.schemaVersion,_that.exportedAt,_that.activeDeviceId,_that.checksum,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int schemaVersion,  DateTime exportedAt,  String activeDeviceId,  String checksum,  VlasneBackupData data)  $default,) {final _that = this;
switch (_that) {
case _VlasneBackupEnvelope():
return $default(_that.schemaVersion,_that.exportedAt,_that.activeDeviceId,_that.checksum,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int schemaVersion,  DateTime exportedAt,  String activeDeviceId,  String checksum,  VlasneBackupData data)?  $default,) {final _that = this;
switch (_that) {
case _VlasneBackupEnvelope() when $default != null:
return $default(_that.schemaVersion,_that.exportedAt,_that.activeDeviceId,_that.checksum,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VlasneBackupEnvelope implements VlasneBackupEnvelope {
  const _VlasneBackupEnvelope({required this.schemaVersion, required this.exportedAt, required this.activeDeviceId, required this.checksum, required this.data});
  factory _VlasneBackupEnvelope.fromJson(Map<String, dynamic> json) => _$VlasneBackupEnvelopeFromJson(json);

@override final  int schemaVersion;
@override final  DateTime exportedAt;
@override final  String activeDeviceId;
@override final  String checksum;
@override final  VlasneBackupData data;

/// Create a copy of VlasneBackupEnvelope
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VlasneBackupEnvelopeCopyWith<_VlasneBackupEnvelope> get copyWith => __$VlasneBackupEnvelopeCopyWithImpl<_VlasneBackupEnvelope>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VlasneBackupEnvelopeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VlasneBackupEnvelope&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.exportedAt, exportedAt) || other.exportedAt == exportedAt)&&(identical(other.activeDeviceId, activeDeviceId) || other.activeDeviceId == activeDeviceId)&&(identical(other.checksum, checksum) || other.checksum == checksum)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schemaVersion,exportedAt,activeDeviceId,checksum,data);
}

@override
String toString() {
    return 'VlasneBackupEnvelope(schemaVersion: $schemaVersion, exportedAt: $exportedAt, activeDeviceId: $activeDeviceId, checksum: $checksum, data: $data)';
}


}

/// @nodoc
abstract mixin class _$VlasneBackupEnvelopeCopyWith<$Res> implements $VlasneBackupEnvelopeCopyWith<$Res> {
  factory _$VlasneBackupEnvelopeCopyWith(_VlasneBackupEnvelope value, $Res Function(_VlasneBackupEnvelope) _then) = __$VlasneBackupEnvelopeCopyWithImpl;
@override @useResult
$Res call({
 int schemaVersion, DateTime exportedAt, String activeDeviceId, String checksum, VlasneBackupData data
});


@override $VlasneBackupDataCopyWith<$Res> get data;

}
/// @nodoc
class __$VlasneBackupEnvelopeCopyWithImpl<$Res>
    implements _$VlasneBackupEnvelopeCopyWith<$Res> {
  __$VlasneBackupEnvelopeCopyWithImpl(this._self, this._then);

  final _VlasneBackupEnvelope _self;
  final $Res Function(_VlasneBackupEnvelope) _then;

/// Create a copy of VlasneBackupEnvelope
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? exportedAt = null,Object? activeDeviceId = null,Object? checksum = null,Object? data = null,}) {
  return _then(_VlasneBackupEnvelope(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,exportedAt: null == exportedAt ? _self.exportedAt : exportedAt // ignore: cast_nullable_to_non_nullable
as DateTime,activeDeviceId: null == activeDeviceId ? _self.activeDeviceId : activeDeviceId // ignore: cast_nullable_to_non_nullable
as String,checksum: null == checksum ? _self.checksum : checksum // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as VlasneBackupData,
  ));
}

/// Create a copy of VlasneBackupEnvelope
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VlasneBackupDataCopyWith<$Res> get data {
  
  return $VlasneBackupDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
