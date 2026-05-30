import 'package:drift/drift.dart';

/// User anniversaries anchored to a lunar (day, month). They recur yearly; the
/// solar date is computed on demand. `advanceDays` overrides the global default
/// reminder lead time when set.
class Anniversaries extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get title => text().withLength(min: 1, max: 100)();

  IntColumn get lunarDay => integer()();
  IntColumn get lunarMonth => integer()();
  BoolColumn get isLeapMonth => boolean().withDefault(const Constant(false))();

  TextColumn get note => text().nullable()();

  /// Per-anniversary reminder lead time (days). Null → use global default.
  IntColumn get advanceDays => integer().nullable()();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}
