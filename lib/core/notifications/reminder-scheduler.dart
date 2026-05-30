import '../db/app-database.dart';
import '../lunar/next-occurrence.dart';
import 'notification-service.dart';
import 'reminder-time.dart';

/// Cancels and re-creates all reminders from the current anniversaries +
/// settings. Lunar→solar dates drift yearly, so we schedule each anniversary's
/// next occurrence and call this again on app open / data change.
class ReminderScheduler {
  final NotificationService service;
  final AppDatabase db;
  ReminderScheduler(this.service, this.db);

  AppSettingsTableData? _pending;
  bool _running = false;

  /// Reschedules all reminders. Safe to call rapidly: concurrent calls are
  /// coalesced (no overlapping runs) and the latest settings always win.
  /// Scheduling errors are caught so they never crash the app.
  Future<void> rescheduleAll(
    AppSettingsTableData settings, {
    DateTime? now,
  }) async {
    if (!service.isSupported) return;
    _pending = settings;
    if (_running) return; // an active run will pick up _pending
    _running = true;
    try {
      while (_pending != null) {
        final next = _pending!;
        _pending = null;
        try {
          await _run(next, now);
        } catch (_) {
          // Swallow: a failed reschedule must not break the UI.
        }
      }
    } finally {
      _running = false;
    }
  }

  Future<void> _run(AppSettingsTableData settings, DateTime? now) async {
    await service.cancelAll();
    if (!settings.notificationsEnabled) return;

    final from = now ?? DateTime.now();
    final list = await db.anniversaryDao.getAll();

    for (final a in list) {
      final occurrence = nextSolarOccurrence(
        lunarDay: a.lunarDay,
        lunarMonth: a.lunarMonth,
        isLeapMonth: a.isLeapMonth,
        from: from,
      );
      final advance = a.advanceDays ?? settings.defaultAdvanceDays;
      var fire = reminderFireTime(
        occurrence,
        advance,
        settings.notificationHour,
        settings.notificationMinute,
      );
      // Lead window already elapsed but the event is still ahead → nudge soon.
      if (!fire.isAfter(from) && occurrence.isAfter(from)) {
        fire = from.add(const Duration(minutes: 1));
      }
      await service.schedule(
        id: notificationIdFor(a.id),
        title: a.title,
        body: _body(occurrence, advance),
        when: fire,
      );
    }
  }

  String _body(DateTime occurrence, int advance) {
    final date = '${occurrence.day}/${occurrence.month}/${occurrence.year}';
    return advance <= 0 ? 'Hôm nay ($date)' : 'Còn $advance ngày nữa ($date)';
  }
}
