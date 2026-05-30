import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/app-database.dart';
import '../../core/db/database-providers.dart';
import '../../core/notifications/notification-providers.dart';
import '../anniversaries/anniversary-providers.dart';
import 'settings-repository.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.watch(appDatabaseProvider));
});

final settingsStreamProvider = StreamProvider<AppSettingsTableData>((ref) {
  return ref.watch(settingsRepositoryProvider).watch();
});

/// Currently selected UI locale, or null to follow the device locale.
final localeProvider = Provider<Locale?>((ref) {
  final code = ref.watch(settingsStreamProvider).asData?.value.languageCode;
  return code == null ? null : Locale(code);
});

/// Side-effecting coordinator: reschedules all reminders whenever the settings
/// or the anniversary list change (and once on first build). No-op off Android.
final reminderSyncProvider = Provider<void>((ref) {
  final scheduler = ref.watch(reminderSchedulerProvider);
  final settings = ref.watch(settingsStreamProvider).asData?.value;
  // Depend on the anniversary list so mutations re-trigger scheduling.
  ref.watch(anniversaryListProvider);
  if (settings == null) return;
  scheduler.rescheduleAll(settings);
});
