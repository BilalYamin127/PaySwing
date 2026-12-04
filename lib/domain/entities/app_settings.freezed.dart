// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppSettings {

 String get currencyCode; int get bufferPercent; int get startingBalanceMinor; bool get badMonthMode; bool get onboardingComplete; AppThemeMode get themeMode; bool get remindersEnabled; int get reminderDaysBefore;
/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<AppSettings> get copyWith => _$AppSettingsCopyWithImpl<AppSettings>(this as AppSettings, _$identity);

  /// Serializes this AppSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettings&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.bufferPercent, _this.bufferPercent) || other.bufferPercent == _this.bufferPercent)&&(identical(other.startingBalanceMinor, _this.startingBalanceMinor) || other.startingBalanceMinor == _this.startingBalanceMinor)&&(identical(other.badMonthMode, _this.badMonthMode) || other.badMonthMode == _this.badMonthMode)&&(identical(other.onboardingComplete, _this.onboardingComplete) || other.onboardingComplete == _this.onboardingComplete)&&(identical(other.themeMode, _this.themeMode) || other.themeMode == _this.themeMode)&&(identical(other.remindersEnabled, _this.remindersEnabled) || other.remindersEnabled == _this.remindersEnabled)&&(identical(other.reminderDaysBefore, _this.reminderDaysBefore) || other.reminderDaysBefore == _this.reminderDaysBefore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppSettings;
  return Object.hash(runtimeType,_this.currencyCode,_this.bufferPercent,_this.startingBalanceMinor,_this.badMonthMode,_this.onboardingComplete,_this.themeMode,_this.remindersEnabled,_this.reminderDaysBefore);
}

@override
String toString() {
  final _this = this as AppSettings;
  return 'AppSettings(currencyCode: ${_this.currencyCode}, bufferPercent: ${_this.bufferPercent}, startingBalanceMinor: ${_this.startingBalanceMinor}, badMonthMode: ${_this.badMonthMode}, onboardingComplete: ${_this.onboardingComplete}, themeMode: ${_this.themeMode}, remindersEnabled: ${_this.remindersEnabled}, reminderDaysBefore: ${_this.reminderDaysBefore})';
}


}

/// @nodoc
abstract mixin class $AppSettingsCopyWith<$Res>  {
  factory $AppSettingsCopyWith(AppSettings value, $Res Function(AppSettings) _then) = _$AppSettingsCopyWithImpl;
@useResult
$Res call({
 String currencyCode, int bufferPercent, int startingBalanceMinor, bool badMonthMode, bool onboardingComplete, AppThemeMode themeMode, bool remindersEnabled, int reminderDaysBefore
});




}
/// @nodoc
class _$AppSettingsCopyWithImpl<$Res>
    implements $AppSettingsCopyWith<$Res> {
  _$AppSettingsCopyWithImpl(this._self, this._then);

  final AppSettings _self;
  final $Res Function(AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currencyCode = null,Object? bufferPercent = null,Object? startingBalanceMinor = null,Object? badMonthMode = null,Object? onboardingComplete = null,Object? themeMode = null,Object? remindersEnabled = null,Object? reminderDaysBefore = null,}) {
  return _then(AppSettings(
currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,bufferPercent: null == bufferPercent ? _self.bufferPercent : bufferPercent // ignore: cast_nullable_to_non_nullable
as int,startingBalanceMinor: null == startingBalanceMinor ? _self.startingBalanceMinor : startingBalanceMinor // ignore: cast_nullable_to_non_nullable
as int,badMonthMode: null == badMonthMode ? _self.badMonthMode : badMonthMode // ignore: cast_nullable_to_non_nullable
as bool,onboardingComplete: null == onboardingComplete ? _self.onboardingComplete : onboardingComplete // ignore: cast_nullable_to_non_nullable
as bool,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as AppThemeMode,remindersEnabled: null == remindersEnabled ? _self.remindersEnabled : remindersEnabled // ignore: cast_nullable_to_non_nullable
as bool,reminderDaysBefore: null == reminderDaysBefore ? _self.reminderDaysBefore : reminderDaysBefore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AppSettings].
extension AppSettingsPatterns on AppSettings {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppSettings value)  $default,){
final _that = this;
switch (_that) {
case _AppSettings():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppSettings value)?  $default,){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String currencyCode,  int bufferPercent,  int startingBalanceMinor,  bool badMonthMode,  bool onboardingComplete,  AppThemeMode themeMode,  bool remindersEnabled,  int reminderDaysBefore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.currencyCode,_that.bufferPercent,_that.startingBalanceMinor,_that.badMonthMode,_that.onboardingComplete,_that.themeMode,_that.remindersEnabled,_that.reminderDaysBefore);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String currencyCode,  int bufferPercent,  int startingBalanceMinor,  bool badMonthMode,  bool onboardingComplete,  AppThemeMode themeMode,  bool remindersEnabled,  int reminderDaysBefore)  $default,) {final _that = this;
switch (_that) {
case _AppSettings():
return $default(_that.currencyCode,_that.bufferPercent,_that.startingBalanceMinor,_that.badMonthMode,_that.onboardingComplete,_that.themeMode,_that.remindersEnabled,_that.reminderDaysBefore);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String currencyCode,  int bufferPercent,  int startingBalanceMinor,  bool badMonthMode,  bool onboardingComplete,  AppThemeMode themeMode,  bool remindersEnabled,  int reminderDaysBefore)?  $default,) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.currencyCode,_that.bufferPercent,_that.startingBalanceMinor,_that.badMonthMode,_that.onboardingComplete,_that.themeMode,_that.remindersEnabled,_that.reminderDaysBefore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppSettings implements AppSettings {
  const _AppSettings({this.currencyCode = 'USD', this.bufferPercent = AppConstants.defaultBufferPercent, this.startingBalanceMinor = 0, this.badMonthMode = false, this.onboardingComplete = false, this.themeMode = AppThemeMode.system, this.remindersEnabled = true, this.reminderDaysBefore = 1});
  factory _AppSettings.fromJson(Map<String, dynamic> json) => _$AppSettingsFromJson(json);

@override@JsonKey() final  String currencyCode;
@override@JsonKey() final  int bufferPercent;
@override@JsonKey() final  int startingBalanceMinor;
@override@JsonKey() final  bool badMonthMode;
@override@JsonKey() final  bool onboardingComplete;
@override@JsonKey() final  AppThemeMode themeMode;
@override@JsonKey() final  bool remindersEnabled;
@override@JsonKey() final  int reminderDaysBefore;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppSettingsCopyWith<_AppSettings> get copyWith => __$AppSettingsCopyWithImpl<_AppSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppSettings&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.bufferPercent, bufferPercent) || other.bufferPercent == bufferPercent)&&(identical(other.startingBalanceMinor, startingBalanceMinor) || other.startingBalanceMinor == startingBalanceMinor)&&(identical(other.badMonthMode, badMonthMode) || other.badMonthMode == badMonthMode)&&(identical(other.onboardingComplete, onboardingComplete) || other.onboardingComplete == onboardingComplete)&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.remindersEnabled, remindersEnabled) || other.remindersEnabled == remindersEnabled)&&(identical(other.reminderDaysBefore, reminderDaysBefore) || other.reminderDaysBefore == reminderDaysBefore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,currencyCode,bufferPercent,startingBalanceMinor,badMonthMode,onboardingComplete,themeMode,remindersEnabled,reminderDaysBefore);
}

@override
String toString() {
    return 'AppSettings(currencyCode: $currencyCode, bufferPercent: $bufferPercent, startingBalanceMinor: $startingBalanceMinor, badMonthMode: $badMonthMode, onboardingComplete: $onboardingComplete, themeMode: $themeMode, remindersEnabled: $remindersEnabled, reminderDaysBefore: $reminderDaysBefore)';
}


}

/// @nodoc
abstract mixin class _$AppSettingsCopyWith<$Res> implements $AppSettingsCopyWith<$Res> {
  factory _$AppSettingsCopyWith(_AppSettings value, $Res Function(_AppSettings) _then) = __$AppSettingsCopyWithImpl;
@override @useResult
$Res call({
 String currencyCode, int bufferPercent, int startingBalanceMinor, bool badMonthMode, bool onboardingComplete, AppThemeMode themeMode, bool remindersEnabled, int reminderDaysBefore
});




}
/// @nodoc
class __$AppSettingsCopyWithImpl<$Res>
    implements _$AppSettingsCopyWith<$Res> {
  __$AppSettingsCopyWithImpl(this._self, this._then);

  final _AppSettings _self;
  final $Res Function(_AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currencyCode = null,Object? bufferPercent = null,Object? startingBalanceMinor = null,Object? badMonthMode = null,Object? onboardingComplete = null,Object? themeMode = null,Object? remindersEnabled = null,Object? reminderDaysBefore = null,}) {
  return _then(_AppSettings(
currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,bufferPercent: null == bufferPercent ? _self.bufferPercent : bufferPercent // ignore: cast_nullable_to_non_nullable
as int,startingBalanceMinor: null == startingBalanceMinor ? _self.startingBalanceMinor : startingBalanceMinor // ignore: cast_nullable_to_non_nullable
as int,badMonthMode: null == badMonthMode ? _self.badMonthMode : badMonthMode // ignore: cast_nullable_to_non_nullable
as bool,onboardingComplete: null == onboardingComplete ? _self.onboardingComplete : onboardingComplete // ignore: cast_nullable_to_non_nullable
as bool,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as AppThemeMode,remindersEnabled: null == remindersEnabled ? _self.remindersEnabled : remindersEnabled // ignore: cast_nullable_to_non_nullable
as bool,reminderDaysBefore: null == reminderDaysBefore ? _self.reminderDaysBefore : reminderDaysBefore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
