import 'package:flutter_test/flutter_test.dart';
import 'package:lunar_calendar/core/notifications/reminder-time.dart';

void main() {
  group('reminderFireTime', () {
    test('fires advanceDays before the occurrence at the set time', () {
      expect(
        reminderFireTime(DateTime(2026, 2, 17), 3, 8, 0),
        DateTime(2026, 2, 14, 8, 0),
      );
    });

    test('advanceDays = 0 fires on the day at the set time', () {
      expect(
        reminderFireTime(DateTime(2026, 5, 30), 0, 7, 30),
        DateTime(2026, 5, 30, 7, 30),
      );
    });

    test('crosses month/year boundaries correctly', () {
      expect(
        reminderFireTime(DateTime(2026, 3, 2), 5, 9, 15),
        DateTime(2026, 2, 25, 9, 15),
      );
      expect(
        reminderFireTime(DateTime(2026, 1, 2), 5, 6, 0),
        DateTime(2025, 12, 28, 6, 0),
      );
    });
  });

  group('notificationIdFor', () {
    test('is stable and non-negative', () {
      expect(notificationIdFor(5, 0), isNonNegative);
      expect(notificationIdFor(5, 1), isNot(notificationIdFor(5, 0)));
      expect(notificationIdFor(2147483647, 60), isNonNegative);
    });
  });
}
