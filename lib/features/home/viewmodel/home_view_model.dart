import 'dart:math' as math;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/utils/action_result.dart';
import '../../../core/utils/clock.dart';
import '../../../core/utils/date_utils.dart';
import '../../../domain/entities/app_settings.dart';
import '../../../domain/entities/category.dart';
import '../../../domain/entities/income_source.dart';
import '../../../domain/entities/transaction_entry.dart';
import '../../../domain/providers/app_data_providers.dart';
import '../../../domain/repositories/repository_providers.dart';
import '../../../domain/services/bill_schedule.dart';
import '../../../domain/services/safe_to_spend.dart';

part 'home_view_model.freezed.dart';
part 'home_view_model.g.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    required DateTime now,
    required SafeToSpendResult summary,

    /// What is safe to spend over the whole of today.
    required int dailyAllowanceMinor,

    /// Everyday spending recorded today (bill payments excluded).
    required int spentTodayMinor,
    required AppSettings settings,
    required List<TransactionEntry> recent,
    required Map<int, Category> categories,
    required Map<int, IncomeSource> sources,
    required bool isNewUser,
  }) = _HomeState;

  const HomeState._();

  /// The big number: what is still safe to spend today.
  int get leftTodayMinor => math.max(0, dailyAllowanceMinor - spentTodayMinor);
  int get overspentTodayMinor =>
      math.max(0, spentTodayMinor - dailyAllowanceMinor);
}

@riverpod
class HomeViewModel extends _$HomeViewModel {
  static const recentLimit = 8;

  @override
  Future<HomeState> build() async {
    final now = ref.watch(clockProvider)();
    final today = DateUtilsX.dateOnly(now);
    final tomorrow = DateUtilsX.addDays(today, 1);

    // Subscribe to everything first, then await, so all are watched.
    final settingsF = ref.watch(settingsStreamProvider.future);
    final netF = ref.watch(netTotalStreamProvider.future);
    final billsF = ref.watch(billsStreamProvider.future);
    final sourcesF = ref.watch(incomeSourcesStreamProvider.future);
    final incomeF = ref.watch(recentMonthlyIncomeProvider.future);
    final categoriesF = ref.watch(categoriesStreamProvider.future);
    final recentF = ref.watch(recentTransactionsProvider(recentLimit).future);
    final todayF = ref.watch(
      transactionsInRangeProvider(today, tomorrow).future,
    );

    final settings = await settingsF;
    final net = await netF;
    final bills = await billsF;
    final sources = await sourcesF;
    final recentIncome = await incomeF;
    final categories = await categoriesF;
    final recent = await recentF;
    final todays = await todayF;

    // Today's allowance is based on the balance at the start of the day, so
    // it stays fixed while the user spends; "left today" goes down instead.
    final spentToday = todays
        .where((t) => !t.isIncome && t.recurringItemId == null)
        .fold(0, (s, t) => s + t.amountMinor);
    final balance = settings.startingBalanceMinor + net;

    final summary = SafeToSpendCalculator.calculate(
      now: now,
      balanceMinor: balance + spentToday,
      bills: bills,
      sources: sources,
      recentMonthlyIncomeMinor: recentIncome,
      bufferPercent: settings.bufferPercent,
      badMonthMode: settings.badMonthMode,
    );

    return HomeState(
      now: now,
      summary: summary,
      dailyAllowanceMinor: summary.safeToSpendTodayMinor,
      spentTodayMinor: spentToday,
      settings: settings,
      recent: recent,
      categories: categories.byId(),
      sources: {for (final s in sources) s.id!: s},
      isNewUser:
          sources.isEmpty &&
          bills.isEmpty &&
          recent.isEmpty &&
          settings.startingBalanceMinor == 0,
    );
  }

  Future<String?> setBadMonthMode(bool on) => runAction(() async {
    final repo = ref.read(settingsRepositoryProvider);
    await repo.save((await repo.get()).copyWith(badMonthMode: on));
  });

  Future<String?> markBillPaid(BillOccurrence bill) => runAction(
    () => ref
        .read(recurringItemRepositoryProvider)
        .markPaid(
          bill.item,
          dueDate: bill.dueDate,
          paidOn: ref.read(clockProvider)(),
        ),
  );

  /// Deletes [entry]. If it paid a bill, that bill occurrence becomes
  /// unpaid again so it is counted in the daily number.
  Future<String?> deleteTransaction(TransactionEntry entry) =>
      runAction(() async {
        await ref.read(transactionRepositoryProvider).delete(entry.id!);
        final billId = entry.recurringItemId;
        if (billId == null) return;
        final bills = ref.read(recurringItemRepositoryProvider);
        final bill = await bills.getById(billId);
        final lastPaid = bill?.lastPaidDueDate;
        if (bill == null || lastPaid == null) return;
        final earlier = BillSchedule.occurrences(
          bill,
          DateUtilsX.addMonths(lastPaid, -13),
          lastPaid,
        );
        await bills.update(
          bill.copyWith(lastPaidDueDate: earlier.isEmpty ? null : earlier.last),
        );
      });

  /// Puts back a transaction removed with [deleteTransaction] (undo).
  Future<String?> restoreTransaction(TransactionEntry entry) =>
      runAction(() => ref.read(transactionRepositoryProvider).add(entry));
}
