import 'package:drift/drift.dart';

import '../../../domain/entities/enums.dart';

@DataClassName('IncomeSourceRow')
class IncomeSources extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 40)();

  /// What the user expects from this source per payment, in minor units.
  IntColumn get expectedAmountMinor =>
      integer().withDefault(const Constant(0))();
  TextColumn get frequency => textEnum<IncomeFrequency>()();

  /// When the next payment is expected. Null for irregular sources
  /// with no date known yet.
  DateTimeColumn get nextExpectedDate => dateTime().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}
