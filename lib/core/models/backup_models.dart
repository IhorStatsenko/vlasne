import 'package:freezed_annotation/freezed_annotation.dart';

import '../../features/accounts/domain/account_models.dart';
import '../../features/cash_flow/domain/cash_flow_models.dart';
import '../../features/deposits_loans/domain/deposit_loan_models.dart';
import '../../features/investments/domain/investment_models.dart';
import '../../features/ovdp/domain/ovdp_models.dart';
import 'user_settings_model.dart';

part 'backup_models.freezed.dart';
part 'backup_models.g.dart';

/// User-scoped payload included in Google Drive snapshots and manual JSON
/// export/import.
@freezed
abstract class VlasneBackupData with _$VlasneBackupData {
  const factory VlasneBackupData({
    required UserSettingsModel settings,
    @Default([]) List<AccountModel> accounts,
    @Default([]) List<TransactionModel> transactions,
    @Default([]) List<DepositModel> deposits,
    @Default([]) List<LoanModel> loans,
    @Default([]) List<OvdpPositionModel> ovdpPositions,
    @Default([]) List<InvestmentPositionModel> investmentPositions,
    @Default([]) List<CashFlowEventModel> cashFlowEvents,
  }) = _VlasneBackupData;

  factory VlasneBackupData.fromJson(Map<String, dynamic> json) =>
      _$VlasneBackupDataFromJson(json);
}

/// Versioned root envelope for `vlasne_backup_v1.json` and manual backups.
@freezed
abstract class VlasneBackupEnvelope with _$VlasneBackupEnvelope {
  const factory VlasneBackupEnvelope({
    required int schemaVersion,
    required DateTime exportedAt,
    required String activeDeviceId,
    required String checksum,
    required VlasneBackupData data,
  }) = _VlasneBackupEnvelope;

  factory VlasneBackupEnvelope.fromJson(Map<String, dynamic> json) =>
      _$VlasneBackupEnvelopeFromJson(json);
}
