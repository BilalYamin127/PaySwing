import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/income_sources_table.dart';

part 'income_sources_dao.g.dart';

@DriftAccessor(tables: [IncomeSources])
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
}
