import 'package:drift/drift.dart';

import '../app-database.dart';
import '../tables/lunar-months-table.dart';

part 'lunar-dao.g.dart';

/// Data access for the seeded [LunarMonths] cache.
@DriftAccessor(tables: [LunarMonths])
class LunarDao extends DatabaseAccessor<AppDatabase> with _$LunarDaoMixin {
  LunarDao(super.db);

  /// Total number of cached lunar months (0 means not seeded yet).
  Future<int> countMonths() async {
    final countExp = lunarMonths.id.count();
    final query = selectOnly(lunarMonths)..addColumns([countExp]);
    final row = await query.getSingle();
    return row.read(countExp) ?? 0;
  }

  /// Bulk insert seeded month rows in a single batch.
  Future<void> insertMonths(List<LunarMonthsCompanion> rows) async {
    await batch((b) => b.insertAll(lunarMonths, rows));
  }

  /// The latest lunar month starting on or before [jdn]. Caller verifies the
  /// day actually falls inside `[startJdn, startJdn + dayCount)`.
  Future<LunarMonth?> monthContaining(int jdn) {
    return (select(lunarMonths)
          ..where((t) => t.startJdn.isSmallerOrEqualValue(jdn))
          ..orderBy([(t) => OrderingTerm.desc(t.startJdn)])
          ..limit(1))
        .getSingleOrNull();
  }

  /// Lunar months overlapping the inclusive JDN range. A month length never
  /// exceeds 30 days, so widening the lower bound by 31 is safe.
  Future<List<LunarMonth>> monthsOverlapping(int startJdn, int endJdn) {
    return (select(lunarMonths)
          ..where((t) =>
              t.startJdn.isBiggerOrEqualValue(startJdn - 31) &
              t.startJdn.isSmallerOrEqualValue(endJdn))
          ..orderBy([(t) => OrderingTerm.asc(t.startJdn)]))
        .get();
  }
}
