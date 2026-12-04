import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/constants/app_constants.dart';
import 'enums.dart';

part 'app_settings.freezed.dart';
part 'app_settings.g.dart';

@freezed
abstract class AppSettings with _$AppSettings {
  const factory AppSettings({
    @Default('USD') String currencyCode,
    @Default(AppConstants.defaultBufferPercent) int bufferPercent,
    @Default(0) int startingBalanceMinor,
    @Default(false) bool badMonthMode,
    @Default(false) bool onboardingComplete,
    @Default(AppThemeMode.system) AppThemeMode themeMode,
    @Default(true) bool remindersEnabled,
    @Default(1) int reminderDaysBefore,
  }) = _AppSettings;

  factory AppSettings.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsFromJson(json);
}
