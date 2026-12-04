// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'income_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(IncomeViewModel)
final incomeViewModelProvider = IncomeViewModelProvider._();

final class IncomeViewModelProvider
    extends $AsyncNotifierProvider<IncomeViewModel, IncomeState> {
  IncomeViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'incomeViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$incomeViewModelHash();

  @$internal
  @override
  IncomeViewModel create() => IncomeViewModel();
}

String _$incomeViewModelHash() => r'0c4aec4257d2fb8ef02c38e32f9afe1a3c506f35';

abstract class _$IncomeViewModel extends $AsyncNotifier<IncomeState> {
  FutureOr<IncomeState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<IncomeState>, IncomeState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<IncomeState>, IncomeState>,
              AsyncValue<IncomeState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
