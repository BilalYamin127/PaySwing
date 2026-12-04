// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recurring_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RecurringItem {

 int? get id; String get name; int get amountMinor; BillFrequency get frequency; int get dueDay; int? get dueMonth; int? get categoryId; bool get isEssential; bool get reminderEnabled; DateTime? get lastPaidDueDate; bool get isActive;
/// Create a copy of RecurringItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecurringItemCopyWith<RecurringItem> get copyWith => _$RecurringItemCopyWithImpl<RecurringItem>(this as RecurringItem, _$identity);

  /// Serializes this RecurringItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecurringItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecurringItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.amountMinor, _this.amountMinor) || other.amountMinor == _this.amountMinor)&&(identical(other.frequency, _this.frequency) || other.frequency == _this.frequency)&&(identical(other.dueDay, _this.dueDay) || other.dueDay == _this.dueDay)&&(identical(other.dueMonth, _this.dueMonth) || other.dueMonth == _this.dueMonth)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.isEssential, _this.isEssential) || other.isEssential == _this.isEssential)&&(identical(other.reminderEnabled, _this.reminderEnabled) || other.reminderEnabled == _this.reminderEnabled)&&(identical(other.lastPaidDueDate, _this.lastPaidDueDate) || other.lastPaidDueDate == _this.lastPaidDueDate)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecurringItem;
  return Object.hash(runtimeType,_this.id,_this.name,_this.amountMinor,_this.frequency,_this.dueDay,_this.dueMonth,_this.categoryId,_this.isEssential,_this.reminderEnabled,_this.lastPaidDueDate,_this.isActive);
}

@override
String toString() {
  final _this = this as RecurringItem;
  return 'RecurringItem(id: ${_this.id}, name: ${_this.name}, amountMinor: ${_this.amountMinor}, frequency: ${_this.frequency}, dueDay: ${_this.dueDay}, dueMonth: ${_this.dueMonth}, categoryId: ${_this.categoryId}, isEssential: ${_this.isEssential}, reminderEnabled: ${_this.reminderEnabled}, lastPaidDueDate: ${_this.lastPaidDueDate}, isActive: ${_this.isActive})';
}


}

/// @nodoc
abstract mixin class $RecurringItemCopyWith<$Res>  {
  factory $RecurringItemCopyWith(RecurringItem value, $Res Function(RecurringItem) _then) = _$RecurringItemCopyWithImpl;
@useResult
$Res call({
 int? id, String name, int amountMinor, BillFrequency frequency, int dueDay, int? dueMonth, int? categoryId, bool isEssential, bool reminderEnabled, DateTime? lastPaidDueDate, bool isActive
});




}
/// @nodoc
class _$RecurringItemCopyWithImpl<$Res>
    implements $RecurringItemCopyWith<$Res> {
  _$RecurringItemCopyWithImpl(this._self, this._then);

  final RecurringItem _self;
  final $Res Function(RecurringItem) _then;

/// Create a copy of RecurringItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,Object? amountMinor = null,Object? frequency = null,Object? dueDay = null,Object? dueMonth = freezed,Object? categoryId = freezed,Object? isEssential = null,Object? reminderEnabled = null,Object? lastPaidDueDate = freezed,Object? isActive = null,}) {
  return _then(RecurringItem(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as BillFrequency,dueDay: null == dueDay ? _self.dueDay : dueDay // ignore: cast_nullable_to_non_nullable
as int,dueMonth: freezed == dueMonth ? _self.dueMonth : dueMonth // ignore: cast_nullable_to_non_nullable
as int?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,isEssential: null == isEssential ? _self.isEssential : isEssential // ignore: cast_nullable_to_non_nullable
as bool,reminderEnabled: null == reminderEnabled ? _self.reminderEnabled : reminderEnabled // ignore: cast_nullable_to_non_nullable
as bool,lastPaidDueDate: freezed == lastPaidDueDate ? _self.lastPaidDueDate : lastPaidDueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RecurringItem].
extension RecurringItemPatterns on RecurringItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecurringItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecurringItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecurringItem value)  $default,){
final _that = this;
switch (_that) {
case _RecurringItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecurringItem value)?  $default,){
final _that = this;
switch (_that) {
case _RecurringItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String name,  int amountMinor,  BillFrequency frequency,  int dueDay,  int? dueMonth,  int? categoryId,  bool isEssential,  bool reminderEnabled,  DateTime? lastPaidDueDate,  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecurringItem() when $default != null:
return $default(_that.id,_that.name,_that.amountMinor,_that.frequency,_that.dueDay,_that.dueMonth,_that.categoryId,_that.isEssential,_that.reminderEnabled,_that.lastPaidDueDate,_that.isActive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String name,  int amountMinor,  BillFrequency frequency,  int dueDay,  int? dueMonth,  int? categoryId,  bool isEssential,  bool reminderEnabled,  DateTime? lastPaidDueDate,  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _RecurringItem():
return $default(_that.id,_that.name,_that.amountMinor,_that.frequency,_that.dueDay,_that.dueMonth,_that.categoryId,_that.isEssential,_that.reminderEnabled,_that.lastPaidDueDate,_that.isActive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String name,  int amountMinor,  BillFrequency frequency,  int dueDay,  int? dueMonth,  int? categoryId,  bool isEssential,  bool reminderEnabled,  DateTime? lastPaidDueDate,  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _RecurringItem() when $default != null:
return $default(_that.id,_that.name,_that.amountMinor,_that.frequency,_that.dueDay,_that.dueMonth,_that.categoryId,_that.isEssential,_that.reminderEnabled,_that.lastPaidDueDate,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecurringItem implements RecurringItem {
  const _RecurringItem({this.id, required this.name, required this.amountMinor, required this.frequency, required this.dueDay, this.dueMonth, this.categoryId, this.isEssential = true, this.reminderEnabled = true, this.lastPaidDueDate, this.isActive = true});
  factory _RecurringItem.fromJson(Map<String, dynamic> json) => _$RecurringItemFromJson(json);

@override final  int? id;
@override final  String name;
@override final  int amountMinor;
@override final  BillFrequency frequency;
@override final  int dueDay;
@override final  int? dueMonth;
@override final  int? categoryId;
@override@JsonKey() final  bool isEssential;
@override@JsonKey() final  bool reminderEnabled;
@override final  DateTime? lastPaidDueDate;
@override@JsonKey() final  bool isActive;

/// Create a copy of RecurringItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecurringItemCopyWith<_RecurringItem> get copyWith => __$RecurringItemCopyWithImpl<_RecurringItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecurringItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecurringItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.amountMinor, amountMinor) || other.amountMinor == amountMinor)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&(identical(other.dueDay, dueDay) || other.dueDay == dueDay)&&(identical(other.dueMonth, dueMonth) || other.dueMonth == dueMonth)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.isEssential, isEssential) || other.isEssential == isEssential)&&(identical(other.reminderEnabled, reminderEnabled) || other.reminderEnabled == reminderEnabled)&&(identical(other.lastPaidDueDate, lastPaidDueDate) || other.lastPaidDueDate == lastPaidDueDate)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,amountMinor,frequency,dueDay,dueMonth,categoryId,isEssential,reminderEnabled,lastPaidDueDate,isActive);
}

@override
String toString() {
    return 'RecurringItem(id: $id, name: $name, amountMinor: $amountMinor, frequency: $frequency, dueDay: $dueDay, dueMonth: $dueMonth, categoryId: $categoryId, isEssential: $isEssential, reminderEnabled: $reminderEnabled, lastPaidDueDate: $lastPaidDueDate, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$RecurringItemCopyWith<$Res> implements $RecurringItemCopyWith<$Res> {
  factory _$RecurringItemCopyWith(_RecurringItem value, $Res Function(_RecurringItem) _then) = __$RecurringItemCopyWithImpl;
@override @useResult
$Res call({
 int? id, String name, int amountMinor, BillFrequency frequency, int dueDay, int? dueMonth, int? categoryId, bool isEssential, bool reminderEnabled, DateTime? lastPaidDueDate, bool isActive
});




}
/// @nodoc
class __$RecurringItemCopyWithImpl<$Res>
    implements _$RecurringItemCopyWith<$Res> {
  __$RecurringItemCopyWithImpl(this._self, this._then);

  final _RecurringItem _self;
  final $Res Function(_RecurringItem) _then;

/// Create a copy of RecurringItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,Object? amountMinor = null,Object? frequency = null,Object? dueDay = null,Object? dueMonth = freezed,Object? categoryId = freezed,Object? isEssential = null,Object? reminderEnabled = null,Object? lastPaidDueDate = freezed,Object? isActive = null,}) {
  return _then(_RecurringItem(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as BillFrequency,dueDay: null == dueDay ? _self.dueDay : dueDay // ignore: cast_nullable_to_non_nullable
as int,dueMonth: freezed == dueMonth ? _self.dueMonth : dueMonth // ignore: cast_nullable_to_non_nullable
as int?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,isEssential: null == isEssential ? _self.isEssential : isEssential // ignore: cast_nullable_to_non_nullable
as bool,reminderEnabled: null == reminderEnabled ? _self.reminderEnabled : reminderEnabled // ignore: cast_nullable_to_non_nullable
as bool,lastPaidDueDate: freezed == lastPaidDueDate ? _self.lastPaidDueDate : lastPaidDueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
