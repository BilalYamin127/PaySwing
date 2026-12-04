// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_management_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Export, import, delete-all and demo data. State is true while busy.

@ProviderFor(DataManagementViewModel)
final dataManagementViewModelProvider = DataManagementViewModelProvider._();

/// Export, import, delete-all and demo data. State is true while busy.
final class DataManagementViewModelProvider
    extends $NotifierProvider<DataManagementViewModel, bool> {
  /// Export, import, delete-all and demo data. State is true while busy.
  DataManagementViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dataManagementViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dataManagementViewModelHash();

  @$internal
  @override
  DataManagementViewModel create() => DataManagementViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$dataManagementViewModelHash() =>
    r'c2b66c0fdbeee78dc700fc11c32122548915092d';

/// Export, import, delete-all and demo data. State is true while busy.

abstract class _$DataManagementViewModel extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
