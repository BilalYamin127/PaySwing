// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeState {

 DateTime get now; SafeToSpendResult get summary;/// What is safe to spend over the whole of today.
 int get dailyAllowanceMinor;/// Everyday spending recorded today (bill payments excluded).
 int get spentTodayMinor; AppSettings get settings; List<TransactionEntry> get recent; Map<int, Category> get categories; Map<int, IncomeSource> get sources; bool get isNewUser;
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateCopyWith<HomeState> get copyWith => _$HomeStateCopyWithImpl<HomeState>(this as HomeState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HomeState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState&&(identical(other.now, _this.now) || other.now == _this.now)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.dailyAllowanceMinor, _this.dailyAllowanceMinor) || other.dailyAllowanceMinor == _this.dailyAllowanceMinor)&&(identical(other.spentTodayMinor, _this.spentTodayMinor) || other.spentTodayMinor == _this.spentTodayMinor)&&(identical(other.settings, _this.settings) || other.settings == _this.settings)&&const DeepCollectionEquality().equals(other.recent, _this.recent)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&const DeepCollectionEquality().equals(other.sources, _this.sources)&&(identical(other.isNewUser, _this.isNewUser) || other.isNewUser == _this.isNewUser));
}


@override
int get hashCode {
  final _this = this as HomeState;
  return Object.hash(runtimeType,_this.now,_this.summary,_this.dailyAllowanceMinor,_this.spentTodayMinor,_this.settings,const DeepCollectionEquality().hash(_this.recent),const DeepCollectionEquality().hash(_this.categories),const DeepCollectionEquality().hash(_this.sources),_this.isNewUser);
}

@override
String toString() {
  final _this = this as HomeState;
  return 'HomeState(now: ${_this.now}, summary: ${_this.summary}, dailyAllowanceMinor: ${_this.dailyAllowanceMinor}, spentTodayMinor: ${_this.spentTodayMinor}, settings: ${_this.settings}, recent: ${_this.recent}, categories: ${_this.categories}, sources: ${_this.sources}, isNewUser: ${_this.isNewUser})';
}


}

/// @nodoc
abstract mixin class $HomeStateCopyWith<$Res>  {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) _then) = _$HomeStateCopyWithImpl;
@useResult
$Res call({
 DateTime now, SafeToSpendResult summary, int dailyAllowanceMinor, int spentTodayMinor, AppSettings settings, List<TransactionEntry> recent, Map<int, Category> categories, Map<int, IncomeSource> sources, bool isNewUser
});


$AppSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class _$HomeStateCopyWithImpl<$Res>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._self, this._then);

  final HomeState _self;
  final $Res Function(HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? now = null,Object? summary = null,Object? dailyAllowanceMinor = null,Object? spentTodayMinor = null,Object? settings = null,Object? recent = null,Object? categories = null,Object? sources = null,Object? isNewUser = null,}) {
  return _then(HomeState(
now: null == now ? _self.now : now // ignore: cast_nullable_to_non_nullable
as DateTime,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as SafeToSpendResult,dailyAllowanceMinor: null == dailyAllowanceMinor ? _self.dailyAllowanceMinor : dailyAllowanceMinor // ignore: cast_nullable_to_non_nullable
as int,spentTodayMinor: null == spentTodayMinor ? _self.spentTodayMinor : spentTodayMinor // ignore: cast_nullable_to_non_nullable
as int,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as AppSettings,recent: null == recent ? _self.recent : recent // ignore: cast_nullable_to_non_nullable
as List<TransactionEntry>,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as Map<int, Category>,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as Map<int, IncomeSource>,isNewUser: null == isNewUser ? _self.isNewUser : isNewUser // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<$Res> get settings {
  
  return $AppSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeState value)  $default,){
final _that = this;
switch (_that) {
case _HomeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeState value)?  $default,){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime now,  SafeToSpendResult summary,  int dailyAllowanceMinor,  int spentTodayMinor,  AppSettings settings,  List<TransactionEntry> recent,  Map<int, Category> categories,  Map<int, IncomeSource> sources,  bool isNewUser)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.now,_that.summary,_that.dailyAllowanceMinor,_that.spentTodayMinor,_that.settings,_that.recent,_that.categories,_that.sources,_that.isNewUser);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime now,  SafeToSpendResult summary,  int dailyAllowanceMinor,  int spentTodayMinor,  AppSettings settings,  List<TransactionEntry> recent,  Map<int, Category> categories,  Map<int, IncomeSource> sources,  bool isNewUser)  $default,) {final _that = this;
switch (_that) {
case _HomeState():
return $default(_that.now,_that.summary,_that.dailyAllowanceMinor,_that.spentTodayMinor,_that.settings,_that.recent,_that.categories,_that.sources,_that.isNewUser);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime now,  SafeToSpendResult summary,  int dailyAllowanceMinor,  int spentTodayMinor,  AppSettings settings,  List<TransactionEntry> recent,  Map<int, Category> categories,  Map<int, IncomeSource> sources,  bool isNewUser)?  $default,) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.now,_that.summary,_that.dailyAllowanceMinor,_that.spentTodayMinor,_that.settings,_that.recent,_that.categories,_that.sources,_that.isNewUser);case _:
  return null;

}
}

}

/// @nodoc


class _HomeState extends HomeState {
  const _HomeState({required this.now, required this.summary, required this.dailyAllowanceMinor, required this.spentTodayMinor, required this.settings, required  List<TransactionEntry> recent, required  Map<int, Category> categories, required  Map<int, IncomeSource> sources, required this.isNewUser}): _recent = recent,_categories = categories,_sources = sources,super._();
  

@override final  DateTime now;
@override final  SafeToSpendResult summary;
/// What is safe to spend over the whole of today.
@override final  int dailyAllowanceMinor;
/// Everyday spending recorded today (bill payments excluded).
@override final  int spentTodayMinor;
@override final  AppSettings settings;
 final  List<TransactionEntry> _recent;
@override List<TransactionEntry> get recent {
  if (_recent is EqualUnmodifiableListView) return _recent;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recent);
}

 final  Map<int, Category> _categories;
@override Map<int, Category> get categories {
  if (_categories is EqualUnmodifiableMapView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_categories);
}

 final  Map<int, IncomeSource> _sources;
@override Map<int, IncomeSource> get sources {
  if (_sources is EqualUnmodifiableMapView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_sources);
}

@override final  bool isNewUser;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeStateCopyWith<_HomeState> get copyWith => __$HomeStateCopyWithImpl<_HomeState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeState&&(identical(other.now, now) || other.now == now)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.dailyAllowanceMinor, dailyAllowanceMinor) || other.dailyAllowanceMinor == dailyAllowanceMinor)&&(identical(other.spentTodayMinor, spentTodayMinor) || other.spentTodayMinor == spentTodayMinor)&&(identical(other.settings, settings) || other.settings == settings)&&const DeepCollectionEquality().equals(other.recent, _recent)&&const DeepCollectionEquality().equals(other.categories, _categories)&&const DeepCollectionEquality().equals(other.sources, _sources)&&(identical(other.isNewUser, isNewUser) || other.isNewUser == isNewUser));
}


@override
int get hashCode {
    return Object.hash(runtimeType,now,summary,dailyAllowanceMinor,spentTodayMinor,settings,const DeepCollectionEquality().hash(_recent),const DeepCollectionEquality().hash(_categories),const DeepCollectionEquality().hash(_sources),isNewUser);
}

@override
String toString() {
    return 'HomeState(now: $now, summary: $summary, dailyAllowanceMinor: $dailyAllowanceMinor, spentTodayMinor: $spentTodayMinor, settings: $settings, recent: $recent, categories: $categories, sources: $sources, isNewUser: $isNewUser)';
}


}

/// @nodoc
abstract mixin class _$HomeStateCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$HomeStateCopyWith(_HomeState value, $Res Function(_HomeState) _then) = __$HomeStateCopyWithImpl;
@override @useResult
$Res call({
 DateTime now, SafeToSpendResult summary, int dailyAllowanceMinor, int spentTodayMinor, AppSettings settings, List<TransactionEntry> recent, Map<int, Category> categories, Map<int, IncomeSource> sources, bool isNewUser
});


@override $AppSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class __$HomeStateCopyWithImpl<$Res>
    implements _$HomeStateCopyWith<$Res> {
  __$HomeStateCopyWithImpl(this._self, this._then);

  final _HomeState _self;
  final $Res Function(_HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? now = null,Object? summary = null,Object? dailyAllowanceMinor = null,Object? spentTodayMinor = null,Object? settings = null,Object? recent = null,Object? categories = null,Object? sources = null,Object? isNewUser = null,}) {
  return _then(_HomeState(
now: null == now ? _self.now : now // ignore: cast_nullable_to_non_nullable
as DateTime,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as SafeToSpendResult,dailyAllowanceMinor: null == dailyAllowanceMinor ? _self.dailyAllowanceMinor : dailyAllowanceMinor // ignore: cast_nullable_to_non_nullable
as int,spentTodayMinor: null == spentTodayMinor ? _self.spentTodayMinor : spentTodayMinor // ignore: cast_nullable_to_non_nullable
as int,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as AppSettings,recent: null == recent ? _self._recent : recent // ignore: cast_nullable_to_non_nullable
as List<TransactionEntry>,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as Map<int, Category>,sources: null == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as Map<int, IncomeSource>,isNewUser: null == isNewUser ? _self.isNewUser : isNewUser // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of HomeState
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
