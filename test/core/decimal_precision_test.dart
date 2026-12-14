import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vlasne/core/database/converters.dart';
import 'package:vlasne/core/models/converters.dart';
import 'package:vlasne/core/utils/decimal_utils.dart';
import 'package:vlasne/core/utils/uuid_utils.dart';

void main() {
  group('DecimalUtils precision and formatting', () {
    test('0.1 + 0.2 equals 0.3 exactly', () {
      final a = DecimalUtils.parse('0.1');
      final b = DecimalUtils.parse('0.2');
      final expected = DecimalUtils.parse('0.3');

      expect(DecimalUtils.add(a, b), equals(expected));
      expect(
        DecimalUtils.toCanonicalString(DecimalUtils.add(a, b)),
        equals('0.3'),
      );
    });

    test('preserves 8 decimal places for crypto quantities', () {
      final btcQty = DecimalUtils.parse('0.00000001');
      final price = DecimalUtils.parse('82000.00');
      final value = DecimalUtils.multiply(btcQty, price);

      expect(DecimalUtils.toCanonicalString(btcQty), equals('0.00000001'));
      expect(DecimalUtils.toCanonicalString(value), equals('0.00082'));
      expect(
        DecimalUtils.toFixedString(btcQty, fractionDigits: 8),
        equals('0.00000001'),
      );
    });

    test('never outputs scientific notation for very small or large numbers', () {
      final tiny = DecimalUtils.parse('1e-8');
      final huge = DecimalUtils.parse('1e12');
      final negZero = DecimalUtils.parse('-0.00');

      expect(DecimalUtils.toCanonicalString(tiny), equals('0.00000001'));
      expect(DecimalUtils.toCanonicalString(huge), equals('1000000000000'));
      expect(DecimalUtils.toCanonicalString(negZero), equals('0'));
      expect(DecimalUtils.toCanonicalString(tiny).contains('e'), isFalse);
      expect(DecimalUtils.toCanonicalString(huge).contains('e'), isFalse);
    });

    test('divide rounds repeating decimals half-up without double loss', () {
      final two = DecimalUtils.parse('2');
      final three = DecimalUtils.parse('3');
      final one = DecimalUtils.parse('1');
      final eight = DecimalUtils.parse('8');

      expect(
        DecimalUtils.divide(two, three, scale: 8),
        equals(DecimalUtils.parse('0.66666667')),
      );
      expect(
        DecimalUtils.divide(one, eight, scale: 8),
        equals(DecimalUtils.parse('0.125')),
      );
      expect(
        () => DecimalUtils.divide(one, Decimal.zero),
        throwsArgumentError,
      );
    });

    test('tryParseUserInput normalizes spaces and decimal commas', () {
      expect(
        DecimalUtils.tryParseUserInput(' 12\u00A0500,75 '),
        equals(DecimalUtils.parse('12500.75')),
      );
      expect(
        DecimalUtils.tryParseUserInput('1,234.56'),
        equals(DecimalUtils.parse('1234.56')),
      );
      expect(DecimalUtils.tryParseUserInput(''), isNull);
      expect(DecimalUtils.tryParseUserInput('abc'), isNull);
    });
  });

  group('Decimal converters', () {
    test('JSON DecimalStringConverter round-trips without scientific notation', () {
      const converter = DecimalStringConverter();
      const nullableConverter = NullableDecimalStringConverter();

      final small = converter.fromJson('1e-8');
      expect(converter.toJson(small), equals('0.00000001'));

      final large = converter.fromJson('500000000000.12345678');
      expect(converter.toJson(large), equals('500000000000.12345678'));

      expect(nullableConverter.fromJson(null), isNull);
      expect(nullableConverter.toJson(null), isNull);
      expect(
        nullableConverter.toJson(DecimalUtils.parse('0.00000005')),
        equals('0.00000005'),
      );
    });

    test('Drift DecimalTextConverter round-trips without scientific notation', () {
      const converter = DecimalTextConverter();
      const nullableConverter = NullableDecimalTextConverter();

      final value = converter.fromSql('0.00045000');
      expect(value, equals(DecimalUtils.parse('0.00045')));
      expect(converter.toSql(DecimalUtils.parse('1e-8')), equals('0.00000001'));

      expect(nullableConverter.fromSql(null), isNull);
      expect(nullableConverter.toSql(null), isNull);
      expect(
        nullableConverter.toSql(DecimalUtils.parse('41.5000')),
        equals('41.5'),
      );
    });
  });

  group('UuidUtils', () {
    test('generates valid unique UUID v4 strings', () {
      final first = UuidUtils.generateV4();
      final second = UuidUtils.generateV4();

      expect(first, hasLength(36));
      expect(UuidUtils.isValidV4(first), isTrue);
      expect(UuidUtils.isValidV4(second), isTrue);
      expect(first, isNot(equals(second)));
    });
  });
}
