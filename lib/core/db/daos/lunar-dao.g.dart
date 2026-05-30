// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lunar-dao.dart';

// ignore_for_file: type=lint
mixin _$LunarDaoMixin on DatabaseAccessor<AppDatabase> {
  $LunarMonthsTable get lunarMonths => attachedDatabase.lunarMonths;
  LunarDaoManager get managers => LunarDaoManager(this);
}

class LunarDaoManager {
  final _$LunarDaoMixin _db;
  LunarDaoManager(this._db);
  $$LunarMonthsTableTableManager get lunarMonths =>
      $$LunarMonthsTableTableManager(_db.attachedDatabase, _db.lunarMonths);
}
