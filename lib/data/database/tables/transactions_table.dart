// Drift check constraints reference the column getter itself.
// ignore_for_file: recursive_getters

import 'package:drift/drift.dart';

import '../../../domain/entities/enums.dart';
import 'categories_table.dart';
import 'income_sources_table.dart';

@DataClassName('TransactionRow')
class Transactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get type => textEnum<TransactionType>()();

  /// Always positive; [type] gives the sign.
  IntColumn get amountMinor =>
      integer().check(amountMinor.isBiggerOrEqualValue(0))();
  IntColumn get categoryId => integer().nullable().references(
    Categories,
    #id,
    onDelete: KeyAction.setNull,
  )();
  IntColumn get sourceId => integer().nullable().references(
    IncomeSources,
    #id,
    onDelete: KeyAction.setNull,
  )();

  /// Set when this expense was created by paying a bill.
  IntColumn get recurringItemId => integer().nullable()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get date => dateTime()();
}
