// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backup_snapshot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BackupSnapshot {

 String get app; int get formatVersion; DateTime get exportedAt; AppSettings get settings; List<Category> get categories; List<IncomeSource> get incomeSources; List<RecurringItem> get recurringItems; List<TransactionEntry> get transactions;
/// Create a copy of BackupSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSnapshotCopyWith<BackupSnapshot> get copyWith => _$BackupSnapshotCopyWithImpl<BackupSnapshot>(this as BackupSnapshot, _$identity);

  /// Serializes this BackupSnapshot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupSnapshot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSnapshot&&(identical(other.app, _this.app) || other.app == _this.app)&&(identical(other.formatVersion, _this.formatVersion) || other.formatVersion == _this.formatVersion)&&(identical(other.exportedAt, _this.exportedAt) || other.exportedAt == _this.exportedAt)&&(identical(other.settings, _this.settings) || other.settings == _this.settings)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&const DeepCollectionEquality().equals(other.incomeSources, _this.incomeSources)&&const DeepCollectionEquality().equals(other.recurringItems, _this.recurringItems)&&const DeepCollectionEquality().equals(other.transactions, _this.transactions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupSnapshot;
  return Object.hash(runtimeType,_this.app,_this.formatVersion,_this.exportedAt,_this.settings,const DeepCollectionEquality().hash(_this.categories),const DeepCollectionEquality().hash(_this.incomeSources),const DeepCollectionEquality().hash(_this.recurringItems),const DeepCollectionEquality().hash(_this.transactions));
}

@override
String toString() {
  final _this = this as BackupSnapshot;
  return 'BackupSnapshot(app: ${_this.app}, formatVersion: ${_this.formatVersion}, exportedAt: ${_this.exportedAt}, settings: ${_this.settings}, categories: ${_this.categories}, incomeSources: ${_this.incomeSources}, recurringItems: ${_this.recurringItems}, transactions: ${_this.transactions})';
}


}

/// @nodoc
abstract mixin class $BackupSnapshotCopyWith<$Res>  {
  factory $BackupSnapshotCopyWith(BackupSnapshot value, $Res Function(BackupSnapshot) _then) = _$BackupSnapshotCopyWithImpl;
@useResult
$Res call({
 String app, int formatVersion, DateTime exportedAt, AppSettings settings, List<Category> categories, List<IncomeSource> incomeSources, List<RecurringItem> recurringItems, List<TransactionEntry> transactions
});


$AppSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class _$BackupSnapshotCopyWithImpl<$Res>
    implements $BackupSnapshotCopyWith<$Res> {
  _$BackupSnapshotCopyWithImpl(this._self, this._then);

  final BackupSnapshot _self;
  final $Res Function(BackupSnapshot) _then;

/// Create a copy of BackupSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? app = null,Object? formatVersion = null,Object? exportedAt = null,Object? settings = null,Object? categories = null,Object? incomeSources = null,Object? recurringItems = null,Object? transactions = null,}) {
  return _then(BackupSnapshot(
app: null == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as String,formatVersion: null == formatVersion ? _self.formatVersion : formatVersion // ignore: cast_nullable_to_non_nullable
as int,exportedAt: null == exportedAt ? _self.exportedAt : exportedAt // ignore: cast_nullable_to_non_nullable
as DateTime,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as AppSettings,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,incomeSources: null == incomeSources ? _self.incomeSources : incomeSources // ignore: cast_nullable_to_non_nullable
as List<IncomeSource>,recurringItems: null == recurringItems ? _self.recurringItems : recurringItems // ignore: cast_nullable_to_non_nullable
as List<RecurringItem>,transactions: null == transactions ? _self.transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionEntry>,
  ));
}
/// Create a copy of BackupSnapshot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<$Res> get settings {
  
  return $AppSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [BackupSnapshot].
extension BackupSnapshotPatterns on BackupSnapshot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupSnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupSnapshot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupSnapshot value)  $default,){
final _that = this;
switch (_that) {
case _BackupSnapshot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupSnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _BackupSnapshot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String app,  int formatVersion,  DateTime exportedAt,  AppSettings settings,  List<Category> categories,  List<IncomeSource> incomeSources,  List<RecurringItem> recurringItems,  List<TransactionEntry> transactions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupSnapshot() when $default != null:
return $default(_that.app,_that.formatVersion,_that.exportedAt,_that.settings,_that.categories,_that.incomeSources,_that.recurringItems,_that.transactions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String app,  int formatVersion,  DateTime exportedAt,  AppSettings settings,  List<Category> categories,  List<IncomeSource> incomeSources,  List<RecurringItem> recurringItems,  List<TransactionEntry> transactions)  $default,) {final _that = this;
switch (_that) {
case _BackupSnapshot():
return $default(_that.app,_that.formatVersion,_that.exportedAt,_that.settings,_that.categories,_that.incomeSources,_that.recurringItems,_that.transactions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String app,  int formatVersion,  DateTime exportedAt,  AppSettings settings,  List<Category> categories,  List<IncomeSource> incomeSources,  List<RecurringItem> recurringItems,  List<TransactionEntry> transactions)?  $default,) {final _that = this;
switch (_that) {
case _BackupSnapshot() when $default != null:
return $default(_that.app,_that.formatVersion,_that.exportedAt,_that.settings,_that.categories,_that.incomeSources,_that.recurringItems,_that.transactions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupSnapshot implements BackupSnapshot {
  const _BackupSnapshot({this.app = 'PaySwing', required this.formatVersion, required this.exportedAt, required this.settings, required  List<Category> categories, required  List<IncomeSource> incomeSources, required  List<RecurringItem> recurringItems, required  List<TransactionEntry> transactions}): _categories = categories,_incomeSources = incomeSources,_recurringItems = recurringItems,_transactions = transactions;
  factory _BackupSnapshot.fromJson(Map<String, dynamic> json) => _$BackupSnapshotFromJson(json);

@override@JsonKey() final  String app;
@override final  int formatVersion;
@override final  DateTime exportedAt;
@override final  AppSettings settings;
 final  List<Category> _categories;
@override List<Category> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

 final  List<IncomeSource> _incomeSources;
@override List<IncomeSource> get incomeSources {
  if (_incomeSources is EqualUnmodifiableListView) return _incomeSources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_incomeSources);
}

 final  List<RecurringItem> _recurringItems;
@override List<RecurringItem> get recurringItems {
  if (_recurringItems is EqualUnmodifiableListView) return _recurringItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recurringItems);
}

 final  List<TransactionEntry> _transactions;
@override List<TransactionEntry> get transactions {
  if (_transactions is EqualUnmodifiableListView) return _transactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transactions);
}


/// Create a copy of BackupSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupSnapshotCopyWith<_BackupSnapshot> get copyWith => __$BackupSnapshotCopyWithImpl<_BackupSnapshot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupSnapshotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupSnapshot&&(identical(other.app, app) || other.app == app)&&(identical(other.formatVersion, formatVersion) || other.formatVersion == formatVersion)&&(identical(other.exportedAt, exportedAt) || other.exportedAt == exportedAt)&&(identical(other.settings, settings) || other.settings == settings)&&const DeepCollectionEquality().equals(other.categories, _categories)&&const DeepCollectionEquality().equals(other.incomeSources, _incomeSources)&&const DeepCollectionEquality().equals(other.recurringItems, _recurringItems)&&const DeepCollectionEquality().equals(other.transactions, _transactions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,app,formatVersion,exportedAt,settings,const DeepCollectionEquality().hash(_categories),const DeepCollectionEquality().hash(_incomeSources),const DeepCollectionEquality().hash(_recurringItems),const DeepCollectionEquality().hash(_transactions));
}

@override
String toString() {
    return 'BackupSnapshot(app: $app, formatVersion: $formatVersion, exportedAt: $exportedAt, settings: $settings, categories: $categories, incomeSources: $incomeSources, recurringItems: $recurringItems, transactions: $transactions)';
}


}

/// @nodoc
abstract mixin class _$BackupSnapshotCopyWith<$Res> implements $BackupSnapshotCopyWith<$Res> {
  factory _$BackupSnapshotCopyWith(_BackupSnapshot value, $Res Function(_BackupSnapshot) _then) = __$BackupSnapshotCopyWithImpl;
@override @useResult
$Res call({
 String app, int formatVersion, DateTime exportedAt, AppSettings settings, List<Category> categories, List<IncomeSource> incomeSources, List<RecurringItem> recurringItems, List<TransactionEntry> transactions
});


@override $AppSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class __$BackupSnapshotCopyWithImpl<$Res>
    implements _$BackupSnapshotCopyWith<$Res> {
  __$BackupSnapshotCopyWithImpl(this._self, this._then);

  final _BackupSnapshot _self;
  final $Res Function(_BackupSnapshot) _then;

/// Create a copy of BackupSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? app = null,Object? formatVersion = null,Object? exportedAt = null,Object? settings = null,Object? categories = null,Object? incomeSources = null,Object? recurringItems = null,Object? transactions = null,}) {
  return _then(_BackupSnapshot(
app: null == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as String,formatVersion: null == formatVersion ? _self.formatVersion : formatVersion // ignore: cast_nullable_to_non_nullable
as int,exportedAt: null == exportedAt ? _self.exportedAt : exportedAt // ignore: cast_nullable_to_non_nullable
as DateTime,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as AppSettings,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,incomeSources: null == incomeSources ? _self._incomeSources : incomeSources // ignore: cast_nullable_to_non_nullable
as List<IncomeSource>,recurringItems: null == recurringItems ? _self._recurringItems : recurringItems // ignore: cast_nullable_to_non_nullable
as List<RecurringItem>,transactions: null == transactions ? _self._transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionEntry>,
  ));
}

/// Create a copy of BackupSnapshot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<$Res> get settings {
  
  return $AppSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

// dart format on
