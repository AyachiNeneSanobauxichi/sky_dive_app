// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reservations_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReservationFilter {

 String get from; String get to; String get query; String? get baseId;/// true = 开放航班，false = 关闭航班。
 bool get showOpen;
/// Create a copy of ReservationFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReservationFilterCopyWith<ReservationFilter> get copyWith => _$ReservationFilterCopyWithImpl<ReservationFilter>(this as ReservationFilter, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReservationFilter&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.query, query) || other.query == query)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.showOpen, showOpen) || other.showOpen == showOpen));
}


@override
int get hashCode => Object.hash(runtimeType,from,to,query,baseId,showOpen);

@override
String toString() {
  return 'ReservationFilter(from: $from, to: $to, query: $query, baseId: $baseId, showOpen: $showOpen)';
}


}

/// @nodoc
abstract mixin class $ReservationFilterCopyWith<$Res>  {
  factory $ReservationFilterCopyWith(ReservationFilter value, $Res Function(ReservationFilter) _then) = _$ReservationFilterCopyWithImpl;
@useResult
$Res call({
 String from, String to, String query, String? baseId, bool showOpen
});




}
/// @nodoc
class _$ReservationFilterCopyWithImpl<$Res>
    implements $ReservationFilterCopyWith<$Res> {
  _$ReservationFilterCopyWithImpl(this._self, this._then);

  final ReservationFilter _self;
  final $Res Function(ReservationFilter) _then;

/// Create a copy of ReservationFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? from = null,Object? to = null,Object? query = null,Object? baseId = freezed,Object? showOpen = null,}) {
  return _then(_self.copyWith(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,baseId: freezed == baseId ? _self.baseId : baseId // ignore: cast_nullable_to_non_nullable
as String?,showOpen: null == showOpen ? _self.showOpen : showOpen // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ReservationFilter].
extension ReservationFilterPatterns on ReservationFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReservationFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReservationFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReservationFilter value)  $default,){
final _that = this;
switch (_that) {
case _ReservationFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReservationFilter value)?  $default,){
final _that = this;
switch (_that) {
case _ReservationFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String from,  String to,  String query,  String? baseId,  bool showOpen)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReservationFilter() when $default != null:
return $default(_that.from,_that.to,_that.query,_that.baseId,_that.showOpen);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String from,  String to,  String query,  String? baseId,  bool showOpen)  $default,) {final _that = this;
switch (_that) {
case _ReservationFilter():
return $default(_that.from,_that.to,_that.query,_that.baseId,_that.showOpen);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String from,  String to,  String query,  String? baseId,  bool showOpen)?  $default,) {final _that = this;
switch (_that) {
case _ReservationFilter() when $default != null:
return $default(_that.from,_that.to,_that.query,_that.baseId,_that.showOpen);case _:
  return null;

}
}

}

/// @nodoc


class _ReservationFilter implements ReservationFilter {
  const _ReservationFilter({required this.from, required this.to, this.query = "", this.baseId, this.showOpen = true});
  

@override final  String from;
@override final  String to;
@override@JsonKey() final  String query;
@override final  String? baseId;
/// true = 开放航班，false = 关闭航班。
@override@JsonKey() final  bool showOpen;

/// Create a copy of ReservationFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReservationFilterCopyWith<_ReservationFilter> get copyWith => __$ReservationFilterCopyWithImpl<_ReservationFilter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReservationFilter&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.query, query) || other.query == query)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.showOpen, showOpen) || other.showOpen == showOpen));
}


@override
int get hashCode => Object.hash(runtimeType,from,to,query,baseId,showOpen);

@override
String toString() {
  return 'ReservationFilter(from: $from, to: $to, query: $query, baseId: $baseId, showOpen: $showOpen)';
}


}

/// @nodoc
abstract mixin class _$ReservationFilterCopyWith<$Res> implements $ReservationFilterCopyWith<$Res> {
  factory _$ReservationFilterCopyWith(_ReservationFilter value, $Res Function(_ReservationFilter) _then) = __$ReservationFilterCopyWithImpl;
@override @useResult
$Res call({
 String from, String to, String query, String? baseId, bool showOpen
});




}
/// @nodoc
class __$ReservationFilterCopyWithImpl<$Res>
    implements _$ReservationFilterCopyWith<$Res> {
  __$ReservationFilterCopyWithImpl(this._self, this._then);

  final _ReservationFilter _self;
  final $Res Function(_ReservationFilter) _then;

/// Create a copy of ReservationFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,Object? query = null,Object? baseId = freezed,Object? showOpen = null,}) {
  return _then(_ReservationFilter(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,baseId: freezed == baseId ? _self.baseId : baseId // ignore: cast_nullable_to_non_nullable
as String?,showOpen: null == showOpen ? _self.showOpen : showOpen // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$ReservationBoard {

/// 非搜索模式下的航线。
 List<Slot> get slots;/// 搜索模式下的顾客。
 List<BookingSummary> get customers; bool get searching; List<OperationalOption> get bases; int? get overdueCount;
/// Create a copy of ReservationBoard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReservationBoardCopyWith<ReservationBoard> get copyWith => _$ReservationBoardCopyWithImpl<ReservationBoard>(this as ReservationBoard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReservationBoard&&const DeepCollectionEquality().equals(other.slots, slots)&&const DeepCollectionEquality().equals(other.customers, customers)&&(identical(other.searching, searching) || other.searching == searching)&&const DeepCollectionEquality().equals(other.bases, bases)&&(identical(other.overdueCount, overdueCount) || other.overdueCount == overdueCount));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(slots),const DeepCollectionEquality().hash(customers),searching,const DeepCollectionEquality().hash(bases),overdueCount);

@override
String toString() {
  return 'ReservationBoard(slots: $slots, customers: $customers, searching: $searching, bases: $bases, overdueCount: $overdueCount)';
}


}

/// @nodoc
abstract mixin class $ReservationBoardCopyWith<$Res>  {
  factory $ReservationBoardCopyWith(ReservationBoard value, $Res Function(ReservationBoard) _then) = _$ReservationBoardCopyWithImpl;
@useResult
$Res call({
 List<Slot> slots, List<BookingSummary> customers, bool searching, List<OperationalOption> bases, int? overdueCount
});




}
/// @nodoc
class _$ReservationBoardCopyWithImpl<$Res>
    implements $ReservationBoardCopyWith<$Res> {
  _$ReservationBoardCopyWithImpl(this._self, this._then);

  final ReservationBoard _self;
  final $Res Function(ReservationBoard) _then;

/// Create a copy of ReservationBoard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slots = null,Object? customers = null,Object? searching = null,Object? bases = null,Object? overdueCount = freezed,}) {
  return _then(_self.copyWith(
slots: null == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as List<Slot>,customers: null == customers ? _self.customers : customers // ignore: cast_nullable_to_non_nullable
as List<BookingSummary>,searching: null == searching ? _self.searching : searching // ignore: cast_nullable_to_non_nullable
as bool,bases: null == bases ? _self.bases : bases // ignore: cast_nullable_to_non_nullable
as List<OperationalOption>,overdueCount: freezed == overdueCount ? _self.overdueCount : overdueCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReservationBoard].
extension ReservationBoardPatterns on ReservationBoard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReservationBoard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReservationBoard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReservationBoard value)  $default,){
final _that = this;
switch (_that) {
case _ReservationBoard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReservationBoard value)?  $default,){
final _that = this;
switch (_that) {
case _ReservationBoard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Slot> slots,  List<BookingSummary> customers,  bool searching,  List<OperationalOption> bases,  int? overdueCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReservationBoard() when $default != null:
return $default(_that.slots,_that.customers,_that.searching,_that.bases,_that.overdueCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Slot> slots,  List<BookingSummary> customers,  bool searching,  List<OperationalOption> bases,  int? overdueCount)  $default,) {final _that = this;
switch (_that) {
case _ReservationBoard():
return $default(_that.slots,_that.customers,_that.searching,_that.bases,_that.overdueCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Slot> slots,  List<BookingSummary> customers,  bool searching,  List<OperationalOption> bases,  int? overdueCount)?  $default,) {final _that = this;
switch (_that) {
case _ReservationBoard() when $default != null:
return $default(_that.slots,_that.customers,_that.searching,_that.bases,_that.overdueCount);case _:
  return null;

}
}

}

/// @nodoc


class _ReservationBoard implements ReservationBoard {
  const _ReservationBoard({final  List<Slot> slots = const <Slot>[], final  List<BookingSummary> customers = const <BookingSummary>[], required this.searching, required final  List<OperationalOption> bases, this.overdueCount}): _slots = slots,_customers = customers,_bases = bases;
  

/// 非搜索模式下的航线。
 final  List<Slot> _slots;
/// 非搜索模式下的航线。
@override@JsonKey() List<Slot> get slots {
  if (_slots is EqualUnmodifiableListView) return _slots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_slots);
}

/// 搜索模式下的顾客。
 final  List<BookingSummary> _customers;
/// 搜索模式下的顾客。
@override@JsonKey() List<BookingSummary> get customers {
  if (_customers is EqualUnmodifiableListView) return _customers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_customers);
}

@override final  bool searching;
 final  List<OperationalOption> _bases;
@override List<OperationalOption> get bases {
  if (_bases is EqualUnmodifiableListView) return _bases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bases);
}

@override final  int? overdueCount;

/// Create a copy of ReservationBoard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReservationBoardCopyWith<_ReservationBoard> get copyWith => __$ReservationBoardCopyWithImpl<_ReservationBoard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReservationBoard&&const DeepCollectionEquality().equals(other._slots, _slots)&&const DeepCollectionEquality().equals(other._customers, _customers)&&(identical(other.searching, searching) || other.searching == searching)&&const DeepCollectionEquality().equals(other._bases, _bases)&&(identical(other.overdueCount, overdueCount) || other.overdueCount == overdueCount));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_slots),const DeepCollectionEquality().hash(_customers),searching,const DeepCollectionEquality().hash(_bases),overdueCount);

@override
String toString() {
  return 'ReservationBoard(slots: $slots, customers: $customers, searching: $searching, bases: $bases, overdueCount: $overdueCount)';
}


}

/// @nodoc
abstract mixin class _$ReservationBoardCopyWith<$Res> implements $ReservationBoardCopyWith<$Res> {
  factory _$ReservationBoardCopyWith(_ReservationBoard value, $Res Function(_ReservationBoard) _then) = __$ReservationBoardCopyWithImpl;
@override @useResult
$Res call({
 List<Slot> slots, List<BookingSummary> customers, bool searching, List<OperationalOption> bases, int? overdueCount
});




}
/// @nodoc
class __$ReservationBoardCopyWithImpl<$Res>
    implements _$ReservationBoardCopyWith<$Res> {
  __$ReservationBoardCopyWithImpl(this._self, this._then);

  final _ReservationBoard _self;
  final $Res Function(_ReservationBoard) _then;

/// Create a copy of ReservationBoard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slots = null,Object? customers = null,Object? searching = null,Object? bases = null,Object? overdueCount = freezed,}) {
  return _then(_ReservationBoard(
slots: null == slots ? _self._slots : slots // ignore: cast_nullable_to_non_nullable
as List<Slot>,customers: null == customers ? _self._customers : customers // ignore: cast_nullable_to_non_nullable
as List<BookingSummary>,searching: null == searching ? _self.searching : searching // ignore: cast_nullable_to_non_nullable
as bool,bases: null == bases ? _self._bases : bases // ignore: cast_nullable_to_non_nullable
as List<OperationalOption>,overdueCount: freezed == overdueCount ? _self.overdueCount : overdueCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
