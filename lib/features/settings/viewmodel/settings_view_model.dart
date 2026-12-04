import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/errors/app_failure.dart';
import '../../../core/platform/notification_service.dart';
import '../../../core/utils/action_result.dart';
import '../../../core/utils/money.dart';
import '../../../domain/entities/app_settings.dart';
import '../../../domain/entities/enums.dart';
import '../../../domain/providers/app_data_providers.dart';
import '../../../domain/repositories/repository_providers.dart';

part 'settings_view_model.g.dart';

/// User preferences. Every setter returns an error message or null.
@riverpod
class SettingsViewModel extends _$SettingsViewModel {
  @override
  Future<AppSettings> build() => ref.watch(settingsStreamProvider.future);

  Future<String?> _update(AppSettings Function(AppSettings s) change) =>
      runAction(() async {
        final repo = ref.read(settingsRepositoryProvider);
        await repo.save(change(await repo.get()));
      });

  Future<String?> setCurrency(String code) =>
      _update((s) => s.copyWith(currencyCode: code));

  Future<String?> setBufferPercent(int percent) =>
      _update((s) => s.copyWith(bufferPercent: percent));

  Future<String?> setThemeMode(AppThemeMode mode) =>
      _update((s) => s.copyWith(themeMode: mode));

  Future<String?> setBadMonthMode(bool on) =>
      _update((s) => s.copyWith(badMonthMode: on));

  Future<String?> setReminderDaysBefore(int days) =>
      _update((s) => s.copyWith(reminderDaysBefore: days));

  Future<String?> setRemindersEnabled(bool on) async {
    if (on) {
      final allowed = await ref
          .read(notificationServiceProvider)
          .requestPermission();
      if (!allowed) {
        return 'Notifications are blocked. Allow them in Android settings.';
      }
    }
    return _update((s) => s.copyWith(remindersEnabled: on));
  }

  Future<String?> setStartingBalanceMinor(int minor) =>
      _update((s) => s.copyWith(startingBalanceMinor: minor));

  /// [text] is what the user typed, for example "1,250.00".
  Future<String?> setStartingBalance(String text) async {
    final currency = (await future).currencyCode;
    final value = text.trim().isEmpty ? 0 : Money.parse(text, currency);
    if (value == null) {
      return const ValidationFailure('Enter a valid amount.').message;
    }
    return _update((s) => s.copyWith(startingBalanceMinor: value));
  }
}
