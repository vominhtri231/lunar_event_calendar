import '../db/app-database.dart';
import 'julian-day.dart';
import 'lunar-converter.dart';
import 'lunar-date.dart';

/// A solar day paired with its lunar date.
typedef SolarLunarDay = ({DateTime date, LunarDate lunar});

/// Reads lunar dates from the seeded [LunarMonths] cache, falling back to live
/// computation for days outside the seeded range.
class LunarRepository {
  final AppDatabase db;
  LunarRepository(this.db);

  /// Lunar date for a single solar [date].
  Future<LunarDate> lunarForDate(DateTime date) async {
    final jdn = jdFromDate(date.day, date.month, date.year);
    final row = await db.lunarDao.monthContaining(jdn);
    if (row != null && jdn < row.startJdn + row.dayCount) {
      return _fromMonth(row, jdn);
    }
    return solarDateToLunar(date); // outside seeded range
  }

  /// Lunar dates for every solar day in `[start, end]` (inclusive), ordered.
  /// Uses one DB query for the overlapping months, then maps each day.
  Future<List<SolarLunarDay>> lunarForDateRange(
    DateTime start,
    DateTime end,
  ) async {
    final startJdn = jdFromDate(start.day, start.month, start.year);
    final endJdn = jdFromDate(end.day, end.month, end.year);
    final months = await db.lunarDao.monthsOverlapping(startJdn, endJdn);

    final result = <SolarLunarDay>[];
    for (var jdn = startJdn; jdn <= endJdn; jdn++) {
      final (d, m, y) = jdToDate(jdn);
      final date = DateTime(y, m, d);
      final hit = _findMonth(months, jdn);
      result.add((
        date: date,
        lunar: hit != null ? _fromMonth(hit, jdn) : solarToLunar(d, m, y),
      ));
    }
    return result;
  }

  LunarDate _fromMonth(LunarMonth row, int jdn) => LunarDate(
        day: jdn - row.startJdn + 1,
        month: row.lunarMonth,
        year: row.lunarYear,
        isLeapMonth: row.isLeap,
      );

  LunarMonth? _findMonth(List<LunarMonth> months, int jdn) {
    for (final m in months) {
      if (m.startJdn <= jdn && jdn < m.startJdn + m.dayCount) return m;
    }
    return null;
  }
}
