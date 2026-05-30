import 'package:drift/drift.dart';

import '../app-database.dart';
import '../tables/anniversaries-table.dart';

part 'anniversary-dao.g.dart';

/// CRUD access for [Anniversaries].
@DriftAccessor(tables: [Anniversaries])
class AnniversaryDao extends DatabaseAccessor<AppDatabase>
    with _$AnniversaryDaoMixin {
  AnniversaryDao(super.db);

  /// All anniversaries (unsorted by date — ordering by next occurrence needs
  /// lunar computation and is done in the repository/provider layer).
  Future<List<Anniversary>> getAll() => select(anniversaries).get();

  /// Watch all anniversaries for reactive UI.
  Stream<List<Anniversary>> watchAll() => select(anniversaries).watch();

  Future<Anniversary> getById(int id) =>
      (select(anniversaries)..where((t) => t.id.equals(id))).getSingle();

  Future<int> insertAnniversary(AnniversariesCompanion entry) =>
      into(anniversaries).insert(entry);

  Future<bool> updateAnniversary(Anniversary entry) =>
      update(anniversaries).replace(entry);

  Future<int> deleteById(int id) =>
      (delete(anniversaries)..where((t) => t.id.equals(id))).go();
}
