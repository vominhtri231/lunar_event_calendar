import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app-database.dart';

/// Single app-wide [AppDatabase] instance, closed when the container disposes.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});
