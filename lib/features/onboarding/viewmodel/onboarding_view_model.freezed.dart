// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OnboardingState {

 int get page; String get currencyCode; String get balanceText; String get incomeName; String get incomeAmountText; IncomeFrequency get frequency; DateTime? get nextIncomeDate; bool get isSaving; String? get error;
/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingStateCopyWith<OnboardingState> get copyWith => _$OnboardingStateCopyWithImpl<OnboardingState>(this as OnboardingState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnboardingState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingState&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.balanceText, _this.balanceText) || other.balanceText == _this.balanceText)&&(identical(other.incomeName, _this.incomeName) || other.incomeName == _this.incomeName)&&(identical(other.incomeAmountText, _this.incomeAmountText) || other.incomeAmountText == _this.incomeAmountText)&&(identical(other.frequency, _this.frequency) || other.frequency == _this.frequency)&&(identical(other.nextIncomeDate, _this.nextIncomeDate) || other.nextIncomeDate == _this.nextIncomeDate)&&(identical(other.isSaving, _this.isSaving) || other.isSaving == _this.isSaving)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as OnboardingState;
  return Object.hash(runtimeType,_this.page,_this.currencyCode,_this.balanceText,_this.incomeName,_this.incomeAmountText,_this.frequency,_this.nextIncomeDate,_this.isSaving,_this.error);
}

@override
String toString() {
  final _this = this as OnboardingState;
  return 'OnboardingState(page: ${_this.page}, currencyCode: ${_this.currencyCode}, balanceText: ${_this.balanceText}, incomeName: ${_this.incomeName}, incomeAmountText: ${_this.incomeAmountText}, frequency: ${_this.frequency}, nextIncomeDate: ${_this.nextIncomeDate}, isSaving: ${_this.isSaving}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $OnboardingStateCopyWith<$Res>  {
  factory $OnboardingStateCopyWith(OnboardingState value, $Res Function(OnboardingState) _then) = _$OnboardingStateCopyWithImpl;
@useResult
$Res call({
 int page, String currencyCode, String balanceText, String incomeName, String incomeAmountText, IncomeFrequency frequency, DateTime? nextIncomeDate, bool isSaving, String? error
});




}
/// @nodoc
class _$OnboardingStateCopyWithImpl<$Res>
    implements $OnboardingStateCopyWith<$Res> {
  _$OnboardingStateCopyWithImpl(this._self, this._then);

  final OnboardingState _self;
  final $Res Function(OnboardingState) _then;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? page = null,Object? currencyCode = null,Object? balanceText = null,Object? incomeName = null,Object? incomeAmountText = null,Object? frequency = null,Object? nextIncomeDate = freezed,Object? isSaving = null,Object? error = freezed,}) {
  return _then(OnboardingState(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,balanceText: null == balanceText ? _self.balanceText : balanceText // ignore: cast_nullable_to_non_nullable
as String,incomeName: null == incomeName ? _self.incomeName : incomeName // ignore: cast_nullable_to_non_nullable
as String,incomeAmountText: null == incomeAmountText ? _self.incomeAmountText : incomeAmountText // ignore: cast_nullable_to_non_nullable
as String,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as IncomeFrequency,nextIncomeDate: freezed == nextIncomeDate ? _self.nextIncomeDate : nextIncomeDate // ignore: cast_nullable_to_non_nullable
as DateTime?,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OnboardingState].
extension OnboardingStatePatterns on OnboardingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnboardingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnboardingState value)  $default,){
final _that = this;
switch (_that) {
case _OnboardingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnboardingState value)?  $default,){
final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int page,  String currencyCode,  String balanceText,  String incomeName,  String incomeAmountText,  IncomeFrequency frequency,  DateTime? nextIncomeDate,  bool isSaving,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
return $default(_that.page,_that.currencyCode,_that.balanceText,_that.incomeName,_that.incomeAmountText,_that.frequency,_that.nextIncomeDate,_that.isSaving,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int page,  String currencyCode,  String balanceText,  String incomeName,  String incomeAmountText,  IncomeFrequency frequency,  DateTime? nextIncomeDate,  bool isSaving,  String? error)  $default,) {final _that = this;
switch (_that) {
case _OnboardingState():
return $default(_that.page,_that.currencyCode,_that.balanceText,_that.incomeName,_that.incomeAmountText,_that.frequency,_that.nextIncomeDate,_that.isSaving,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int page,  String currencyCode,  String balanceText,  String incomeName,  String incomeAmountText,  IncomeFrequency frequency,  DateTime? nextIncomeDate,  bool isSaving,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
return $default(_that.page,_that.currencyCode,_that.balanceText,_that.incomeName,_that.incomeAmountText,_that.frequency,_that.nextIncomeDate,_that.isSaving,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _OnboardingState extends OnboardingState {
  const _OnboardingState({this.page = 0, required this.currencyCode, this.balanceText = '', this.incomeName = '', this.incomeAmountText = '', this.frequency = IncomeFrequency.monthly, this.nextIncomeDate, this.isSaving = false, this.error}): super._();
  

@override@JsonKey() final  int page;
@override final  String currencyCode;
@override@JsonKey() final  String balanceText;
@override@JsonKey() final  String incomeName;
@override@JsonKey() final  String incomeAmountText;
@override@JsonKey() final  IncomeFrequency frequency;
@override final  DateTime? nextIncomeDate;
@override@JsonKey() final  bool isSaving;
@override final  String? error;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnboardingStateCopyWith<_OnboardingState> get copyWith => __$OnboardingStateCopyWithImpl<_OnboardingState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnboardingState&&(identical(other.page, page) || other.page == page)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.balanceText, balanceText) || other.balanceText == balanceText)&&(identical(other.incomeName, incomeName) || other.incomeName == incomeName)&&(identical(other.incomeAmountText, incomeAmountText) || other.incomeAmountText == incomeAmountText)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&(identical(other.nextIncomeDate, nextIncomeDate) || other.nextIncomeDate == nextIncomeDate)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,page,currencyCode,balanceText,incomeName,incomeAmountText,frequency,nextIncomeDate,isSaving,error);
}

@override
String toString() {
    return 'OnboardingState(page: $page, currencyCode: $currencyCode, balanceText: $balanceText, incomeName: $incomeName, incomeAmountText: $incomeAmountText, frequency: $frequency, nextIncomeDate: $nextIncomeDate, isSaving: $isSaving, error: $error)';
}


}

/// @nodoc
abstract mixin class _$OnboardingStateCopyWith<$Res> implements $OnboardingStateCopyWith<$Res> {
  factory _$OnboardingStateCopyWith(_OnboardingState value, $Res Function(_OnboardingState) _then) = __$OnboardingStateCopyWithImpl;
@override @useResult
$Res call({
 int page, String currencyCode, String balanceText, String incomeName, String incomeAmountText, IncomeFrequency frequency, DateTime? nextIncomeDate, bool isSaving, String? error
});




}
/// @nodoc
class __$OnboardingStateCopyWithImpl<$Res>
    implements _$OnboardingStateCopyWith<$Res> {
  __$OnboardingStateCopyWithImpl(this._self, this._then);

  final _OnboardingState _self;
  final $Res Function(_OnboardingState) _then;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? page = null,Object? currencyCode = null,Object? balanceText = null,Object? incomeName = null,Object? incomeAmountText = null,Object? frequency = null,Object? nextIncomeDate = freezed,Object? isSaving = null,Object? error = freezed,}) {
  return _then(_OnboardingState(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,balanceText: null == balanceText ? _self.balanceText : balanceText // ignore: cast_nullable_to_non_nullable
as String,incomeName: null == incomeName ? _self.incomeName : incomeName // ignore: cast_nullable_to_non_nullable
as String,incomeAmountText: null == incomeAmountText ? _self.incomeAmountText : incomeAmountText // ignore: cast_nullable_to_non_nullable
as String,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as IncomeFrequency,nextIncomeDate: freezed == nextIncomeDate ? _self.nextIncomeDate : nextIncomeDate // ignore: cast_nullable_to_non_nullable
as DateTime?,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
