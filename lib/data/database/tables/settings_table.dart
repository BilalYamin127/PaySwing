import 'package:drift/drift.dart';

import '../../../domain/entities/enums.dart';

/// Single-row table (id is always 1) holding user preferences.
@DataClassName('SettingsRow')
class Settings extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get currencyCode => text().withDefault(const Constant('USD'))();

  /// Percent of the lowest recent monthly income kept as a buffer (0-100).
  IntColumn get bufferPercent => integer().withDefault(const Constant(20))();

  /// Money on hand when the user started; balance = this + income - expenses.
  IntColumn get startingBalanceMinor =>
      integer().withDefault(const Constant(0))();
  BoolColumn get badMonthMode => boolean().withDefault(const Constant(false))();
  BoolColumn get onboardingComplete =>
      boolean().withDefault(const Constant(false))();
  TextColumn get themeMode => textEnum<AppThemeMode>().withDefault(
    Constant(AppThemeMode.system.name),
  )();
  BoolColumn get remindersEnabled =>
      boolean().withDefault(const Constant(true))();

  /// How many days before a due date the reminder fires.
  IntColumn get reminderDaysBefore =>
      integer().withDefault(const Constant(1))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
