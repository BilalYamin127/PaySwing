import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/core/errors/app_failure.dart';
import 'package:payswing/data/database/app_database.dart';
import 'package:payswing/data/database/daos/income_sources_dao.dart';
import 'package:payswing/data/database/daos/transactions_dao.dart';
import 'package:payswing/data/repositories/drift_income_source_repository.dart';
import 'package:payswing/data/repositories/drift_transaction_repository.dart';
import 'package:payswing/domain/entities/enums.dart';
import 'package:payswing/domain/entities/income_source.dart';
import 'package:payswing/domain/entities/transaction_entry.dart';

import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late DriftIncomeSourceRepository repo;

  setUp(() {
    db = newTestDatabase();
    repo = DriftIncomeSourceRepository(IncomeSourcesDao(db));
  });
  tearDown(() => db.close());

  const design = IncomeSource(
    name: 'Design clients',
    expectedAmountMinor: 150000,
    frequency: IncomeFrequency.monthly,
  );

  test('add and update a source', () async {
    final id = await repo.add(
      design.copyWith(nextExpectedDate: DateTime(2026, 6, 1)),
    );
    final saved = (await repo.getAll()).single;
    expect(saved.id, id);
    expect(saved.nextExpectedDate, DateTime(2026, 6, 1));

    await repo.update(saved.copyWith(isActive: false));
    expect(await repo.watchAll(activeOnly: true).first, isEmpty);
    expect(await repo.watchAll().first, hasLength(1));
  });

  test('validates name and amount', () async {
    expect(
      () => repo.add(design.copyWith(name: '')),
      throwsA(isA<ValidationFailure>()),
    );
    expect(
      () => repo.add(design.copyWith(expectedAmountMinor: -1)),
      throwsA(isA<ValidationFailure>()),
    );
  });

  test('deleting a source keeps its transactions', () async {
    final id = await repo.add(design);
    final txRepo = DriftTransactionRepository(TransactionsDao(db));
    await txRepo.add(
      TransactionEntry(
        type: TransactionType.income,
        amountMinor: 5000,
        sourceId: id,
        date: DateTime(2026, 5, 1),
      ),
    );
    await repo.delete(id);
    final tx = (await txRepo.getAll()).single;
    expect(tx.sourceId, isNull);
    expect(tx.amountMinor, 5000);
  });
}
