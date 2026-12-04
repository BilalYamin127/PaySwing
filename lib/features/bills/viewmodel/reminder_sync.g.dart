// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reminder_sync.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Keeps scheduled bill reminders in step with bills and settings. The app
/// listens to this for its whole life; the value is the number scheduled.

@ProviderFor(ReminderSync)
final reminderSyncProvider = ReminderSyncProvider._();

/// Keeps scheduled bill reminders in step with bills and settings. The app
/// listens to this for its whole life; the value is the number scheduled.
final class ReminderSyncProvider
    extends $AsyncNotifierProvider<ReminderSync, int> {
  /// Keeps scheduled bill reminders in step with bills and settings. The app
  /// listens to this for its whole life; the value is the number scheduled.
  ReminderSyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reminderSyncProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reminderSyncHash();

  @$internal
  @override
  ReminderSync create() => ReminderSync();
}

String _$reminderSyncHash() => r'1e90289ca62455cc81a6cd8c209dc7366139925e';

/// Keeps scheduled bill reminders in step with bills and settings. The app
/// listens to this for its whole life; the value is the number scheduled.

abstract class _$ReminderSync extends $AsyncNotifier<int> {
  FutureOr<int> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<int>, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<int>, int>,
              AsyncValue<int>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
