import 'package:drift/drift.dart';

import '../app-database.dart';
import '../tables/app-settings-table.dart';

part 'settings-dao.g.dart';

/// Access for the single-row [AppSettingsTable]. Lazily inserts defaults so
/// callers always get a settings row.
@DriftAccessor(tables: [AppSettingsTable])
class SettingsDao extends DatabaseAccessor<AppDatabase>
    with _$SettingsDaoMixin {
  SettingsDao(super.db);

  static const int _singletonId = 1;

  /// Returns the settings row, creating it with defaults on first access.
  Future<AppSettingsTableData> getSettings() async {
    final existing = await (select(appSettingsTable)
          ..where((t) => t.id.equals(_singletonId)))
        .getSingleOrNull();
    if (existing != null) return existing;
    await into(appSettingsTable)
        .insert(const AppSettingsTableCompanion(id: Value(_singletonId)));
    return (select(appSettingsTable)..where((t) => t.id.equals(_singletonId)))
        .getSingle();
  }

  /// Reactive settings stream (defaults inserted first if needed).
  Stream<AppSettingsTableData> watchSettings() {
    return (select(appSettingsTable)..where((t) => t.id.equals(_singletonId)))
        .watchSingleOrNull()
        .asyncMap((row) => row ?? getSettings());
  }

  /// Applies a partial update to the singleton settings row.
  Future<void> updateSettings(AppSettingsTableCompanion changes) async {
    await getSettings(); // ensure row exists
    await (update(appSettingsTable)..where((t) => t.id.equals(_singletonId)))
        .write(changes);
  }
}
