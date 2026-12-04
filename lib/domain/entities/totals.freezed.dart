// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'totals.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MonthTotal {

 int get year; int get month; TransactionType get type; int get totalMinor;
/// Create a copy of MonthTotal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthTotalCopyWith<MonthTotal> get copyWith => _$MonthTotalCopyWithImpl<MonthTotal>(this as MonthTotal, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MonthTotal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthTotal&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.totalMinor, _this.totalMinor) || other.totalMinor == _this.totalMinor));
}


@override
int get hashCode {
  final _this = this as MonthTotal;
  return Object.hash(runtimeType,_this.year,_this.month,_this.type,_this.totalMinor);
}

@override
String toString() {
  final _this = this as MonthTotal;
  return 'MonthTotal(year: ${_this.year}, month: ${_this.month}, type: ${_this.type}, totalMinor: ${_this.totalMinor})';
}


}

/// @nodoc
abstract mixin class $MonthTotalCopyWith<$Res>  {
  factory $MonthTotalCopyWith(MonthTotal value, $Res Function(MonthTotal) _then) = _$MonthTotalCopyWithImpl;
@useResult
$Res call({
 int year, int month, TransactionType type, int totalMinor
});




}
/// @nodoc
class _$MonthTotalCopyWithImpl<$Res>
    implements $MonthTotalCopyWith<$Res> {
  _$MonthTotalCopyWithImpl(this._self, this._then);

  final MonthTotal _self;
  final $Res Function(MonthTotal) _then;

/// Create a copy of MonthTotal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? month = null,Object? type = null,Object? totalMinor = null,}) {
  return _then(MonthTotal(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,totalMinor: null == totalMinor ? _self.totalMinor : totalMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MonthTotal].
extension MonthTotalPatterns on MonthTotal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthTotal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthTotal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthTotal value)  $default,){
final _that = this;
switch (_that) {
case _MonthTotal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthTotal value)?  $default,){
final _that = this;
switch (_that) {
case _MonthTotal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  int month,  TransactionType type,  int totalMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthTotal() when $default != null:
return $default(_that.year,_that.month,_that.type,_that.totalMinor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  int month,  TransactionType type,  int totalMinor)  $default,) {final _that = this;
switch (_that) {
case _MonthTotal():
return $default(_that.year,_that.month,_that.type,_that.totalMinor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  int month,  TransactionType type,  int totalMinor)?  $default,) {final _that = this;
switch (_that) {
case _MonthTotal() when $default != null:
return $default(_that.year,_that.month,_that.type,_that.totalMinor);case _:
  return null;

}
}

}

/// @nodoc


class _MonthTotal implements MonthTotal {
  const _MonthTotal({required this.year, required this.month, required this.type, required this.totalMinor});
  

@override final  int year;
@override final  int month;
@override final  TransactionType type;
@override final  int totalMinor;

/// Create a copy of MonthTotal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthTotalCopyWith<_MonthTotal> get copyWith => __$MonthTotalCopyWithImpl<_MonthTotal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthTotal&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.type, type) || other.type == type)&&(identical(other.totalMinor, totalMinor) || other.totalMinor == totalMinor));
}


@override
int get hashCode {
    return Object.hash(runtimeType,year,month,type,totalMinor);
}

@override
String toString() {
    return 'MonthTotal(year: $year, month: $month, type: $type, totalMinor: $totalMinor)';
}


}

/// @nodoc
abstract mixin class _$MonthTotalCopyWith<$Res> implements $MonthTotalCopyWith<$Res> {
  factory _$MonthTotalCopyWith(_MonthTotal value, $Res Function(_MonthTotal) _then) = __$MonthTotalCopyWithImpl;
@override @useResult
$Res call({
 int year, int month, TransactionType type, int totalMinor
});




}
/// @nodoc
class __$MonthTotalCopyWithImpl<$Res>
    implements _$MonthTotalCopyWith<$Res> {
  __$MonthTotalCopyWithImpl(this._self, this._then);

  final _MonthTotal _self;
  final $Res Function(_MonthTotal) _then;

/// Create a copy of MonthTotal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? month = null,Object? type = null,Object? totalMinor = null,}) {
  return _then(_MonthTotal(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,totalMinor: null == totalMinor ? _self.totalMinor : totalMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$CategoryTotal {

 int? get categoryId; int get totalMinor; int get count;
/// Create a copy of CategoryTotal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryTotalCopyWith<CategoryTotal> get copyWith => _$CategoryTotalCopyWithImpl<CategoryTotal>(this as CategoryTotal, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CategoryTotal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryTotal&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.totalMinor, _this.totalMinor) || other.totalMinor == _this.totalMinor)&&(identical(other.count, _this.count) || other.count == _this.count));
}


@override
int get hashCode {
  final _this = this as CategoryTotal;
  return Object.hash(runtimeType,_this.categoryId,_this.totalMinor,_this.count);
}

@override
String toString() {
  final _this = this as CategoryTotal;
  return 'CategoryTotal(categoryId: ${_this.categoryId}, totalMinor: ${_this.totalMinor}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $CategoryTotalCopyWith<$Res>  {
  factory $CategoryTotalCopyWith(CategoryTotal value, $Res Function(CategoryTotal) _then) = _$CategoryTotalCopyWithImpl;
@useResult
$Res call({
 int? categoryId, int totalMinor, int count
});




}
/// @nodoc
class _$CategoryTotalCopyWithImpl<$Res>
    implements $CategoryTotalCopyWith<$Res> {
  _$CategoryTotalCopyWithImpl(this._self, this._then);

  final CategoryTotal _self;
  final $Res Function(CategoryTotal) _then;

/// Create a copy of CategoryTotal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categoryId = freezed,Object? totalMinor = null,Object? count = null,}) {
  return _then(CategoryTotal(
categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,totalMinor: null == totalMinor ? _self.totalMinor : totalMinor // ignore: cast_nullable_to_non_nullable
as int,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryTotal].
extension CategoryTotalPatterns on CategoryTotal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryTotal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryTotal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryTotal value)  $default,){
final _that = this;
switch (_that) {
case _CategoryTotal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryTotal value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryTotal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? categoryId,  int totalMinor,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryTotal() when $default != null:
return $default(_that.categoryId,_that.totalMinor,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? categoryId,  int totalMinor,  int count)  $default,) {final _that = this;
switch (_that) {
case _CategoryTotal():
return $default(_that.categoryId,_that.totalMinor,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? categoryId,  int totalMinor,  int count)?  $default,) {final _that = this;
switch (_that) {
case _CategoryTotal() when $default != null:
return $default(_that.categoryId,_that.totalMinor,_that.count);case _:
  return null;

}
}

}

/// @nodoc


class _CategoryTotal implements CategoryTotal {
  const _CategoryTotal({this.categoryId, required this.totalMinor, required this.count});
  

@override final  int? categoryId;
@override final  int totalMinor;
@override final  int count;

/// Create a copy of CategoryTotal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryTotalCopyWith<_CategoryTotal> get copyWith => __$CategoryTotalCopyWithImpl<_CategoryTotal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryTotal&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.totalMinor, totalMinor) || other.totalMinor == totalMinor)&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode {
    return Object.hash(runtimeType,categoryId,totalMinor,count);
}

@override
String toString() {
    return 'CategoryTotal(categoryId: $categoryId, totalMinor: $totalMinor, count: $count)';
}


}

/// @nodoc
abstract mixin class _$CategoryTotalCopyWith<$Res> implements $CategoryTotalCopyWith<$Res> {
  factory _$CategoryTotalCopyWith(_CategoryTotal value, $Res Function(_CategoryTotal) _then) = __$CategoryTotalCopyWithImpl;
@override @useResult
$Res call({
 int? categoryId, int totalMinor, int count
});




}
/// @nodoc
class __$CategoryTotalCopyWithImpl<$Res>
    implements _$CategoryTotalCopyWith<$Res> {
  __$CategoryTotalCopyWithImpl(this._self, this._then);

  final _CategoryTotal _self;
  final $Res Function(_CategoryTotal) _then;

/// Create a copy of CategoryTotal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = freezed,Object? totalMinor = null,Object? count = null,}) {
  return _then(_CategoryTotal(
categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,totalMinor: null == totalMinor ? _self.totalMinor : totalMinor // ignore: cast_nullable_to_non_nullable
as int,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
