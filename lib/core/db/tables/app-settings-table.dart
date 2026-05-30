import 'package:drift/drift.dart';

/// Single-row application settings (notification preferences). Always uses
/// `id = 1`; the [SettingsDao] ensures exactly one row exists.
class AppSettingsTable extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();

  /// Global reminder lead time in days (overridable per anniversary).
  IntColumn get defaultAdvanceDays => integer().withDefault(const Constant(3))();

  /// Time of day reminders fire.
  IntColumn get notificationHour => integer().withDefault(const Constant(8))();
  IntColumn get notificationMinute =>
      integer().withDefault(const Constant(0))();

  BoolColumn get notificationsEnabled =>
      boolean().withDefault(const Constant(false))();

  /// UI language code ('vi' | 'en'). Null → follow the device locale.
  TextColumn get languageCode => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
