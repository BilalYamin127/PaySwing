import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/clock.dart';
import '../../core/utils/date_utils.dart';
import '../entities/app_settings.dart';
import '../entities/category.dart';
import '../entities/enums.dart';
import '../entities/income_source.dart';
import '../entities/recurring_item.dart';
import '../entities/totals.dart';
import '../entities/transaction_entry.dart';
import '../repositories/repository_providers.dart';

part 'app_data_providers.g.dart';

// Shared, live views of stored data. Several ViewModels combine these, so
// they are kept alive and subscribed once.

@Riverpod(keepAlive: true)
Stream<AppSettings> settingsStream(Ref ref) =>
    ref.watch(settingsRepositoryProvider).watch();

/// All categories, archived included (history still needs their names).
@Riverpod(keepAlive: true)
Stream<List<Category>> categoriesStream(Ref ref) =>
    ref.watch(categoryRepositoryProvider).watchAll(includeArchived: true);

@Riverpod(keepAlive: true)
Stream<List<RecurringItem>> billsStream(Ref ref) =>
    ref.watch(recurringItemRepositoryProvider).watchAll();

@Riverpod(keepAlive: true)
Stream<List<IncomeSource>> incomeSourcesStream(Ref ref) =>
    ref.watch(incomeSourceRepositoryProvider).watchAll();

/// Income minus expenses over all time (without the starting balance).
@Riverpod(keepAlive: true)
Stream<int> netTotalStream(Ref ref) =>
    ref.watch(transactionRepositoryProvider).watchNetTotal();

/// Income of each of the last complete months, oldest first.
@Riverpod(keepAlive: true)
Stream<List<int>> recentMonthlyIncome(Ref ref) {
  final now = ref.watch(clockProvider)();
  const n = AppConstants.bufferLookbackMonths;
  final thisMonth = DateUtilsX.startOfMonth(now);
  final from = DateUtilsX.addMonths(thisMonth, -n);
  return ref
      .watch(transactionRepositoryProvider)
      .watchMonthlyTotals(from, thisMonth)
      .map((totals) {
        return [
          for (var i = 0; i < n; i++)
            () {
              final m = DateUtilsX.addMonths(from, i);
              return totals
                  .where(
                    (t) =>
                        t.type == TransactionType.income &&
                        t.year == m.year &&
                        t.month == m.month,
                  )
                  .fold(0, (s, t) => s + t.totalMinor);
            }(),
        ];
      });
}

/// Transactions with `start <= date < end`, newest first.
@riverpod
Stream<List<TransactionEntry>> transactionsInRange(
  Ref ref,
  DateTime start,
  DateTime end,
) => ref.watch(transactionRepositoryProvider).watchInRange(start, end);

@riverpod
Stream<List<TransactionEntry>> recentTransactions(Ref ref, int limit) =>
    ref.watch(transactionRepositoryProvider).watchRecent(limit: limit);

@riverpod
Stream<List<MonthTotal>> monthlyTotalsInRange(
  Ref ref,
  DateTime start,
  DateTime end,
) => ref.watch(transactionRepositoryProvider).watchMonthlyTotals(start, end);

@riverpod
Stream<List<CategoryTotal>> expensesByCategoryInRange(
  Ref ref,
  DateTime start,
  DateTime end,
) => ref
    .watch(transactionRepositoryProvider)
    .watchExpensesByCategory(start, end);

/// Lookup helper used by several screens.
extension CategoryLookup on List<Category> {
  Map<int, Category> byId() => {for (final c in this) c.id!: c};
}
