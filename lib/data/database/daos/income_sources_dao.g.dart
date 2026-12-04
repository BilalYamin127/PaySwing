// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'income_sources_dao.dart';

// ignore_for_file: type=lint
mixin _$IncomeSourcesDaoMixin on DatabaseAccessor<AppDatabase> {
  $IncomeSourcesTable get incomeSources => attachedDatabase.incomeSources;
  $CategoriesTable get categories => attachedDatabase.categories;
  $TransactionsTable get transactions => attachedDatabase.transactions;
  IncomeSourcesDaoManager get managers => IncomeSourcesDaoManager(this);
}

class IncomeSourcesDaoManager {
  final _$IncomeSourcesDaoMixin _db;
  IncomeSourcesDaoManager(this._db);
  $$IncomeSourcesTableTableManager get incomeSources =>
      $$IncomeSourcesTableTableManager(_db.attachedDatabase, _db.incomeSources);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db.attachedDatabase, _db.categories);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db.attachedDatabase, _db.transactions);
}
