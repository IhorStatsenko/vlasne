import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/enums.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/vlasne_colors.dart';
import '../../../core/utils/decimal_utils.dart';
import '../../../core/widgets/vlasne_tooltip.dart';
import '../../../l10n/app_localizations.dart';
import '../../transactions/providers/transactions_providers.dart';
import '../domain/account_models.dart';
import '../domain/account_rules.dart';

/// Pill badge displaying the «У капіталі» / “In Net Worth” label in both
/// states, switching visual emphasis and [Tooltip] based on [included].
class NetWorthInclusionBadge extends StatelessWidget {
  /// Creates a [NetWorthInclusionBadge].
  const NetWorthInclusionBadge({
    super.key,
    required this.included,
    this.onTap,
  });

  /// Whether the account is currently included in Net Worth.
  final bool included;

  /// Optional tap callback (e.g., to toggle inclusion directly on the card).
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = context.vlasneColors;

    final badge = Container(
      padding: const EdgeInsets.symmetric(
        horizontal: VlasneSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: included
            ? colors.incomeContainer
            : theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(VlasneRadii.pill),
      ),
      child: Text(
        l10n.includeInNetWorthBadge,
        style: theme.textTheme.labelSmall?.copyWith(
          color: included ? colors.income : theme.colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        ),
      ),
    );

    final interactive = onTap == null
        ? badge
        : InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(VlasneRadii.pill),
            child: badge,
          );

    return VlasneTooltip(
      message: included
          ? l10n.includeInNetWorthTooltip
          : l10n.excludedFromNetWorthTooltip,
      child: interactive,
    );
  }
}

/// Compact pill progress bar rendering a dual-layer label (`onSurface` on the
/// unfilled track and contrast-adaptive text clipped over the filled bar) for
/// guaranteed legibility in both Light and Dark themes.
class AccountInlineProgressBar extends StatelessWidget {
  /// Creates an [AccountInlineProgressBar].
  const AccountInlineProgressBar({
    super.key,
    required this.fillFraction,
    required this.label,
    required this.fillColor,
    this.trackColor,
    this.unfilledTextColor,
    this.filledTextColor,
    this.height = 20,
  });

  /// Visual fill fraction clamped strictly to `0.0..1.0`.
  final double fillFraction;

  /// Centered inline text rendered across both contrast layers.
  final String label;

  /// Background color of the filled progress portion.
  final Color fillColor;

  /// Background color of the unfilled track (defaults to
  /// `colorScheme.surfaceContainerHighest`).
  final Color? trackColor;

  /// Text color on the unfilled track (defaults to `colorScheme.onSurface`).
  final Color? unfilledTextColor;

  /// Text color clipped over the filled portion. When `null`, automatically
  /// picks high-contrast dark or white ink via
  /// [ThemeData.estimateBrightnessForColor].
  final Color? filledTextColor;

  /// Bar height in logical pixels.
  final double height;

  /// Returns the contrast-safe foreground color for [background].
  ///
  /// Uses relative luminance (`> 0.20`) so bright/pastel fills in Dark Mode
  /// (including `#F87171` error red, `#4DB6AC` primary teal, and
  /// `Colors.amber.shade700`) always render crisp dark ink while deep Light
  /// Mode fills render white text.
  static Color contrastTextColorFor(Color background) {
    return background.computeLuminance() > 0.20
        ? const Color(0xFF111827)
        : Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final clampedFraction = fillFraction.clamp(0.0, 1.0);
    final resolvedTrack = trackColor ?? colorScheme.surfaceContainerHighest;
    final resolvedUnfilledText = unfilledTextColor ?? colorScheme.onSurface;
    final resolvedFilledText =
        filledTextColor ?? contrastTextColorFor(fillColor);
    final textStyle = theme.textTheme.labelSmall?.copyWith(
      fontWeight: FontWeight.w600,
      height: 1.0,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    );

    Widget buildLabel(Color color) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: VlasneSpacing.sm),
        child: Center(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textStyle?.copyWith(color: color),
          ),
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return Stack(
              fit: StackFit.expand,
              children: <Widget>[
                DecoratedBox(
                  decoration: BoxDecoration(color: resolvedTrack),
                ),
                buildLabel(resolvedUnfilledText),
                if (clampedFraction > 0)
                  ClipRect(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: clampedFraction,
                        heightFactor: 1.0,
                        child: ClipRect(
                          child: OverflowBox(
                            alignment: Alignment.centerLeft,
                            minWidth: constraints.maxWidth,
                            maxWidth: constraints.maxWidth,
                            minHeight: height,
                            maxHeight: height,
                            child: DecoratedBox(
                              decoration: BoxDecoration(color: fillColor),
                              child: buildLabel(resolvedFilledText),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Builds the contextual inline progress bar for [account] if applicable:
/// - `other` with `targetAmount > 0`: savings progress toward goal.
/// - `credit_card` with `creditLimit > 0` and `balance < 0`: credit limit
///   utilization with three-color thresholds (`<= 75%`, `<= 90%`, `> 90%`).
class AccountProgressSection extends StatelessWidget {
  /// Creates an [AccountProgressSection].
  const AccountProgressSection({
    super.key,
    required this.account,
  });

  /// Account whose goal or credit utilization progress is rendered.
  final AccountModel account;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = context.vlasneColors;
    final colorScheme = theme.colorScheme;

    if (account.accountType == AccountType.other &&
        account.targetAmount != null &&
        account.targetAmount! > Decimal.zero) {
      final target = account.targetAmount!;
      final progress = AccountRules.computeProgress(
        current: account.balance,
        target: target,
      );
      final isComplete = account.balance >= target;
      final fillColor = isComplete ? colors.income : colorScheme.primary;
      final label = l10n.targetAmountProgressLabel(
        DecimalUtils.toFixedString(account.balance),
        DecimalUtils.toFixedString(target),
        progress.displayPercentage.toString(),
      );

      return AccountInlineProgressBar(
        key: ValueKey<String>('account_goal_progress_${account.id}'),
        fillFraction: progress.fillFraction,
        label: label,
        fillColor: fillColor,
      );
    }

    if (account.accountType == AccountType.creditCard &&
        account.creditLimit != null &&
        account.creditLimit! > Decimal.zero &&
        account.balance < Decimal.zero) {
      final limit = account.creditLimit!;
      final used = account.balance.abs();
      final progress = AccountRules.computeProgress(
        current: used,
        target: limit,
      );
      final level = AccountRules.creditUtilizationLevel(progress.rawPercentage);
      final fillColor = switch (level) {
        CreditUtilizationLevel.normal => colorScheme.primary,
        CreditUtilizationLevel.warning => Colors.amber.shade700,
        CreditUtilizationLevel.critical => colorScheme.error,
      };
      final label = l10n.creditLimitProgressLabel(
        DecimalUtils.toFixedString(used),
        DecimalUtils.toFixedString(limit),
        progress.displayPercentage.toString(),
      );

      return AccountInlineProgressBar(
        key: ValueKey<String>('account_credit_progress_${account.id}'),
        fillFraction: progress.fillFraction,
        label: label,
        fillColor: fillColor,
      );
    }

    return const SizedBox.shrink();
  }
}

/// Renders the credit card limit/grace-period info line and optional reminder
/// bell [Tooltip]. Returns [SizedBox.shrink] for non-credit accounts or credit
/// cards without a positive `creditLimit`.
class AccountCreditInfoRow extends ConsumerWidget {
  /// Creates an [AccountCreditInfoRow].
  const AccountCreditInfoRow({
    super.key,
    required this.account,
  });

  /// Credit card account to summarize.
  final AccountModel account;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (account.accountType != AccountType.creditCard ||
        account.creditLimit == null ||
        account.creditLimit! <= Decimal.zero) {
      return const SizedBox.shrink();
    }

    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = context.vlasneColors;
    final limitStr = DecimalUtils.toFixedString(account.creditLimit!);

    final String creditInfoText;
    bool showReminderBell = false;

    if (account.balance >= Decimal.zero) {
      creditInfoText = account.gracePeriodDays != null &&
              account.gracePeriodDays! > 0
          ? l10n.creditCardInfoPositive(
              limitStr,
              account.currencyCode,
              account.gracePeriodDays!,
            )
          : l10n.creditCardInfoLimitOnly(limitStr, account.currencyCode);
    } else {
      final transactions =
          ref.watch(transactionsByAccountProvider(account.id)).value ??
          const <TransactionModel>[];
      final endDate = AccountRules.computeGracePeriodEndDate(
        account: account,
        transactions: transactions,
      );
      creditInfoText = l10n.creditCardGraceUntilOnly(
        AccountRules.formatDayMonth(endDate),
      );
      showReminderBell = account.reminderDaysBefore != null &&
          account.reminderDaysBefore! > 0;
    }

    return Row(
      children: <Widget>[
        Flexible(
          child: Text(
            creditInfoText,
            style: theme.textTheme.labelSmall?.copyWith(
              color: account.balance < Decimal.zero
                  ? colors.expense
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        if (showReminderBell) ...<Widget>[
          const SizedBox(width: VlasneSpacing.xs),
          VlasneTooltip(
            message: l10n.creditCardReminderTooltip(
              account.reminderDaysBefore!,
            ),
            child: Icon(
              Icons.notifications_active_outlined,
              size: 14,
              color: colors.expense,
            ),
          ),
        ],
      ],
    );
  }
}
