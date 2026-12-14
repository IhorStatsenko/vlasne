// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backup_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VlasneBackupData _$VlasneBackupDataFromJson(
  Map<String, dynamic> json,
) => _VlasneBackupData(
  settings: UserSettingsModel.fromJson(
    json['settings'] as Map<String, dynamic>,
  ),
  accounts:
      (json['accounts'] as List<dynamic>?)
          ?.map((e) => AccountModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  transactions:
      (json['transactions'] as List<dynamic>?)
          ?.map((e) => TransactionModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  deposits:
      (json['deposits'] as List<dynamic>?)
          ?.map((e) => DepositModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  loans:
      (json['loans'] as List<dynamic>?)
          ?.map((e) => LoanModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  ovdpPositions:
      (json['ovdpPositions'] as List<dynamic>?)
          ?.map((e) => OvdpPositionModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  investmentPositions:
      (json['investmentPositions'] as List<dynamic>?)
          ?.map(
            (e) => InvestmentPositionModel.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  cashFlowEvents:
      (json['cashFlowEvents'] as List<dynamic>?)
          ?.map((e) => CashFlowEventModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$VlasneBackupDataToJson(_VlasneBackupData instance) =>
    <String, dynamic>{
      'settings': instance.settings.toJson(),
      'accounts': instance.accounts.map((e) => e.toJson()).toList(),
      'transactions': instance.transactions.map((e) => e.toJson()).toList(),
      'deposits': instance.deposits.map((e) => e.toJson()).toList(),
      'loans': instance.loans.map((e) => e.toJson()).toList(),
      'ovdpPositions': instance.ovdpPositions.map((e) => e.toJson()).toList(),
      'investmentPositions': instance.investmentPositions
          .map((e) => e.toJson())
          .toList(),
      'cashFlowEvents': instance.cashFlowEvents.map((e) => e.toJson()).toList(),
    };

_VlasneBackupEnvelope _$VlasneBackupEnvelopeFromJson(
  Map<String, dynamic> json,
) => _VlasneBackupEnvelope(
  schemaVersion: (json['schemaVersion'] as num).toInt(),
  exportedAt: DateTime.parse(json['exportedAt'] as String),
  activeDeviceId: json['activeDeviceId'] as String,
  checksum: json['checksum'] as String,
  data: VlasneBackupData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$VlasneBackupEnvelopeToJson(
  _VlasneBackupEnvelope instance,
) => <String, dynamic>{
  'schemaVersion': instance.schemaVersion,
  'exportedAt': instance.exportedAt.toIso8601String(),
  'activeDeviceId': instance.activeDeviceId,
  'checksum': instance.checksum,
  'data': instance.data.toJson(),
};
