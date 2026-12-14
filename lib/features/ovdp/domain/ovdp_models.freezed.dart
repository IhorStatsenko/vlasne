// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ovdp_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OvdpCouponItem {

 String get date;@DecimalStringConverter() Decimal get amountPerUnit;
/// Create a copy of OvdpCouponItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OvdpCouponItemCopyWith<OvdpCouponItem> get copyWith => _$OvdpCouponItemCopyWithImpl<OvdpCouponItem>(this as OvdpCouponItem, _$identity);

  /// Serializes this OvdpCouponItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OvdpCouponItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OvdpCouponItem&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.amountPerUnit, _this.amountPerUnit) || other.amountPerUnit == _this.amountPerUnit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OvdpCouponItem;
  return Object.hash(runtimeType,_this.date,_this.amountPerUnit);
}

@override
String toString() {
  final _this = this as OvdpCouponItem;
  return 'OvdpCouponItem(date: ${_this.date}, amountPerUnit: ${_this.amountPerUnit})';
}


}

/// @nodoc
abstract mixin class $OvdpCouponItemCopyWith<$Res>  {
  factory $OvdpCouponItemCopyWith(OvdpCouponItem value, $Res Function(OvdpCouponItem) _then) = _$OvdpCouponItemCopyWithImpl;
@useResult
$Res call({
 String date,@DecimalStringConverter() Decimal amountPerUnit
});




}
/// @nodoc
class _$OvdpCouponItemCopyWithImpl<$Res>
    implements $OvdpCouponItemCopyWith<$Res> {
  _$OvdpCouponItemCopyWithImpl(this._self, this._then);

  final OvdpCouponItem _self;
  final $Res Function(OvdpCouponItem) _then;

/// Create a copy of OvdpCouponItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? amountPerUnit = null,}) {
  return _then(OvdpCouponItem(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,amountPerUnit: null == amountPerUnit ? _self.amountPerUnit : amountPerUnit // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}

}


/// Adds pattern-matching-related methods to [OvdpCouponItem].
extension OvdpCouponItemPatterns on OvdpCouponItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OvdpCouponItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OvdpCouponItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OvdpCouponItem value)  $default,){
final _that = this;
switch (_that) {
case _OvdpCouponItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OvdpCouponItem value)?  $default,){
final _that = this;
switch (_that) {
case _OvdpCouponItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date, @DecimalStringConverter()  Decimal amountPerUnit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OvdpCouponItem() when $default != null:
return $default(_that.date,_that.amountPerUnit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date, @DecimalStringConverter()  Decimal amountPerUnit)  $default,) {final _that = this;
switch (_that) {
case _OvdpCouponItem():
return $default(_that.date,_that.amountPerUnit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date, @DecimalStringConverter()  Decimal amountPerUnit)?  $default,) {final _that = this;
switch (_that) {
case _OvdpCouponItem() when $default != null:
return $default(_that.date,_that.amountPerUnit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OvdpCouponItem implements OvdpCouponItem {
  const _OvdpCouponItem({required this.date, @DecimalStringConverter() required this.amountPerUnit});
  factory _OvdpCouponItem.fromJson(Map<String, dynamic> json) => _$OvdpCouponItemFromJson(json);

@override final  String date;
@override@DecimalStringConverter() final  Decimal amountPerUnit;

/// Create a copy of OvdpCouponItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OvdpCouponItemCopyWith<_OvdpCouponItem> get copyWith => __$OvdpCouponItemCopyWithImpl<_OvdpCouponItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OvdpCouponItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OvdpCouponItem&&(identical(other.date, date) || other.date == date)&&(identical(other.amountPerUnit, amountPerUnit) || other.amountPerUnit == amountPerUnit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,amountPerUnit);
}

@override
String toString() {
    return 'OvdpCouponItem(date: $date, amountPerUnit: $amountPerUnit)';
}


}

/// @nodoc
abstract mixin class _$OvdpCouponItemCopyWith<$Res> implements $OvdpCouponItemCopyWith<$Res> {
  factory _$OvdpCouponItemCopyWith(_OvdpCouponItem value, $Res Function(_OvdpCouponItem) _then) = __$OvdpCouponItemCopyWithImpl;
@override @useResult
$Res call({
 String date,@DecimalStringConverter() Decimal amountPerUnit
});




}
/// @nodoc
class __$OvdpCouponItemCopyWithImpl<$Res>
    implements _$OvdpCouponItemCopyWith<$Res> {
  __$OvdpCouponItemCopyWithImpl(this._self, this._then);

  final _OvdpCouponItem _self;
  final $Res Function(_OvdpCouponItem) _then;

/// Create a copy of OvdpCouponItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? amountPerUnit = null,}) {
  return _then(_OvdpCouponItem(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,amountPerUnit: null == amountPerUnit ? _self.amountPerUnit : amountPerUnit // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}


}


/// @nodoc
mixin _$OvdpPositionModel {

 String get id; String get isin; String get title; String get currencyCode;@DecimalStringConverter() Decimal get nominalPerUnit; int get quantity;@DecimalStringConverter() Decimal get purchasePricePerUnit; String get purchaseDate;@DecimalStringConverter() Decimal get couponRate; String get maturityDate; List<OvdpCouponItem> get couponSchedule; bool get includeInNetWorth; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of OvdpPositionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OvdpPositionModelCopyWith<OvdpPositionModel> get copyWith => _$OvdpPositionModelCopyWithImpl<OvdpPositionModel>(this as OvdpPositionModel, _$identity);

  /// Serializes this OvdpPositionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OvdpPositionModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OvdpPositionModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.isin, _this.isin) || other.isin == _this.isin)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.nominalPerUnit, _this.nominalPerUnit) || other.nominalPerUnit == _this.nominalPerUnit)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.purchasePricePerUnit, _this.purchasePricePerUnit) || other.purchasePricePerUnit == _this.purchasePricePerUnit)&&(identical(other.purchaseDate, _this.purchaseDate) || other.purchaseDate == _this.purchaseDate)&&(identical(other.couponRate, _this.couponRate) || other.couponRate == _this.couponRate)&&(identical(other.maturityDate, _this.maturityDate) || other.maturityDate == _this.maturityDate)&&const DeepCollectionEquality().equals(other.couponSchedule, _this.couponSchedule)&&(identical(other.includeInNetWorth, _this.includeInNetWorth) || other.includeInNetWorth == _this.includeInNetWorth)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OvdpPositionModel;
  return Object.hash(runtimeType,_this.id,_this.isin,_this.title,_this.currencyCode,_this.nominalPerUnit,_this.quantity,_this.purchasePricePerUnit,_this.purchaseDate,_this.couponRate,_this.maturityDate,const DeepCollectionEquality().hash(_this.couponSchedule),_this.includeInNetWorth,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as OvdpPositionModel;
  return 'OvdpPositionModel(id: ${_this.id}, isin: ${_this.isin}, title: ${_this.title}, currencyCode: ${_this.currencyCode}, nominalPerUnit: ${_this.nominalPerUnit}, quantity: ${_this.quantity}, purchasePricePerUnit: ${_this.purchasePricePerUnit}, purchaseDate: ${_this.purchaseDate}, couponRate: ${_this.couponRate}, maturityDate: ${_this.maturityDate}, couponSchedule: ${_this.couponSchedule}, includeInNetWorth: ${_this.includeInNetWorth}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $OvdpPositionModelCopyWith<$Res>  {
  factory $OvdpPositionModelCopyWith(OvdpPositionModel value, $Res Function(OvdpPositionModel) _then) = _$OvdpPositionModelCopyWithImpl;
@useResult
$Res call({
 String id, String isin, String title, String currencyCode,@DecimalStringConverter() Decimal nominalPerUnit, int quantity,@DecimalStringConverter() Decimal purchasePricePerUnit, String purchaseDate,@DecimalStringConverter() Decimal couponRate, String maturityDate, List<OvdpCouponItem> couponSchedule, bool includeInNetWorth, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$OvdpPositionModelCopyWithImpl<$Res>
    implements $OvdpPositionModelCopyWith<$Res> {
  _$OvdpPositionModelCopyWithImpl(this._self, this._then);

  final OvdpPositionModel _self;
  final $Res Function(OvdpPositionModel) _then;

/// Create a copy of OvdpPositionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? isin = null,Object? title = null,Object? currencyCode = null,Object? nominalPerUnit = null,Object? quantity = null,Object? purchasePricePerUnit = null,Object? purchaseDate = null,Object? couponRate = null,Object? maturityDate = null,Object? couponSchedule = null,Object? includeInNetWorth = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(OvdpPositionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isin: null == isin ? _self.isin : isin // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,nominalPerUnit: null == nominalPerUnit ? _self.nominalPerUnit : nominalPerUnit // ignore: cast_nullable_to_non_nullable
as Decimal,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,purchasePricePerUnit: null == purchasePricePerUnit ? _self.purchasePricePerUnit : purchasePricePerUnit // ignore: cast_nullable_to_non_nullable
as Decimal,purchaseDate: null == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as String,couponRate: null == couponRate ? _self.couponRate : couponRate // ignore: cast_nullable_to_non_nullable
as Decimal,maturityDate: null == maturityDate ? _self.maturityDate : maturityDate // ignore: cast_nullable_to_non_nullable
as String,couponSchedule: null == couponSchedule ? _self.couponSchedule : couponSchedule // ignore: cast_nullable_to_non_nullable
as List<OvdpCouponItem>,includeInNetWorth: null == includeInNetWorth ? _self.includeInNetWorth : includeInNetWorth // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [OvdpPositionModel].
extension OvdpPositionModelPatterns on OvdpPositionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OvdpPositionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OvdpPositionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OvdpPositionModel value)  $default,){
final _that = this;
switch (_that) {
case _OvdpPositionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OvdpPositionModel value)?  $default,){
final _that = this;
switch (_that) {
case _OvdpPositionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String isin,  String title,  String currencyCode, @DecimalStringConverter()  Decimal nominalPerUnit,  int quantity, @DecimalStringConverter()  Decimal purchasePricePerUnit,  String purchaseDate, @DecimalStringConverter()  Decimal couponRate,  String maturityDate,  List<OvdpCouponItem> couponSchedule,  bool includeInNetWorth,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OvdpPositionModel() when $default != null:
return $default(_that.id,_that.isin,_that.title,_that.currencyCode,_that.nominalPerUnit,_that.quantity,_that.purchasePricePerUnit,_that.purchaseDate,_that.couponRate,_that.maturityDate,_that.couponSchedule,_that.includeInNetWorth,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String isin,  String title,  String currencyCode, @DecimalStringConverter()  Decimal nominalPerUnit,  int quantity, @DecimalStringConverter()  Decimal purchasePricePerUnit,  String purchaseDate, @DecimalStringConverter()  Decimal couponRate,  String maturityDate,  List<OvdpCouponItem> couponSchedule,  bool includeInNetWorth,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _OvdpPositionModel():
return $default(_that.id,_that.isin,_that.title,_that.currencyCode,_that.nominalPerUnit,_that.quantity,_that.purchasePricePerUnit,_that.purchaseDate,_that.couponRate,_that.maturityDate,_that.couponSchedule,_that.includeInNetWorth,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String isin,  String title,  String currencyCode, @DecimalStringConverter()  Decimal nominalPerUnit,  int quantity, @DecimalStringConverter()  Decimal purchasePricePerUnit,  String purchaseDate, @DecimalStringConverter()  Decimal couponRate,  String maturityDate,  List<OvdpCouponItem> couponSchedule,  bool includeInNetWorth,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _OvdpPositionModel() when $default != null:
return $default(_that.id,_that.isin,_that.title,_that.currencyCode,_that.nominalPerUnit,_that.quantity,_that.purchasePricePerUnit,_that.purchaseDate,_that.couponRate,_that.maturityDate,_that.couponSchedule,_that.includeInNetWorth,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OvdpPositionModel implements OvdpPositionModel {
  const _OvdpPositionModel({required this.id, required this.isin, required this.title, required this.currencyCode, @DecimalStringConverter() required this.nominalPerUnit, required this.quantity, @DecimalStringConverter() required this.purchasePricePerUnit, required this.purchaseDate, @DecimalStringConverter() required this.couponRate, required this.maturityDate,  List<OvdpCouponItem> couponSchedule = const [], this.includeInNetWorth = true, required this.createdAt, required this.updatedAt}): _couponSchedule = couponSchedule;
  factory _OvdpPositionModel.fromJson(Map<String, dynamic> json) => _$OvdpPositionModelFromJson(json);

@override final  String id;
@override final  String isin;
@override final  String title;
@override final  String currencyCode;
@override@DecimalStringConverter() final  Decimal nominalPerUnit;
@override final  int quantity;
@override@DecimalStringConverter() final  Decimal purchasePricePerUnit;
@override final  String purchaseDate;
@override@DecimalStringConverter() final  Decimal couponRate;
@override final  String maturityDate;
 final  List<OvdpCouponItem> _couponSchedule;
@override@JsonKey() List<OvdpCouponItem> get couponSchedule {
  if (_couponSchedule is EqualUnmodifiableListView) return _couponSchedule;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_couponSchedule);
}

@override@JsonKey() final  bool includeInNetWorth;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of OvdpPositionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OvdpPositionModelCopyWith<_OvdpPositionModel> get copyWith => __$OvdpPositionModelCopyWithImpl<_OvdpPositionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OvdpPositionModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OvdpPositionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.isin, isin) || other.isin == isin)&&(identical(other.title, title) || other.title == title)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.nominalPerUnit, nominalPerUnit) || other.nominalPerUnit == nominalPerUnit)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.purchasePricePerUnit, purchasePricePerUnit) || other.purchasePricePerUnit == purchasePricePerUnit)&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.couponRate, couponRate) || other.couponRate == couponRate)&&(identical(other.maturityDate, maturityDate) || other.maturityDate == maturityDate)&&const DeepCollectionEquality().equals(other.couponSchedule, _couponSchedule)&&(identical(other.includeInNetWorth, includeInNetWorth) || other.includeInNetWorth == includeInNetWorth)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,isin,title,currencyCode,nominalPerUnit,quantity,purchasePricePerUnit,purchaseDate,couponRate,maturityDate,const DeepCollectionEquality().hash(_couponSchedule),includeInNetWorth,createdAt,updatedAt);
}

@override
String toString() {
    return 'OvdpPositionModel(id: $id, isin: $isin, title: $title, currencyCode: $currencyCode, nominalPerUnit: $nominalPerUnit, quantity: $quantity, purchasePricePerUnit: $purchasePricePerUnit, purchaseDate: $purchaseDate, couponRate: $couponRate, maturityDate: $maturityDate, couponSchedule: $couponSchedule, includeInNetWorth: $includeInNetWorth, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$OvdpPositionModelCopyWith<$Res> implements $OvdpPositionModelCopyWith<$Res> {
  factory _$OvdpPositionModelCopyWith(_OvdpPositionModel value, $Res Function(_OvdpPositionModel) _then) = __$OvdpPositionModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String isin, String title, String currencyCode,@DecimalStringConverter() Decimal nominalPerUnit, int quantity,@DecimalStringConverter() Decimal purchasePricePerUnit, String purchaseDate,@DecimalStringConverter() Decimal couponRate, String maturityDate, List<OvdpCouponItem> couponSchedule, bool includeInNetWorth, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$OvdpPositionModelCopyWithImpl<$Res>
    implements _$OvdpPositionModelCopyWith<$Res> {
  __$OvdpPositionModelCopyWithImpl(this._self, this._then);

  final _OvdpPositionModel _self;
  final $Res Function(_OvdpPositionModel) _then;

/// Create a copy of OvdpPositionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isin = null,Object? title = null,Object? currencyCode = null,Object? nominalPerUnit = null,Object? quantity = null,Object? purchasePricePerUnit = null,Object? purchaseDate = null,Object? couponRate = null,Object? maturityDate = null,Object? couponSchedule = null,Object? includeInNetWorth = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_OvdpPositionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isin: null == isin ? _self.isin : isin // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,nominalPerUnit: null == nominalPerUnit ? _self.nominalPerUnit : nominalPerUnit // ignore: cast_nullable_to_non_nullable
as Decimal,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,purchasePricePerUnit: null == purchasePricePerUnit ? _self.purchasePricePerUnit : purchasePricePerUnit // ignore: cast_nullable_to_non_nullable
as Decimal,purchaseDate: null == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as String,couponRate: null == couponRate ? _self.couponRate : couponRate // ignore: cast_nullable_to_non_nullable
as Decimal,maturityDate: null == maturityDate ? _self.maturityDate : maturityDate // ignore: cast_nullable_to_non_nullable
as String,couponSchedule: null == couponSchedule ? _self._couponSchedule : couponSchedule // ignore: cast_nullable_to_non_nullable
as List<OvdpCouponItem>,includeInNetWorth: null == includeInNetWorth ? _self.includeInNetWorth : includeInNetWorth // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
