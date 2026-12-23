// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_settings_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserSettingsModel {

 BaseCurrency get baseCurrency; AppLocale get locale; FxRateSource get fxRateSource; bool get showWelcomeModal; DateTime get updatedAt;
/// Create a copy of UserSettingsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserSettingsModelCopyWith<UserSettingsModel> get copyWith => _$UserSettingsModelCopyWithImpl<UserSettingsModel>(this as UserSettingsModel, _$identity);

  /// Serializes this UserSettingsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserSettingsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserSettingsModel&&(identical(other.baseCurrency, _this.baseCurrency) || other.baseCurrency == _this.baseCurrency)&&(identical(other.locale, _this.locale) || other.locale == _this.locale)&&(identical(other.fxRateSource, _this.fxRateSource) || other.fxRateSource == _this.fxRateSource)&&(identical(other.showWelcomeModal, _this.showWelcomeModal) || other.showWelcomeModal == _this.showWelcomeModal)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserSettingsModel;
  return Object.hash(runtimeType,_this.baseCurrency,_this.locale,_this.fxRateSource,_this.showWelcomeModal,_this.updatedAt);
}

@override
String toString() {
  final _this = this as UserSettingsModel;
  return 'UserSettingsModel(baseCurrency: ${_this.baseCurrency}, locale: ${_this.locale}, fxRateSource: ${_this.fxRateSource}, showWelcomeModal: ${_this.showWelcomeModal}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $UserSettingsModelCopyWith<$Res>  {
  factory $UserSettingsModelCopyWith(UserSettingsModel value, $Res Function(UserSettingsModel) _then) = _$UserSettingsModelCopyWithImpl;
@useResult
$Res call({
 BaseCurrency baseCurrency, AppLocale locale, FxRateSource fxRateSource, bool showWelcomeModal, DateTime updatedAt
});




}
/// @nodoc
class _$UserSettingsModelCopyWithImpl<$Res>
    implements $UserSettingsModelCopyWith<$Res> {
  _$UserSettingsModelCopyWithImpl(this._self, this._then);

  final UserSettingsModel _self;
  final $Res Function(UserSettingsModel) _then;

/// Create a copy of UserSettingsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseCurrency = null,Object? locale = null,Object? fxRateSource = null,Object? showWelcomeModal = null,Object? updatedAt = null,}) {
  return _then(UserSettingsModel(
baseCurrency: null == baseCurrency ? _self.baseCurrency : baseCurrency // ignore: cast_nullable_to_non_nullable
as BaseCurrency,locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as AppLocale,fxRateSource: null == fxRateSource ? _self.fxRateSource : fxRateSource // ignore: cast_nullable_to_non_nullable
as FxRateSource,showWelcomeModal: null == showWelcomeModal ? _self.showWelcomeModal : showWelcomeModal // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [UserSettingsModel].
extension UserSettingsModelPatterns on UserSettingsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserSettingsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserSettingsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserSettingsModel value)  $default,){
final _that = this;
switch (_that) {
case _UserSettingsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserSettingsModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserSettingsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BaseCurrency baseCurrency,  AppLocale locale,  FxRateSource fxRateSource,  bool showWelcomeModal,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserSettingsModel() when $default != null:
return $default(_that.baseCurrency,_that.locale,_that.fxRateSource,_that.showWelcomeModal,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BaseCurrency baseCurrency,  AppLocale locale,  FxRateSource fxRateSource,  bool showWelcomeModal,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _UserSettingsModel():
return $default(_that.baseCurrency,_that.locale,_that.fxRateSource,_that.showWelcomeModal,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BaseCurrency baseCurrency,  AppLocale locale,  FxRateSource fxRateSource,  bool showWelcomeModal,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _UserSettingsModel() when $default != null:
return $default(_that.baseCurrency,_that.locale,_that.fxRateSource,_that.showWelcomeModal,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserSettingsModel implements UserSettingsModel {
  const _UserSettingsModel({this.baseCurrency = BaseCurrency.uah, this.locale = AppLocale.uk, this.fxRateSource = FxRateSource.nbu, this.showWelcomeModal = true, required this.updatedAt});
  factory _UserSettingsModel.fromJson(Map<String, dynamic> json) => _$UserSettingsModelFromJson(json);

@override@JsonKey() final  BaseCurrency baseCurrency;
@override@JsonKey() final  AppLocale locale;
@override@JsonKey() final  FxRateSource fxRateSource;
@override@JsonKey() final  bool showWelcomeModal;
@override final  DateTime updatedAt;

/// Create a copy of UserSettingsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserSettingsModelCopyWith<_UserSettingsModel> get copyWith => __$UserSettingsModelCopyWithImpl<_UserSettingsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserSettingsModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserSettingsModel&&(identical(other.baseCurrency, baseCurrency) || other.baseCurrency == baseCurrency)&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.fxRateSource, fxRateSource) || other.fxRateSource == fxRateSource)&&(identical(other.showWelcomeModal, showWelcomeModal) || other.showWelcomeModal == showWelcomeModal)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,baseCurrency,locale,fxRateSource,showWelcomeModal,updatedAt);
}

@override
String toString() {
    return 'UserSettingsModel(baseCurrency: $baseCurrency, locale: $locale, fxRateSource: $fxRateSource, showWelcomeModal: $showWelcomeModal, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$UserSettingsModelCopyWith<$Res> implements $UserSettingsModelCopyWith<$Res> {
  factory _$UserSettingsModelCopyWith(_UserSettingsModel value, $Res Function(_UserSettingsModel) _then) = __$UserSettingsModelCopyWithImpl;
@override @useResult
$Res call({
 BaseCurrency baseCurrency, AppLocale locale, FxRateSource fxRateSource, bool showWelcomeModal, DateTime updatedAt
});




}
/// @nodoc
class __$UserSettingsModelCopyWithImpl<$Res>
    implements _$UserSettingsModelCopyWith<$Res> {
  __$UserSettingsModelCopyWithImpl(this._self, this._then);

  final _UserSettingsModel _self;
  final $Res Function(_UserSettingsModel) _then;

/// Create a copy of UserSettingsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseCurrency = null,Object? locale = null,Object? fxRateSource = null,Object? showWelcomeModal = null,Object? updatedAt = null,}) {
  return _then(_UserSettingsModel(
baseCurrency: null == baseCurrency ? _self.baseCurrency : baseCurrency // ignore: cast_nullable_to_non_nullable
as BaseCurrency,locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as AppLocale,fxRateSource: null == fxRateSource ? _self.fxRateSource : fxRateSource // ignore: cast_nullable_to_non_nullable
as FxRateSource,showWelcomeModal: null == showWelcomeModal ? _self.showWelcomeModal : showWelcomeModal // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
