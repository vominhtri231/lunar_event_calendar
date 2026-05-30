import 'lunar-converter.dart';

/// Computes when a lunar-anchored anniversary next falls on the solar calendar.
///
/// Lunar anniversaries recur yearly but their solar date drifts. These helpers
/// are pure (no `DateTime.now()`) so callers inject `from`, keeping them testable.

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// Resolves a lunar (day, month) to a solar date within [lunarYear].
///
/// Handles two edge cases:
/// - **Leap fallback:** if [isLeapMonth] is requested but that month is not a
///   leap month this year, the regular month is used.
/// - **Day-30 clamp:** if day 30 is asked for a 29-day month, it clamps to 29
///   (the month's actual last day) instead of overflowing into the next month.
///
/// Returns `null` only if the date cannot be resolved at all.
DateTime? resolveLunarInYear(
  int lunarDay,
  int lunarMonth,
  bool isLeapMonth,
  int lunarYear,
) {
  var solar = lunarToSolar(lunarDay, lunarMonth, lunarYear, isLeapMonth);
  if (solar == null && isLeapMonth) {
    solar = lunarToSolar(lunarDay, lunarMonth, lunarYear, false);
  }
  if (solar == null) return null;

  // Clamp a day-30 request that overflowed into the following lunar month.
  if (lunarDay >= 30) {
    final back = solarToLunar(solar.$1, solar.$2, solar.$3);
    if (back.month != lunarMonth) {
      final clamped = lunarToSolar(29, lunarMonth, lunarYear, isLeapMonth) ??
          lunarToSolar(29, lunarMonth, lunarYear, false);
      if (clamped != null) solar = clamped;
    }
  }
  return DateTime(solar.$3, solar.$2, solar.$1);
}

/// The next solar date on or after [from] on which the lunar anniversary
/// `(lunarDay, lunarMonth)` occurs.
DateTime nextSolarOccurrence({
  required int lunarDay,
  required int lunarMonth,
  required bool isLeapMonth,
  required DateTime from,
}) {
  final base = _dateOnly(from);
  final startYear = solarDateToLunar(base).year;

  for (var year = startYear; year <= startYear + 2; year++) {
    final candidate =
        resolveLunarInYear(lunarDay, lunarMonth, isLeapMonth, year);
    if (candidate != null && !candidate.isBefore(base)) {
      return candidate;
    }
  }
  // Defensive fallback — should not be reached for valid inputs.
  return resolveLunarInYear(lunarDay, lunarMonth, isLeapMonth, startYear + 1) ??
      base;
}
