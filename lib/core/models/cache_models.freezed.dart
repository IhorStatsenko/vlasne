// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cache_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FxRateCacheModel {

 String get id; FxRateSource get source; String get baseCurrency; String get quoteCurrency;@NullableDecimalStringConverter() Decimal? get officialRate;@NullableDecimalStringConverter() Decimal? get buyRate;@NullableDecimalStringConverter() Decimal? get sellRate; DateTime get lastUpdatedAt;
/// Create a copy of FxRateCacheModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FxRateCacheModelCopyWith<FxRateCacheModel> get copyWith => _$FxRateCacheModelCopyWithImpl<FxRateCacheModel>(this as FxRateCacheModel, _$identity);

  /// Serializes this FxRateCacheModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FxRateCacheModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FxRateCacheModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.baseCurrency, _this.baseCurrency) || other.baseCurrency == _this.baseCurrency)&&(identical(other.quoteCurrency, _this.quoteCurrency) || other.quoteCurrency == _this.quoteCurrency)&&(identical(other.officialRate, _this.officialRate) || other.officialRate == _this.officialRate)&&(identical(other.buyRate, _this.buyRate) || other.buyRate == _this.buyRate)&&(identical(other.sellRate, _this.sellRate) || other.sellRate == _this.sellRate)&&(identical(other.lastUpdatedAt, _this.lastUpdatedAt) || other.lastUpdatedAt == _this.lastUpdatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FxRateCacheModel;
  return Object.hash(runtimeType,_this.id,_this.source,_this.baseCurrency,_this.quoteCurrency,_this.officialRate,_this.buyRate,_this.sellRate,_this.lastUpdatedAt);
}

@override
String toString() {
  final _this = this as FxRateCacheModel;
  return 'FxRateCacheModel(id: ${_this.id}, source: ${_this.source}, baseCurrency: ${_this.baseCurrency}, quoteCurrency: ${_this.quoteCurrency}, officialRate: ${_this.officialRate}, buyRate: ${_this.buyRate}, sellRate: ${_this.sellRate}, lastUpdatedAt: ${_this.lastUpdatedAt})';
}


}

/// @nodoc
abstract mixin class $FxRateCacheModelCopyWith<$Res>  {
  factory $FxRateCacheModelCopyWith(FxRateCacheModel value, $Res Function(FxRateCacheModel) _then) = _$FxRateCacheModelCopyWithImpl;
@useResult
$Res call({
 String id, FxRateSource source, String baseCurrency, String quoteCurrency,@NullableDecimalStringConverter() Decimal? officialRate,@NullableDecimalStringConverter() Decimal? buyRate,@NullableDecimalStringConverter() Decimal? sellRate, DateTime lastUpdatedAt
});




}
/// @nodoc
class _$FxRateCacheModelCopyWithImpl<$Res>
    implements $FxRateCacheModelCopyWith<$Res> {
  _$FxRateCacheModelCopyWithImpl(this._self, this._then);

  final FxRateCacheModel _self;
  final $Res Function(FxRateCacheModel) _then;

/// Create a copy of FxRateCacheModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? source = null,Object? baseCurrency = null,Object? quoteCurrency = null,Object? officialRate = freezed,Object? buyRate = freezed,Object? sellRate = freezed,Object? lastUpdatedAt = null,}) {
  return _then(FxRateCacheModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as FxRateSource,baseCurrency: null == baseCurrency ? _self.baseCurrency : baseCurrency // ignore: cast_nullable_to_non_nullable
as String,quoteCurrency: null == quoteCurrency ? _self.quoteCurrency : quoteCurrency // ignore: cast_nullable_to_non_nullable
as String,officialRate: freezed == officialRate ? _self.officialRate : officialRate // ignore: cast_nullable_to_non_nullable
as Decimal?,buyRate: freezed == buyRate ? _self.buyRate : buyRate // ignore: cast_nullable_to_non_nullable
as Decimal?,sellRate: freezed == sellRate ? _self.sellRate : sellRate // ignore: cast_nullable_to_non_nullable
as Decimal?,lastUpdatedAt: null == lastUpdatedAt ? _self.lastUpdatedAt : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [FxRateCacheModel].
extension FxRateCacheModelPatterns on FxRateCacheModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FxRateCacheModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FxRateCacheModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FxRateCacheModel value)  $default,){
final _that = this;
switch (_that) {
case _FxRateCacheModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FxRateCacheModel value)?  $default,){
final _that = this;
switch (_that) {
case _FxRateCacheModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  FxRateSource source,  String baseCurrency,  String quoteCurrency, @NullableDecimalStringConverter()  Decimal? officialRate, @NullableDecimalStringConverter()  Decimal? buyRate, @NullableDecimalStringConverter()  Decimal? sellRate,  DateTime lastUpdatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FxRateCacheModel() when $default != null:
return $default(_that.id,_that.source,_that.baseCurrency,_that.quoteCurrency,_that.officialRate,_that.buyRate,_that.sellRate,_that.lastUpdatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  FxRateSource source,  String baseCurrency,  String quoteCurrency, @NullableDecimalStringConverter()  Decimal? officialRate, @NullableDecimalStringConverter()  Decimal? buyRate, @NullableDecimalStringConverter()  Decimal? sellRate,  DateTime lastUpdatedAt)  $default,) {final _that = this;
switch (_that) {
case _FxRateCacheModel():
return $default(_that.id,_that.source,_that.baseCurrency,_that.quoteCurrency,_that.officialRate,_that.buyRate,_that.sellRate,_that.lastUpdatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  FxRateSource source,  String baseCurrency,  String quoteCurrency, @NullableDecimalStringConverter()  Decimal? officialRate, @NullableDecimalStringConverter()  Decimal? buyRate, @NullableDecimalStringConverter()  Decimal? sellRate,  DateTime lastUpdatedAt)?  $default,) {final _that = this;
switch (_that) {
case _FxRateCacheModel() when $default != null:
return $default(_that.id,_that.source,_that.baseCurrency,_that.quoteCurrency,_that.officialRate,_that.buyRate,_that.sellRate,_that.lastUpdatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FxRateCacheModel implements FxRateCacheModel {
  const _FxRateCacheModel({required this.id, required this.source, required this.baseCurrency, required this.quoteCurrency, @NullableDecimalStringConverter() this.officialRate, @NullableDecimalStringConverter() this.buyRate, @NullableDecimalStringConverter() this.sellRate, required this.lastUpdatedAt});
  factory _FxRateCacheModel.fromJson(Map<String, dynamic> json) => _$FxRateCacheModelFromJson(json);

@override final  String id;
@override final  FxRateSource source;
@override final  String baseCurrency;
@override final  String quoteCurrency;
@override@NullableDecimalStringConverter() final  Decimal? officialRate;
@override@NullableDecimalStringConverter() final  Decimal? buyRate;
@override@NullableDecimalStringConverter() final  Decimal? sellRate;
@override final  DateTime lastUpdatedAt;

/// Create a copy of FxRateCacheModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FxRateCacheModelCopyWith<_FxRateCacheModel> get copyWith => __$FxRateCacheModelCopyWithImpl<_FxRateCacheModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FxRateCacheModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FxRateCacheModel&&(identical(other.id, id) || other.id == id)&&(identical(other.source, source) || other.source == source)&&(identical(other.baseCurrency, baseCurrency) || other.baseCurrency == baseCurrency)&&(identical(other.quoteCurrency, quoteCurrency) || other.quoteCurrency == quoteCurrency)&&(identical(other.officialRate, officialRate) || other.officialRate == officialRate)&&(identical(other.buyRate, buyRate) || other.buyRate == buyRate)&&(identical(other.sellRate, sellRate) || other.sellRate == sellRate)&&(identical(other.lastUpdatedAt, lastUpdatedAt) || other.lastUpdatedAt == lastUpdatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,source,baseCurrency,quoteCurrency,officialRate,buyRate,sellRate,lastUpdatedAt);
}

@override
String toString() {
    return 'FxRateCacheModel(id: $id, source: $source, baseCurrency: $baseCurrency, quoteCurrency: $quoteCurrency, officialRate: $officialRate, buyRate: $buyRate, sellRate: $sellRate, lastUpdatedAt: $lastUpdatedAt)';
}


}

/// @nodoc
abstract mixin class _$FxRateCacheModelCopyWith<$Res> implements $FxRateCacheModelCopyWith<$Res> {
  factory _$FxRateCacheModelCopyWith(_FxRateCacheModel value, $Res Function(_FxRateCacheModel) _then) = __$FxRateCacheModelCopyWithImpl;
@override @useResult
$Res call({
 String id, FxRateSource source, String baseCurrency, String quoteCurrency,@NullableDecimalStringConverter() Decimal? officialRate,@NullableDecimalStringConverter() Decimal? buyRate,@NullableDecimalStringConverter() Decimal? sellRate, DateTime lastUpdatedAt
});




}
/// @nodoc
class __$FxRateCacheModelCopyWithImpl<$Res>
    implements _$FxRateCacheModelCopyWith<$Res> {
  __$FxRateCacheModelCopyWithImpl(this._self, this._then);

  final _FxRateCacheModel _self;
  final $Res Function(_FxRateCacheModel) _then;

/// Create a copy of FxRateCacheModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? source = null,Object? baseCurrency = null,Object? quoteCurrency = null,Object? officialRate = freezed,Object? buyRate = freezed,Object? sellRate = freezed,Object? lastUpdatedAt = null,}) {
  return _then(_FxRateCacheModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as FxRateSource,baseCurrency: null == baseCurrency ? _self.baseCurrency : baseCurrency // ignore: cast_nullable_to_non_nullable
as String,quoteCurrency: null == quoteCurrency ? _self.quoteCurrency : quoteCurrency // ignore: cast_nullable_to_non_nullable
as String,officialRate: freezed == officialRate ? _self.officialRate : officialRate // ignore: cast_nullable_to_non_nullable
as Decimal?,buyRate: freezed == buyRate ? _self.buyRate : buyRate // ignore: cast_nullable_to_non_nullable
as Decimal?,sellRate: freezed == sellRate ? _self.sellRate : sellRate // ignore: cast_nullable_to_non_nullable
as Decimal?,lastUpdatedAt: null == lastUpdatedAt ? _self.lastUpdatedAt : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$DepoSecurityCacheModel {

 String get isin; String get isinSuffix6; String get isinSuffix4; String get issuerName; String get currencyCode;@DecimalStringConverter() Decimal get nominal;@DecimalStringConverter() Decimal get couponRate; String get maturityDate; List<OvdpCouponItem> get coupons; DateTime get lastUpdatedAt;
/// Create a copy of DepoSecurityCacheModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DepoSecurityCacheModelCopyWith<DepoSecurityCacheModel> get copyWith => _$DepoSecurityCacheModelCopyWithImpl<DepoSecurityCacheModel>(this as DepoSecurityCacheModel, _$identity);

  /// Serializes this DepoSecurityCacheModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DepoSecurityCacheModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DepoSecurityCacheModel&&(identical(other.isin, _this.isin) || other.isin == _this.isin)&&(identical(other.isinSuffix6, _this.isinSuffix6) || other.isinSuffix6 == _this.isinSuffix6)&&(identical(other.isinSuffix4, _this.isinSuffix4) || other.isinSuffix4 == _this.isinSuffix4)&&(identical(other.issuerName, _this.issuerName) || other.issuerName == _this.issuerName)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.nominal, _this.nominal) || other.nominal == _this.nominal)&&(identical(other.couponRate, _this.couponRate) || other.couponRate == _this.couponRate)&&(identical(other.maturityDate, _this.maturityDate) || other.maturityDate == _this.maturityDate)&&const DeepCollectionEquality().equals(other.coupons, _this.coupons)&&(identical(other.lastUpdatedAt, _this.lastUpdatedAt) || other.lastUpdatedAt == _this.lastUpdatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DepoSecurityCacheModel;
  return Object.hash(runtimeType,_this.isin,_this.isinSuffix6,_this.isinSuffix4,_this.issuerName,_this.currencyCode,_this.nominal,_this.couponRate,_this.maturityDate,const DeepCollectionEquality().hash(_this.coupons),_this.lastUpdatedAt);
}

@override
String toString() {
  final _this = this as DepoSecurityCacheModel;
  return 'DepoSecurityCacheModel(isin: ${_this.isin}, isinSuffix6: ${_this.isinSuffix6}, isinSuffix4: ${_this.isinSuffix4}, issuerName: ${_this.issuerName}, currencyCode: ${_this.currencyCode}, nominal: ${_this.nominal}, couponRate: ${_this.couponRate}, maturityDate: ${_this.maturityDate}, coupons: ${_this.coupons}, lastUpdatedAt: ${_this.lastUpdatedAt})';
}


}

/// @nodoc
abstract mixin class $DepoSecurityCacheModelCopyWith<$Res>  {
  factory $DepoSecurityCacheModelCopyWith(DepoSecurityCacheModel value, $Res Function(DepoSecurityCacheModel) _then) = _$DepoSecurityCacheModelCopyWithImpl;
@useResult
$Res call({
 String isin, String isinSuffix6, String isinSuffix4, String issuerName, String currencyCode,@DecimalStringConverter() Decimal nominal,@DecimalStringConverter() Decimal couponRate, String maturityDate, List<OvdpCouponItem> coupons, DateTime lastUpdatedAt
});




}
/// @nodoc
class _$DepoSecurityCacheModelCopyWithImpl<$Res>
    implements $DepoSecurityCacheModelCopyWith<$Res> {
  _$DepoSecurityCacheModelCopyWithImpl(this._self, this._then);

  final DepoSecurityCacheModel _self;
  final $Res Function(DepoSecurityCacheModel) _then;

/// Create a copy of DepoSecurityCacheModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isin = null,Object? isinSuffix6 = null,Object? isinSuffix4 = null,Object? issuerName = null,Object? currencyCode = null,Object? nominal = null,Object? couponRate = null,Object? maturityDate = null,Object? coupons = null,Object? lastUpdatedAt = null,}) {
  return _then(DepoSecurityCacheModel(
isin: null == isin ? _self.isin : isin // ignore: cast_nullable_to_non_nullable
as String,isinSuffix6: null == isinSuffix6 ? _self.isinSuffix6 : isinSuffix6 // ignore: cast_nullable_to_non_nullable
as String,isinSuffix4: null == isinSuffix4 ? _self.isinSuffix4 : isinSuffix4 // ignore: cast_nullable_to_non_nullable
as String,issuerName: null == issuerName ? _self.issuerName : issuerName // ignore: cast_nullable_to_non_nullable
as String,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,nominal: null == nominal ? _self.nominal : nominal // ignore: cast_nullable_to_non_nullable
as Decimal,couponRate: null == couponRate ? _self.couponRate : couponRate // ignore: cast_nullable_to_non_nullable
as Decimal,maturityDate: null == maturityDate ? _self.maturityDate : maturityDate // ignore: cast_nullable_to_non_nullable
as String,coupons: null == coupons ? _self.coupons : coupons // ignore: cast_nullable_to_non_nullable
as List<OvdpCouponItem>,lastUpdatedAt: null == lastUpdatedAt ? _self.lastUpdatedAt : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [DepoSecurityCacheModel].
extension DepoSecurityCacheModelPatterns on DepoSecurityCacheModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DepoSecurityCacheModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DepoSecurityCacheModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DepoSecurityCacheModel value)  $default,){
final _that = this;
switch (_that) {
case _DepoSecurityCacheModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DepoSecurityCacheModel value)?  $default,){
final _that = this;
switch (_that) {
case _DepoSecurityCacheModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String isin,  String isinSuffix6,  String isinSuffix4,  String issuerName,  String currencyCode, @DecimalStringConverter()  Decimal nominal, @DecimalStringConverter()  Decimal couponRate,  String maturityDate,  List<OvdpCouponItem> coupons,  DateTime lastUpdatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DepoSecurityCacheModel() when $default != null:
return $default(_that.isin,_that.isinSuffix6,_that.isinSuffix4,_that.issuerName,_that.currencyCode,_that.nominal,_that.couponRate,_that.maturityDate,_that.coupons,_that.lastUpdatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String isin,  String isinSuffix6,  String isinSuffix4,  String issuerName,  String currencyCode, @DecimalStringConverter()  Decimal nominal, @DecimalStringConverter()  Decimal couponRate,  String maturityDate,  List<OvdpCouponItem> coupons,  DateTime lastUpdatedAt)  $default,) {final _that = this;
switch (_that) {
case _DepoSecurityCacheModel():
return $default(_that.isin,_that.isinSuffix6,_that.isinSuffix4,_that.issuerName,_that.currencyCode,_that.nominal,_that.couponRate,_that.maturityDate,_that.coupons,_that.lastUpdatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String isin,  String isinSuffix6,  String isinSuffix4,  String issuerName,  String currencyCode, @DecimalStringConverter()  Decimal nominal, @DecimalStringConverter()  Decimal couponRate,  String maturityDate,  List<OvdpCouponItem> coupons,  DateTime lastUpdatedAt)?  $default,) {final _that = this;
switch (_that) {
case _DepoSecurityCacheModel() when $default != null:
return $default(_that.isin,_that.isinSuffix6,_that.isinSuffix4,_that.issuerName,_that.currencyCode,_that.nominal,_that.couponRate,_that.maturityDate,_that.coupons,_that.lastUpdatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DepoSecurityCacheModel implements DepoSecurityCacheModel {
  const _DepoSecurityCacheModel({required this.isin, required this.isinSuffix6, required this.isinSuffix4, required this.issuerName, required this.currencyCode, @DecimalStringConverter() required this.nominal, @DecimalStringConverter() required this.couponRate, required this.maturityDate,  List<OvdpCouponItem> coupons = const [], required this.lastUpdatedAt}): _coupons = coupons;
  factory _DepoSecurityCacheModel.fromJson(Map<String, dynamic> json) => _$DepoSecurityCacheModelFromJson(json);

@override final  String isin;
@override final  String isinSuffix6;
@override final  String isinSuffix4;
@override final  String issuerName;
@override final  String currencyCode;
@override@DecimalStringConverter() final  Decimal nominal;
@override@DecimalStringConverter() final  Decimal couponRate;
@override final  String maturityDate;
 final  List<OvdpCouponItem> _coupons;
@override@JsonKey() List<OvdpCouponItem> get coupons {
  if (_coupons is EqualUnmodifiableListView) return _coupons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_coupons);
}

@override final  DateTime lastUpdatedAt;

/// Create a copy of DepoSecurityCacheModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DepoSecurityCacheModelCopyWith<_DepoSecurityCacheModel> get copyWith => __$DepoSecurityCacheModelCopyWithImpl<_DepoSecurityCacheModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DepoSecurityCacheModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DepoSecurityCacheModel&&(identical(other.isin, isin) || other.isin == isin)&&(identical(other.isinSuffix6, isinSuffix6) || other.isinSuffix6 == isinSuffix6)&&(identical(other.isinSuffix4, isinSuffix4) || other.isinSuffix4 == isinSuffix4)&&(identical(other.issuerName, issuerName) || other.issuerName == issuerName)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.nominal, nominal) || other.nominal == nominal)&&(identical(other.couponRate, couponRate) || other.couponRate == couponRate)&&(identical(other.maturityDate, maturityDate) || other.maturityDate == maturityDate)&&const DeepCollectionEquality().equals(other.coupons, _coupons)&&(identical(other.lastUpdatedAt, lastUpdatedAt) || other.lastUpdatedAt == lastUpdatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isin,isinSuffix6,isinSuffix4,issuerName,currencyCode,nominal,couponRate,maturityDate,const DeepCollectionEquality().hash(_coupons),lastUpdatedAt);
}

@override
String toString() {
    return 'DepoSecurityCacheModel(isin: $isin, isinSuffix6: $isinSuffix6, isinSuffix4: $isinSuffix4, issuerName: $issuerName, currencyCode: $currencyCode, nominal: $nominal, couponRate: $couponRate, maturityDate: $maturityDate, coupons: $coupons, lastUpdatedAt: $lastUpdatedAt)';
}


}

/// @nodoc
abstract mixin class _$DepoSecurityCacheModelCopyWith<$Res> implements $DepoSecurityCacheModelCopyWith<$Res> {
  factory _$DepoSecurityCacheModelCopyWith(_DepoSecurityCacheModel value, $Res Function(_DepoSecurityCacheModel) _then) = __$DepoSecurityCacheModelCopyWithImpl;
@override @useResult
$Res call({
 String isin, String isinSuffix6, String isinSuffix4, String issuerName, String currencyCode,@DecimalStringConverter() Decimal nominal,@DecimalStringConverter() Decimal couponRate, String maturityDate, List<OvdpCouponItem> coupons, DateTime lastUpdatedAt
});




}
/// @nodoc
class __$DepoSecurityCacheModelCopyWithImpl<$Res>
    implements _$DepoSecurityCacheModelCopyWith<$Res> {
  __$DepoSecurityCacheModelCopyWithImpl(this._self, this._then);

  final _DepoSecurityCacheModel _self;
  final $Res Function(_DepoSecurityCacheModel) _then;

/// Create a copy of DepoSecurityCacheModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isin = null,Object? isinSuffix6 = null,Object? isinSuffix4 = null,Object? issuerName = null,Object? currencyCode = null,Object? nominal = null,Object? couponRate = null,Object? maturityDate = null,Object? coupons = null,Object? lastUpdatedAt = null,}) {
  return _then(_DepoSecurityCacheModel(
isin: null == isin ? _self.isin : isin // ignore: cast_nullable_to_non_nullable
as String,isinSuffix6: null == isinSuffix6 ? _self.isinSuffix6 : isinSuffix6 // ignore: cast_nullable_to_non_nullable
as String,isinSuffix4: null == isinSuffix4 ? _self.isinSuffix4 : isinSuffix4 // ignore: cast_nullable_to_non_nullable
as String,issuerName: null == issuerName ? _self.issuerName : issuerName // ignore: cast_nullable_to_non_nullable
as String,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,nominal: null == nominal ? _self.nominal : nominal // ignore: cast_nullable_to_non_nullable
as Decimal,couponRate: null == couponRate ? _self.couponRate : couponRate // ignore: cast_nullable_to_non_nullable
as Decimal,maturityDate: null == maturityDate ? _self.maturityDate : maturityDate // ignore: cast_nullable_to_non_nullable
as String,coupons: null == coupons ? _self._coupons : coupons // ignore: cast_nullable_to_non_nullable
as List<OvdpCouponItem>,lastUpdatedAt: null == lastUpdatedAt ? _self.lastUpdatedAt : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$MarketQuoteCacheModel {

 String get symbolKey; InvestmentAssetType get assetType; String get ticker; String get quoteCurrency;@DecimalStringConverter() Decimal get price; String get provider; DateTime get lastUpdatedAt;
/// Create a copy of MarketQuoteCacheModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarketQuoteCacheModelCopyWith<MarketQuoteCacheModel> get copyWith => _$MarketQuoteCacheModelCopyWithImpl<MarketQuoteCacheModel>(this as MarketQuoteCacheModel, _$identity);

  /// Serializes this MarketQuoteCacheModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarketQuoteCacheModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarketQuoteCacheModel&&(identical(other.symbolKey, _this.symbolKey) || other.symbolKey == _this.symbolKey)&&(identical(other.assetType, _this.assetType) || other.assetType == _this.assetType)&&(identical(other.ticker, _this.ticker) || other.ticker == _this.ticker)&&(identical(other.quoteCurrency, _this.quoteCurrency) || other.quoteCurrency == _this.quoteCurrency)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.lastUpdatedAt, _this.lastUpdatedAt) || other.lastUpdatedAt == _this.lastUpdatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarketQuoteCacheModel;
  return Object.hash(runtimeType,_this.symbolKey,_this.assetType,_this.ticker,_this.quoteCurrency,_this.price,_this.provider,_this.lastUpdatedAt);
}

@override
String toString() {
  final _this = this as MarketQuoteCacheModel;
  return 'MarketQuoteCacheModel(symbolKey: ${_this.symbolKey}, assetType: ${_this.assetType}, ticker: ${_this.ticker}, quoteCurrency: ${_this.quoteCurrency}, price: ${_this.price}, provider: ${_this.provider}, lastUpdatedAt: ${_this.lastUpdatedAt})';
}


}

/// @nodoc
abstract mixin class $MarketQuoteCacheModelCopyWith<$Res>  {
  factory $MarketQuoteCacheModelCopyWith(MarketQuoteCacheModel value, $Res Function(MarketQuoteCacheModel) _then) = _$MarketQuoteCacheModelCopyWithImpl;
@useResult
$Res call({
 String symbolKey, InvestmentAssetType assetType, String ticker, String quoteCurrency,@DecimalStringConverter() Decimal price, String provider, DateTime lastUpdatedAt
});




}
/// @nodoc
class _$MarketQuoteCacheModelCopyWithImpl<$Res>
    implements $MarketQuoteCacheModelCopyWith<$Res> {
  _$MarketQuoteCacheModelCopyWithImpl(this._self, this._then);

  final MarketQuoteCacheModel _self;
  final $Res Function(MarketQuoteCacheModel) _then;

/// Create a copy of MarketQuoteCacheModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? symbolKey = null,Object? assetType = null,Object? ticker = null,Object? quoteCurrency = null,Object? price = null,Object? provider = null,Object? lastUpdatedAt = null,}) {
  return _then(MarketQuoteCacheModel(
symbolKey: null == symbolKey ? _self.symbolKey : symbolKey // ignore: cast_nullable_to_non_nullable
as String,assetType: null == assetType ? _self.assetType : assetType // ignore: cast_nullable_to_non_nullable
as InvestmentAssetType,ticker: null == ticker ? _self.ticker : ticker // ignore: cast_nullable_to_non_nullable
as String,quoteCurrency: null == quoteCurrency ? _self.quoteCurrency : quoteCurrency // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Decimal,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,lastUpdatedAt: null == lastUpdatedAt ? _self.lastUpdatedAt : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [MarketQuoteCacheModel].
extension MarketQuoteCacheModelPatterns on MarketQuoteCacheModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarketQuoteCacheModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarketQuoteCacheModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarketQuoteCacheModel value)  $default,){
final _that = this;
switch (_that) {
case _MarketQuoteCacheModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarketQuoteCacheModel value)?  $default,){
final _that = this;
switch (_that) {
case _MarketQuoteCacheModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String symbolKey,  InvestmentAssetType assetType,  String ticker,  String quoteCurrency, @DecimalStringConverter()  Decimal price,  String provider,  DateTime lastUpdatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarketQuoteCacheModel() when $default != null:
return $default(_that.symbolKey,_that.assetType,_that.ticker,_that.quoteCurrency,_that.price,_that.provider,_that.lastUpdatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String symbolKey,  InvestmentAssetType assetType,  String ticker,  String quoteCurrency, @DecimalStringConverter()  Decimal price,  String provider,  DateTime lastUpdatedAt)  $default,) {final _that = this;
switch (_that) {
case _MarketQuoteCacheModel():
return $default(_that.symbolKey,_that.assetType,_that.ticker,_that.quoteCurrency,_that.price,_that.provider,_that.lastUpdatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String symbolKey,  InvestmentAssetType assetType,  String ticker,  String quoteCurrency, @DecimalStringConverter()  Decimal price,  String provider,  DateTime lastUpdatedAt)?  $default,) {final _that = this;
switch (_that) {
case _MarketQuoteCacheModel() when $default != null:
return $default(_that.symbolKey,_that.assetType,_that.ticker,_that.quoteCurrency,_that.price,_that.provider,_that.lastUpdatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarketQuoteCacheModel implements MarketQuoteCacheModel {
  const _MarketQuoteCacheModel({required this.symbolKey, required this.assetType, required this.ticker, required this.quoteCurrency, @DecimalStringConverter() required this.price, required this.provider, required this.lastUpdatedAt});
  factory _MarketQuoteCacheModel.fromJson(Map<String, dynamic> json) => _$MarketQuoteCacheModelFromJson(json);

@override final  String symbolKey;
@override final  InvestmentAssetType assetType;
@override final  String ticker;
@override final  String quoteCurrency;
@override@DecimalStringConverter() final  Decimal price;
@override final  String provider;
@override final  DateTime lastUpdatedAt;

/// Create a copy of MarketQuoteCacheModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarketQuoteCacheModelCopyWith<_MarketQuoteCacheModel> get copyWith => __$MarketQuoteCacheModelCopyWithImpl<_MarketQuoteCacheModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarketQuoteCacheModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarketQuoteCacheModel&&(identical(other.symbolKey, symbolKey) || other.symbolKey == symbolKey)&&(identical(other.assetType, assetType) || other.assetType == assetType)&&(identical(other.ticker, ticker) || other.ticker == ticker)&&(identical(other.quoteCurrency, quoteCurrency) || other.quoteCurrency == quoteCurrency)&&(identical(other.price, price) || other.price == price)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.lastUpdatedAt, lastUpdatedAt) || other.lastUpdatedAt == lastUpdatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,symbolKey,assetType,ticker,quoteCurrency,price,provider,lastUpdatedAt);
}

@override
String toString() {
    return 'MarketQuoteCacheModel(symbolKey: $symbolKey, assetType: $assetType, ticker: $ticker, quoteCurrency: $quoteCurrency, price: $price, provider: $provider, lastUpdatedAt: $lastUpdatedAt)';
}


}

/// @nodoc
abstract mixin class _$MarketQuoteCacheModelCopyWith<$Res> implements $MarketQuoteCacheModelCopyWith<$Res> {
  factory _$MarketQuoteCacheModelCopyWith(_MarketQuoteCacheModel value, $Res Function(_MarketQuoteCacheModel) _then) = __$MarketQuoteCacheModelCopyWithImpl;
@override @useResult
$Res call({
 String symbolKey, InvestmentAssetType assetType, String ticker, String quoteCurrency,@DecimalStringConverter() Decimal price, String provider, DateTime lastUpdatedAt
});




}
/// @nodoc
class __$MarketQuoteCacheModelCopyWithImpl<$Res>
    implements _$MarketQuoteCacheModelCopyWith<$Res> {
  __$MarketQuoteCacheModelCopyWithImpl(this._self, this._then);

  final _MarketQuoteCacheModel _self;
  final $Res Function(_MarketQuoteCacheModel) _then;

/// Create a copy of MarketQuoteCacheModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? symbolKey = null,Object? assetType = null,Object? ticker = null,Object? quoteCurrency = null,Object? price = null,Object? provider = null,Object? lastUpdatedAt = null,}) {
  return _then(_MarketQuoteCacheModel(
symbolKey: null == symbolKey ? _self.symbolKey : symbolKey // ignore: cast_nullable_to_non_nullable
as String,assetType: null == assetType ? _self.assetType : assetType // ignore: cast_nullable_to_non_nullable
as InvestmentAssetType,ticker: null == ticker ? _self.ticker : ticker // ignore: cast_nullable_to_non_nullable
as String,quoteCurrency: null == quoteCurrency ? _self.quoteCurrency : quoteCurrency // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Decimal,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,lastUpdatedAt: null == lastUpdatedAt ? _self.lastUpdatedAt : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
