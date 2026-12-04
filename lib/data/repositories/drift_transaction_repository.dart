import '../../domain/entities/totals.dart';
import '../../domain/entities/transaction_entry.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../database/daos/transactions_dao.dart';
import '../models/mappers.dart';
import 'storage_guard.dart';
import 'validators.dart';

class DriftTransactionRepository implements TransactionRepository {
  DriftTransactionRepository(this._dao);

  final TransactionsDao _dao;

  @override
  Stream<List<TransactionEntry>> watchInRange(
    DateTime start,
    DateTime endExclusive,
  ) => _dao
      .watchInRange(start, endExclusive)
      .map((rows) => rows.map((r) => r.toEntity()).toList())
      .guarded();

  @override
  Stream<List<TransactionEntry>> watchRecent({int limit = 20}) => _dao
      .watchRecent(limit)
      .map((rows) => rows.map((r) => r.toEntity()).toList())
      .guarded();

  @override
  Stream<int> watchNetTotal() => _dao.watchNetTotal().guarded();

  @override
  Stream<List<MonthTotal>> watchMonthlyTotals(
    DateTime start,
    DateTime endExclusive,
  ) => _dao
      .watchMonthlyTotals(start, endExclusive)
      .map(
        (rows) => [
          for (final r in rows)
            MonthTotal(
              year: r.year,
              month: r.month,
              type: r.type,
              totalMinor: r.total,
            ),
        ],
      )
      .guarded();

  @override
  Stream<List<CategoryTotal>> watchExpensesByCategory(
    DateTime start,
    DateTime endExclusive,
  ) => _dao
      .watchExpensesByCategory(start, endExclusive)
      .map(
        (rows) => [
          for (final r in rows)
            CategoryTotal(
              categoryId: r.categoryId,
              totalMinor: r.total,
              count: r.count,
            ),
        ],
      )
      .guarded();

  @override
  Future<List<TransactionEntry>> getAll() => guardStorage(
    () async => (await _dao.getAll()).map((r) => r.toEntity()).toList(),
  );

  @override
  Future<TransactionEntry?> getById(int id) =>
      guardStorage(() async => (await _dao.getById(id))?.toEntity());

  @override
  Future<int> add(TransactionEntry entry) => guardStorage(
    () => _dao.insertOne(_validated(entry).copyWith(id: null).toCompanion()),
  );

  @override
  Future<void> update(TransactionEntry entry) => guardStorage(() async {
    Validators.requireId(entry.id);
    await _dao.updateOne(_validated(entry).toCompanion());
  });

  @override
  Future<void> delete(int id) => guardStorage(() => _dao.deleteById(id));

  TransactionEntry _validated(TransactionEntry e) {
    Validators.positiveAmount(e.amountMinor);
    return e.copyWith(note: Validators.note(e.note));
  }
}
