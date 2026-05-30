import '../../l10n/app-strings.dart';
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

    final strings = appStringsForLanguageCode(settings.languageCode);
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
      // One reminder per day from `advance` days before through the event day.
      final fires = reminderFireTimes(
        occurrence,
        advance,
        settings.notificationHour,
        settings.notificationMinute,
      );
      var scheduledAny = false;
      for (final fire in fires) {
        if (!fire.when.isAfter(from)) continue; // lead day already elapsed
        await service.schedule(
          id: notificationIdFor(a.id, fire.daysBefore),
          title: a.title,
          body: _body(strings, occurrence, fire.daysBefore),
          when: fire.when,
        );
        scheduledAny = true;
      }
      // Every lead day elapsed but the event is still ahead → nudge once soon.
      if (!scheduledAny && occurrence.isAfter(from)) {
        await service.schedule(
          id: notificationIdFor(a.id, 0),
          title: a.title,
          body: _body(strings, occurrence, 0),
          when: from.add(const Duration(minutes: 1)),
        );
      }
    }
  }

  String _body(AppStrings strings, DateTime occurrence, int daysBefore) {
    final date = '${occurrence.day}/${occurrence.month}/${occurrence.year}';
    return daysBefore <= 0
        ? strings.notifToday(date)
        : strings.notifDaysLeft(daysBefore, date);
  }
}
