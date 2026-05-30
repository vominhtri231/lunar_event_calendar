import 'package:flutter_test/flutter_test.dart';
import 'package:lunar_calendar/core/lunar/lunar-converter.dart';
import 'package:lunar_calendar/core/lunar/next-occurrence.dart';

void main() {
  group('nextSolarOccurrence', () {
    test('returns this lunar year when the date is still ahead', () {
      // From just after Tết 2025 (29 Jan 2025), lunar 15/1 should be 12 Feb 2025.
      final result = nextSolarOccurrence(
        lunarDay: 15,
        lunarMonth: 1,
        isLeapMonth: false,
        from: DateTime(2025, 2, 1),
      );
      expect(result, lunarToSolarAsDate(15, 1, 2025));
      expect(result.isAfter(DateTime(2025, 1, 31)), isTrue);
    });

    test('rolls to next lunar year when the date has passed', () {
      // From late 2025, lunar 1/1 (Tết) must resolve to Tết 2026 (17 Feb 2026).
      final result = nextSolarOccurrence(
        lunarDay: 1,
        lunarMonth: 1,
        isLeapMonth: false,
        from: DateTime(2025, 12, 1),
      );
      expect(result, DateTime(2026, 2, 17));
    });

    test('is always on or after `from`', () {
      for (var month = 1; month <= 12; month++) {
        final r = nextSolarOccurrence(
          lunarDay: 10,
          lunarMonth: month,
          isLeapMonth: false,
          from: DateTime(2026, 5, 30),
        );
        expect(r.isBefore(DateTime(2026, 5, 30)), isFalse,
            reason: 'month $month resolved to $r');
      }
    });
  });

  group('resolveLunarInYear edge cases', () {
    test('day-30 in a 29-day month clamps to day 29', () {
      // Find a lunar month with only 29 days, then ask for day 30.
      for (var month = 1; month <= 12; month++) {
        final d29 = lunarToSolar(29, month, 2025, false)!;
        final d30 = lunarToSolar(30, month, 2025, false);
        // If day 30 maps into the next month, the month has 29 days.
        if (d30 != null) {
          final back = solarToLunar(d30.$1, d30.$2, d30.$3);
          if (back.month != month) {
            final resolved = resolveLunarInYear(30, month, false, 2025)!;
            expect(resolved, DateTime(d29.$3, d29.$2, d29.$1),
                reason: 'month $month day-30 should clamp to day-29');
            return; // one representative 29-day month is enough
          }
        }
      }
      fail('expected at least one 29-day lunar month in 2025');
    });

    test('leap-month request in a non-leap year falls back to regular month',
        () {
      // 2024 has no leap month 6; requesting leap 6 should still resolve.
      final resolved = resolveLunarInYear(1, 6, true, 2024);
      expect(resolved, isNotNull);
      expect(resolved, resolveLunarInYear(1, 6, false, 2024));
    });
  });
}

/// Test helper mirroring the production conversion.
DateTime lunarToSolarAsDate(int day, int month, int year) {
  final s = lunarToSolar(day, month, year, false)!;
  return DateTime(s.$3, s.$2, s.$1);
}
