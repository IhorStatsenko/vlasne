// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'investment_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InvestmentPositionModel {

 String get id; InvestmentAssetType get assetType; String get ticker; String? get externalId; String get name; String get quoteCurrency;@DecimalStringConverter() Decimal get quantity;@NullableDecimalStringConverter() Decimal? get averageBuyPrice;@NullableDecimalStringConverter() Decimal? get manualCurrentPrice; bool get isManualPricing; bool get includeInNetWorth; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of InvestmentPositionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvestmentPositionModelCopyWith<InvestmentPositionModel> get copyWith => _$InvestmentPositionModelCopyWithImpl<InvestmentPositionModel>(this as InvestmentPositionModel, _$identity);

  /// Serializes this InvestmentPositionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InvestmentPositionModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvestmentPositionModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.assetType, _this.assetType) || other.assetType == _this.assetType)&&(identical(other.ticker, _this.ticker) || other.ticker == _this.ticker)&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.quoteCurrency, _this.quoteCurrency) || other.quoteCurrency == _this.quoteCurrency)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.averageBuyPrice, _this.averageBuyPrice) || other.averageBuyPrice == _this.averageBuyPrice)&&(identical(other.manualCurrentPrice, _this.manualCurrentPrice) || other.manualCurrentPrice == _this.manualCurrentPrice)&&(identical(other.isManualPricing, _this.isManualPricing) || other.isManualPricing == _this.isManualPricing)&&(identical(other.includeInNetWorth, _this.includeInNetWorth) || other.includeInNetWorth == _this.includeInNetWorth)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InvestmentPositionModel;
  return Object.hash(runtimeType,_this.id,_this.assetType,_this.ticker,_this.externalId,_this.name,_this.quoteCurrency,_this.quantity,_this.averageBuyPrice,_this.manualCurrentPrice,_this.isManualPricing,_this.includeInNetWorth,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as InvestmentPositionModel;
  return 'InvestmentPositionModel(id: ${_this.id}, assetType: ${_this.assetType}, ticker: ${_this.ticker}, externalId: ${_this.externalId}, name: ${_this.name}, quoteCurrency: ${_this.quoteCurrency}, quantity: ${_this.quantity}, averageBuyPrice: ${_this.averageBuyPrice}, manualCurrentPrice: ${_this.manualCurrentPrice}, isManualPricing: ${_this.isManualPricing}, includeInNetWorth: ${_this.includeInNetWorth}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $InvestmentPositionModelCopyWith<$Res>  {
  factory $InvestmentPositionModelCopyWith(InvestmentPositionModel value, $Res Function(InvestmentPositionModel) _then) = _$InvestmentPositionModelCopyWithImpl;
@useResult
$Res call({
 String id, InvestmentAssetType assetType, String ticker, String? externalId, String name, String quoteCurrency,@DecimalStringConverter() Decimal quantity,@NullableDecimalStringConverter() Decimal? averageBuyPrice,@NullableDecimalStringConverter() Decimal? manualCurrentPrice, bool isManualPricing, bool includeInNetWorth, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$InvestmentPositionModelCopyWithImpl<$Res>
    implements $InvestmentPositionModelCopyWith<$Res> {
  _$InvestmentPositionModelCopyWithImpl(this._self, this._then);

  final InvestmentPositionModel _self;
  final $Res Function(InvestmentPositionModel) _then;

/// Create a copy of InvestmentPositionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? assetType = null,Object? ticker = null,Object? externalId = freezed,Object? name = null,Object? quoteCurrency = null,Object? quantity = null,Object? averageBuyPrice = freezed,Object? manualCurrentPrice = freezed,Object? isManualPricing = null,Object? includeInNetWorth = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(InvestmentPositionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,assetType: null == assetType ? _self.assetType : assetType // ignore: cast_nullable_to_non_nullable
as InvestmentAssetType,ticker: null == ticker ? _self.ticker : ticker // ignore: cast_nullable_to_non_nullable
as String,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quoteCurrency: null == quoteCurrency ? _self.quoteCurrency : quoteCurrency // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as Decimal,averageBuyPrice: freezed == averageBuyPrice ? _self.averageBuyPrice : averageBuyPrice // ignore: cast_nullable_to_non_nullable
as Decimal?,manualCurrentPrice: freezed == manualCurrentPrice ? _self.manualCurrentPrice : manualCurrentPrice // ignore: cast_nullable_to_non_nullable
as Decimal?,isManualPricing: null == isManualPricing ? _self.isManualPricing : isManualPricing // ignore: cast_nullable_to_non_nullable
as bool,includeInNetWorth: null == includeInNetWorth ? _self.includeInNetWorth : includeInNetWorth // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [InvestmentPositionModel].
extension InvestmentPositionModelPatterns on InvestmentPositionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvestmentPositionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvestmentPositionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvestmentPositionModel value)  $default,){
final _that = this;
switch (_that) {
case _InvestmentPositionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvestmentPositionModel value)?  $default,){
final _that = this;
switch (_that) {
case _InvestmentPositionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  InvestmentAssetType assetType,  String ticker,  String? externalId,  String name,  String quoteCurrency, @DecimalStringConverter()  Decimal quantity, @NullableDecimalStringConverter()  Decimal? averageBuyPrice, @NullableDecimalStringConverter()  Decimal? manualCurrentPrice,  bool isManualPricing,  bool includeInNetWorth,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvestmentPositionModel() when $default != null:
return $default(_that.id,_that.assetType,_that.ticker,_that.externalId,_that.name,_that.quoteCurrency,_that.quantity,_that.averageBuyPrice,_that.manualCurrentPrice,_that.isManualPricing,_that.includeInNetWorth,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  InvestmentAssetType assetType,  String ticker,  String? externalId,  String name,  String quoteCurrency, @DecimalStringConverter()  Decimal quantity, @NullableDecimalStringConverter()  Decimal? averageBuyPrice, @NullableDecimalStringConverter()  Decimal? manualCurrentPrice,  bool isManualPricing,  bool includeInNetWorth,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _InvestmentPositionModel():
return $default(_that.id,_that.assetType,_that.ticker,_that.externalId,_that.name,_that.quoteCurrency,_that.quantity,_that.averageBuyPrice,_that.manualCurrentPrice,_that.isManualPricing,_that.includeInNetWorth,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  InvestmentAssetType assetType,  String ticker,  String? externalId,  String name,  String quoteCurrency, @DecimalStringConverter()  Decimal quantity, @NullableDecimalStringConverter()  Decimal? averageBuyPrice, @NullableDecimalStringConverter()  Decimal? manualCurrentPrice,  bool isManualPricing,  bool includeInNetWorth,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _InvestmentPositionModel() when $default != null:
return $default(_that.id,_that.assetType,_that.ticker,_that.externalId,_that.name,_that.quoteCurrency,_that.quantity,_that.averageBuyPrice,_that.manualCurrentPrice,_that.isManualPricing,_that.includeInNetWorth,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvestmentPositionModel implements InvestmentPositionModel {
  const _InvestmentPositionModel({required this.id, required this.assetType, required this.ticker, this.externalId, required this.name, required this.quoteCurrency, @DecimalStringConverter() required this.quantity, @NullableDecimalStringConverter() this.averageBuyPrice, @NullableDecimalStringConverter() this.manualCurrentPrice, this.isManualPricing = false, this.includeInNetWorth = true, required this.createdAt, required this.updatedAt});
  factory _InvestmentPositionModel.fromJson(Map<String, dynamic> json) => _$InvestmentPositionModelFromJson(json);

@override final  String id;
@override final  InvestmentAssetType assetType;
@override final  String ticker;
@override final  String? externalId;
@override final  String name;
@override final  String quoteCurrency;
@override@DecimalStringConverter() final  Decimal quantity;
@override@NullableDecimalStringConverter() final  Decimal? averageBuyPrice;
@override@NullableDecimalStringConverter() final  Decimal? manualCurrentPrice;
@override@JsonKey() final  bool isManualPricing;
@override@JsonKey() final  bool includeInNetWorth;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of InvestmentPositionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvestmentPositionModelCopyWith<_InvestmentPositionModel> get copyWith => __$InvestmentPositionModelCopyWithImpl<_InvestmentPositionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvestmentPositionModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvestmentPositionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.assetType, assetType) || other.assetType == assetType)&&(identical(other.ticker, ticker) || other.ticker == ticker)&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.name, name) || other.name == name)&&(identical(other.quoteCurrency, quoteCurrency) || other.quoteCurrency == quoteCurrency)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.averageBuyPrice, averageBuyPrice) || other.averageBuyPrice == averageBuyPrice)&&(identical(other.manualCurrentPrice, manualCurrentPrice) || other.manualCurrentPrice == manualCurrentPrice)&&(identical(other.isManualPricing, isManualPricing) || other.isManualPricing == isManualPricing)&&(identical(other.includeInNetWorth, includeInNetWorth) || other.includeInNetWorth == includeInNetWorth)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,assetType,ticker,externalId,name,quoteCurrency,quantity,averageBuyPrice,manualCurrentPrice,isManualPricing,includeInNetWorth,createdAt,updatedAt);
}

@override
String toString() {
    return 'InvestmentPositionModel(id: $id, assetType: $assetType, ticker: $ticker, externalId: $externalId, name: $name, quoteCurrency: $quoteCurrency, quantity: $quantity, averageBuyPrice: $averageBuyPrice, manualCurrentPrice: $manualCurrentPrice, isManualPricing: $isManualPricing, includeInNetWorth: $includeInNetWorth, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$InvestmentPositionModelCopyWith<$Res> implements $InvestmentPositionModelCopyWith<$Res> {
  factory _$InvestmentPositionModelCopyWith(_InvestmentPositionModel value, $Res Function(_InvestmentPositionModel) _then) = __$InvestmentPositionModelCopyWithImpl;
@override @useResult
$Res call({
 String id, InvestmentAssetType assetType, String ticker, String? externalId, String name, String quoteCurrency,@DecimalStringConverter() Decimal quantity,@NullableDecimalStringConverter() Decimal? averageBuyPrice,@NullableDecimalStringConverter() Decimal? manualCurrentPrice, bool isManualPricing, bool includeInNetWorth, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$InvestmentPositionModelCopyWithImpl<$Res>
    implements _$InvestmentPositionModelCopyWith<$Res> {
  __$InvestmentPositionModelCopyWithImpl(this._self, this._then);

  final _InvestmentPositionModel _self;
  final $Res Function(_InvestmentPositionModel) _then;

/// Create a copy of InvestmentPositionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? assetType = null,Object? ticker = null,Object? externalId = freezed,Object? name = null,Object? quoteCurrency = null,Object? quantity = null,Object? averageBuyPrice = freezed,Object? manualCurrentPrice = freezed,Object? isManualPricing = null,Object? includeInNetWorth = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_InvestmentPositionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,assetType: null == assetType ? _self.assetType : assetType // ignore: cast_nullable_to_non_nullable
as InvestmentAssetType,ticker: null == ticker ? _self.ticker : ticker // ignore: cast_nullable_to_non_nullable
as String,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quoteCurrency: null == quoteCurrency ? _self.quoteCurrency : quoteCurrency // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as Decimal,averageBuyPrice: freezed == averageBuyPrice ? _self.averageBuyPrice : averageBuyPrice // ignore: cast_nullable_to_non_nullable
as Decimal?,manualCurrentPrice: freezed == manualCurrentPrice ? _self.manualCurrentPrice : manualCurrentPrice // ignore: cast_nullable_to_non_nullable
as Decimal?,isManualPricing: null == isManualPricing ? _self.isManualPricing : isManualPricing // ignore: cast_nullable_to_non_nullable
as bool,includeInNetWorth: null == includeInNetWorth ? _self.includeInNetWorth : includeInNetWorth // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
