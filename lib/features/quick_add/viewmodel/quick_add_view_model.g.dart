// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_add_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Category and source chips, most-used categories first.

@ProviderFor(quickAddOptions)
final quickAddOptionsProvider = QuickAddOptionsProvider._();

/// Category and source chips, most-used categories first.

final class QuickAddOptionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<QuickAddOptions>,
          QuickAddOptions,
          FutureOr<QuickAddOptions>
        >
    with $FutureModifier<QuickAddOptions>, $FutureProvider<QuickAddOptions> {
  /// Category and source chips, most-used categories first.
  QuickAddOptionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quickAddOptionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quickAddOptionsHash();

  @$internal
  @override
  $FutureProviderElement<QuickAddOptions> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<QuickAddOptions> create(Ref ref) {
    return quickAddOptions(ref);
  }
}

String _$quickAddOptionsHash() => r'35a3dec43590fabd5750dd7421bfc636e33b3cca';

/// Adds or edits one transaction. For speed, tapping a category (or income
/// source) with an amount entered saves straight away: open, type, tap.

@ProviderFor(QuickAddViewModel)
final quickAddViewModelProvider = QuickAddViewModelFamily._();

/// Adds or edits one transaction. For speed, tapping a category (or income
/// source) with an amount entered saves straight away: open, type, tap.
final class QuickAddViewModelProvider
    extends $AsyncNotifierProvider<QuickAddViewModel, QuickAddState> {
  /// Adds or edits one transaction. For speed, tapping a category (or income
  /// source) with an amount entered saves straight away: open, type, tap.
  QuickAddViewModelProvider._({
    required QuickAddViewModelFamily super.from,
    required ({int? editId, TransactionType initialType}) super.argument,
  }) : super(
         retry: null,
         name: r'quickAddViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$quickAddViewModelHash();

  @override
  String toString() {
    return r'quickAddViewModelProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  QuickAddViewModel create() => QuickAddViewModel();

  @override
  bool operator ==(Object other) {
    return other is QuickAddViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$quickAddViewModelHash() => r'7a997d9880e8e00e1f4d2f6c0f4512db1c42747d';

/// Adds or edits one transaction. For speed, tapping a category (or income
/// source) with an amount entered saves straight away: open, type, tap.

final class QuickAddViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          QuickAddViewModel,
          AsyncValue<QuickAddState>,
          QuickAddState,
          FutureOr<QuickAddState>,
          ({int? editId, TransactionType initialType})
        > {
  QuickAddViewModelFamily._()
    : super(
        retry: null,
        name: r'quickAddViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Adds or edits one transaction. For speed, tapping a category (or income
  /// source) with an amount entered saves straight away: open, type, tap.

  QuickAddViewModelProvider call({
    int? editId,
    TransactionType initialType = TransactionType.expense,
  }) => QuickAddViewModelProvider._(
    argument: (editId: editId, initialType: initialType),
    from: this,
  );

  @override
  String toString() => r'quickAddViewModelProvider';
}

/// Adds or edits one transaction. For speed, tapping a category (or income
/// source) with an amount entered saves straight away: open, type, tap.

abstract class _$QuickAddViewModel extends $AsyncNotifier<QuickAddState> {
  late final _$args = ref.$arg as ({int? editId, TransactionType initialType});
  int? get editId => _$args.editId;
  TransactionType get initialType => _$args.initialType;

  FutureOr<QuickAddState> build({
    int? editId,
    TransactionType initialType = TransactionType.expense,
  });
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<QuickAddState>, QuickAddState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<QuickAddState>, QuickAddState>,
              AsyncValue<QuickAddState>,
              Object?,
              Object?
            >;
    return element.handleCreate(
      ref,
      () => build(editId: _$args.editId, initialType: _$args.initialType),
    );
  }
}
