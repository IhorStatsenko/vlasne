import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/config/app_config.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/vlasne_formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../sync/models/backup_envelope.dart';
import '../../sync/providers/sync_providers.dart';
import '../../sync/services/local_json_backup_service.dart';
import '../models/drive_sync_models.dart';
import '../providers/auth_drive_providers.dart';

/// Compact synchronization and manual JSON backup controls card displayed on
/// `DashboardScreen` (Modules 03_01 + 03_02).
class DriveDebugCard extends ConsumerStatefulWidget {
  /// Creates a [DriveDebugCard].
  const DriveDebugCard({super.key});

  @override
  ConsumerState<DriveDebugCard> createState() => _DriveDebugCardState();
}

class _DriveDebugCardState extends ConsumerState<DriveDebugCard> {
  bool _isLocalActionBusy = false;
  String? _lastActionStatus;
  bool _lastActionIsError = false;

  Future<void> _handleSyncNow() async {
    await ref.read(syncControllerProvider.notifier).syncNow();
  }

  Future<void> _handleReconnectAndPull() async {
    await ref.read(syncControllerProvider.notifier).reconnectAndPull();
  }

  Future<void> _handleManualExport() async {
    if (_isLocalActionBusy) {
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _isLocalActionBusy = true;
      _lastActionIsError = false;
    });

    try {
      final syncState = ref.read(syncControllerProvider);
      final result = await ref
          .read(localJsonBackupServiceProvider)
          .exportBackupToFile(activeDeviceId: syncState.deviceId);
      if (!mounted) {
        return;
      }
      switch (result) {
        case LocalExportSuccess(:final String fileName):
          setState(() {
            _lastActionStatus = l10n.syncExportSuccess(fileName);
            _lastActionIsError = false;
          });
        case LocalExportCancelled():
          setState(() {
            _lastActionStatus = l10n.syncExportCancelled;
            _lastActionIsError = false;
          });
        case LocalExportFailure(:final String message):
          setState(() {
            _lastActionStatus = l10n.driveActionError(message);
            _lastActionIsError = true;
          });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLocalActionBusy = false;
        });
      }
    }
  }

  Future<void> _handleManualImport() async {
    if (_isLocalActionBusy) {
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _isLocalActionBusy = true;
      _lastActionIsError = false;
    });

    try {
      final result = await ref
          .read(localJsonBackupServiceProvider)
          .importBackupFromFile();
      if (!mounted) {
        return;
      }
      switch (result) {
        case LocalImportSuccess(
            :final String fileName,
            :final VlasneBackupEnvelope envelope,
          ):
          setState(() {
            _lastActionStatus = l10n.syncImportSuccess(
              fileName,
              envelope.data.accounts.length,
              envelope.data.transactions.length,
            );
            _lastActionIsError = false;
          });
        case LocalImportCancelled():
          setState(() {
            _lastActionStatus = l10n.syncImportCancelled;
            _lastActionIsError = false;
          });
        case LocalImportNeedsAppUpdate(:final int remoteSchemaVersion):
          setState(() {
            _lastActionStatus =
                l10n.syncImportNeedsAppUpdate(remoteSchemaVersion);
            _lastActionIsError = true;
          });
        case LocalImportFailure(
            :final String message,
            :final BackupMigrationErrorType? errorType,
          ):
          final String localizedError = switch (errorType) {
            BackupMigrationErrorType.checksumMismatch =>
              l10n.syncErrorChecksumMismatch,
            BackupMigrationErrorType.invalidJson => l10n.syncErrorInvalidJson,
            _ => l10n.driveActionError(message),
          };
          setState(() {
            _lastActionStatus = localizedError;
            _lastActionIsError = true;
          });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLocalActionBusy = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final GoogleAuthState authState = ref.watch(googleAuthControllerProvider);
    final GoogleAuthController authController = ref.read(
      googleAuthControllerProvider.notifier,
    );
    final SyncState syncState = ref.watch(syncControllerProvider);

    final bool isAuthLoading = authState.status == GoogleAuthStatus.loading;
    final bool isSyncing = syncState.status == SyncStatus.syncing;
    final bool isBusy = _isLocalActionBusy || isAuthLoading || isSyncing;

    final String authStatusText = switch (authState.status) {
      GoogleAuthStatus.unauthenticated => l10n.driveStatusUnauthenticated,
      GoogleAuthStatus.loading => l10n.driveStatusLoading,
      GoogleAuthStatus.authenticated => l10n.driveStatusAuthenticated,
      GoogleAuthStatus.error => l10n.driveStatusError,
    };

    final String syncStatusText = switch (syncState.status) {
      SyncStatus.idle => l10n.syncStatusIdle,
      SyncStatus.syncing => l10n.syncStatusSyncing,
      SyncStatus.synced => l10n.syncStatusSynced,
      SyncStatus.offlineReadOnly => l10n.syncStatusOfflineReadOnly,
      SyncStatus.hijacked => l10n.syncStatusHijacked,
      SyncStatus.needsAppUpdate => l10n.syncStatusNeedsAppUpdate,
      SyncStatus.error => l10n.syncStatusError,
    };

    final SyncBannerState cardBannerState = switch (syncState.status) {
      SyncStatus.offlineReadOnly => SyncBannerState.offlineReadOnly,
      SyncStatus.hijacked => SyncBannerState.sessionHijacked,
      SyncStatus.needsAppUpdate => SyncBannerState.needsAppUpdate,
      _ => SyncBannerState.none,
    };

    final String accountText = authState.email != null
        ? authState.email!
        : authState.isAuthenticated
            ? l10n.driveAccountTokenOnly
            : l10n.driveAccountNone;

    final String lastSyncedText = syncState.lastSyncedAt == null
        ? l10n.syncNeverSynced
        : VlasneFormatters.formatTime(
            context,
            syncState.lastSyncedAt!.toLocal(),
          );

    return VlasneSectionCard(
      title: l10n.syncSectionTitle,
      trailing: Icon(
        switch (syncState.status) {
          SyncStatus.synced => Icons.cloud_done_outlined,
          SyncStatus.offlineReadOnly => Icons.cloud_off_outlined,
          SyncStatus.hijacked => Icons.sync_problem_rounded,
          SyncStatus.needsAppUpdate => Icons.system_update_rounded,
          SyncStatus.error => Icons.error_outline_rounded,
          SyncStatus.syncing => Icons.sync_rounded,
          SyncStatus.idle => Icons.cloud_outlined,
        },
        size: 20,
        color: switch (syncState.status) {
          SyncStatus.hijacked || SyncStatus.error => colorScheme.error,
          SyncStatus.synced => colorScheme.primary,
          _ => colorScheme.onSurfaceVariant,
        },
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            l10n.syncSectionSubtitle,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          if (cardBannerState != SyncBannerState.none) ...<Widget>[
            const SizedBox(height: VlasneSpacing.md),
            SyncStatusBanner(
              state: cardBannerState,
              remoteSchemaVersion: syncState.remoteSchemaVersion,
              onPullFromDrive: isBusy ? null : _handleReconnectAndPull,
            ),
          ],
          const SizedBox(height: VlasneSpacing.md),
          if (kIsWeb && AppConfig.googleWebClientId.isEmpty) ...<Widget>[
            Container(
              padding: const EdgeInsets.all(VlasneSpacing.sm),
              decoration: BoxDecoration(
                color: colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(VlasneRadii.badge),
              ),
              child: Text(
                l10n.driveWebClientIdMissingHint,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSecondaryContainer,
                ),
              ),
            ),
            const SizedBox(height: VlasneSpacing.md),
          ],
          _InfoRow(label: l10n.driveStatusLabel, value: authStatusText),
          const SizedBox(height: VlasneSpacing.xs),
          _InfoRow(label: l10n.driveAccountLabel, value: accountText),
          const SizedBox(height: VlasneSpacing.xs),
          _InfoRow(
            label: l10n.syncStatusLabel,
            value: syncStatusText,
            valueColor: syncState.status == SyncStatus.hijacked ||
                    syncState.status == SyncStatus.error
                ? colorScheme.error
                : null,
          ),
          const SizedBox(height: VlasneSpacing.xs),
          _InfoRow(
            label: l10n.syncDeviceIdLabel,
            value: syncState.deviceId ?? l10n.driveAccountNone,
          ),
          if (syncState.activeDeviceId != null) ...<Widget>[
            const SizedBox(height: VlasneSpacing.xs),
            _InfoRow(
              label: l10n.syncActiveDeviceIdLabel,
              value: syncState.activeDeviceId!,
            ),
          ],
          const SizedBox(height: VlasneSpacing.xs),
          _InfoRow(
            label: l10n.syncLastSyncedLabel,
            value: lastSyncedText,
          ),
          const SizedBox(height: VlasneSpacing.xs),
          _InfoRow(
            label: l10n.driveFileIdLabel,
            value: syncState.driveFileId ?? l10n.driveAccountNone,
          ),
          const SizedBox(height: VlasneSpacing.xs),
          _InfoRow(
            label: l10n.driveEtagLabel,
            value: syncState.lastEtag ?? l10n.driveAccountNone,
          ),
          if (authState.errorMessage != null) ...<Widget>[
            const SizedBox(height: VlasneSpacing.xs),
            Text(
              l10n.driveActionError(authState.errorMessage!),
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.error,
              ),
            ),
          ],
          if (syncState.errorMessage != null) ...<Widget>[
            const SizedBox(height: VlasneSpacing.xs),
            Text(
              l10n.driveActionError(syncState.errorMessage!),
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.error,
              ),
            ),
          ],
          const SizedBox(height: VlasneSpacing.md),
          Wrap(
            spacing: VlasneSpacing.sm,
            runSpacing: VlasneSpacing.sm,
            children: <Widget>[
              FilledButton.icon(
                key: const ValueKey<String>('drive_sign_in_button'),
                onPressed: isBusy ? null : authController.signIn,
                icon: isAuthLoading
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.login),
                label: Text(l10n.driveAuthSignInAction),
              ),
              OutlinedButton.icon(
                key: const ValueKey<String>('drive_sign_out_button'),
                onPressed: isBusy || !authState.isAuthenticated
                    ? null
                    : authController.signOut,
                icon: const Icon(Icons.logout),
                label: Text(l10n.driveAuthSignOutAction),
              ),
              FilledButton.tonalIcon(
                key: const ValueKey<String>('sync_now_button'),
                onPressed:
                    isBusy || !authState.isAuthenticated || !syncState.isOnline
                        ? null
                        : _handleSyncNow,
                icon: isSyncing
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.sync_rounded),
                label: Text(l10n.syncNowAction),
              ),
              if (syncState.isHijacked)
                FilledButton.icon(
                  key: const ValueKey<String>('sync_pull_drive_button'),
                  onPressed: isBusy ? null : _handleReconnectAndPull,
                  icon: const Icon(Icons.sync_rounded),
                  label: Text(l10n.syncReconnectAndPullAction),
                ),
            ],
          ),
          const SizedBox(height: VlasneSpacing.sm),
          const Divider(),
          const SizedBox(height: VlasneSpacing.sm),
          Wrap(
            spacing: VlasneSpacing.sm,
            runSpacing: VlasneSpacing.sm,
            children: <Widget>[
              OutlinedButton.icon(
                key: const ValueKey<String>('sync_export_json_button'),
                onPressed: isBusy ? null : _handleManualExport,
                icon: const Icon(Icons.download_rounded),
                label: Text(l10n.syncManualExportAction),
              ),
              OutlinedButton.icon(
                key: const ValueKey<String>('sync_import_json_button'),
                onPressed: isBusy ? null : _handleManualImport,
                icon: const Icon(Icons.upload_file_rounded),
                label: Text(l10n.syncManualImportAction),
              ),
            ],
          ),
          if (_lastActionStatus != null) ...<Widget>[
            const SizedBox(height: VlasneSpacing.sm),
            _InfoRow(
              label: l10n.driveLastActionLabel,
              value: _lastActionStatus!,
              valueColor: _lastActionIsError ? colorScheme.error : null,
            ),
          ],
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '$label: ',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: theme.textTheme.bodySmall?.copyWith(color: valueColor),
          ),
        ),
      ],
    );
  }
}
