import '../../../core/lunar/lunar-date.dart';

/// One cell in the month grid: a solar day plus its lunar date and display flags.
class DayCell {
  final DateTime date;
  final LunarDate lunar;

  /// False for leading/trailing days belonging to adjacent months (dimmed).
  final bool inCurrentMonth;
  final bool isToday;

  const DayCell({
    required this.date,
    required this.lunar,
    required this.inCurrentMonth,
    required this.isToday,
  });

  /// First day of a lunar month (mùng 1) — worth labelling in the grid.
  bool get isLunarMonthStart => lunar.day == 1;

  /// Ngày rằm (full moon, lunar day 15).
  bool get isFullMoon => lunar.day == 15;
}
