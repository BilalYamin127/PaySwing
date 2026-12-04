import 'package:drift/drift.dart';

import '../../domain/entities/app_settings.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/income_source.dart';
import '../../domain/entities/recurring_item.dart';
import '../../domain/entities/transaction_entry.dart';
import '../database/app_database.dart';

// Conversions between Drift rows/companions and domain entities. Keeping
// them here means no other layer ever sees a Drift type.

extension TransactionRowX on TransactionRow {
  TransactionEntry toEntity() => TransactionEntry(
    id: id,
    type: type,
    amountMinor: amountMinor,
    categoryId: categoryId,
    sourceId: sourceId,
    recurringItemId: recurringItemId,
    note: note,
    date: date,
  );
}

extension TransactionEntryX on TransactionEntry {
  TransactionsCompanion toCompanion() => TransactionsCompanion(
    id: id == null ? const Value.absent() : Value(id!),
    type: Value(type),
    amountMinor: Value(amountMinor),
    categoryId: Value(categoryId),
    sourceId: Value(sourceId),
    recurringItemId: Value(recurringItemId),
    note: Value(note),
    date: Value(date),
  );
}

extension CategoryRowX on CategoryRow {
  Category toEntity() => Category(
    id: id,
    name: name,
    iconKey: iconKey,
    colorValue: colorValue,
    isEssential: isEssential,
    sortOrder: sortOrder,
    isArchived: isArchived,
  );
}

extension CategoryX on Category {
  CategoriesCompanion toCompanion() => CategoriesCompanion(
    id: id == null ? const Value.absent() : Value(id!),
    name: Value(name),
    iconKey: Value(iconKey),
    colorValue: Value(colorValue),
    isEssential: Value(isEssential),
    sortOrder: Value(sortOrder),
    isArchived: Value(isArchived),
  );
}

extension IncomeSourceRowX on IncomeSourceRow {
  IncomeSource toEntity() => IncomeSource(
    id: id,
    name: name,
    expectedAmountMinor: expectedAmountMinor,
    frequency: frequency,
    nextExpectedDate: nextExpectedDate,
    isActive: isActive,
  );
}

extension IncomeSourceX on IncomeSource {
  IncomeSourcesCompanion toCompanion() => IncomeSourcesCompanion(
    id: id == null ? const Value.absent() : Value(id!),
    name: Value(name),
    expectedAmountMinor: Value(expectedAmountMinor),
    frequency: Value(frequency),
    nextExpectedDate: Value(nextExpectedDate),
    isActive: Value(isActive),
  );
}

extension RecurringItemRowX on RecurringItemRow {
  RecurringItem toEntity() => RecurringItem(
    id: id,
    name: name,
    amountMinor: amountMinor,
    frequency: frequency,
    dueDay: dueDay,
    dueMonth: dueMonth,
    categoryId: categoryId,
    isEssential: isEssential,
    reminderEnabled: reminderEnabled,
    lastPaidDueDate: lastPaidDueDate,
    isActive: isActive,
  );
}

extension RecurringItemX on RecurringItem {
  RecurringItemsCompanion toCompanion() => RecurringItemsCompanion(
    id: id == null ? const Value.absent() : Value(id!),
    name: Value(name),
    amountMinor: Value(amountMinor),
    frequency: Value(frequency),
    dueDay: Value(dueDay),
    dueMonth: Value(dueMonth),
    categoryId: Value(categoryId),
    isEssential: Value(isEssential),
    reminderEnabled: Value(reminderEnabled),
    lastPaidDueDate: Value(lastPaidDueDate),
    isActive: Value(isActive),
  );
}

extension SettingsRowX on SettingsRow {
  AppSettings toEntity() => AppSettings(
    currencyCode: currencyCode,
    bufferPercent: bufferPercent,
    startingBalanceMinor: startingBalanceMinor,
    badMonthMode: badMonthMode,
    onboardingComplete: onboardingComplete,
    themeMode: themeMode,
    remindersEnabled: remindersEnabled,
    reminderDaysBefore: reminderDaysBefore,
  );
}

extension AppSettingsX on AppSettings {
  SettingsCompanion toCompanion() => SettingsCompanion(
    id: const Value(1),
    currencyCode: Value(currencyCode),
    bufferPercent: Value(bufferPercent),
    startingBalanceMinor: Value(startingBalanceMinor),
    badMonthMode: Value(badMonthMode),
    onboardingComplete: Value(onboardingComplete),
    themeMode: Value(themeMode),
    remindersEnabled: Value(remindersEnabled),
    reminderDaysBefore: Value(reminderDaysBefore),
  );
}
