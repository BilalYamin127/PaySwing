// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppSettings _$AppSettingsFromJson(Map<String, dynamic> json) => _AppSettings(
  currencyCode: json['currencyCode'] as String? ?? 'USD',
  bufferPercent:
      (json['bufferPercent'] as num?)?.toInt() ??
      AppConstants.defaultBufferPercent,
  startingBalanceMinor: (json['startingBalanceMinor'] as num?)?.toInt() ?? 0,
  badMonthMode: json['badMonthMode'] as bool? ?? false,
  onboardingComplete: json['onboardingComplete'] as bool? ?? false,
  themeMode:
      $enumDecodeNullable(_$AppThemeModeEnumMap, json['themeMode']) ??
      AppThemeMode.system,
  remindersEnabled: json['remindersEnabled'] as bool? ?? true,
  reminderDaysBefore: (json['reminderDaysBefore'] as num?)?.toInt() ?? 1,
);

Map<String, dynamic> _$AppSettingsToJson(_AppSettings instance) =>
    <String, dynamic>{
      'currencyCode': instance.currencyCode,
      'bufferPercent': instance.bufferPercent,
      'startingBalanceMinor': instance.startingBalanceMinor,
      'badMonthMode': instance.badMonthMode,
      'onboardingComplete': instance.onboardingComplete,
      'themeMode': _$AppThemeModeEnumMap[instance.themeMode]!,
      'remindersEnabled': instance.remindersEnabled,
      'reminderDaysBefore': instance.reminderDaysBefore,
    };

const _$AppThemeModeEnumMap = {
  AppThemeMode.system: 'system',
  AppThemeMode.light: 'light',
  AppThemeMode.dark: 'dark',
};
