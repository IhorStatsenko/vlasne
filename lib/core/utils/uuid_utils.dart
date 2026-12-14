import 'package:uuid/uuid.dart';

/// Utility methods for generating and validating UUID v4 identifiers.
abstract final class UuidUtils {
  static const Uuid _uuid = Uuid();

  static final RegExp _uuidV4Pattern = RegExp(
    r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
    caseSensitive: false,
  );

  /// Generates a new random UUID v4 string (36 characters, lowercase).
  static String generateV4() => _uuid.v4();

  /// Returns `true` when [value] matches the canonical UUID v4 format.
  static bool isValidV4(String value) => _uuidV4Pattern.hasMatch(value);
}
