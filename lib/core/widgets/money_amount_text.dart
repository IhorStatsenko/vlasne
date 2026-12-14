import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/vlasne_colors.dart';
import '../theme/vlasne_typography.dart';
import '../utils/decimal_utils.dart';

/// Semantic color role for [MoneyAmountText].
enum MoneyTone {
  /// Standard neutral surface text color.
  neutral,

  /// Positive / income color from [VlasneColors.income].
  income,

  /// Negative / expense color from [VlasneColors.expense].
  expense,

  /// Internal transfer color from [VlasneColors.transfer].
  transfer,

  /// Pending / unconfirmed color from [VlasneColors.pending].
  pending,
}

/// Displays a [Decimal] monetary amount with tabular figures, currency code,
/// semantic tone, and an optional muted equivalent amount underneath.
class MoneyAmountText extends StatelessWidget {
  /// Creates a [MoneyAmountText].
  const MoneyAmountText({
    super.key,
    required this.amount,
    required this.currencyCode,
    this.equivalentAmount,
    this.equivalentCurrency,
    this.tone = MoneyTone.neutral,
    this.showSign = false,
    this.fractionDigits = DecimalUtils.moneyScale,
    this.groupThousands = true,
    this.style,
    this.equivalentStyle,
    this.textAlign = TextAlign.end,
  });

  /// Exact [Decimal] amount to display.
  final Decimal amount;

  /// ISO-4217 currency code (e.g. `"UAH"`, `"USD"`).
  final String currencyCode;

  /// Optional converted equivalent amount in the user's base currency.
  final Decimal? equivalentAmount;

  /// Optional ISO-4217 currency code for [equivalentAmount].
  final String? equivalentCurrency;

  /// Semantic color tone applied to the primary figure.
  final MoneyTone tone;

  /// Whether to prefix explicit `+` / `-` sign on non-zero amounts.
  final bool showSign;

  /// Number of fractional digits to format; when `null`, uses canonical
  /// [Decimal] string precision.
  final int? fractionDigits;

  /// Whether to insert space thousands grouping on the integer part.
  final bool groupThousands;

  /// Optional override for the primary amount [TextStyle].
  final TextStyle? style;

  /// Optional override for the secondary equivalent [TextStyle].
  final TextStyle? equivalentStyle;

  /// Horizontal text alignment for both primary and equivalent lines.
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    final colors = context.vlasneColors;
    final defaultColor = Theme.of(context).colorScheme.onSurface;
    final toneColor = switch (tone) {
      MoneyTone.neutral => defaultColor,
      MoneyTone.income => colors.income,
      MoneyTone.expense => colors.expense,
      MoneyTone.transfer => colors.transfer,
      MoneyTone.pending => colors.pending,
    };

    final primaryBaseStyle = (style ?? VlasneTypography.amountMedium(context))
        .copyWith(
          color: toneColor,
          fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
        );

    final primaryText = _formatAmount(
      amount: amount,
      currencyCode: currencyCode,
      includeSign: true,
    );

    final hasEquivalent =
        equivalentAmount != null && equivalentCurrency != null;

    if (!hasEquivalent) {
      return Text(
        primaryText,
        style: primaryBaseStyle,
        textAlign: textAlign,
      );
    }

    final secondaryBaseStyle =
        (equivalentStyle ?? VlasneTypography.amountSecondary(context)).copyWith(
          fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
        );

    final secondaryText =
        '≈ ${_formatAmount(amount: equivalentAmount!, currencyCode: equivalentCurrency!, includeSign: false)}';

    final crossAxisAlignment = switch (textAlign) {
      TextAlign.left || TextAlign.start => CrossAxisAlignment.start,
      TextAlign.center => CrossAxisAlignment.center,
      TextAlign.right || TextAlign.end || TextAlign.justify =>
        CrossAxisAlignment.end,
    };

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: crossAxisAlignment,
      children: <Widget>[
        Text(
          primaryText,
          style: primaryBaseStyle,
          textAlign: textAlign,
        ),
        Text(
          secondaryText,
          style: secondaryBaseStyle,
          textAlign: textAlign,
        ),
      ],
    );
  }

  String _formatAmount({
    required Decimal amount,
    required String currencyCode,
    required bool includeSign,
  }) {
    final absValue = amount.abs();
    final raw = fractionDigits == null
        ? DecimalUtils.toCanonicalString(absValue)
        : DecimalUtils.toFixedString(absValue, fractionDigits: fractionDigits!);

    final formattedNumber = groupThousands ? _insertThousandsSpaces(raw) : raw;

    var sign = '';
    if (includeSign) {
      if (amount < Decimal.zero) {
        sign = '-';
      } else if (showSign && amount > Decimal.zero) {
        sign = tone == MoneyTone.expense ? '-' : '+';
      }
    }

    return '$sign$formattedNumber $currencyCode';
  }

  static String _insertThousandsSpaces(String numericString) {
    final dotIndex = numericString.indexOf('.');
    final integerPart = dotIndex == -1
        ? numericString
        : numericString.substring(0, dotIndex);
    final fractionalPart = dotIndex == -1
        ? ''
        : numericString.substring(dotIndex);

    if (integerPart.length <= 3) {
      return numericString;
    }

    final buffer = StringBuffer();
    for (var i = 0; i < integerPart.length; i++) {
      final remaining = integerPart.length - i;
      if (i > 0 && remaining % 3 == 0) {
        buffer.write(' ');
      }
      buffer.write(integerPart[i]);
    }
    buffer.write(fractionalPart);
    return buffer.toString();
  }
}
