import 'package:drift/drift.dart';

import '../../core/db/app-database.dart';

/// CRUD wrapper around [AnniversaryDao] that stamps timestamps.
class AnniversaryRepository {
  final AppDatabase db;
  AnniversaryRepository(this.db);

  Stream<List<Anniversary>> watchAll() => db.anniversaryDao.watchAll();

  Future<List<Anniversary>> getAll() => db.anniversaryDao.getAll();

  Future<int> add({
    required String title,
    required int lunarDay,
    required int lunarMonth,
    bool isLeapMonth = false,
    String? note,
    int? advanceDays,
    DateTime? now,
  }) {
    final ts = now ?? DateTime.now();
    return db.anniversaryDao.insertAnniversary(
      AnniversariesCompanion.insert(
        title: title,
        lunarDay: lunarDay,
        lunarMonth: lunarMonth,
        isLeapMonth: Value(isLeapMonth),
        note: Value(note),
        advanceDays: Value(advanceDays),
        createdAt: ts,
        updatedAt: ts,
      ),
    );
  }

  Future<void> save(Anniversary entry) {
    return db.anniversaryDao
        .updateAnniversary(entry.copyWith(updatedAt: DateTime.now()));
  }

  Future<void> delete(int id) => db.anniversaryDao.deleteById(id);
}
