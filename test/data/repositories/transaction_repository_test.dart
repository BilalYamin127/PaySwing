import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/core/errors/app_failure.dart';
import 'package:payswing/data/database/app_database.dart';
import 'package:payswing/data/database/daos/transactions_dao.dart';
import 'package:payswing/data/repositories/drift_transaction_repository.dart';
import 'package:payswing/domain/entities/enums.dart';
import 'package:payswing/domain/entities/totals.dart';
import 'package:payswing/domain/entities/transaction_entry.dart';

import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late DriftTransactionRepository repo;

  setUp(() {
    db = newTestDatabase();
    repo = DriftTransactionRepository(TransactionsDao(db));
  });
  tearDown(() => db.close());

  TransactionEntry income(int amount, DateTime date) => TransactionEntry(
    type: TransactionType.income,
    amountMinor: amount,
    date: date,
  );
  TransactionEntry expense(int amount, DateTime date, {int? categoryId}) =>
      TransactionEntry(
        type: TransactionType.expense,
        amountMinor: amount,
        categoryId: categoryId,
        date: date,
      );

  test('add, read back, update and delete', () async {
    final id = await repo.add(
      expense(1250, DateTime(2026, 5, 3)).copyWith(note: '  lunch  '),
    );
    var all = await repo.getAll();
    expect(all.single.id, id);
    expect(all.single.note, 'lunch');

    await repo.update(all.single.copyWith(amountMinor: 900, note: ''));
    all = await repo.getAll();
    expect(all.single.amountMinor, 900);
    expect(all.single.note, isNull);

    await repo.delete(id);
    expect(await repo.getAll(), isEmpty);
  });

  test('rejects zero amounts and updates without id', () async {
    expect(
      () => repo.add(expense(0, DateTime(2026))),
      throwsA(isA<ValidationFailure>()),
    );
    expect(
      () => repo.update(expense(100, DateTime(2026))),
      throwsA(isA<ValidationFailure>()),
    );
  });

  test('net total is income minus expenses', () async {
    expect(await repo.watchNetTotal().first, 0);
    await repo.add(income(100000, DateTime(2026, 5, 1)));
    await repo.add(expense(25000, DateTime(2026, 5, 2)));
    expect(await repo.watchNetTotal().first, 75000);
  });

  test('watchInRange is end-exclusive and newest first', () async {
    await repo.add(expense(1, DateTime(2026, 4, 30)));
    await repo.add(expense(2, DateTime(2026, 5, 1)));
    await repo.add(expense(3, DateTime(2026, 5, 20)));
    await repo.add(expense(4, DateTime(2026, 6, 1)));
    final may = await repo
        .watchInRange(DateTime(2026, 5), DateTime(2026, 6))
        .first;
    expect(may.map((e) => e.amountMinor), [3, 2]);
  });

  test('watchRecent limits results', () async {
    for (var i = 1; i <= 5; i++) {
      await repo.add(expense(i, DateTime(2026, 5, i)));
    }
    final recent = await repo.watchRecent(limit: 2).first;
    expect(recent.map((e) => e.amountMinor), [5, 4]);
  });

  test('monthly totals group by month and type', () async {
    await repo.add(income(1000, DateTime(2026, 4, 10)));
    await repo.add(income(500, DateTime(2026, 4, 28)));
    await repo.add(expense(300, DateTime(2026, 4, 15)));
    await repo.add(income(2000, DateTime(2026, 5, 2)));
    final totals = await repo
        .watchMonthlyTotals(DateTime(2026, 4), DateTime(2026, 6))
        .first;
    expect(
      totals,
      containsAll([
        const MonthTotal(
          year: 2026,
          month: 4,
          type: TransactionType.income,
          totalMinor: 1500,
        ),
        const MonthTotal(
          year: 2026,
          month: 4,
          type: TransactionType.expense,
          totalMinor: 300,
        ),
        const MonthTotal(
          year: 2026,
          month: 5,
          type: TransactionType.income,
          totalMinor: 2000,
        ),
      ]),
    );
    expect(totals, hasLength(3));
  });

  test('expenses by category ignore income and sort by total', () async {
    final cats = await db.select(db.categories).get();
    final a = cats[0].id;
    final b = cats[1].id;
    await repo.add(expense(100, DateTime(2026, 5, 1), categoryId: a));
    await repo.add(expense(700, DateTime(2026, 5, 2), categoryId: b));
    await repo.add(expense(200, DateTime(2026, 5, 3), categoryId: a));
    await repo.add(expense(50, DateTime(2026, 5, 4)));
    await repo.add(income(9999, DateTime(2026, 5, 5)));
    final totals = await repo
        .watchExpensesByCategory(DateTime(2026, 5), DateTime(2026, 6))
        .first;
    expect(totals, [
      CategoryTotal(categoryId: b, totalMinor: 700, count: 1),
      CategoryTotal(categoryId: a, totalMinor: 300, count: 2),
      const CategoryTotal(categoryId: null, totalMinor: 50, count: 1),
    ]);
  });

  test('streams emit again after a change', () async {
    final emissions = repo.watchNetTotal().take(2).toList();
    await Future<void>.delayed(Duration.zero);
    await repo.add(income(10, DateTime(2026)));
    expect(await emissions, [0, 10]);
  });
}
