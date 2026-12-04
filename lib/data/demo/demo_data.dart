import 'dart:math';

import '../../core/constants/app_constants.dart';
import '../../core/utils/date_utils.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/entities/backup_snapshot.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/enums.dart';
import '../../domain/entities/income_source.dart';
import '../../domain/entities/recurring_item.dart';
import '../../domain/entities/transaction_entry.dart';
import '../../domain/services/bill_schedule.dart';
import '../../domain/services/income_schedule.dart';
import '../database/seed_data.dart';

/// Builds four months of believable data for a freelance designer who also
/// drives for a delivery app and sells prints online. Deterministic for a
/// given [now], so screenshots are reproducible. Debug builds only.
BackupSnapshot buildDemoSnapshot(DateTime now) {
  final today = DateUtilsX.dateOnly(now);
  final rng = Random(7);
  final start = DateUtilsX.startOfMonth(DateUtilsX.addMonths(today, -4));

  final categories = [
    for (final (i, c) in defaultCategories.indexed)
      Category(
        id: i + 1,
        name: c.name,
        iconKey: c.iconKey,
        colorValue: c.colorValue,
        isEssential: c.essential,
        sortOrder: i,
      ),
  ];
  int cat(String name) => categories.firstWhere((c) => c.name == name).id!;

  // Income sources; next dates are worked out from today.
  DateTime nextWeekday(int weekday) => DateUtilsX.addDays(
    today,
    (weekday - today.weekday) % 7 == 0 ? 7 : (weekday - today.weekday) % 7,
  );
  const clientDay = 28;
  final nextClient = DateUtilsX.clampedDate(
    today.year,
    today.day < clientDay ? today.month : today.month + 1,
    clientDay,
  );
  final sources = [
    IncomeSource(
      id: 1,
      name: 'Design clients',
      expectedAmountMinor: 210000,
      frequency: IncomeFrequency.monthly,
      nextExpectedDate: nextClient,
    ),
    IncomeSource(
      id: 2,
      name: 'Delivery driving',
      expectedAmountMinor: 28000,
      frequency: IncomeFrequency.weekly,
      nextExpectedDate: nextWeekday(DateTime.friday),
    ),
    IncomeSource(
      id: 3,
      name: 'Print shop sales',
      expectedAmountMinor: 35000,
      frequency: IncomeFrequency.irregular,
      nextExpectedDate: DateUtilsX.addDays(today, 12),
    ),
  ];

  var bills = <RecurringItem>[
    RecurringItem(
      id: 1,
      name: 'Rent',
      amountMinor: 115000,
      frequency: BillFrequency.monthly,
      dueDay: 1,
      categoryId: cat('Rent & home'),
    ),
    RecurringItem(
      id: 2,
      name: 'Car insurance',
      amountMinor: 11800,
      frequency: BillFrequency.monthly,
      dueDay: 5,
      categoryId: cat('Transport'),
    ),
    RecurringItem(
      id: 3,
      name: 'Phone',
      amountMinor: 4500,
      frequency: BillFrequency.monthly,
      dueDay: 12,
      categoryId: cat('Utilities'),
    ),
    RecurringItem(
      id: 4,
      name: 'Internet',
      amountMinor: 6000,
      frequency: BillFrequency.monthly,
      dueDay: 18,
      categoryId: cat('Utilities'),
    ),
    RecurringItem(
      id: 5,
      name: 'Electricity',
      amountMinor: 8200,
      frequency: BillFrequency.monthly,
      dueDay: 22,
      categoryId: cat('Utilities'),
    ),
    RecurringItem(
      id: 6,
      name: 'Design software',
      amountMinor: 5499,
      frequency: BillFrequency.monthly,
      dueDay: 20,
      categoryId: cat('Work supplies'),
    ),
    RecurringItem(
      id: 7,
      name: 'Streaming',
      amountMinor: 1599,
      frequency: BillFrequency.monthly,
      dueDay: 9,
      categoryId: cat('Subscriptions'),
      isEssential: false,
    ),
    RecurringItem(
      id: 8,
      name: 'Gym',
      amountMinor: 3500,
      frequency: BillFrequency.monthly,
      dueDay: 15,
      categoryId: cat('Fun'),
      isEssential: false,
    ),
    RecurringItem(
      id: 9,
      name: 'Domain renewal',
      amountMinor: 2400,
      frequency: BillFrequency.yearly,
      dueDay: 3,
      dueMonth: DateUtilsX.addMonths(today, 2).month,
      categoryId: cat('Work supplies'),
    ),
  ];

  final tx = <TransactionEntry>[];
  void add(
    TransactionType type,
    int amount,
    DateTime date, {
    int? categoryId,
    int? sourceId,
    int? billId,
    String? note,
  }) {
    tx.add(
      TransactionEntry(
        id: tx.length + 1,
        type: type,
        amountMinor: amount,
        categoryId: categoryId,
        sourceId: sourceId,
        recurringItemId: billId,
        note: note,
        date: date.add(
          Duration(hours: 9 + rng.nextInt(10), minutes: rng.nextInt(60)),
        ),
      ),
    );
  }

  // Past income: monthly client payments that swing a lot, weekly driving,
  // and occasional print sales.
  const clientSwing = [265000, 148000, 312000, 0];
  for (var m = 0; m < 4; m++) {
    final pay = DateUtilsX.clampedDate(start.year, start.month + m, clientDay);
    if (pay.isBefore(today) && clientSwing[m] > 0) {
      add(
        TransactionType.income,
        clientSwing[m],
        pay,
        sourceId: 1,
        note: 'Client invoices',
      );
    }
  }
  for (var d = start; d.isBefore(today); d = DateUtilsX.addDays(d, 1)) {
    if (d.weekday == DateTime.friday) {
      add(TransactionType.income, 19000 + rng.nextInt(16000), d, sourceId: 2);
    }
    if (rng.nextInt(19) == 0) {
      add(
        TransactionType.income,
        6000 + rng.nextInt(30000),
        d,
        sourceId: 3,
        note: 'Print order',
      );
    }
  }

  // Bills paid on their due dates up to today.
  bills = [
    for (final b in bills)
      () {
        DateTime? lastPaid;
        for (final due in BillSchedule.occurrences(b, start, today)) {
          add(
            TransactionType.expense,
            b.amountMinor,
            due,
            categoryId: b.categoryId,
            billId: b.id,
            note: b.name,
          );
          lastPaid = due;
        }
        return b.copyWith(lastPaidDueDate: lastPaid);
      }(),
  ];

  // Everyday spending.
  final daily = <(String, int, int, int, List<String>)>[
    // category, chance 1-in-n per day, min, extra, notes
    ('Groceries', 3, 1800, 5200, ['Weekly shop', 'Market', 'Corner store']),
    ('Transport', 3, 900, 3800, ['Fuel', 'Bus pass top-up', 'Parking']),
    ('Eating out', 4, 700, 2600, ['Lunch with client', 'Coffee', 'Takeaway']),
    ('Shopping', 11, 1500, 6000, ['Clothes', 'Household bits']),
    ('Fun', 12, 1200, 4000, ['Cinema', 'Concert tickets']),
    ('Health', 25, 1000, 4000, ['Pharmacy']),
    ('Work supplies', 18, 800, 5000, ['Printer ink', 'Stock photos']),
    ('Other', 20, 500, 2500, ['Gift', 'Laundry']),
  ];
  for (var d = start; !d.isAfter(today); d = DateUtilsX.addDays(d, 1)) {
    for (final (name, chance, min, extra, notes) in daily) {
      if (rng.nextInt(chance) == 0) {
        add(
          TransactionType.expense,
          min + rng.nextInt(extra),
          d,
          categoryId: cat(name),
          note: notes[rng.nextInt(notes.length)],
        );
      }
    }
  }

  // Keep sources' next dates consistent with the payments above.
  final fixedSources = [
    for (final s in sources)
      s.frequency == IncomeFrequency.irregular
          ? s
          : s.copyWith(
              nextExpectedDate:
                  IncomeSchedule.occurrences(
                    s,
                    today,
                    DateUtilsX.addMonths(today, 2),
                  ).firstOrNull ??
                  s.nextExpectedDate,
            ),
  ];

  return BackupSnapshot(
    formatVersion: AppConstants.exportFormatVersion,
    exportedAt: now,
    settings: const AppSettings(
      startingBalanceMinor: 120000,
      bufferPercent: 20,
      onboardingComplete: true,
    ),
    categories: categories,
    incomeSources: fixedSources,
    recurringItems: bills,
    transactions: tx..sort((a, b) => a.date.compareTo(b.date)),
  );
}
