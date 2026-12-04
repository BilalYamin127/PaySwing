import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/core/errors/app_failure.dart';
import 'package:payswing/data/database/app_database.dart';
import 'package:payswing/data/database/daos/categories_dao.dart';
import 'package:payswing/data/database/seed_data.dart';
import 'package:payswing/data/repositories/drift_category_repository.dart';
import 'package:payswing/domain/entities/category.dart';

import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late DriftCategoryRepository repo;

  setUp(() {
    db = newTestDatabase();
    repo = DriftCategoryRepository(CategoriesDao(db));
  });
  tearDown(() => db.close());

  test('lists seeded categories in sort order', () async {
    final all = await repo.watchAll().first;
    expect(all.map((c) => c.name), defaultCategories.map((c) => c.name));
  });

  test('add appends at the end with a trimmed name', () async {
    await repo.add(const Category(name: '  Pets ', colorValue: 0xFF000000));
    final all = await repo.watchAll().first;
    expect(all.last.name, 'Pets');
    expect(all.last.sortOrder, defaultCategories.length);
  });

  test('archive hides category unless archived are requested', () async {
    final first = (await repo.getAll()).first;
    await repo.archive(first.id!);
    expect((await repo.watchAll().first).any((c) => c.id == first.id), isFalse);
    expect(
      (await repo.watchAll(includeArchived: true).first)
          .firstWhere((c) => c.id == first.id)
          .isArchived,
      isTrue,
    );
  });

  test('update changes fields and validates name', () async {
    final first = (await repo.getAll()).first;
    await repo.update(first.copyWith(name: 'Food', isEssential: false));
    final updated = (await repo.getAll()).first;
    expect(updated.name, 'Food');
    expect(updated.isEssential, isFalse);
    expect(
      () => repo.update(first.copyWith(name: '   ')),
      throwsA(isA<ValidationFailure>()),
    );
  });
}
