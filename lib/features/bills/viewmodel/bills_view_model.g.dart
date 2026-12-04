// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bills_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BillsViewModel)
final billsViewModelProvider = BillsViewModelProvider._();

final class BillsViewModelProvider
    extends $AsyncNotifierProvider<BillsViewModel, BillsState> {
  BillsViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'billsViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billsViewModelHash();

  @$internal
  @override
  BillsViewModel create() => BillsViewModel();
}

String _$billsViewModelHash() => r'919fea77c18d6809cc564ec791d4958038c9faf9';

abstract class _$BillsViewModel extends $AsyncNotifier<BillsState> {
  FutureOr<BillsState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<BillsState>, BillsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<BillsState>, BillsState>,
              AsyncValue<BillsState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
