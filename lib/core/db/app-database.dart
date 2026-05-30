import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'daos/anniversary-dao.dart';
import 'daos/lunar-dao.dart';
import 'daos/settings-dao.dart';
import 'tables/anniversaries-table.dart';
import 'tables/app-settings-table.dart';
import 'tables/lunar-months-table.dart';

part 'app-database.g.dart';

/// The app's single SQLite database (Drift). Holds the seeded lunar month
/// cache, user anniversaries, and app settings.
@DriftDatabase(
  tables: [LunarMonths, Anniversaries, AppSettingsTable],
  daos: [LunarDao, AnniversaryDao, SettingsDao],
)
class AppDatabase extends _$AppDatabase {
  /// Opens the on-device database. Pass a custom [executor] (e.g.
  /// `NativeDatabase.memory()`) in tests.
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? driftDatabase(name: 'lunar_calendar'));

  @override
  int get schemaVersion => 1;
}
