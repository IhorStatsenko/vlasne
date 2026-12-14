// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cash_flow_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashFlowEventModel {

 String get id; String get title; CashFlowType get type;@DecimalStringConverter() Decimal get amount; String get currencyCode; String get scheduledDate; CashFlowRecurrence get recurrence; CashFlowStatus get status; CashFlowSourceType get sourceType; String? get sourceEntityId; String? get targetAccountId;@NullableDecimalStringConverter() Decimal? get referenceTaxAmount;@NullableDecimalStringConverter() Decimal? get actualAmount; String? get actualDate; String? get actualAccountId; String? get linkedTransactionId; String? get note; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of CashFlowEventModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CashFlowEventModelCopyWith<CashFlowEventModel> get copyWith => _$CashFlowEventModelCopyWithImpl<CashFlowEventModel>(this as CashFlowEventModel, _$identity);

  /// Serializes this CashFlowEventModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CashFlowEventModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CashFlowEventModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.scheduledDate, _this.scheduledDate) || other.scheduledDate == _this.scheduledDate)&&(identical(other.recurrence, _this.recurrence) || other.recurrence == _this.recurrence)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.sourceType, _this.sourceType) || other.sourceType == _this.sourceType)&&(identical(other.sourceEntityId, _this.sourceEntityId) || other.sourceEntityId == _this.sourceEntityId)&&(identical(other.targetAccountId, _this.targetAccountId) || other.targetAccountId == _this.targetAccountId)&&(identical(other.referenceTaxAmount, _this.referenceTaxAmount) || other.referenceTaxAmount == _this.referenceTaxAmount)&&(identical(other.actualAmount, _this.actualAmount) || other.actualAmount == _this.actualAmount)&&(identical(other.actualDate, _this.actualDate) || other.actualDate == _this.actualDate)&&(identical(other.actualAccountId, _this.actualAccountId) || other.actualAccountId == _this.actualAccountId)&&(identical(other.linkedTransactionId, _this.linkedTransactionId) || other.linkedTransactionId == _this.linkedTransactionId)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CashFlowEventModel;
  return Object.hashAll([runtimeType,_this.id,_this.title,_this.type,_this.amount,_this.currencyCode,_this.scheduledDate,_this.recurrence,_this.status,_this.sourceType,_this.sourceEntityId,_this.targetAccountId,_this.referenceTaxAmount,_this.actualAmount,_this.actualDate,_this.actualAccountId,_this.linkedTransactionId,_this.note,_this.createdAt,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as CashFlowEventModel;
  return 'CashFlowEventModel(id: ${_this.id}, title: ${_this.title}, type: ${_this.type}, amount: ${_this.amount}, currencyCode: ${_this.currencyCode}, scheduledDate: ${_this.scheduledDate}, recurrence: ${_this.recurrence}, status: ${_this.status}, sourceType: ${_this.sourceType}, sourceEntityId: ${_this.sourceEntityId}, targetAccountId: ${_this.targetAccountId}, referenceTaxAmount: ${_this.referenceTaxAmount}, actualAmount: ${_this.actualAmount}, actualDate: ${_this.actualDate}, actualAccountId: ${_this.actualAccountId}, linkedTransactionId: ${_this.linkedTransactionId}, note: ${_this.note}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $CashFlowEventModelCopyWith<$Res>  {
  factory $CashFlowEventModelCopyWith(CashFlowEventModel value, $Res Function(CashFlowEventModel) _then) = _$CashFlowEventModelCopyWithImpl;
@useResult
$Res call({
 String id, String title, CashFlowType type,@DecimalStringConverter() Decimal amount, String currencyCode, String scheduledDate, CashFlowRecurrence recurrence, CashFlowStatus status, CashFlowSourceType sourceType, String? sourceEntityId, String? targetAccountId,@NullableDecimalStringConverter() Decimal? referenceTaxAmount,@NullableDecimalStringConverter() Decimal? actualAmount, String? actualDate, String? actualAccountId, String? linkedTransactionId, String? note, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$CashFlowEventModelCopyWithImpl<$Res>
    implements $CashFlowEventModelCopyWith<$Res> {
  _$CashFlowEventModelCopyWithImpl(this._self, this._then);

  final CashFlowEventModel _self;
  final $Res Function(CashFlowEventModel) _then;

/// Create a copy of CashFlowEventModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? type = null,Object? amount = null,Object? currencyCode = null,Object? scheduledDate = null,Object? recurrence = null,Object? status = null,Object? sourceType = null,Object? sourceEntityId = freezed,Object? targetAccountId = freezed,Object? referenceTaxAmount = freezed,Object? actualAmount = freezed,Object? actualDate = freezed,Object? actualAccountId = freezed,Object? linkedTransactionId = freezed,Object? note = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(CashFlowEventModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CashFlowType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Decimal,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,scheduledDate: null == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as String,recurrence: null == recurrence ? _self.recurrence : recurrence // ignore: cast_nullable_to_non_nullable
as CashFlowRecurrence,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CashFlowStatus,sourceType: null == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as CashFlowSourceType,sourceEntityId: freezed == sourceEntityId ? _self.sourceEntityId : sourceEntityId // ignore: cast_nullable_to_non_nullable
as String?,targetAccountId: freezed == targetAccountId ? _self.targetAccountId : targetAccountId // ignore: cast_nullable_to_non_nullable
as String?,referenceTaxAmount: freezed == referenceTaxAmount ? _self.referenceTaxAmount : referenceTaxAmount // ignore: cast_nullable_to_non_nullable
as Decimal?,actualAmount: freezed == actualAmount ? _self.actualAmount : actualAmount // ignore: cast_nullable_to_non_nullable
as Decimal?,actualDate: freezed == actualDate ? _self.actualDate : actualDate // ignore: cast_nullable_to_non_nullable
as String?,actualAccountId: freezed == actualAccountId ? _self.actualAccountId : actualAccountId // ignore: cast_nullable_to_non_nullable
as String?,linkedTransactionId: freezed == linkedTransactionId ? _self.linkedTransactionId : linkedTransactionId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CashFlowEventModel].
extension CashFlowEventModelPatterns on CashFlowEventModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CashFlowEventModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CashFlowEventModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CashFlowEventModel value)  $default,){
final _that = this;
switch (_that) {
case _CashFlowEventModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CashFlowEventModel value)?  $default,){
final _that = this;
switch (_that) {
case _CashFlowEventModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  CashFlowType type, @DecimalStringConverter()  Decimal amount,  String currencyCode,  String scheduledDate,  CashFlowRecurrence recurrence,  CashFlowStatus status,  CashFlowSourceType sourceType,  String? sourceEntityId,  String? targetAccountId, @NullableDecimalStringConverter()  Decimal? referenceTaxAmount, @NullableDecimalStringConverter()  Decimal? actualAmount,  String? actualDate,  String? actualAccountId,  String? linkedTransactionId,  String? note,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CashFlowEventModel() when $default != null:
return $default(_that.id,_that.title,_that.type,_that.amount,_that.currencyCode,_that.scheduledDate,_that.recurrence,_that.status,_that.sourceType,_that.sourceEntityId,_that.targetAccountId,_that.referenceTaxAmount,_that.actualAmount,_that.actualDate,_that.actualAccountId,_that.linkedTransactionId,_that.note,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  CashFlowType type, @DecimalStringConverter()  Decimal amount,  String currencyCode,  String scheduledDate,  CashFlowRecurrence recurrence,  CashFlowStatus status,  CashFlowSourceType sourceType,  String? sourceEntityId,  String? targetAccountId, @NullableDecimalStringConverter()  Decimal? referenceTaxAmount, @NullableDecimalStringConverter()  Decimal? actualAmount,  String? actualDate,  String? actualAccountId,  String? linkedTransactionId,  String? note,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _CashFlowEventModel():
return $default(_that.id,_that.title,_that.type,_that.amount,_that.currencyCode,_that.scheduledDate,_that.recurrence,_that.status,_that.sourceType,_that.sourceEntityId,_that.targetAccountId,_that.referenceTaxAmount,_that.actualAmount,_that.actualDate,_that.actualAccountId,_that.linkedTransactionId,_that.note,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  CashFlowType type, @DecimalStringConverter()  Decimal amount,  String currencyCode,  String scheduledDate,  CashFlowRecurrence recurrence,  CashFlowStatus status,  CashFlowSourceType sourceType,  String? sourceEntityId,  String? targetAccountId, @NullableDecimalStringConverter()  Decimal? referenceTaxAmount, @NullableDecimalStringConverter()  Decimal? actualAmount,  String? actualDate,  String? actualAccountId,  String? linkedTransactionId,  String? note,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _CashFlowEventModel() when $default != null:
return $default(_that.id,_that.title,_that.type,_that.amount,_that.currencyCode,_that.scheduledDate,_that.recurrence,_that.status,_that.sourceType,_that.sourceEntityId,_that.targetAccountId,_that.referenceTaxAmount,_that.actualAmount,_that.actualDate,_that.actualAccountId,_that.linkedTransactionId,_that.note,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CashFlowEventModel implements CashFlowEventModel {
  const _CashFlowEventModel({required this.id, required this.title, required this.type, @DecimalStringConverter() required this.amount, required this.currencyCode, required this.scheduledDate, this.recurrence = CashFlowRecurrence.once, this.status = CashFlowStatus.planned, this.sourceType = CashFlowSourceType.manual, this.sourceEntityId, this.targetAccountId, @NullableDecimalStringConverter() this.referenceTaxAmount, @NullableDecimalStringConverter() this.actualAmount, this.actualDate, this.actualAccountId, this.linkedTransactionId, this.note, required this.createdAt, required this.updatedAt});
  factory _CashFlowEventModel.fromJson(Map<String, dynamic> json) => _$CashFlowEventModelFromJson(json);

@override final  String id;
@override final  String title;
@override final  CashFlowType type;
@override@DecimalStringConverter() final  Decimal amount;
@override final  String currencyCode;
@override final  String scheduledDate;
@override@JsonKey() final  CashFlowRecurrence recurrence;
@override@JsonKey() final  CashFlowStatus status;
@override@JsonKey() final  CashFlowSourceType sourceType;
@override final  String? sourceEntityId;
@override final  String? targetAccountId;
@override@NullableDecimalStringConverter() final  Decimal? referenceTaxAmount;
@override@NullableDecimalStringConverter() final  Decimal? actualAmount;
@override final  String? actualDate;
@override final  String? actualAccountId;
@override final  String? linkedTransactionId;
@override final  String? note;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of CashFlowEventModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CashFlowEventModelCopyWith<_CashFlowEventModel> get copyWith => __$CashFlowEventModelCopyWithImpl<_CashFlowEventModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CashFlowEventModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CashFlowEventModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.scheduledDate, scheduledDate) || other.scheduledDate == scheduledDate)&&(identical(other.recurrence, recurrence) || other.recurrence == recurrence)&&(identical(other.status, status) || other.status == status)&&(identical(other.sourceType, sourceType) || other.sourceType == sourceType)&&(identical(other.sourceEntityId, sourceEntityId) || other.sourceEntityId == sourceEntityId)&&(identical(other.targetAccountId, targetAccountId) || other.targetAccountId == targetAccountId)&&(identical(other.referenceTaxAmount, referenceTaxAmount) || other.referenceTaxAmount == referenceTaxAmount)&&(identical(other.actualAmount, actualAmount) || other.actualAmount == actualAmount)&&(identical(other.actualDate, actualDate) || other.actualDate == actualDate)&&(identical(other.actualAccountId, actualAccountId) || other.actualAccountId == actualAccountId)&&(identical(other.linkedTransactionId, linkedTransactionId) || other.linkedTransactionId == linkedTransactionId)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,title,type,amount,currencyCode,scheduledDate,recurrence,status,sourceType,sourceEntityId,targetAccountId,referenceTaxAmount,actualAmount,actualDate,actualAccountId,linkedTransactionId,note,createdAt,updatedAt]);
}

@override
String toString() {
    return 'CashFlowEventModel(id: $id, title: $title, type: $type, amount: $amount, currencyCode: $currencyCode, scheduledDate: $scheduledDate, recurrence: $recurrence, status: $status, sourceType: $sourceType, sourceEntityId: $sourceEntityId, targetAccountId: $targetAccountId, referenceTaxAmount: $referenceTaxAmount, actualAmount: $actualAmount, actualDate: $actualDate, actualAccountId: $actualAccountId, linkedTransactionId: $linkedTransactionId, note: $note, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$CashFlowEventModelCopyWith<$Res> implements $CashFlowEventModelCopyWith<$Res> {
  factory _$CashFlowEventModelCopyWith(_CashFlowEventModel value, $Res Function(_CashFlowEventModel) _then) = __$CashFlowEventModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, CashFlowType type,@DecimalStringConverter() Decimal amount, String currencyCode, String scheduledDate, CashFlowRecurrence recurrence, CashFlowStatus status, CashFlowSourceType sourceType, String? sourceEntityId, String? targetAccountId,@NullableDecimalStringConverter() Decimal? referenceTaxAmount,@NullableDecimalStringConverter() Decimal? actualAmount, String? actualDate, String? actualAccountId, String? linkedTransactionId, String? note, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$CashFlowEventModelCopyWithImpl<$Res>
    implements _$CashFlowEventModelCopyWith<$Res> {
  __$CashFlowEventModelCopyWithImpl(this._self, this._then);

  final _CashFlowEventModel _self;
  final $Res Function(_CashFlowEventModel) _then;

/// Create a copy of CashFlowEventModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? type = null,Object? amount = null,Object? currencyCode = null,Object? scheduledDate = null,Object? recurrence = null,Object? status = null,Object? sourceType = null,Object? sourceEntityId = freezed,Object? targetAccountId = freezed,Object? referenceTaxAmount = freezed,Object? actualAmount = freezed,Object? actualDate = freezed,Object? actualAccountId = freezed,Object? linkedTransactionId = freezed,Object? note = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_CashFlowEventModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CashFlowType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Decimal,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,scheduledDate: null == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as String,recurrence: null == recurrence ? _self.recurrence : recurrence // ignore: cast_nullable_to_non_nullable
as CashFlowRecurrence,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CashFlowStatus,sourceType: null == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as CashFlowSourceType,sourceEntityId: freezed == sourceEntityId ? _self.sourceEntityId : sourceEntityId // ignore: cast_nullable_to_non_nullable
as String?,targetAccountId: freezed == targetAccountId ? _self.targetAccountId : targetAccountId // ignore: cast_nullable_to_non_nullable
as String?,referenceTaxAmount: freezed == referenceTaxAmount ? _self.referenceTaxAmount : referenceTaxAmount // ignore: cast_nullable_to_non_nullable
as Decimal?,actualAmount: freezed == actualAmount ? _self.actualAmount : actualAmount // ignore: cast_nullable_to_non_nullable
as Decimal?,actualDate: freezed == actualDate ? _self.actualDate : actualDate // ignore: cast_nullable_to_non_nullable
as String?,actualAccountId: freezed == actualAccountId ? _self.actualAccountId : actualAccountId // ignore: cast_nullable_to_non_nullable
as String?,linkedTransactionId: freezed == linkedTransactionId ? _self.linkedTransactionId : linkedTransactionId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
