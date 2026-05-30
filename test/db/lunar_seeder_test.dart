import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lunar_calendar/core/db/app-database.dart';
import 'package:lunar_calendar/core/db/lunar-seeder.dart';
import 'package:lunar_calendar/core/lunar/julian-day.dart';
import 'package:lunar_calendar/core/lunar/lunar-converter.dart';
import 'package:lunar_calendar/core/lunar/lunar-repository.dart';

void main() {
  // Tests open several in-memory databases; silence drift's debug-only warning.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  group('LunarSeeder.buildMonths (pure, no DB)', () {
    final rows = LunarSeeder(AppDatabase(NativeDatabase.memory())).buildMonths();

    test('covers ~2,485 lunar months for 1900-2100', () {
      expect(rows.length, greaterThan(2400));
      expect(rows.length, lessThan(2600));
    });

    test('every month is 29 or 30 days', () {
      for (final r in rows) {
        expect(r.dayCount.value, anyOf(29, 30));
      }
    });

    test('contains the lunar month of Tết 2024 starting on 2024-02-10', () {
      final tetJdn = jdFromDate(10, 2, 2024);
      final month = rows.firstWhere((r) => r.startJdn.value == tetJdn);
      expect(month.lunarMonth.value, 1);
      expect(month.lunarYear.value, 2024);
      expect(month.isLeap.value, false);
    });
  });

  group('seed + repository (in-memory Drift)', () {
    late AppDatabase db;
    late LunarSeeder seeder;
    late LunarRepository repo;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      seeder = LunarSeeder(db);
      repo = LunarRepository(db);
    });

    tearDown(() async => db.close());

    test('seedIfEmpty populates and is idempotent', () async {
      await seeder.seedIfEmpty();
      final first = await db.lunarDao.countMonths();
      expect(first, greaterThan(2400));
      await seeder.seedIfEmpty(); // second call must not duplicate
      expect(await db.lunarDao.countMonths(), first);
    });

    test('lunarForDate from cache matches the algorithm', () async {
      await seeder.seedIfEmpty();
      // Tết 2024.
      expect(await repo.lunarForDate(DateTime(2024, 2, 10)),
          solarToLunar(10, 2, 2024));
      // Arbitrary mid-range day.
      expect(await repo.lunarForDate(DateTime(2026, 5, 30)),
          solarToLunar(30, 5, 2026));
    });

    test('lunarForDateRange returns one entry per day, all matching algorithm',
        () async {
      await seeder.seedIfEmpty();
      final start = DateTime(2025, 1, 1);
      final end = DateTime(2025, 1, 31);
      final days = await repo.lunarForDateRange(start, end);
      expect(days.length, 31);
      for (final d in days) {
        expect(
          d.lunar,
          solarToLunar(d.date.day, d.date.month, d.date.year),
        );
      }
    });
  });
}
