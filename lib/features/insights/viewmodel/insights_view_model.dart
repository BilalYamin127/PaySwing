import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/utils/clock.dart';
import '../../../core/utils/date_utils.dart';
import '../../../domain/entities/enums.dart';
import '../../../domain/entities/totals.dart';
import '../../../domain/providers/app_data_providers.dart';
import '../model/insights_models.dart';

part 'insights_view_model.freezed.dart';
part 'insights_view_model.g.dart';

@freezed
abstract class InsightsState with _$InsightsState {
  const factory InsightsState({
    /// First day of the month shown.
    required DateTime month,
    required bool isCurrentMonth,
    required int incomeMinor,
    required int expenseMinor,
    required int previousIncomeMinor,
    required int previousExpenseMinor,

    /// Largest spending first.
    required List<CategoryComparison> categories,

    /// Spending in non-essential categories this month: what Bad month
    /// mode suggests trimming.
    required int nonEssentialMinor,
    required String currencyCode,
  }) = _InsightsState;

  const InsightsState._();

  int get netMinor => incomeMinor - expenseMinor;
  bool get hasData =>
      incomeMinor > 0 ||
      expenseMinor > 0 ||
      previousIncomeMinor > 0 ||
      previousExpenseMinor > 0;
}

/// The month Insights shows. Starts at the current month.
@riverpod
class InsightsMonth extends _$InsightsMonth {
  @override
  DateTime build() => DateUtilsX.startOfMonth(ref.read(clockProvider)());

  void previous() => state = DateUtilsX.addMonths(state, -1);

  void next() {
    final current = DateUtilsX.startOfMonth(ref.read(clockProvider)());
    final next = DateUtilsX.addMonths(state, 1);
    if (!next.isAfter(current)) state = next;
  }
}

@riverpod
class InsightsViewModel extends _$InsightsViewModel {
  @override
  Future<InsightsState> build() async {
    final month = ref.watch(insightsMonthProvider);
    final now = ref.watch(clockProvider)();
    final prev = DateUtilsX.addMonths(month, -1);
    final end = DateUtilsX.addMonths(month, 1);

    final totalsF = ref.watch(monthlyTotalsInRangeProvider(prev, end).future);
    final thisF = ref.watch(
      expensesByCategoryInRangeProvider(month, end).future,
    );
    final lastF = ref.watch(
      expensesByCategoryInRangeProvider(prev, month).future,
    );
    final categoriesF = ref.watch(categoriesStreamProvider.future);
    final settingsF = ref.watch(settingsStreamProvider.future);

    final totals = await totalsF;
    int total(DateTime m, TransactionType type) => totals
        .where((t) => t.year == m.year && t.month == m.month && t.type == type)
        .fold(0, (s, t) => s + t.totalMinor);

    final categories = (await categoriesF).byId();
    final thisMonth = {for (final c in await thisF) c.categoryId: c};
    final lastMonth = {for (final c in await lastF) c.categoryId: c};
    int amount(Map<int?, CategoryTotal> m, int? id) => m[id]?.totalMinor ?? 0;

    final comparisons =
        [
          for (final id in {...thisMonth.keys, ...lastMonth.keys})
            CategoryComparison(
              category: id == null ? null : categories[id],
              thisMonthMinor: amount(thisMonth, id),
              lastMonthMinor: amount(lastMonth, id),
            ),
        ]..sort((a, b) {
          final byThis = b.thisMonthMinor.compareTo(a.thisMonthMinor);
          return byThis != 0
              ? byThis
              : b.lastMonthMinor.compareTo(a.lastMonthMinor);
        });

    return InsightsState(
      month: month,
      isCurrentMonth: month == DateUtilsX.startOfMonth(now),
      incomeMinor: total(month, TransactionType.income),
      expenseMinor: total(month, TransactionType.expense),
      previousIncomeMinor: total(prev, TransactionType.income),
      previousExpenseMinor: total(prev, TransactionType.expense),
      categories: comparisons,
      nonEssentialMinor: comparisons
          .where((c) => !(c.category?.isEssential ?? false))
          .fold(0, (s, c) => s + c.thisMonthMinor),
      currencyCode: (await settingsF).currencyCode,
    );
  }

  void previousMonth() => ref.read(insightsMonthProvider.notifier).previous();
  void nextMonth() => ref.read(insightsMonthProvider.notifier).next();
}
