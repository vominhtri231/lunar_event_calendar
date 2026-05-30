import 'package:drift/drift.dart';

import '../../core/db/app-database.dart';

/// Reads/writes the single-row app settings.
class SettingsRepository {
  final AppDatabase db;
  SettingsRepository(this.db);

  Future<AppSettingsTableData> get() => db.settingsDao.getSettings();

  Stream<AppSettingsTableData> watch() => db.settingsDao.watchSettings();

  Future<void> setNotificationsEnabled(bool enabled) =>
      db.settingsDao.updateSettings(
        AppSettingsTableCompanion(notificationsEnabled: Value(enabled)),
      );

  Future<void> setDefaultAdvanceDays(int days) => db.settingsDao.updateSettings(
        AppSettingsTableCompanion(defaultAdvanceDays: Value(days)),
      );

  Future<void> setNotificationTime(int hour, int minute) =>
      db.settingsDao.updateSettings(
        AppSettingsTableCompanion(
          notificationHour: Value(hour),
          notificationMinute: Value(minute),
        ),
      );

  /// Sets the UI language ('vi' | 'en'), or null to follow the device locale.
  Future<void> setLanguageCode(String? code) => db.settingsDao.updateSettings(
        AppSettingsTableCompanion(languageCode: Value(code)),
      );
}
