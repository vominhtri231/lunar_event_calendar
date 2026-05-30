import 'package:flutter_test/flutter_test.dart';
import 'package:lunar_calendar/core/lunar/lunar-converter.dart';
import 'package:lunar_calendar/core/lunar/lunar-date.dart';
import 'package:lunar_calendar/core/lunar/julian-day.dart';

void main() {
  group('solarToLunar — Tết (lunar 1/1) reference dates', () {
    // Verified against published Vietnamese almanacs (UTC+7).
    final tet = <DateTime, int>{
      DateTime(2020, 1, 25): 2020,
      DateTime(2021, 2, 12): 2021,
      DateTime(2022, 2, 1): 2022,
      DateTime(2023, 1, 22): 2023,
      DateTime(2024, 2, 10): 2024,
      DateTime(2025, 1, 29): 2025,
    };

    tet.forEach((solar, year) {
      test('Tết $year = ${solar.toIso8601String().split('T').first}', () {
        final lunar = solarDateToLunar(solar);
        expect(lunar.day, 1);
        expect(lunar.month, 1);
        expect(lunar.year, year);
        expect(lunar.isLeapMonth, false);
      });
    });
  });

  group('lunarToSolar — inverse of Tết dates', () {
    test('lunar 1/1/2024 → 2024-02-10', () {
      final solar = lunarToSolar(1, 1, 2024, false);
      expect(solar, (10, 2, 2024));
    });

    test('lunar 1/1/2025 → 2025-01-29', () {
      expect(lunarToSolar(1, 1, 2025, false), (29, 1, 2025));
    });
  });

  group('leap month handling (2025 has leap 6th month)', () {
    test('a leap 6th month exists and maps to a valid solar date', () {
      final solar = lunarToSolar(1, 6, 2025, true);
      expect(solar, isNotNull);
    });

    test('flagging a non-leap month as leap returns null', () {
      // 2025 leap month is the 6th; month 3 is not a leap month.
      expect(lunarToSolar(1, 3, 2025, true), isNull);
    });
  });

  group('round-trip solar→lunar→solar is identity', () {
    test('every 7 days from 2000-01-01 to 2050-12-31', () {
      var jdn = jdFromDate(1, 1, 2000);
      final end = jdFromDate(31, 12, 2050);
      var checked = 0;
      while (jdn <= end) {
        final (d, m, y) = jdToDate(jdn);
        final lunar = solarToLunar(d, m, y);
        final back = lunarToSolar(
          lunar.day,
          lunar.month,
          lunar.year,
          lunar.isLeapMonth,
        );
        expect(back, isNotNull, reason: 'no inverse for $d/$m/$y');
        expect(
          back,
          (d, m, y),
          reason: 'round-trip failed for solar $d/$m/$y → $lunar',
        );
        checked++;
        jdn += 7;
      }
      expect(checked, greaterThan(2600));
    });
  });

  group('LunarDate value semantics', () {
    test('equality and copyWith', () {
      const a = LunarDate(day: 15, month: 8, year: 2025);
      expect(a, const LunarDate(day: 15, month: 8, year: 2025));
      expect(a.copyWith(day: 16), const LunarDate(day: 16, month: 8, year: 2025));
    });
  });
}
