import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Holds the currently focused month as its first day (`DateTime(year, month, 1)`).
class CalendarController extends Notifier<DateTime> {
  @override
  DateTime build() {
    final now = DateTime.now();
    return DateTime(now.year, now.month);
  }

  void nextMonth() => state = DateTime(state.year, state.month + 1);

  void previousMonth() => state = DateTime(state.year, state.month - 1);

  void goToToday() {
    final now = DateTime.now();
    state = DateTime(now.year, now.month);
  }

  /// Whether the focused month is the current real-world month.
  bool get isCurrentMonth {
    final now = DateTime.now();
    return state.year == now.year && state.month == now.month;
  }
}

final calendarControllerProvider =
    NotifierProvider<CalendarController, DateTime>(CalendarController.new);
