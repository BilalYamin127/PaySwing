import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/income_sources_table.dart';
import '../tables/transactions_table.dart';

part 'income_sources_dao.g.dart';

@DriftAccessor(tables: [IncomeSources, Transactions])
class IncomeSourcesDao extends DatabaseAccessor<AppDatabase>
    with _$IncomeSourcesDaoMixin {
  IncomeSourcesDao(super.attachedDatabase);

  Stream<List<IncomeSourceRow>> watchAll({required bool activeOnly}) =>
      (select(incomeSources)
            ..where((s) => activeOnly ? s.isActive : const Constant(true))
            ..orderBy([(s) => OrderingTerm.asc(s.name)]))
          .watch();

  Future<List<IncomeSourceRow>> getAll() => select(incomeSources).get();

  Future<int> insertOne(IncomeSourcesCompanion s) =>
      into(incomeSources).insert(s);

  Future<bool> updateOne(IncomeSourcesCompanion s) =>
      update(incomeSources).replace(s);

  Future<int> deleteById(int id) =>
      (delete(incomeSources)..where((s) => s.id.equals(id))).go();

  Future<int> recordPayment({
    required TransactionsCompanion payment,
    required int sourceId,
    required DateTime? nextExpectedDate,
  }) => transaction(() async {
    final id = await into(transactions).insert(payment);
    await (update(incomeSources)..where((s) => s.id.equals(sourceId))).write(
      IncomeSourcesCompanion(nextExpectedDate: Value(nextExpectedDate)),
    );
    return id;
  });
}
