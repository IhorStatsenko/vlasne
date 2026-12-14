import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/app_database.dart';

/// Singleton [AppDatabase] provider managed by the root [ProviderScope].
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});
