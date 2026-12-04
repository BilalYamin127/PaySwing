import '../entities/income_source.dart';
import '../entities/transaction_entry.dart';

abstract interface class IncomeSourceRepository {
  Stream<List<IncomeSource>> watchAll({bool activeOnly = false});
  Future<List<IncomeSource>> getAll();
  Future<int> add(IncomeSource source);
  Future<void> update(IncomeSource source);

  /// Deletes the source. Past transactions keep their amount but lose the link.
  Future<void> delete(int id);

  /// Saves an income [payment] from [source] and, in the same step, stores
  /// [nextExpectedDate] as the source's next expected date.
  Future<int> recordPayment(
    TransactionEntry payment, {
    required IncomeSource source,
    required DateTime? nextExpectedDate,
  });
}
