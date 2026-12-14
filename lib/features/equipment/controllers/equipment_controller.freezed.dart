// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'equipment_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MainPoolState {

 List<MainPoolItem> get items; List<PackingCount> get counts;
/// Create a copy of MainPoolState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MainPoolStateCopyWith<MainPoolState> get copyWith => _$MainPoolStateCopyWithImpl<MainPoolState>(this as MainPoolState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MainPoolState&&const DeepCollectionEquality().equals(other.items, items)&&const DeepCollectionEquality().equals(other.counts, counts));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),const DeepCollectionEquality().hash(counts));

@override
String toString() {
  return 'MainPoolState(items: $items, counts: $counts)';
}


}

/// @nodoc
abstract mixin class $MainPoolStateCopyWith<$Res>  {
  factory $MainPoolStateCopyWith(MainPoolState value, $Res Function(MainPoolState) _then) = _$MainPoolStateCopyWithImpl;
@useResult
$Res call({
 List<MainPoolItem> items, List<PackingCount> counts
});




}
/// @nodoc
class _$MainPoolStateCopyWithImpl<$Res>
    implements $MainPoolStateCopyWith<$Res> {
  _$MainPoolStateCopyWithImpl(this._self, this._then);

  final MainPoolState _self;
  final $Res Function(MainPoolState) _then;

/// Create a copy of MainPoolState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? counts = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<MainPoolItem>,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as List<PackingCount>,
  ));
}

}


/// Adds pattern-matching-related methods to [MainPoolState].
extension MainPoolStatePatterns on MainPoolState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MainPoolState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MainPoolState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MainPoolState value)  $default,){
final _that = this;
switch (_that) {
case _MainPoolState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MainPoolState value)?  $default,){
final _that = this;
switch (_that) {
case _MainPoolState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MainPoolItem> items,  List<PackingCount> counts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MainPoolState() when $default != null:
return $default(_that.items,_that.counts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MainPoolItem> items,  List<PackingCount> counts)  $default,) {final _that = this;
switch (_that) {
case _MainPoolState():
return $default(_that.items,_that.counts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MainPoolItem> items,  List<PackingCount> counts)?  $default,) {final _that = this;
switch (_that) {
case _MainPoolState() when $default != null:
return $default(_that.items,_that.counts);case _:
  return null;

}
}

}

/// @nodoc


class _MainPoolState implements MainPoolState {
  const _MainPoolState({required final  List<MainPoolItem> items, required final  List<PackingCount> counts}): _items = items,_counts = counts;
  

 final  List<MainPoolItem> _items;
@override List<MainPoolItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<PackingCount> _counts;
@override List<PackingCount> get counts {
  if (_counts is EqualUnmodifiableListView) return _counts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_counts);
}


/// Create a copy of MainPoolState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MainPoolStateCopyWith<_MainPoolState> get copyWith => __$MainPoolStateCopyWithImpl<_MainPoolState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MainPoolState&&const DeepCollectionEquality().equals(other._items, _items)&&const DeepCollectionEquality().equals(other._counts, _counts));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_counts));

@override
String toString() {
  return 'MainPoolState(items: $items, counts: $counts)';
}


}

/// @nodoc
abstract mixin class _$MainPoolStateCopyWith<$Res> implements $MainPoolStateCopyWith<$Res> {
  factory _$MainPoolStateCopyWith(_MainPoolState value, $Res Function(_MainPoolState) _then) = __$MainPoolStateCopyWithImpl;
@override @useResult
$Res call({
 List<MainPoolItem> items, List<PackingCount> counts
});




}
/// @nodoc
class __$MainPoolStateCopyWithImpl<$Res>
    implements _$MainPoolStateCopyWith<$Res> {
  __$MainPoolStateCopyWithImpl(this._self, this._then);

  final _MainPoolState _self;
  final $Res Function(_MainPoolState) _then;

/// Create a copy of MainPoolState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? counts = null,}) {
  return _then(_MainPoolState(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<MainPoolItem>,counts: null == counts ? _self._counts : counts // ignore: cast_nullable_to_non_nullable
as List<PackingCount>,
  ));
}


}

/// @nodoc
mixin _$GearFilter {

 String get query;/// null = 全部。
 GearCategory? get category;
/// Create a copy of GearFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearFilterCopyWith<GearFilter> get copyWith => _$GearFilterCopyWithImpl<GearFilter>(this as GearFilter, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearFilter&&(identical(other.query, query) || other.query == query)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,query,category);

@override
String toString() {
  return 'GearFilter(query: $query, category: $category)';
}


}

/// @nodoc
abstract mixin class $GearFilterCopyWith<$Res>  {
  factory $GearFilterCopyWith(GearFilter value, $Res Function(GearFilter) _then) = _$GearFilterCopyWithImpl;
@useResult
$Res call({
 String query, GearCategory? category
});




}
/// @nodoc
class _$GearFilterCopyWithImpl<$Res>
    implements $GearFilterCopyWith<$Res> {
  _$GearFilterCopyWithImpl(this._self, this._then);

  final GearFilter _self;
  final $Res Function(GearFilter) _then;

/// Create a copy of GearFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? category = freezed,}) {
  return _then(_self.copyWith(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as GearCategory?,
  ));
}

}


/// Adds pattern-matching-related methods to [GearFilter].
extension GearFilterPatterns on GearFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GearFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GearFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GearFilter value)  $default,){
final _that = this;
switch (_that) {
case _GearFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GearFilter value)?  $default,){
final _that = this;
switch (_that) {
case _GearFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query,  GearCategory? category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GearFilter() when $default != null:
return $default(_that.query,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query,  GearCategory? category)  $default,) {final _that = this;
switch (_that) {
case _GearFilter():
return $default(_that.query,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query,  GearCategory? category)?  $default,) {final _that = this;
switch (_that) {
case _GearFilter() when $default != null:
return $default(_that.query,_that.category);case _:
  return null;

}
}

}

/// @nodoc


class _GearFilter implements GearFilter {
  const _GearFilter({this.query = "", this.category});
  

@override@JsonKey() final  String query;
/// null = 全部。
@override final  GearCategory? category;

/// Create a copy of GearFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearFilterCopyWith<_GearFilter> get copyWith => __$GearFilterCopyWithImpl<_GearFilter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GearFilter&&(identical(other.query, query) || other.query == query)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,query,category);

@override
String toString() {
  return 'GearFilter(query: $query, category: $category)';
}


}

/// @nodoc
abstract mixin class _$GearFilterCopyWith<$Res> implements $GearFilterCopyWith<$Res> {
  factory _$GearFilterCopyWith(_GearFilter value, $Res Function(_GearFilter) _then) = __$GearFilterCopyWithImpl;
@override @useResult
$Res call({
 String query, GearCategory? category
});




}
/// @nodoc
class __$GearFilterCopyWithImpl<$Res>
    implements _$GearFilterCopyWith<$Res> {
  __$GearFilterCopyWithImpl(this._self, this._then);

  final _GearFilter _self;
  final $Res Function(_GearFilter) _then;

/// Create a copy of GearFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? category = freezed,}) {
  return _then(_GearFilter(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as GearCategory?,
  ));
}


}

/// @nodoc
mixin _$GearDetail {

 Gear get gear; List<GearHistory> get history;
/// Create a copy of GearDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearDetailCopyWith<GearDetail> get copyWith => _$GearDetailCopyWithImpl<GearDetail>(this as GearDetail, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearDetail&&(identical(other.gear, gear) || other.gear == gear)&&const DeepCollectionEquality().equals(other.history, history));
}


@override
int get hashCode => Object.hash(runtimeType,gear,const DeepCollectionEquality().hash(history));

@override
String toString() {
  return 'GearDetail(gear: $gear, history: $history)';
}


}

/// @nodoc
abstract mixin class $GearDetailCopyWith<$Res>  {
  factory $GearDetailCopyWith(GearDetail value, $Res Function(GearDetail) _then) = _$GearDetailCopyWithImpl;
@useResult
$Res call({
 Gear gear, List<GearHistory> history
});


$GearCopyWith<$Res> get gear;

}
/// @nodoc
class _$GearDetailCopyWithImpl<$Res>
    implements $GearDetailCopyWith<$Res> {
  _$GearDetailCopyWithImpl(this._self, this._then);

  final GearDetail _self;
  final $Res Function(GearDetail) _then;

/// Create a copy of GearDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gear = null,Object? history = null,}) {
  return _then(_self.copyWith(
gear: null == gear ? _self.gear : gear // ignore: cast_nullable_to_non_nullable
as Gear,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<GearHistory>,
  ));
}
/// Create a copy of GearDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearCopyWith<$Res> get gear {
  
  return $GearCopyWith<$Res>(_self.gear, (value) {
    return _then(_self.copyWith(gear: value));
  });
}
}


/// Adds pattern-matching-related methods to [GearDetail].
extension GearDetailPatterns on GearDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GearDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GearDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GearDetail value)  $default,){
final _that = this;
switch (_that) {
case _GearDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GearDetail value)?  $default,){
final _that = this;
switch (_that) {
case _GearDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Gear gear,  List<GearHistory> history)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GearDetail() when $default != null:
return $default(_that.gear,_that.history);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Gear gear,  List<GearHistory> history)  $default,) {final _that = this;
switch (_that) {
case _GearDetail():
return $default(_that.gear,_that.history);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Gear gear,  List<GearHistory> history)?  $default,) {final _that = this;
switch (_that) {
case _GearDetail() when $default != null:
return $default(_that.gear,_that.history);case _:
  return null;

}
}

}

/// @nodoc


class _GearDetail implements GearDetail {
  const _GearDetail({required this.gear, required final  List<GearHistory> history}): _history = history;
  

@override final  Gear gear;
 final  List<GearHistory> _history;
@override List<GearHistory> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}


/// Create a copy of GearDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearDetailCopyWith<_GearDetail> get copyWith => __$GearDetailCopyWithImpl<_GearDetail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GearDetail&&(identical(other.gear, gear) || other.gear == gear)&&const DeepCollectionEquality().equals(other._history, _history));
}


@override
int get hashCode => Object.hash(runtimeType,gear,const DeepCollectionEquality().hash(_history));

@override
String toString() {
  return 'GearDetail(gear: $gear, history: $history)';
}


}

/// @nodoc
abstract mixin class _$GearDetailCopyWith<$Res> implements $GearDetailCopyWith<$Res> {
  factory _$GearDetailCopyWith(_GearDetail value, $Res Function(_GearDetail) _then) = __$GearDetailCopyWithImpl;
@override @useResult
$Res call({
 Gear gear, List<GearHistory> history
});


@override $GearCopyWith<$Res> get gear;

}
/// @nodoc
class __$GearDetailCopyWithImpl<$Res>
    implements _$GearDetailCopyWith<$Res> {
  __$GearDetailCopyWithImpl(this._self, this._then);

  final _GearDetail _self;
  final $Res Function(_GearDetail) _then;

/// Create a copy of GearDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gear = null,Object? history = null,}) {
  return _then(_GearDetail(
gear: null == gear ? _self.gear : gear // ignore: cast_nullable_to_non_nullable
as Gear,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<GearHistory>,
  ));
}

/// Create a copy of GearDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearCopyWith<$Res> get gear {
  
  return $GearCopyWith<$Res>(_self.gear, (value) {
    return _then(_self.copyWith(gear: value));
  });
}
}

// dart format on
