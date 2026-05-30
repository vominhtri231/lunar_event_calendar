import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../db/database-providers.dart';
import 'lunar-repository.dart';

/// Repository that resolves lunar dates from the seeded cache.
final lunarRepositoryProvider = Provider<LunarRepository>((ref) {
  return LunarRepository(ref.watch(appDatabaseProvider));
});
