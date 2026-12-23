import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'user_settings_model.freezed.dart';
part 'user_settings_model.g.dart';

/// User preferences persisted locally and included in backup snapshots.
@freezed
abstract class UserSettingsModel with _$UserSettingsModel {
  const factory UserSettingsModel({
    @Default(BaseCurrency.uah) BaseCurrency baseCurrency,
    @Default(AppLocale.uk) AppLocale locale,
    @Default(FxRateSource.nbu) FxRateSource fxRateSource,
    @Default(true) bool showWelcomeModal,
    required DateTime updatedAt,
  }) = _UserSettingsModel;

  factory UserSettingsModel.fromJson(Map<String, dynamic> json) =>
      _$UserSettingsModelFromJson(json);
}
