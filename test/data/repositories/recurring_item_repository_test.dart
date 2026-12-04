import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/core/errors/app_failure.dart';
import 'package:payswing/data/database/app_database.dart';
import 'package:payswing/data/database/daos/recurring_items_dao.dart';
import 'package:payswing/data/database/daos/transactions_dao.dart';
import 'package:payswing/data/repositories/drift_recurring_item_repository.dart';
import 'package:payswing/data/repositories/drift_transaction_repository.dart';
import 'package:payswing/domain/entities/enums.dart';
import 'package:payswing/domain/entities/recurring_item.dart';

import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late DriftRecurringItemRepository repo;

  setUp(() {
    db = newTestDatabase();
    repo = DriftRecurringItemRepository(RecurringItemsDao(db));
  });
  tearDown(() => db.close());

  const rent = RecurringItem(
    name: 'Rent',
    amountMinor: 80000,
    frequency: BillFrequency.monthly,
    dueDay: 1,
  );

  test('add, getById, update, delete', () async {
    final id = await repo.add(rent);
    expect((await repo.getById(id))?.name, 'Rent');
    await repo.update((await repo.getById(id))!.copyWith(amountMinor: 85000));
    expect((await repo.getById(id))?.amountMinor, 85000);
    await repo.delete(id);
    expect(await repo.getById(id), isNull);
  });

  test('validates due day per frequency', () async {
    expect(
      () => repo.add(rent.copyWith(frequency: BillFrequency.weekly, dueDay: 8)),
      throwsA(isA<ValidationFailure>()),
    );
    expect(
      () => repo.add(rent.copyWith(frequency: BillFrequency.yearly, dueDay: 5)),
      throwsA(isA<ValidationFailure>()),
    );
    expect(
      repo.add(
        rent.copyWith(frequency: BillFrequency.yearly, dueDay: 5, dueMonth: 3),
      ),
      completes,
    );
  });

  test('dueMonth is cleared for non-yearly bills', () async {
    final id = await repo.add(rent.copyWith(dueMonth: 4));
    expect((await repo.getById(id))?.dueMonth, isNull);
  });

  test('markPaid records an expense and advances last paid date', () async {
    final id = await repo.add(rent);
    final item = (await repo.getById(id))!;
    await repo.markPaid(
      item,
      dueDate: DateTime(2026, 6, 1, 15),
      paidOn: DateTime(2026, 5, 30),
    );

    final updated = (await repo.getById(id))!;
    expect(updated.lastPaidDueDate, DateTime(2026, 6, 1));

    final tx = (await DriftTransactionRepository(
      TransactionsDao(db),
    ).getAll()).single;
    expect(tx.type, TransactionType.expense);
    expect(tx.amountMinor, 80000);
    expect(tx.recurringItemId, id);
    expect(tx.date, DateTime(2026, 5, 30));
  });

  test('markPaid accepts a different actual amount', () async {
    final id = await repo.add(rent);
    await repo.markPaid(
      (await repo.getById(id))!,
      dueDate: DateTime(2026, 6, 1),
      paidOn: DateTime(2026, 6, 1),
      amountMinor: 79000,
    );
    final tx = (await DriftTransactionRepository(
      TransactionsDao(db),
    ).getAll()).single;
    expect(tx.amountMinor, 79000);
  });
}
