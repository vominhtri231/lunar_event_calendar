import 'package:drift/drift.dart';

/// Cached lunar month records, seeded from the Ho Ngoc Duc algorithm on first
/// run. One row per lunar month. A solar day's lunar date is derived by finding
/// the month whose `[startJdn, startJdn + dayCount)` span contains its JDN.
class LunarMonths extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get lunarYear => integer()();
  IntColumn get lunarMonth => integer()();
  BoolColumn get isLeap => boolean().withDefault(const Constant(false))();

  /// Julian Day Number of the first day (mùng 1) of this lunar month.
  IntColumn get startJdn => integer()();

  /// Number of days in this lunar month (29 or 30).
  IntColumn get dayCount => integer()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {lunarYear, lunarMonth, isLeap},
      ];
}
