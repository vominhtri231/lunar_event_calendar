// Pure date math for reminder scheduling (no platform calls) so it is testable.

/// The moment a reminder should fire: [advanceDays] before [occurrence], at
/// [hour]:[minute] local time.
DateTime reminderFireTime(
  DateTime occurrence,
  int advanceDays,
  int hour,
  int minute,
) {
  final day = occurrence.subtract(Duration(days: advanceDays));
  return DateTime(day.year, day.month, day.day, hour, minute);
}

/// Stable, positive notification id derived from an anniversary id.
int notificationIdFor(int anniversaryId) => anniversaryId & 0x7fffffff;
