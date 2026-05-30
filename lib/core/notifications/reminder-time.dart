// Pure date math for reminder scheduling (no platform calls) so it is testable.

/// A single scheduled reminder: when it fires, and how many days remain until
/// the event at that point (0 = the event day itself).
typedef ReminderFire = ({DateTime when, int daysBefore});

/// The moment a reminder should fire: [daysBefore] before [occurrence], at
/// [hour]:[minute] local time.
DateTime reminderFireTime(
  DateTime occurrence,
  int daysBefore,
  int hour,
  int minute,
) {
  final day = occurrence.subtract(Duration(days: daysBefore));
  return DateTime(day.year, day.month, day.day, hour, minute);
}

/// All reminder fire times for one anniversary: one per day from [advanceDays]
/// before [occurrence] **through the event day** (inclusive) — i.e. N+1
/// reminders for advance N, the last landing on the event day. A negative
/// advance is treated as 0 (event day only).
List<ReminderFire> reminderFireTimes(
  DateTime occurrence,
  int advanceDays,
  int hour,
  int minute,
) {
  final advance = advanceDays < 0 ? 0 : advanceDays;
  return [
    for (var d = advance; d >= 0; d--)
      (when: reminderFireTime(occurrence, d, hour, minute), daysBefore: d),
  ];
}

/// Stable, positive notification id, unique per (anniversary, [daysBefore]).
/// Lead days are capped well under 100, so this keeps ids collision-free for
/// realistic anniversary ids.
int notificationIdFor(int anniversaryId, int daysBefore) =>
    (anniversaryId * 100 + daysBefore) & 0x7fffffff;
