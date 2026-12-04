// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'income_source.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$IncomeSource {

 int? get id; String get name; int get expectedAmountMinor; IncomeFrequency get frequency; DateTime? get nextExpectedDate; bool get isActive;
/// Create a copy of IncomeSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IncomeSourceCopyWith<IncomeSource> get copyWith => _$IncomeSourceCopyWithImpl<IncomeSource>(this as IncomeSource, _$identity);

  /// Serializes this IncomeSource to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IncomeSource;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IncomeSource&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.expectedAmountMinor, _this.expectedAmountMinor) || other.expectedAmountMinor == _this.expectedAmountMinor)&&(identical(other.frequency, _this.frequency) || other.frequency == _this.frequency)&&(identical(other.nextExpectedDate, _this.nextExpectedDate) || other.nextExpectedDate == _this.nextExpectedDate)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IncomeSource;
  return Object.hash(runtimeType,_this.id,_this.name,_this.expectedAmountMinor,_this.frequency,_this.nextExpectedDate,_this.isActive);
}

@override
String toString() {
  final _this = this as IncomeSource;
  return 'IncomeSource(id: ${_this.id}, name: ${_this.name}, expectedAmountMinor: ${_this.expectedAmountMinor}, frequency: ${_this.frequency}, nextExpectedDate: ${_this.nextExpectedDate}, isActive: ${_this.isActive})';
}


}

/// @nodoc
abstract mixin class $IncomeSourceCopyWith<$Res>  {
  factory $IncomeSourceCopyWith(IncomeSource value, $Res Function(IncomeSource) _then) = _$IncomeSourceCopyWithImpl;
@useResult
$Res call({
 int? id, String name, int expectedAmountMinor, IncomeFrequency frequency, DateTime? nextExpectedDate, bool isActive
});




}
/// @nodoc
class _$IncomeSourceCopyWithImpl<$Res>
    implements $IncomeSourceCopyWith<$Res> {
  _$IncomeSourceCopyWithImpl(this._self, this._then);

  final IncomeSource _self;
  final $Res Function(IncomeSource) _then;

/// Create a copy of IncomeSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,Object? expectedAmountMinor = null,Object? frequency = null,Object? nextExpectedDate = freezed,Object? isActive = null,}) {
  return _then(IncomeSource(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,expectedAmountMinor: null == expectedAmountMinor ? _self.expectedAmountMinor : expectedAmountMinor // ignore: cast_nullable_to_non_nullable
as int,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as IncomeFrequency,nextExpectedDate: freezed == nextExpectedDate ? _self.nextExpectedDate : nextExpectedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [IncomeSource].
extension IncomeSourcePatterns on IncomeSource {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IncomeSource value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IncomeSource() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IncomeSource value)  $default,){
final _that = this;
switch (_that) {
case _IncomeSource():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IncomeSource value)?  $default,){
final _that = this;
switch (_that) {
case _IncomeSource() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String name,  int expectedAmountMinor,  IncomeFrequency frequency,  DateTime? nextExpectedDate,  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IncomeSource() when $default != null:
return $default(_that.id,_that.name,_that.expectedAmountMinor,_that.frequency,_that.nextExpectedDate,_that.isActive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String name,  int expectedAmountMinor,  IncomeFrequency frequency,  DateTime? nextExpectedDate,  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _IncomeSource():
return $default(_that.id,_that.name,_that.expectedAmountMinor,_that.frequency,_that.nextExpectedDate,_that.isActive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String name,  int expectedAmountMinor,  IncomeFrequency frequency,  DateTime? nextExpectedDate,  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _IncomeSource() when $default != null:
return $default(_that.id,_that.name,_that.expectedAmountMinor,_that.frequency,_that.nextExpectedDate,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IncomeSource implements IncomeSource {
  const _IncomeSource({this.id, required this.name, this.expectedAmountMinor = 0, required this.frequency, this.nextExpectedDate, this.isActive = true});
  factory _IncomeSource.fromJson(Map<String, dynamic> json) => _$IncomeSourceFromJson(json);

@override final  int? id;
@override final  String name;
@override@JsonKey() final  int expectedAmountMinor;
@override final  IncomeFrequency frequency;
@override final  DateTime? nextExpectedDate;
@override@JsonKey() final  bool isActive;

/// Create a copy of IncomeSource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IncomeSourceCopyWith<_IncomeSource> get copyWith => __$IncomeSourceCopyWithImpl<_IncomeSource>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IncomeSourceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IncomeSource&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.expectedAmountMinor, expectedAmountMinor) || other.expectedAmountMinor == expectedAmountMinor)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&(identical(other.nextExpectedDate, nextExpectedDate) || other.nextExpectedDate == nextExpectedDate)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,expectedAmountMinor,frequency,nextExpectedDate,isActive);
}

@override
String toString() {
    return 'IncomeSource(id: $id, name: $name, expectedAmountMinor: $expectedAmountMinor, frequency: $frequency, nextExpectedDate: $nextExpectedDate, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$IncomeSourceCopyWith<$Res> implements $IncomeSourceCopyWith<$Res> {
  factory _$IncomeSourceCopyWith(_IncomeSource value, $Res Function(_IncomeSource) _then) = __$IncomeSourceCopyWithImpl;
@override @useResult
$Res call({
 int? id, String name, int expectedAmountMinor, IncomeFrequency frequency, DateTime? nextExpectedDate, bool isActive
});




}
/// @nodoc
class __$IncomeSourceCopyWithImpl<$Res>
    implements _$IncomeSourceCopyWith<$Res> {
  __$IncomeSourceCopyWithImpl(this._self, this._then);

  final _IncomeSource _self;
  final $Res Function(_IncomeSource) _then;

/// Create a copy of IncomeSource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,Object? expectedAmountMinor = null,Object? frequency = null,Object? nextExpectedDate = freezed,Object? isActive = null,}) {
  return _then(_IncomeSource(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,expectedAmountMinor: null == expectedAmountMinor ? _self.expectedAmountMinor : expectedAmountMinor // ignore: cast_nullable_to_non_nullable
as int,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as IncomeFrequency,nextExpectedDate: freezed == nextExpectedDate ? _self.nextExpectedDate : nextExpectedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
