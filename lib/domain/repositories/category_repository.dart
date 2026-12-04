import '../entities/category.dart';

abstract interface class CategoryRepository {
  /// Categories in display order. Archived ones are hidden unless asked for.
  Stream<List<Category>> watchAll({bool includeArchived = false});
  Future<List<Category>> getAll();
  Future<int> add(Category category);
  Future<void> update(Category category);

  /// Hides the category from pickers but keeps it for history.
  Future<void> archive(int id);
}
