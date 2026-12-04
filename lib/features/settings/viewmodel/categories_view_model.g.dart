// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categories_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Active categories in display order.

@ProviderFor(CategoriesViewModel)
final categoriesViewModelProvider = CategoriesViewModelProvider._();

/// Active categories in display order.
final class CategoriesViewModelProvider
    extends $AsyncNotifierProvider<CategoriesViewModel, List<Category>> {
  /// Active categories in display order.
  CategoriesViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'categoriesViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$categoriesViewModelHash();

  @$internal
  @override
  CategoriesViewModel create() => CategoriesViewModel();
}

String _$categoriesViewModelHash() =>
    r'42139567595dae9d9dd0ef697fca471ac0b91ae0';

/// Active categories in display order.

abstract class _$CategoriesViewModel extends $AsyncNotifier<List<Category>> {
  FutureOr<List<Category>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Category>>, List<Category>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Category>>, List<Category>>,
              AsyncValue<List<Category>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
