import 'package:drift/drift.dart';

import '../lunar/julian-day.dart';
import '../lunar/lunar-converter.dart';
import 'app-database.dart';

/// Populates the [LunarMonths] cache from the Ho Ngoc Duc algorithm on first
/// run. Stores one row per lunar month across [startYear]..[endYear].
class LunarSeeder {
  final AppDatabase db;
  LunarSeeder(this.db);

  /// Inclusive solar-year range to precompute. ~2,485 month rows for 1900-2100.
  static const int startYear = 1900;
  static const int endYear = 2100;

  /// Mean synodic month length and the algorithm's epoch new-moon index base.
  static const double _synodicMonth = 29.530588853;
  static const double _newMoonEpoch = 2415021.076998695;

  /// Seeds the cache if it is empty; otherwise does nothing (idempotent).
  Future<void> seedIfEmpty() async {
    final count = await db.lunarDao.countMonths();
    if (count > 0) return;
    await db.lunarDao.insertMonths(buildMonths());
  }

  /// Builds every lunar-month row in range by walking consecutive new moons and
  /// labelling each month by converting its first day to a lunar date.
  List<LunarMonthsCompanion> buildMonths() {
    final rows = <LunarMonthsCompanion>[];
    final firstJdn = jdFromDate(1, 1, startYear);
    final lastJdn = jdFromDate(31, 12, endYear);

    // Start one new moon before the range to cover the month spanning Jan 1.
    var k = ((firstJdn - _newMoonEpoch) / _synodicMonth).floor() - 1;
    var monthStart = newMoonDay(k);

    while (monthStart <= lastJdn) {
      k++;
      final nextStart = newMoonDay(k);
      final dayCount = nextStart - monthStart;
      final (d, m, y) = jdToDate(monthStart);
      final lunar = solarToLunar(d, m, y); // first day → lunarDay == 1
      rows.add(
        LunarMonthsCompanion.insert(
          lunarYear: lunar.year,
          lunarMonth: lunar.month,
          isLeap: Value(lunar.isLeapMonth),
          startJdn: monthStart,
          dayCount: dayCount,
        ),
      );
      monthStart = nextStart;
    }
    return rows;
  }
}
