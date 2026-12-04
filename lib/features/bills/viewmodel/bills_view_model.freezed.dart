// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bills_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BillsState {

 DateTime get today; List<BillView> get bills;/// Average monthly cost of active bills that are not trimmed.
 int get monthlyTotalMinor; String get currencyCode; bool get badMonthMode; bool get remindersEnabled; Map<int, Category> get categories;
/// Create a copy of BillsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BillsStateCopyWith<BillsState> get copyWith => _$BillsStateCopyWithImpl<BillsState>(this as BillsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BillsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BillsState&&(identical(other.today, _this.today) || other.today == _this.today)&&const DeepCollectionEquality().equals(other.bills, _this.bills)&&(identical(other.monthlyTotalMinor, _this.monthlyTotalMinor) || other.monthlyTotalMinor == _this.monthlyTotalMinor)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.badMonthMode, _this.badMonthMode) || other.badMonthMode == _this.badMonthMode)&&(identical(other.remindersEnabled, _this.remindersEnabled) || other.remindersEnabled == _this.remindersEnabled)&&const DeepCollectionEquality().equals(other.categories, _this.categories));
}


@override
int get hashCode {
  final _this = this as BillsState;
  return Object.hash(runtimeType,_this.today,const DeepCollectionEquality().hash(_this.bills),_this.monthlyTotalMinor,_this.currencyCode,_this.badMonthMode,_this.remindersEnabled,const DeepCollectionEquality().hash(_this.categories));
}

@override
String toString() {
  final _this = this as BillsState;
  return 'BillsState(today: ${_this.today}, bills: ${_this.bills}, monthlyTotalMinor: ${_this.monthlyTotalMinor}, currencyCode: ${_this.currencyCode}, badMonthMode: ${_this.badMonthMode}, remindersEnabled: ${_this.remindersEnabled}, categories: ${_this.categories})';
}


}

/// @nodoc
abstract mixin class $BillsStateCopyWith<$Res>  {
  factory $BillsStateCopyWith(BillsState value, $Res Function(BillsState) _then) = _$BillsStateCopyWithImpl;
@useResult
$Res call({
 DateTime today, List<BillView> bills, int monthlyTotalMinor, String currencyCode, bool badMonthMode, bool remindersEnabled, Map<int, Category> categories
});




}
/// @nodoc
class _$BillsStateCopyWithImpl<$Res>
    implements $BillsStateCopyWith<$Res> {
  _$BillsStateCopyWithImpl(this._self, this._then);

  final BillsState _self;
  final $Res Function(BillsState) _then;

/// Create a copy of BillsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? today = null,Object? bills = null,Object? monthlyTotalMinor = null,Object? currencyCode = null,Object? badMonthMode = null,Object? remindersEnabled = null,Object? categories = null,}) {
  return _then(BillsState(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,bills: null == bills ? _self.bills : bills // ignore: cast_nullable_to_non_nullable
as List<BillView>,monthlyTotalMinor: null == monthlyTotalMinor ? _self.monthlyTotalMinor : monthlyTotalMinor // ignore: cast_nullable_to_non_nullable
as int,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,badMonthMode: null == badMonthMode ? _self.badMonthMode : badMonthMode // ignore: cast_nullable_to_non_nullable
as bool,remindersEnabled: null == remindersEnabled ? _self.remindersEnabled : remindersEnabled // ignore: cast_nullable_to_non_nullable
as bool,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as Map<int, Category>,
  ));
}

}


/// Adds pattern-matching-related methods to [BillsState].
extension BillsStatePatterns on BillsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BillsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BillsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BillsState value)  $default,){
final _that = this;
switch (_that) {
case _BillsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BillsState value)?  $default,){
final _that = this;
switch (_that) {
case _BillsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime today,  List<BillView> bills,  int monthlyTotalMinor,  String currencyCode,  bool badMonthMode,  bool remindersEnabled,  Map<int, Category> categories)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BillsState() when $default != null:
return $default(_that.today,_that.bills,_that.monthlyTotalMinor,_that.currencyCode,_that.badMonthMode,_that.remindersEnabled,_that.categories);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime today,  List<BillView> bills,  int monthlyTotalMinor,  String currencyCode,  bool badMonthMode,  bool remindersEnabled,  Map<int, Category> categories)  $default,) {final _that = this;
switch (_that) {
case _BillsState():
return $default(_that.today,_that.bills,_that.monthlyTotalMinor,_that.currencyCode,_that.badMonthMode,_that.remindersEnabled,_that.categories);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime today,  List<BillView> bills,  int monthlyTotalMinor,  String currencyCode,  bool badMonthMode,  bool remindersEnabled,  Map<int, Category> categories)?  $default,) {final _that = this;
switch (_that) {
case _BillsState() when $default != null:
return $default(_that.today,_that.bills,_that.monthlyTotalMinor,_that.currencyCode,_that.badMonthMode,_that.remindersEnabled,_that.categories);case _:
  return null;

}
}

}

/// @nodoc


class _BillsState implements BillsState {
  const _BillsState({required this.today, required  List<BillView> bills, required this.monthlyTotalMinor, required this.currencyCode, required this.badMonthMode, required this.remindersEnabled, required  Map<int, Category> categories}): _bills = bills,_categories = categories;
  

@override final  DateTime today;
 final  List<BillView> _bills;
@override List<BillView> get bills {
  if (_bills is EqualUnmodifiableListView) return _bills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bills);
}

/// Average monthly cost of active bills that are not trimmed.
@override final  int monthlyTotalMinor;
@override final  String currencyCode;
@override final  bool badMonthMode;
@override final  bool remindersEnabled;
 final  Map<int, Category> _categories;
@override Map<int, Category> get categories {
  if (_categories is EqualUnmodifiableMapView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_categories);
}


/// Create a copy of BillsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BillsStateCopyWith<_BillsState> get copyWith => __$BillsStateCopyWithImpl<_BillsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BillsState&&(identical(other.today, today) || other.today == today)&&const DeepCollectionEquality().equals(other.bills, _bills)&&(identical(other.monthlyTotalMinor, monthlyTotalMinor) || other.monthlyTotalMinor == monthlyTotalMinor)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.badMonthMode, badMonthMode) || other.badMonthMode == badMonthMode)&&(identical(other.remindersEnabled, remindersEnabled) || other.remindersEnabled == remindersEnabled)&&const DeepCollectionEquality().equals(other.categories, _categories));
}


@override
int get hashCode {
    return Object.hash(runtimeType,today,const DeepCollectionEquality().hash(_bills),monthlyTotalMinor,currencyCode,badMonthMode,remindersEnabled,const DeepCollectionEquality().hash(_categories));
}

@override
String toString() {
    return 'BillsState(today: $today, bills: $bills, monthlyTotalMinor: $monthlyTotalMinor, currencyCode: $currencyCode, badMonthMode: $badMonthMode, remindersEnabled: $remindersEnabled, categories: $categories)';
}


}

/// @nodoc
abstract mixin class _$BillsStateCopyWith<$Res> implements $BillsStateCopyWith<$Res> {
  factory _$BillsStateCopyWith(_BillsState value, $Res Function(_BillsState) _then) = __$BillsStateCopyWithImpl;
@override @useResult
$Res call({
 DateTime today, List<BillView> bills, int monthlyTotalMinor, String currencyCode, bool badMonthMode, bool remindersEnabled, Map<int, Category> categories
});




}
/// @nodoc
class __$BillsStateCopyWithImpl<$Res>
    implements _$BillsStateCopyWith<$Res> {
  __$BillsStateCopyWithImpl(this._self, this._then);

  final _BillsState _self;
  final $Res Function(_BillsState) _then;

/// Create a copy of BillsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? today = null,Object? bills = null,Object? monthlyTotalMinor = null,Object? currencyCode = null,Object? badMonthMode = null,Object? remindersEnabled = null,Object? categories = null,}) {
  return _then(_BillsState(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,bills: null == bills ? _self._bills : bills // ignore: cast_nullable_to_non_nullable
as List<BillView>,monthlyTotalMinor: null == monthlyTotalMinor ? _self.monthlyTotalMinor : monthlyTotalMinor // ignore: cast_nullable_to_non_nullable
as int,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,badMonthMode: null == badMonthMode ? _self.badMonthMode : badMonthMode // ignore: cast_nullable_to_non_nullable
as bool,remindersEnabled: null == remindersEnabled ? _self.remindersEnabled : remindersEnabled // ignore: cast_nullable_to_non_nullable
as bool,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as Map<int, Category>,
  ));
}


}

// dart format on
