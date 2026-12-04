import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/domain/entities/enums.dart';
import 'package:payswing/domain/entities/transaction_entry.dart';
import 'package:payswing/domain/repositories/repository_providers.dart';
import 'package:payswing/features/insights/viewmodel/insights_view_model.dart';

import '../helpers/test_container.dart';

void main() {
  late TestApp app;
  setUp(() => app = createTestApp());

  Future<InsightsState> insights() async {
    app.listen(insightsViewModelProvider);
    await settle();
    return app.read(insightsViewModelProvider.future);
  }

  Future<void> add(
    TransactionType type,
    int amount,
    DateTime date, {
    int? categoryId,
  }) => app
      .read(transactionRepositoryProvider)
      .add(
        TransactionEntry(
          type: type,
          amountMinor: amount,
          date: date,
          categoryId: categoryId,
        ),
      );

  test('no data', () async {
    final s = await insights();
    expect(s.hasData, isFalse);
    expect(s.isCurrentMonth, isTrue);
    expect(s.month, DateTime(2026, 5));
  });

  test('compares this month with last month by category', () async {
    // Category 1 = Groceries (essential), 7 = Eating out (non-essential).
    await add(TransactionType.income, 300000, DateTime(2026, 5, 2));
    await add(TransactionType.income, 250000, DateTime(2026, 4, 2));
    await add(
      TransactionType.expense,
      4000,
      DateTime(2026, 5, 3),
      categoryId: 1,
    );
    await add(
      TransactionType.expense,
      6000,
      DateTime(2026, 5, 4),
      categoryId: 7,
    );
    await add(
      TransactionType.expense,
      5000,
      DateTime(2026, 4, 4),
      categoryId: 1,
    );
    await add(TransactionType.expense, 700, DateTime(2026, 4, 9));

    final s = await insights();
    expect(s.incomeMinor, 300000);
    expect(s.expenseMinor, 10000);
    expect(s.previousIncomeMinor, 250000);
    expect(s.previousExpenseMinor, 5700);
    expect(s.netMinor, 290000);
    expect(
      s.categories.map(
        (c) => (c.category?.id, c.thisMonthMinor, c.lastMonthMinor),
      ),
      [(7, 6000, 0), (1, 4000, 5000), (null, 0, 700)],
    );
    expect(s.categories[1].changeMinor, -1000);
    // Eating out plus uncategorised count as non-essential.
    expect(s.nonEssentialMinor, 6000);
  });

  test('month navigation stops at the current month', () async {
    await insights();
    final vm = app.read(insightsViewModelProvider.notifier);
    vm.nextMonth();
    expect((await insights()).month, DateTime(2026, 5));
    vm.previousMonth();
    final april = await insights();
    expect(april.month, DateTime(2026, 4));
    expect(april.isCurrentMonth, isFalse);
    vm.nextMonth();
    expect((await insights()).month, DateTime(2026, 5));
  });
}
