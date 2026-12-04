import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/utils/action_result.dart';
import '../../../domain/entities/category.dart';
import '../../../domain/providers/app_data_providers.dart';
import '../../../domain/repositories/repository_providers.dart';

part 'categories_view_model.g.dart';

/// Colors offered for new categories (ARGB).
const categoryPalette = <int>[
  0xFF0F766E,
  0xFF2E7D32,
  0xFF1565C0,
  0xFF6A1B9A,
  0xFFC62828,
  0xFFEF6C00,
  0xFFAD1457,
  0xFF4E342E,
];

/// Active categories in display order.
@riverpod
class CategoriesViewModel extends _$CategoriesViewModel {
  @override
  Future<List<Category>> build() async =>
      (await ref.watch(categoriesStreamProvider.future))
          .where((c) => !c.isArchived)
          .toList();

  Future<String?> add(String name, {required bool essential}) =>
      runAction(() async {
        final count = (await future).length;
        await ref
            .read(categoryRepositoryProvider)
            .add(
              Category(
                name: name,
                colorValue: categoryPalette[count % categoryPalette.length],
                isEssential: essential,
              ),
            );
      });

  Future<String?> setEssential(Category c, bool essential) => runAction(
    () => ref
        .read(categoryRepositoryProvider)
        .update(c.copyWith(isEssential: essential)),
  );

  Future<String?> rename(Category c, String name) => runAction(
    () => ref.read(categoryRepositoryProvider).update(c.copyWith(name: name)),
  );

  Future<String?> archive(Category c) =>
      runAction(() => ref.read(categoryRepositoryProvider).archive(c.id!));
}
