import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../db/database-providers.dart';
import 'notification-service.dart';
import 'reminder-scheduler.dart';

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService();
});

final reminderSchedulerProvider = Provider<ReminderScheduler>((ref) {
  return ReminderScheduler(
    ref.watch(notificationServiceProvider),
    ref.watch(appDatabaseProvider),
  );
});
