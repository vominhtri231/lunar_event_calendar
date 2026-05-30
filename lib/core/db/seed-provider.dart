import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'database-providers.dart';
import 'lunar-seeder.dart';

/// Runs first-launch lunar seeding. The UI gates on this before showing the
/// calendar so lookups always hit a populated cache.
final databaseSeedProvider = FutureProvider<void>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  await LunarSeeder(db).seedIfEmpty();
});
