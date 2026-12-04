import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/categories_table.dart';

part 'categories_dao.g.dart';

@DriftAccessor(tables: [Categories])
class CategoriesDao extends DatabaseAccessor<AppDatabase>
    with _$CategoriesDaoMixin {
  CategoriesDao(super.attachedDatabase);

  SimpleSelectStatement<$CategoriesTable, CategoryRow> _ordered({
    required bool includeArchived,
  }) => select(categories)
    ..where((c) => includeArchived ? const Constant(true) : c.isArchived.not())
    ..orderBy([
      (c) => OrderingTerm.asc(c.sortOrder),
      (c) => OrderingTerm.asc(c.name),
    ]);

  Stream<List<CategoryRow>> watchAll({required bool includeArchived}) =>
      _ordered(includeArchived: includeArchived).watch();

  Future<List<CategoryRow>> getAll() => _ordered(includeArchived: true).get();

  Future<int> nextSortOrder() async {
    final max = categories.sortOrder.max();
    final row = await (selectOnly(categories)..addColumns([max])).getSingle();
    return (row.read(max) ?? -1) + 1;
  }

  Future<int> insertOne(CategoriesCompanion c) => into(categories).insert(c);

  Future<bool> updateOne(CategoriesCompanion c) =>
      update(categories).replace(c);

  Future<int> setArchived(int id, {required bool archived}) =>
      (update(categories)..where((c) => c.id.equals(id))).write(
        CategoriesCompanion(isArchived: Value(archived)),
      );
}
