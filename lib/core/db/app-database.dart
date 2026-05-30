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
  ///
  /// The [web] options are required for web builds (they point at the
  /// `sqlite3.wasm` + `drift_worker.js` assets in `web/`); they are ignored on
  /// native platforms.
  AppDatabase([QueryExecutor? executor])
      : super(
          executor ??
              driftDatabase(
                name: 'lunar_calendar',
                web: DriftWebOptions(
                  sqlite3Wasm: Uri.parse('sqlite3.wasm'),
                  driftWorker: Uri.parse('drift_worker.js'),
                ),
              ),
        );

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        onUpgrade: (m, from, to) async {
          // v2: persisted UI language preference.
          if (from < 2) {
            await m.addColumn(appSettingsTable, appSettingsTable.languageCode);
          }
        },
      );
}
