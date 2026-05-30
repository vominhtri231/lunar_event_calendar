/// Julian Day Number (JDN) conversions.
///
/// Part of the Ho Ngoc Duc Vietnamese lunar calendar algorithm.
/// Reference: https://www.informatik.uni-leipzig.de/~duc/amlich/
///
/// A Julian Day Number is the integer count of days since the start of the
/// Julian period. It is the common integer "axis" all lunar math operates on.
library;

/// Converts a Gregorian/Julian calendar date to its Julian Day Number.
///
/// Handles the Julian→Gregorian switch (1582-10-15) automatically.
int jdFromDate(int dd, int mm, int yy) {
  final a = (14 - mm) ~/ 12;
  final y = yy + 4800 - a;
  final m = mm + 12 * a - 3;
  var jd = dd +
      (153 * m + 2) ~/ 5 +
      365 * y +
      y ~/ 4 -
      y ~/ 100 +
      y ~/ 400 -
      32045;
  if (jd < 2299161) {
    // Dates before 1582-10-15 use the Julian calendar.
    jd = dd + (153 * m + 2) ~/ 5 + 365 * y + y ~/ 4 - 32083;
  }
  return jd;
}

/// Converts a Julian Day Number back to a Gregorian/Julian calendar date.
///
/// Returns a record `(day, month, year)`.
(int day, int month, int year) jdToDate(int jd) {
  int a, b, c;
  if (jd > 2299160) {
    // After 1582-10-15: Gregorian calendar.
    a = jd + 32044;
    b = (4 * a + 3) ~/ 146097;
    c = a - (b * 146097) ~/ 4;
  } else {
    b = 0;
    c = jd + 32082;
  }
  final d = (4 * c + 3) ~/ 1461;
  final e = c - (1461 * d) ~/ 4;
  final m = (5 * e + 2) ~/ 153;
  final day = e - (153 * m + 2) ~/ 5 + 1;
  final month = m + 3 - 12 * (m ~/ 10);
  final year = b * 100 + d - 4800 + (m ~/ 10);
  return (day, month, year);
}
