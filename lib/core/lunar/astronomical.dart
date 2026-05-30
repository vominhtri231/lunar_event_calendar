/// Astronomical formulas for the Ho Ngoc Duc lunar algorithm.
///
/// Reference: https://www.informatik.uni-leipzig.de/~duc/amlich/
/// These compute the timing of new moons and the sun's ecliptic longitude,
/// which together determine lunar month boundaries and leap months.
library;

import 'dart:math' as math;

const double _dr = math.pi / 180; // degrees → radians

/// Julian Day (with fraction) of the k-th new moon since the new moon of
/// 1900-01-01 ~13:52 UTC. Result is in Universal Time.
double newMoon(int k) {
  final t = k / 1236.85; // Julian centuries since 1900-01-0.5
  final t2 = t * t;
  final t3 = t2 * t;

  var jd1 = 2415020.75933 +
      29.53058868 * k +
      0.0001178 * t2 -
      0.000000155 * t3;
  jd1 += 0.00033 *
      math.sin((166.56 + 132.87 * t - 0.009173 * t2) * _dr); // mean new moon

  final m = 359.2242 + 29.10535608 * k - 0.0000333 * t2 - 0.00000347 * t3;
  final mpr = 306.0253 + 385.81691806 * k + 0.0107306 * t2 + 0.00001236 * t3;
  final f = 21.2964 + 390.67050646 * k - 0.0016528 * t2 - 0.00000239 * t3;

  // Periodic correction terms (written as explicit signed terms to exactly
  // match the reference; do NOT collapse into combined +/- lines).
  final c1 = (0.1734 - 0.000393 * t) * math.sin(m * _dr) +
      0.0021 * math.sin(2 * _dr * m) -
      0.4068 * math.sin(mpr * _dr) +
      0.0161 * math.sin(_dr * 2 * mpr) -
      0.0004 * math.sin(_dr * 3 * mpr) +
      0.0104 * math.sin(_dr * 2 * f) -
      0.0051 * math.sin(_dr * (m + mpr)) -
      0.0074 * math.sin(_dr * (m - mpr)) +
      0.0004 * math.sin(_dr * (2 * f + m)) -
      0.0004 * math.sin(_dr * (2 * f - m)) -
      0.0006 * math.sin(_dr * (2 * f + mpr)) +
      0.0010 * math.sin(_dr * (2 * f - mpr)) +
      0.0005 * math.sin(_dr * (2 * mpr + m));

  final double deltat;
  if (t < -11) {
    deltat = 0.001 +
        0.000839 * t +
        0.0002261 * t2 -
        0.00000845 * t3 -
        0.000000081 * t * t3;
  } else {
    deltat = -0.000278 + 0.000265 * t + 0.000262 * t2;
  }
  return jd1 + c1 - deltat;
}

/// Sun's ecliptic longitude in radians, normalized to [0, 2π), at the given
/// Julian Day Number (UT). Used to detect solstices / 30° "major terms".
double sunLongitude(double jdn) {
  final t = (jdn - 2451545.0) / 36525; // Julian centuries since 2000-01-01 12:00
  final t2 = t * t;

  final m = 357.52910 + 35999.05030 * t - 0.0001559 * t2 - 0.00000048 * t * t2;
  final l0 = 280.46645 + 36000.76983 * t + 0.0003032 * t2;

  var dl = (1.914600 - 0.004817 * t - 0.000014 * t2) * math.sin(_dr * m);
  dl += (0.019993 - 0.000101 * t) * math.sin(_dr * 2 * m) +
      0.000290 * math.sin(_dr * 3 * m);

  var l = (l0 + dl) * _dr;
  l = l - 2 * math.pi * (l / (2 * math.pi)).floor(); // normalize
  return l;
}
