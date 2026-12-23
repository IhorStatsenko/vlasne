// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserSettingsModel _$UserSettingsModelFromJson(Map<String, dynamic> json) =>
    _UserSettingsModel(
      baseCurrency:
          $enumDecodeNullable(_$BaseCurrencyEnumMap, json['baseCurrency']) ??
          BaseCurrency.uah,
      locale:
          $enumDecodeNullable(_$AppLocaleEnumMap, json['locale']) ??
          AppLocale.uk,
      fxRateSource:
          $enumDecodeNullable(_$FxRateSourceEnumMap, json['fxRateSource']) ??
          FxRateSource.nbu,
      showWelcomeModal: json['showWelcomeModal'] as bool? ?? true,
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$UserSettingsModelToJson(_UserSettingsModel instance) =>
    <String, dynamic>{
      'baseCurrency': _$BaseCurrencyEnumMap[instance.baseCurrency]!,
      'locale': _$AppLocaleEnumMap[instance.locale]!,
      'fxRateSource': _$FxRateSourceEnumMap[instance.fxRateSource]!,
      'showWelcomeModal': instance.showWelcomeModal,
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$BaseCurrencyEnumMap = {
  BaseCurrency.uah: 'UAH',
  BaseCurrency.usd: 'USD',
  BaseCurrency.eur: 'EUR',
};

const _$AppLocaleEnumMap = {AppLocale.uk: 'uk', AppLocale.en: 'en'};

const _$FxRateSourceEnumMap = {
  FxRateSource.nbu: 'nbu',
  FxRateSource.monobank: 'monobank',
  FxRateSource.privatbank: 'privatbank',
};
