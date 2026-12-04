import '../entities/income_source.dart';

abstract interface class IncomeSourceRepository {
  Stream<List<IncomeSource>> watchAll({bool activeOnly = false});
  Future<List<IncomeSource>> getAll();
  Future<int> add(IncomeSource source);
  Future<void> update(IncomeSource source);

  /// Deletes the source. Past transactions keep their amount but lose the link.
  Future<void> delete(int id);
}
