// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'income_sources_dao.dart';

// ignore_for_file: type=lint
mixin _$IncomeSourcesDaoMixin on DatabaseAccessor<AppDatabase> {
  $IncomeSourcesTable get incomeSources => attachedDatabase.incomeSources;
  IncomeSourcesDaoManager get managers => IncomeSourcesDaoManager(this);
}

class IncomeSourcesDaoManager {
  final _$IncomeSourcesDaoMixin _db;
  IncomeSourcesDaoManager(this._db);
  $$IncomeSourcesTableTableManager get incomeSources =>
      $$IncomeSourcesTableTableManager(_db.attachedDatabase, _db.incomeSources);
}
