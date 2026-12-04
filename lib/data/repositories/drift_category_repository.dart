import '../../domain/entities/category.dart';
import '../../domain/repositories/category_repository.dart';
import '../database/daos/categories_dao.dart';
import '../models/mappers.dart';
import 'storage_guard.dart';
import 'validators.dart';

class DriftCategoryRepository implements CategoryRepository {
  DriftCategoryRepository(this._dao);

  final CategoriesDao _dao;

  @override
  Stream<List<Category>> watchAll({bool includeArchived = false}) => _dao
      .watchAll(includeArchived: includeArchived)
      .map((rows) => rows.map((r) => r.toEntity()).toList())
      .guarded();

  @override
  Future<List<Category>> getAll() => guardStorage(
    () async => (await _dao.getAll()).map((r) => r.toEntity()).toList(),
  );

  @override
  Future<int> add(Category category) => guardStorage(() async {
    final order = await _dao.nextSortOrder();
    final c = category.copyWith(
      id: null,
      name: Validators.name(category.name),
      sortOrder: order,
    );
    return _dao.insertOne(c.toCompanion());
  });

  @override
  Future<void> update(Category category) => guardStorage(() async {
    Validators.requireId(category.id);
    await _dao.updateOne(
      category.copyWith(name: Validators.name(category.name)).toCompanion(),
    );
  });

  @override
  Future<void> archive(int id) =>
      guardStorage(() => _dao.setArchived(id, archived: true));
}
