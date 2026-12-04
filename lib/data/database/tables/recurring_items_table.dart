// Drift check constraints reference the column getter itself.
// ignore_for_file: recursive_getters

import 'package:drift/drift.dart';

import '../../../domain/entities/enums.dart';
import 'categories_table.dart';

/// Bills and other recurring expenses.
@DataClassName('RecurringItemRow')
class RecurringItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 40)();
  IntColumn get amountMinor =>
      integer().check(amountMinor.isBiggerOrEqualValue(0))();
  TextColumn get frequency => textEnum<BillFrequency>()();

  /// See [BillFrequency] for the meaning per frequency.
  IntColumn get dueDay => integer()();

  /// Only used for yearly bills (1-12).
  IntColumn get dueMonth => integer().nullable()();
  IntColumn get categoryId => integer().nullable().references(
    Categories,
    #id,
    onDelete: KeyAction.setNull,
  )();
  BoolColumn get isEssential => boolean().withDefault(const Constant(true))();
  BoolColumn get reminderEnabled =>
      boolean().withDefault(const Constant(true))();

  /// The due date of the last occurrence marked as paid.
  DateTimeColumn get lastPaidDueDate => dateTime().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}
