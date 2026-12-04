// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'income_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$IncomeState {

 DateTime get today; List<SourceView> get sources; IncomeForecast get forecast;/// Last months plus this month so far, oldest first.
 List<MonthIncome> get history; String get currencyCode;
/// Create a copy of IncomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IncomeStateCopyWith<IncomeState> get copyWith => _$IncomeStateCopyWithImpl<IncomeState>(this as IncomeState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as IncomeState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IncomeState&&(identical(other.today, _this.today) || other.today == _this.today)&&const DeepCollectionEquality().equals(other.sources, _this.sources)&&(identical(other.forecast, _this.forecast) || other.forecast == _this.forecast)&&const DeepCollectionEquality().equals(other.history, _this.history)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode));
}


@override
int get hashCode {
  final _this = this as IncomeState;
  return Object.hash(runtimeType,_this.today,const DeepCollectionEquality().hash(_this.sources),_this.forecast,const DeepCollectionEquality().hash(_this.history),_this.currencyCode);
}

@override
String toString() {
  final _this = this as IncomeState;
  return 'IncomeState(today: ${_this.today}, sources: ${_this.sources}, forecast: ${_this.forecast}, history: ${_this.history}, currencyCode: ${_this.currencyCode})';
}


}

/// @nodoc
abstract mixin class $IncomeStateCopyWith<$Res>  {
  factory $IncomeStateCopyWith(IncomeState value, $Res Function(IncomeState) _then) = _$IncomeStateCopyWithImpl;
@useResult
$Res call({
 DateTime today, List<SourceView> sources, IncomeForecast forecast, List<MonthIncome> history, String currencyCode
});




}
/// @nodoc
class _$IncomeStateCopyWithImpl<$Res>
    implements $IncomeStateCopyWith<$Res> {
  _$IncomeStateCopyWithImpl(this._self, this._then);

  final IncomeState _self;
  final $Res Function(IncomeState) _then;

/// Create a copy of IncomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? today = null,Object? sources = null,Object? forecast = null,Object? history = null,Object? currencyCode = null,}) {
  return _then(IncomeState(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<SourceView>,forecast: null == forecast ? _self.forecast : forecast // ignore: cast_nullable_to_non_nullable
as IncomeForecast,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<MonthIncome>,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [IncomeState].
extension IncomeStatePatterns on IncomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IncomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IncomeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IncomeState value)  $default,){
final _that = this;
switch (_that) {
case _IncomeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IncomeState value)?  $default,){
final _that = this;
switch (_that) {
case _IncomeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime today,  List<SourceView> sources,  IncomeForecast forecast,  List<MonthIncome> history,  String currencyCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IncomeState() when $default != null:
return $default(_that.today,_that.sources,_that.forecast,_that.history,_that.currencyCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime today,  List<SourceView> sources,  IncomeForecast forecast,  List<MonthIncome> history,  String currencyCode)  $default,) {final _that = this;
switch (_that) {
case _IncomeState():
return $default(_that.today,_that.sources,_that.forecast,_that.history,_that.currencyCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime today,  List<SourceView> sources,  IncomeForecast forecast,  List<MonthIncome> history,  String currencyCode)?  $default,) {final _that = this;
switch (_that) {
case _IncomeState() when $default != null:
return $default(_that.today,_that.sources,_that.forecast,_that.history,_that.currencyCode);case _:
  return null;

}
}

}

/// @nodoc


class _IncomeState implements IncomeState {
  const _IncomeState({required this.today, required  List<SourceView> sources, required this.forecast, required  List<MonthIncome> history, required this.currencyCode}): _sources = sources,_history = history;
  

@override final  DateTime today;
 final  List<SourceView> _sources;
@override List<SourceView> get sources {
  if (_sources is EqualUnmodifiableListView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sources);
}

@override final  IncomeForecast forecast;
/// Last months plus this month so far, oldest first.
 final  List<MonthIncome> _history;
/// Last months plus this month so far, oldest first.
@override List<MonthIncome> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}

@override final  String currencyCode;

/// Create a copy of IncomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IncomeStateCopyWith<_IncomeState> get copyWith => __$IncomeStateCopyWithImpl<_IncomeState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IncomeState&&(identical(other.today, today) || other.today == today)&&const DeepCollectionEquality().equals(other.sources, _sources)&&(identical(other.forecast, forecast) || other.forecast == forecast)&&const DeepCollectionEquality().equals(other.history, _history)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,today,const DeepCollectionEquality().hash(_sources),forecast,const DeepCollectionEquality().hash(_history),currencyCode);
}

@override
String toString() {
    return 'IncomeState(today: $today, sources: $sources, forecast: $forecast, history: $history, currencyCode: $currencyCode)';
}


}

/// @nodoc
abstract mixin class _$IncomeStateCopyWith<$Res> implements $IncomeStateCopyWith<$Res> {
  factory _$IncomeStateCopyWith(_IncomeState value, $Res Function(_IncomeState) _then) = __$IncomeStateCopyWithImpl;
@override @useResult
$Res call({
 DateTime today, List<SourceView> sources, IncomeForecast forecast, List<MonthIncome> history, String currencyCode
});




}
/// @nodoc
class __$IncomeStateCopyWithImpl<$Res>
    implements _$IncomeStateCopyWith<$Res> {
  __$IncomeStateCopyWithImpl(this._self, this._then);

  final _IncomeState _self;
  final $Res Function(_IncomeState) _then;

/// Create a copy of IncomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? today = null,Object? sources = null,Object? forecast = null,Object? history = null,Object? currencyCode = null,}) {
  return _then(_IncomeState(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,sources: null == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as List<SourceView>,forecast: null == forecast ? _self.forecast : forecast // ignore: cast_nullable_to_non_nullable
as IncomeForecast,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<MonthIncome>,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
