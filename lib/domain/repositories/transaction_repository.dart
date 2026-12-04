import '../entities/totals.dart';
import '../entities/transaction_entry.dart';

abstract interface class TransactionRepository {
  /// Transactions with `start <= date < endExclusive`, newest first.
  Stream<List<TransactionEntry>> watchInRange(
    DateTime start,
    DateTime endExclusive,
  );

  /// The most recent transactions, newest first.
  Stream<List<TransactionEntry>> watchRecent({int limit = 20});

  /// Total income minus total expenses over all time.
  Stream<int> watchNetTotal();

  /// Income and expense totals per calendar month in the range.
  Stream<List<MonthTotal>> watchMonthlyTotals(
    DateTime start,
    DateTime endExclusive,
  );

  /// Expense totals per category in the range, largest first.
  Stream<List<CategoryTotal>> watchExpensesByCategory(
    DateTime start,
    DateTime endExclusive,
  );

  Future<List<TransactionEntry>> getAll();
  Future<TransactionEntry?> getById(int id);

  /// Saves a new transaction and returns its id.
  Future<int> add(TransactionEntry entry);
  Future<void> update(TransactionEntry entry);
  Future<void> delete(int id);
}
