// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'anniversary-dao.dart';

// ignore_for_file: type=lint
mixin _$AnniversaryDaoMixin on DatabaseAccessor<AppDatabase> {
  $AnniversariesTable get anniversaries => attachedDatabase.anniversaries;
  AnniversaryDaoManager get managers => AnniversaryDaoManager(this);
}

class AnniversaryDaoManager {
  final _$AnniversaryDaoMixin _db;
  AnniversaryDaoManager(this._db);
  $$AnniversariesTableTableManager get anniversaries =>
      $$AnniversariesTableTableManager(_db.attachedDatabase, _db.anniversaries);
}
