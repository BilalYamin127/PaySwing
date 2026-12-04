// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quick_add_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuickAddState {

 TransactionType get type; String get amountText; int? get categoryId; int? get sourceId; String get note; DateTime get date; int? get editingId;/// Kept when editing a bill payment so the link is not lost.
 int? get recurringItemId; bool get isSaving; String? get error;
/// Create a copy of QuickAddState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuickAddStateCopyWith<QuickAddState> get copyWith => _$QuickAddStateCopyWithImpl<QuickAddState>(this as QuickAddState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as QuickAddState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuickAddState&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.amountText, _this.amountText) || other.amountText == _this.amountText)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.sourceId, _this.sourceId) || other.sourceId == _this.sourceId)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.editingId, _this.editingId) || other.editingId == _this.editingId)&&(identical(other.recurringItemId, _this.recurringItemId) || other.recurringItemId == _this.recurringItemId)&&(identical(other.isSaving, _this.isSaving) || other.isSaving == _this.isSaving)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as QuickAddState;
  return Object.hash(runtimeType,_this.type,_this.amountText,_this.categoryId,_this.sourceId,_this.note,_this.date,_this.editingId,_this.recurringItemId,_this.isSaving,_this.error);
}

@override
String toString() {
  final _this = this as QuickAddState;
  return 'QuickAddState(type: ${_this.type}, amountText: ${_this.amountText}, categoryId: ${_this.categoryId}, sourceId: ${_this.sourceId}, note: ${_this.note}, date: ${_this.date}, editingId: ${_this.editingId}, recurringItemId: ${_this.recurringItemId}, isSaving: ${_this.isSaving}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $QuickAddStateCopyWith<$Res>  {
  factory $QuickAddStateCopyWith(QuickAddState value, $Res Function(QuickAddState) _then) = _$QuickAddStateCopyWithImpl;
@useResult
$Res call({
 TransactionType type, String amountText, int? categoryId, int? sourceId, String note, DateTime date, int? editingId, int? recurringItemId, bool isSaving, String? error
});




}
/// @nodoc
class _$QuickAddStateCopyWithImpl<$Res>
    implements $QuickAddStateCopyWith<$Res> {
  _$QuickAddStateCopyWithImpl(this._self, this._then);

  final QuickAddState _self;
  final $Res Function(QuickAddState) _then;

/// Create a copy of QuickAddState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? amountText = null,Object? categoryId = freezed,Object? sourceId = freezed,Object? note = null,Object? date = null,Object? editingId = freezed,Object? recurringItemId = freezed,Object? isSaving = null,Object? error = freezed,}) {
  return _then(QuickAddState(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,amountText: null == amountText ? _self.amountText : amountText // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as int?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,editingId: freezed == editingId ? _self.editingId : editingId // ignore: cast_nullable_to_non_nullable
as int?,recurringItemId: freezed == recurringItemId ? _self.recurringItemId : recurringItemId // ignore: cast_nullable_to_non_nullable
as int?,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuickAddState].
extension QuickAddStatePatterns on QuickAddState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuickAddState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuickAddState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuickAddState value)  $default,){
final _that = this;
switch (_that) {
case _QuickAddState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuickAddState value)?  $default,){
final _that = this;
switch (_that) {
case _QuickAddState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TransactionType type,  String amountText,  int? categoryId,  int? sourceId,  String note,  DateTime date,  int? editingId,  int? recurringItemId,  bool isSaving,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuickAddState() when $default != null:
return $default(_that.type,_that.amountText,_that.categoryId,_that.sourceId,_that.note,_that.date,_that.editingId,_that.recurringItemId,_that.isSaving,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TransactionType type,  String amountText,  int? categoryId,  int? sourceId,  String note,  DateTime date,  int? editingId,  int? recurringItemId,  bool isSaving,  String? error)  $default,) {final _that = this;
switch (_that) {
case _QuickAddState():
return $default(_that.type,_that.amountText,_that.categoryId,_that.sourceId,_that.note,_that.date,_that.editingId,_that.recurringItemId,_that.isSaving,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TransactionType type,  String amountText,  int? categoryId,  int? sourceId,  String note,  DateTime date,  int? editingId,  int? recurringItemId,  bool isSaving,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _QuickAddState() when $default != null:
return $default(_that.type,_that.amountText,_that.categoryId,_that.sourceId,_that.note,_that.date,_that.editingId,_that.recurringItemId,_that.isSaving,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _QuickAddState extends QuickAddState {
  const _QuickAddState({required this.type, this.amountText = '', this.categoryId, this.sourceId, this.note = '', required this.date, this.editingId, this.recurringItemId, this.isSaving = false, this.error}): super._();
  

@override final  TransactionType type;
@override@JsonKey() final  String amountText;
@override final  int? categoryId;
@override final  int? sourceId;
@override@JsonKey() final  String note;
@override final  DateTime date;
@override final  int? editingId;
/// Kept when editing a bill payment so the link is not lost.
@override final  int? recurringItemId;
@override@JsonKey() final  bool isSaving;
@override final  String? error;

/// Create a copy of QuickAddState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuickAddStateCopyWith<_QuickAddState> get copyWith => __$QuickAddStateCopyWithImpl<_QuickAddState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuickAddState&&(identical(other.type, type) || other.type == type)&&(identical(other.amountText, amountText) || other.amountText == amountText)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.note, note) || other.note == note)&&(identical(other.date, date) || other.date == date)&&(identical(other.editingId, editingId) || other.editingId == editingId)&&(identical(other.recurringItemId, recurringItemId) || other.recurringItemId == recurringItemId)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,amountText,categoryId,sourceId,note,date,editingId,recurringItemId,isSaving,error);
}

@override
String toString() {
    return 'QuickAddState(type: $type, amountText: $amountText, categoryId: $categoryId, sourceId: $sourceId, note: $note, date: $date, editingId: $editingId, recurringItemId: $recurringItemId, isSaving: $isSaving, error: $error)';
}


}

/// @nodoc
abstract mixin class _$QuickAddStateCopyWith<$Res> implements $QuickAddStateCopyWith<$Res> {
  factory _$QuickAddStateCopyWith(_QuickAddState value, $Res Function(_QuickAddState) _then) = __$QuickAddStateCopyWithImpl;
@override @useResult
$Res call({
 TransactionType type, String amountText, int? categoryId, int? sourceId, String note, DateTime date, int? editingId, int? recurringItemId, bool isSaving, String? error
});




}
/// @nodoc
class __$QuickAddStateCopyWithImpl<$Res>
    implements _$QuickAddStateCopyWith<$Res> {
  __$QuickAddStateCopyWithImpl(this._self, this._then);

  final _QuickAddState _self;
  final $Res Function(_QuickAddState) _then;

/// Create a copy of QuickAddState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? amountText = null,Object? categoryId = freezed,Object? sourceId = freezed,Object? note = null,Object? date = null,Object? editingId = freezed,Object? recurringItemId = freezed,Object? isSaving = null,Object? error = freezed,}) {
  return _then(_QuickAddState(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,amountText: null == amountText ? _self.amountText : amountText // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as int?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,editingId: freezed == editingId ? _self.editingId : editingId // ignore: cast_nullable_to_non_nullable
as int?,recurringItemId: freezed == recurringItemId ? _self.recurringItemId : recurringItemId // ignore: cast_nullable_to_non_nullable
as int?,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
