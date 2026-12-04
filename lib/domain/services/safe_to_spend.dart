import 'dart:math' as math;

import '../../core/constants/app_constants.dart';
import '../../core/utils/date_utils.dart';
import '../entities/income_source.dart';
import '../entities/recurring_item.dart';
import 'bill_schedule.dart';
import 'income_schedule.dart';

/// Everything Home needs to show and explain the daily number.
class SafeToSpendResult {
  const SafeToSpendResult({
    required this.safeToSpendTodayMinor,
    required this.balanceMinor,
    required this.billsDueMinor,
    required this.expectedIncomeMinor,
    required this.bufferTargetMinor,
    required this.daysInPlan,
    required this.planEndDate,
    required this.nextIncomeDate,
    required this.nextIncomeKnown,
    required this.billsDue,
    required this.trimmedBills,
  });

  /// Never below zero.
  final int safeToSpendTodayMinor;
  final int balanceMinor;

  /// Unpaid bills due before [planEndDate].
  final int billsDueMinor;

  /// Income expected before [planEndDate] (zero when the plan ends at the
  /// next income, as in the basic formula).
  final int expectedIncomeMinor;
  final int bufferTargetMinor;

  /// Days from today to [planEndDate], at least 1.
  final int daysInPlan;

  /// The payday the daily number is planned up to. Usually the next income;
  /// a later payday when a big bill before it would otherwise be missed.
  final DateTime planEndDate;
  final DateTime nextIncomeDate;

  /// False when no income source has a date and a 30 day period is used.
  final bool nextIncomeKnown;

  /// Bills counted, oldest first.
  final List<BillOccurrence> billsDue;

  /// Non-essential bills left out because Bad month mode is on.
  final List<BillOccurrence> trimmedBills;

  bool get plannedBeyondNextIncome => planEndDate.isAfter(nextIncomeDate);

  int get trimmedMinor =>
      trimmedBills.fold(0, (s, b) => s + b.item.amountMinor);

  /// Money left after bills and buffer for the whole plan (may be < 0).
  int get spendableMinor =>
      balanceMinor + expectedIncomeMinor - billsDueMinor - bufferTargetMinor;

  /// How much more money is needed to cover bills and the full buffer.
  int get shortfallMinor => spendableMinor < 0 ? -spendableMinor : 0;

  /// Part of the buffer covered once bills are paid.
  int get bufferFilledMinor =>
      (balanceMinor + expectedIncomeMinor - billsDueMinor).clamp(
        0,
        bufferTargetMinor,
      );

  /// 0.0 - 1.0. A zero target counts as full.
  double get bufferFilledRatio =>
      bufferTargetMinor == 0 ? 1 : bufferFilledMinor / bufferTargetMinor;
}

/// The core PaySwing formula.
///
/// safe to spend today =
///   (balance - unpaid bills due before next income - buffer target)
///   / days until next income, never below zero.
///
/// Irregular earners often have a small payment coming soon (a weekly
/// payout) and a big bill after it. Planning only to the small payment
/// would make the whole balance look spendable. So the same formula is
/// also run to each later payday in the next [lookaheadDays], adding the
/// income expected before that payday, and the lowest daily amount wins.
/// When the next payday is the tightest, this is exactly the basic formula.
///
/// buffer target = lowest monthly income of the last three complete months
///   x buffer percent. Months without income are skipped; with no history
///   yet, the typical monthly income of the active sources is used.
abstract final class SafeToSpendCalculator {
  static const lookaheadDays = 35;

  static int bufferTarget({
    required List<int> recentMonthlyIncomeMinor,
    required List<IncomeSource> sources,
    required int bufferPercent,
  }) {
    final withIncome = recentMonthlyIncomeMinor.where((v) => v > 0);
    final int base;
    if (withIncome.isNotEmpty) {
      base = withIncome.reduce(math.min);
    } else {
      base = sources
          .where((s) => s.isActive)
          .fold(0, (sum, s) => sum + IncomeSchedule.monthlyEquivalentMinor(s));
    }
    return base * bufferPercent ~/ 100;
  }

  static SafeToSpendResult calculate({
    required DateTime now,
    required int balanceMinor,
    required List<RecurringItem> bills,
    required List<IncomeSource> sources,
    required List<int> recentMonthlyIncomeMinor,
    required int bufferPercent,
    required bool badMonthMode,
  }) {
    final today = DateUtilsX.dateOnly(now);
    final buffer = bufferTarget(
      recentMonthlyIncomeMinor: recentMonthlyIncomeMinor,
      sources: sources,
      bufferPercent: bufferPercent,
    );

    // Paydays strictly after today, with the expected amount on each.
    final tomorrow = DateUtilsX.addDays(today, 1);
    final firstIncome = IncomeSchedule.nextIncomeAfter(sources, today);
    final lookaheadEnd = DateUtilsX.addDays(today, lookaheadDays + 1);
    final paydays = <DateTime, int>{};
    if (firstIncome != null) {
      final end = firstIncome.isBefore(lookaheadEnd)
          ? lookaheadEnd
          : DateUtilsX.addDays(firstIncome, 1);
      for (final s in sources) {
        for (final d in IncomeSchedule.occurrences(s, tomorrow, end)) {
          paydays[d] = (paydays[d] ?? 0) + s.expectedAmountMinor;
        }
      }
    }
    final planDates = paydays.keys.toList()..sort();
    if (planDates.isEmpty) {
      planDates.add(
        DateUtilsX.addDays(today, AppConstants.fallbackDaysUntilIncome),
      );
    }

    SafeToSpendResult? best;
    var incomeBefore = 0;
    for (final end in planDates) {
      final due = <BillOccurrence>[];
      final trimmed = <BillOccurrence>[];
      for (final bill in bills.where((b) => b.isActive)) {
        final occ = BillSchedule.unpaidBefore(bill, today, end);
        (badMonthMode && !bill.isEssential ? trimmed : due).addAll(occ);
      }
      int byDate(BillOccurrence a, BillOccurrence b) =>
          a.dueDate.compareTo(b.dueDate);
      due.sort(byDate);
      trimmed.sort(byDate);

      final billsTotal = due.fold(0, (s, b) => s + b.item.amountMinor);
      final days = math.max(1, DateUtilsX.daysBetween(today, end));
      final spendable = balanceMinor + incomeBefore - billsTotal - buffer;
      final candidate = SafeToSpendResult(
        safeToSpendTodayMinor: spendable <= 0 ? 0 : spendable ~/ days,
        balanceMinor: balanceMinor,
        billsDueMinor: billsTotal,
        expectedIncomeMinor: incomeBefore,
        bufferTargetMinor: buffer,
        daysInPlan: days,
        planEndDate: end,
        nextIncomeDate: planDates.first,
        nextIncomeKnown: firstIncome != null,
        billsDue: due,
        trimmedBills: trimmed,
      );
      if (best == null ||
          candidate.safeToSpendTodayMinor < best.safeToSpendTodayMinor) {
        best = candidate;
      }
      incomeBefore += paydays[end] ?? 0;
    }
    return best!;
  }
}
