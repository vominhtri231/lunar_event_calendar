/// Vietnamese lunar ↔ solar date conversion (Ho Ngoc Duc algorithm).
///
/// Reference: https://www.informatik.uni-leipzig.de/~duc/amlich/
/// All public APIs default to Vietnam's time zone (UTC+7), which is what makes
/// these dates correct for Vietnam (differing from the Chinese calendar at UTC+8).
library;

import 'astronomical.dart';
import 'julian-day.dart';
import 'lunar-date.dart';

/// Vietnam standard time zone offset, in hours. Lunar month boundaries are
/// resolved at local midnight, so this MUST be 7 for Vietnamese dates.
const int vietnamTimeZone = 7;

/// Integer Julian Day Number (local) of the k-th new moon.
int newMoonDay(int k, [int timeZone = vietnamTimeZone]) {
  return (newMoon(k) + 0.5 + timeZone / 24).floor();
}

/// Sun longitude bucket (0-11) at local midnight of [dayNumber]; each unit is 30°.
int _sunLongitude(int dayNumber, int timeZone) {
  return (sunLongitude(dayNumber - 0.5 - timeZone / 24) / _pi * 6).floor();
}

const double _pi = 3.141592653589793;

/// Julian Day Number of the lunar month 11 (the month containing the winter
/// solstice) for the given solar year.
int _lunarMonth11(int yy, int timeZone) {
  final off = jdFromDate(31, 12, yy) - 2415021;
  final k = (off / 29.530588853).floor();
  var nm = newMoonDay(k, timeZone);
  final sunLong = _sunLongitude(nm, timeZone);
  if (sunLong >= 9) {
    nm = newMoonDay(k - 1, timeZone);
  }
  return nm;
}

/// Offset (1-based) of the leap month after lunar month 11 anchored at [a11].
int _leapMonthOffset(int a11, int timeZone) {
  final k = ((a11 - 2415021.076998695) / 29.530588853 + 0.5).floor();
  var i = 1;
  var arc = _sunLongitude(newMoonDay(k + i, timeZone), timeZone);
  int last;
  do {
    last = arc;
    i++;
    arc = _sunLongitude(newMoonDay(k + i, timeZone), timeZone);
  } while (arc != last && i < 14);
  return i - 1;
}

/// Converts a solar (Gregorian) date to a Vietnamese [LunarDate].
LunarDate solarToLunar(int dd, int mm, int yy,
    [int timeZone = vietnamTimeZone]) {
  final dayNumber = jdFromDate(dd, mm, yy);
  final k = ((dayNumber - 2415021.076998695) / 29.530588853).floor();
  var monthStart = newMoonDay(k + 1, timeZone);
  if (monthStart > dayNumber) {
    monthStart = newMoonDay(k, timeZone);
  }

  var a11 = _lunarMonth11(yy, timeZone);
  var b11 = a11;
  int lunarYear;
  if (a11 >= monthStart) {
    lunarYear = yy;
    a11 = _lunarMonth11(yy - 1, timeZone);
  } else {
    lunarYear = yy + 1;
    b11 = _lunarMonth11(yy + 1, timeZone);
  }

  final lunarDay = dayNumber - monthStart + 1;
  final diff = ((monthStart - a11) / 29).floor();
  var lunarMonth = diff + 11;
  var isLeap = false;

  if (b11 - a11 > 365) {
    final leapMonthDiff = _leapMonthOffset(a11, timeZone);
    if (diff >= leapMonthDiff) {
      lunarMonth = diff + 10;
      if (diff == leapMonthDiff) {
        isLeap = true;
      }
    }
  }
  if (lunarMonth > 12) {
    lunarMonth -= 12;
  }
  if (lunarMonth >= 11 && diff < 4) {
    lunarYear -= 1;
  }

  return LunarDate(
    day: lunarDay,
    month: lunarMonth,
    year: lunarYear,
    isLeapMonth: isLeap,
  );
}

/// Converts a Vietnamese lunar date to a solar (Gregorian) date.
///
/// Returns `null` if the lunar date does not exist (e.g. a leap month flagged
/// for a month that is not actually a leap month that year).
(int day, int month, int year)? lunarToSolar(
  int lunarDay,
  int lunarMonth,
  int lunarYear,
  bool isLeapMonth, [
  int timeZone = vietnamTimeZone,
]) {
  final int a11;
  final int b11;
  if (lunarMonth < 11) {
    a11 = _lunarMonth11(lunarYear - 1, timeZone);
    b11 = _lunarMonth11(lunarYear, timeZone);
  } else {
    a11 = _lunarMonth11(lunarYear, timeZone);
    b11 = _lunarMonth11(lunarYear + 1, timeZone);
  }

  final k = (0.5 + (a11 - 2415021.076998695) / 29.530588853).floor();
  var off = lunarMonth - 11;
  if (off < 0) {
    off += 12;
  }

  if (b11 - a11 > 365) {
    final leapOff = _leapMonthOffset(a11, timeZone);
    var leapMonth = leapOff - 2;
    if (leapMonth < 0) {
      leapMonth += 12;
    }
    if (isLeapMonth && lunarMonth != leapMonth) {
      return null; // requested leap month is not a leap month this year
    } else if (isLeapMonth || off >= leapOff) {
      off += 1;
    }
  }

  final monthStart = newMoonDay(k + off, timeZone);
  return jdToDate(monthStart + lunarDay - 1);
}

/// Convenience: solar [DateTime] → [LunarDate] (date part only).
LunarDate solarDateToLunar(DateTime date, [int timeZone = vietnamTimeZone]) {
  return solarToLunar(date.day, date.month, date.year, timeZone);
}

/// Convenience: [LunarDate] → solar [DateTime] (midnight), or `null` if invalid.
DateTime? lunarToSolarDate(LunarDate lunar, [int timeZone = vietnamTimeZone]) {
  final solar = lunarToSolar(
    lunar.day,
    lunar.month,
    lunar.year,
    lunar.isLeapMonth,
    timeZone,
  );
  if (solar == null) return null;
  return DateTime(solar.$3, solar.$2, solar.$1);
}
