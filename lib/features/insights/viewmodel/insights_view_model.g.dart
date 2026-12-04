// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'insights_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The month Insights shows. Starts at the current month.

@ProviderFor(InsightsMonth)
final insightsMonthProvider = InsightsMonthProvider._();

/// The month Insights shows. Starts at the current month.
final class InsightsMonthProvider
    extends $NotifierProvider<InsightsMonth, DateTime> {
  /// The month Insights shows. Starts at the current month.
  InsightsMonthProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'insightsMonthProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$insightsMonthHash();

  @$internal
  @override
  InsightsMonth create() => InsightsMonth();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$insightsMonthHash() => r'932cfd37360f36ccc316f00208829880e0b714d8';

/// The month Insights shows. Starts at the current month.

abstract class _$InsightsMonth extends $Notifier<DateTime> {
  DateTime build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DateTime, DateTime>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DateTime, DateTime>,
              DateTime,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(InsightsViewModel)
final insightsViewModelProvider = InsightsViewModelProvider._();

final class InsightsViewModelProvider
    extends $AsyncNotifierProvider<InsightsViewModel, InsightsState> {
  InsightsViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'insightsViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$insightsViewModelHash();

  @$internal
  @override
  InsightsViewModel create() => InsightsViewModel();
}

String _$insightsViewModelHash() => r'b55a97e2c50dd0495dc5a90a3adfe3574d52349f';

abstract class _$InsightsViewModel extends $AsyncNotifier<InsightsState> {
  FutureOr<InsightsState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<InsightsState>, InsightsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<InsightsState>, InsightsState>,
              AsyncValue<InsightsState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
