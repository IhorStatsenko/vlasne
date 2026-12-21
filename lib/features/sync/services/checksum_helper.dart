import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../models/backup_envelope.dart';

/// Deterministic SHA-256 checksum utilities for [VlasneBackupEnvelope].
///
/// Follows the canonicalization rules from
/// `docs/modules/00_02_data_model_and_json_contract.md` §4.2:
/// - Recursively sorts all map keys ascending (`a-z`).
/// - Sorts entity lists containing `id` fields deterministically by `id`.
/// - Encodes compactly with `jsonEncode` (no whitespace).
/// - Hashes UTF-8 bytes with SHA-256 and outputs a 64-character lowercase hex
///   digest.
abstract final class ChecksumHelper {
  /// Computes the canonical SHA-256 hex digest for [data].
  static String computeForData(VlasneBackupData data) {
    final Map<String, dynamic> dataJson = jsonDecode(
      jsonEncode(data.toJson()),
    ) as Map<String, dynamic>;
    return computeForDataMap(dataJson);
  }

  /// Computes the canonical SHA-256 hex digest for a raw `data` map.
  static String computeForDataMap(Map<String, dynamic> dataMap) {
    final Object? canonical = _canonicalize(dataMap);
    final String encoded = jsonEncode(canonical);
    return sha256.convert(utf8.encode(encoded)).toString();
  }

  /// Computes the canonical SHA-256 hex digest for [envelope], excluding its
  /// `checksum` field.
  static String computeForEnvelope(VlasneBackupEnvelope envelope) {
    return computeForData(envelope.data);
  }

  /// Returns a copy of [envelope] with [VlasneBackupEnvelope.checksum] set to
  /// its freshly computed canonical SHA-256 digest.
  static VlasneBackupEnvelope populateChecksum(VlasneBackupEnvelope envelope) {
    return envelope.copyWith(checksum: computeForEnvelope(envelope));
  }

  /// Returns `true` when [envelope.checksum] matches the computed SHA-256
  /// digest of [envelope.data] (case-insensitive hex comparison).
  static bool verifyEnvelope(VlasneBackupEnvelope envelope) {
    final String expected = envelope.checksum.trim().toLowerCase();
    if (expected.isEmpty) {
      return false;
    }
    return computeForEnvelope(envelope) == expected;
  }

  /// Verifies the checksum inside a decoded raw JSON envelope map.
  static bool verifyRawJson(Map<String, dynamic> rawJson) {
    final Object? rawChecksum = rawJson['checksum'];
    final Object? rawData = rawJson['data'];
    if (rawChecksum is! String || rawData is! Map<String, dynamic>) {
      return false;
    }
    final String expected = rawChecksum.trim().toLowerCase();
    if (expected.isEmpty) {
      return false;
    }
    return computeForDataMap(rawData) == expected;
  }

  static Object? _canonicalize(Object? value) {
    if (value is Map<String, dynamic>) {
      final List<String> sortedKeys = value.keys.toList()..sort();
      final Map<String, dynamic> sortedMap = <String, dynamic>{};
      for (final String key in sortedKeys) {
        sortedMap[key] = _canonicalize(value[key]);
      }
      return sortedMap;
    }

    if (value is Map) {
      final Map<String, dynamic> stringKeyed = <String, dynamic>{
        for (final MapEntry<Object?, Object?> entry in value.entries)
          entry.key.toString(): entry.value,
      };
      return _canonicalize(stringKeyed);
    }

    if (value is List) {
      final List<Object?> items = value.map(_canonicalize).toList();
      if (items.length > 1 && _allHaveStringId(items)) {
        items.sort((Object? a, Object? b) {
          final String idA = (a! as Map<String, dynamic>)['id']! as String;
          final String idB = (b! as Map<String, dynamic>)['id']! as String;
          return idA.compareTo(idB);
        });
      }
      return items;
    }

    return value;
  }

  static bool _allHaveStringId(List<Object?> items) {
    for (final Object? item in items) {
      if (item is! Map<String, dynamic> || item['id'] is! String) {
        return false;
      }
    }
    return true;
  }
}
