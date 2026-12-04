// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'insights_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InsightsState {

/// First day of the month shown.
 DateTime get month; bool get isCurrentMonth; int get incomeMinor; int get expenseMinor; int get previousIncomeMinor; int get previousExpenseMinor;/// Largest spending first.
 List<CategoryComparison> get categories;/// Spending in non-essential categories this month: what Bad month
/// mode suggests trimming.
 int get nonEssentialMinor; String get currencyCode;
/// Create a copy of InsightsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InsightsStateCopyWith<InsightsState> get copyWith => _$InsightsStateCopyWithImpl<InsightsState>(this as InsightsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InsightsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InsightsState&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.isCurrentMonth, _this.isCurrentMonth) || other.isCurrentMonth == _this.isCurrentMonth)&&(identical(other.incomeMinor, _this.incomeMinor) || other.incomeMinor == _this.incomeMinor)&&(identical(other.expenseMinor, _this.expenseMinor) || other.expenseMinor == _this.expenseMinor)&&(identical(other.previousIncomeMinor, _this.previousIncomeMinor) || other.previousIncomeMinor == _this.previousIncomeMinor)&&(identical(other.previousExpenseMinor, _this.previousExpenseMinor) || other.previousExpenseMinor == _this.previousExpenseMinor)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&(identical(other.nonEssentialMinor, _this.nonEssentialMinor) || other.nonEssentialMinor == _this.nonEssentialMinor)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode));
}


@override
int get hashCode {
  final _this = this as InsightsState;
  return Object.hash(runtimeType,_this.month,_this.isCurrentMonth,_this.incomeMinor,_this.expenseMinor,_this.previousIncomeMinor,_this.previousExpenseMinor,const DeepCollectionEquality().hash(_this.categories),_this.nonEssentialMinor,_this.currencyCode);
}

@override
String toString() {
  final _this = this as InsightsState;
  return 'InsightsState(month: ${_this.month}, isCurrentMonth: ${_this.isCurrentMonth}, incomeMinor: ${_this.incomeMinor}, expenseMinor: ${_this.expenseMinor}, previousIncomeMinor: ${_this.previousIncomeMinor}, previousExpenseMinor: ${_this.previousExpenseMinor}, categories: ${_this.categories}, nonEssentialMinor: ${_this.nonEssentialMinor}, currencyCode: ${_this.currencyCode})';
}


}

/// @nodoc
abstract mixin class $InsightsStateCopyWith<$Res>  {
  factory $InsightsStateCopyWith(InsightsState value, $Res Function(InsightsState) _then) = _$InsightsStateCopyWithImpl;
@useResult
$Res call({
 DateTime month, bool isCurrentMonth, int incomeMinor, int expenseMinor, int previousIncomeMinor, int previousExpenseMinor, List<CategoryComparison> categories, int nonEssentialMinor, String currencyCode
});




}
/// @nodoc
class _$InsightsStateCopyWithImpl<$Res>
    implements $InsightsStateCopyWith<$Res> {
  _$InsightsStateCopyWithImpl(this._self, this._then);

  final InsightsState _self;
  final $Res Function(InsightsState) _then;

/// Create a copy of InsightsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? isCurrentMonth = null,Object? incomeMinor = null,Object? expenseMinor = null,Object? previousIncomeMinor = null,Object? previousExpenseMinor = null,Object? categories = null,Object? nonEssentialMinor = null,Object? currencyCode = null,}) {
  return _then(InsightsState(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime,isCurrentMonth: null == isCurrentMonth ? _self.isCurrentMonth : isCurrentMonth // ignore: cast_nullable_to_non_nullable
as bool,incomeMinor: null == incomeMinor ? _self.incomeMinor : incomeMinor // ignore: cast_nullable_to_non_nullable
as int,expenseMinor: null == expenseMinor ? _self.expenseMinor : expenseMinor // ignore: cast_nullable_to_non_nullable
as int,previousIncomeMinor: null == previousIncomeMinor ? _self.previousIncomeMinor : previousIncomeMinor // ignore: cast_nullable_to_non_nullable
as int,previousExpenseMinor: null == previousExpenseMinor ? _self.previousExpenseMinor : previousExpenseMinor // ignore: cast_nullable_to_non_nullable
as int,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryComparison>,nonEssentialMinor: null == nonEssentialMinor ? _self.nonEssentialMinor : nonEssentialMinor // ignore: cast_nullable_to_non_nullable
as int,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [InsightsState].
extension InsightsStatePatterns on InsightsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InsightsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InsightsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InsightsState value)  $default,){
final _that = this;
switch (_that) {
case _InsightsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InsightsState value)?  $default,){
final _that = this;
switch (_that) {
case _InsightsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime month,  bool isCurrentMonth,  int incomeMinor,  int expenseMinor,  int previousIncomeMinor,  int previousExpenseMinor,  List<CategoryComparison> categories,  int nonEssentialMinor,  String currencyCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InsightsState() when $default != null:
return $default(_that.month,_that.isCurrentMonth,_that.incomeMinor,_that.expenseMinor,_that.previousIncomeMinor,_that.previousExpenseMinor,_that.categories,_that.nonEssentialMinor,_that.currencyCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime month,  bool isCurrentMonth,  int incomeMinor,  int expenseMinor,  int previousIncomeMinor,  int previousExpenseMinor,  List<CategoryComparison> categories,  int nonEssentialMinor,  String currencyCode)  $default,) {final _that = this;
switch (_that) {
case _InsightsState():
return $default(_that.month,_that.isCurrentMonth,_that.incomeMinor,_that.expenseMinor,_that.previousIncomeMinor,_that.previousExpenseMinor,_that.categories,_that.nonEssentialMinor,_that.currencyCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime month,  bool isCurrentMonth,  int incomeMinor,  int expenseMinor,  int previousIncomeMinor,  int previousExpenseMinor,  List<CategoryComparison> categories,  int nonEssentialMinor,  String currencyCode)?  $default,) {final _that = this;
switch (_that) {
case _InsightsState() when $default != null:
return $default(_that.month,_that.isCurrentMonth,_that.incomeMinor,_that.expenseMinor,_that.previousIncomeMinor,_that.previousExpenseMinor,_that.categories,_that.nonEssentialMinor,_that.currencyCode);case _:
  return null;

}
}

}

/// @nodoc


class _InsightsState extends InsightsState {
  const _InsightsState({required this.month, required this.isCurrentMonth, required this.incomeMinor, required this.expenseMinor, required this.previousIncomeMinor, required this.previousExpenseMinor, required  List<CategoryComparison> categories, required this.nonEssentialMinor, required this.currencyCode}): _categories = categories,super._();
  

/// First day of the month shown.
@override final  DateTime month;
@override final  bool isCurrentMonth;
@override final  int incomeMinor;
@override final  int expenseMinor;
@override final  int previousIncomeMinor;
@override final  int previousExpenseMinor;
/// Largest spending first.
 final  List<CategoryComparison> _categories;
/// Largest spending first.
@override List<CategoryComparison> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

/// Spending in non-essential categories this month: what Bad month
/// mode suggests trimming.
@override final  int nonEssentialMinor;
@override final  String currencyCode;

/// Create a copy of InsightsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InsightsStateCopyWith<_InsightsState> get copyWith => __$InsightsStateCopyWithImpl<_InsightsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InsightsState&&(identical(other.month, month) || other.month == month)&&(identical(other.isCurrentMonth, isCurrentMonth) || other.isCurrentMonth == isCurrentMonth)&&(identical(other.incomeMinor, incomeMinor) || other.incomeMinor == incomeMinor)&&(identical(other.expenseMinor, expenseMinor) || other.expenseMinor == expenseMinor)&&(identical(other.previousIncomeMinor, previousIncomeMinor) || other.previousIncomeMinor == previousIncomeMinor)&&(identical(other.previousExpenseMinor, previousExpenseMinor) || other.previousExpenseMinor == previousExpenseMinor)&&const DeepCollectionEquality().equals(other.categories, _categories)&&(identical(other.nonEssentialMinor, nonEssentialMinor) || other.nonEssentialMinor == nonEssentialMinor)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,month,isCurrentMonth,incomeMinor,expenseMinor,previousIncomeMinor,previousExpenseMinor,const DeepCollectionEquality().hash(_categories),nonEssentialMinor,currencyCode);
}

@override
String toString() {
    return 'InsightsState(month: $month, isCurrentMonth: $isCurrentMonth, incomeMinor: $incomeMinor, expenseMinor: $expenseMinor, previousIncomeMinor: $previousIncomeMinor, previousExpenseMinor: $previousExpenseMinor, categories: $categories, nonEssentialMinor: $nonEssentialMinor, currencyCode: $currencyCode)';
}


}

/// @nodoc
abstract mixin class _$InsightsStateCopyWith<$Res> implements $InsightsStateCopyWith<$Res> {
  factory _$InsightsStateCopyWith(_InsightsState value, $Res Function(_InsightsState) _then) = __$InsightsStateCopyWithImpl;
@override @useResult
$Res call({
 DateTime month, bool isCurrentMonth, int incomeMinor, int expenseMinor, int previousIncomeMinor, int previousExpenseMinor, List<CategoryComparison> categories, int nonEssentialMinor, String currencyCode
});




}
/// @nodoc
class __$InsightsStateCopyWithImpl<$Res>
    implements _$InsightsStateCopyWith<$Res> {
  __$InsightsStateCopyWithImpl(this._self, this._then);

  final _InsightsState _self;
  final $Res Function(_InsightsState) _then;

/// Create a copy of InsightsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? isCurrentMonth = null,Object? incomeMinor = null,Object? expenseMinor = null,Object? previousIncomeMinor = null,Object? previousExpenseMinor = null,Object? categories = null,Object? nonEssentialMinor = null,Object? currencyCode = null,}) {
  return _then(_InsightsState(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime,isCurrentMonth: null == isCurrentMonth ? _self.isCurrentMonth : isCurrentMonth // ignore: cast_nullable_to_non_nullable
as bool,incomeMinor: null == incomeMinor ? _self.incomeMinor : incomeMinor // ignore: cast_nullable_to_non_nullable
as int,expenseMinor: null == expenseMinor ? _self.expenseMinor : expenseMinor // ignore: cast_nullable_to_non_nullable
as int,previousIncomeMinor: null == previousIncomeMinor ? _self.previousIncomeMinor : previousIncomeMinor // ignore: cast_nullable_to_non_nullable
as int,previousExpenseMinor: null == previousExpenseMinor ? _self.previousExpenseMinor : previousExpenseMinor // ignore: cast_nullable_to_non_nullable
as int,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryComparison>,nonEssentialMinor: null == nonEssentialMinor ? _self.nonEssentialMinor : nonEssentialMinor // ignore: cast_nullable_to_non_nullable
as int,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
