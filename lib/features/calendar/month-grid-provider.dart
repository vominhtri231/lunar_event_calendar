import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/lunar/lunar-providers.dart';
import 'calendar-controller.dart';
import 'models/day-cell.dart';

/// Number of cells in the calendar grid: 6 weeks × 7 days.
const int _gridCells = 42;

/// Builds the 6×7 day grid for the focused month, each cell carrying its lunar
/// date. Leading/trailing days come from adjacent months (Monday-first).
final monthGridProvider = FutureProvider.autoDispose<List<DayCell>>((ref) async {
  final focused = ref.watch(calendarControllerProvider);
  final repo = ref.watch(lunarRepositoryProvider);

  final firstOfMonth = DateTime(focused.year, focused.month, 1);
  // Monday-first: how many leading days from the previous month to show.
  final leading = (firstOfMonth.weekday - DateTime.monday) % 7;
  // Build bounds from day-number arithmetic (DateTime normalizes overflow)
  // rather than Duration math, which can drift an hour across DST on desktop.
  final gridStart = DateTime(focused.year, focused.month, 1 - leading);
  final gridEnd = DateTime(focused.year, focused.month, _gridCells - leading);

  final days = await repo.lunarForDateRange(gridStart, gridEnd);

  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);

  return [
    for (final day in days)
      DayCell(
        date: day.date,
        lunar: day.lunar,
        inCurrentMonth: day.date.month == focused.month &&
            day.date.year == focused.year,
        isToday: day.date == today,
      ),
  ];
});
