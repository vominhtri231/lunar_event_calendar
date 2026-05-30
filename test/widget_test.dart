import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lunar_calendar/app.dart';
import 'package:lunar_calendar/core/db/app-database.dart';
import 'package:lunar_calendar/core/db/seed-provider.dart';
import 'package:lunar_calendar/core/lunar/lunar-date.dart';
import 'package:lunar_calendar/features/anniversaries/anniversary-providers.dart';
import 'package:lunar_calendar/features/anniversaries/models/anniversary-view.dart';
import 'package:lunar_calendar/features/calendar/models/day-cell.dart';
import 'package:lunar_calendar/features/calendar/month-grid-provider.dart';
import 'package:lunar_calendar/features/calendar/widgets/day-cell-tile.dart';
import 'package:lunar_calendar/features/settings/settings-providers.dart';

void main() {
  testWidgets('app boots to the calendar tab (data providers stubbed)',
      (tester) async {
    // Stub the DB-backed providers so the boot test stays deterministic and
    // does not touch a live Drift stream (which leaks cleanup timers in tests).
    // Pin the language to Vietnamese so labels are deterministic.
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseSeedProvider.overrideWith((ref) {}),
          monthGridProvider.overrideWith((ref) => const <DayCell>[]),
          anniversaryListProvider
              .overrideWith((ref) => Stream.value(const <AnniversaryView>[])),
          settingsStreamProvider.overrideWith(
            (ref) => Stream.value(
              const AppSettingsTableData(
                id: 1,
                defaultAdvanceDays: 3,
                notificationHour: 8,
                notificationMinute: 0,
                notificationsEnabled: false,
                languageCode: 'vi',
              ),
            ),
          ),
          reminderSyncProvider.overrideWith((ref) {}),
        ],
        child: const LunarCalendarApp(),
      ),
    );
    // Bounded pumps: let the localization delegates + stubbed futures resolve
    // without pumpAndSettle (the splash spinner never settles).
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));

    // Bottom navigation destinations are present (Vietnamese labels).
    expect(find.text('Lịch'), findsOneWidget);
    expect(find.text('Sự kiện'), findsOneWidget);
    expect(find.text('Cài đặt'), findsOneWidget);

    // Calendar's Monday-first weekday header rendered.
    expect(find.text('CN'), findsOneWidget);
  });

  testWidgets('DayCellTile renders solar and lunar day numbers',
      (tester) async {
    final cell = DayCell(
      date: DateTime(2025, 9, 20),
      lunar: const LunarDate(day: 15, month: 8, year: 2025),
      inCurrentMonth: true,
      isToday: false,
    );

    await tester.pumpWidget(
      MaterialApp(home: Scaffold(body: DayCellTile(cell: cell))),
    );

    expect(find.text('20'), findsOneWidget); // solar day
    expect(find.text('15'), findsOneWidget); // lunar day (ngày rằm)
  });
}
