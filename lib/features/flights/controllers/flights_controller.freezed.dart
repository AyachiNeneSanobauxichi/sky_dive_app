// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flights_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FlightFilter {

/// 起止营业日（`yyyy-MM-dd`）。
 String get from; String get to;/// 跳伞地点；null = 全部。
 String? get baseId;/// true = 已执行，false = 未完成。
 bool get executed;
/// Create a copy of FlightFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightFilterCopyWith<FlightFilter> get copyWith => _$FlightFilterCopyWithImpl<FlightFilter>(this as FlightFilter, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlightFilter&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.executed, executed) || other.executed == executed));
}


@override
int get hashCode => Object.hash(runtimeType,from,to,baseId,executed);

@override
String toString() {
  return 'FlightFilter(from: $from, to: $to, baseId: $baseId, executed: $executed)';
}


}

/// @nodoc
abstract mixin class $FlightFilterCopyWith<$Res>  {
  factory $FlightFilterCopyWith(FlightFilter value, $Res Function(FlightFilter) _then) = _$FlightFilterCopyWithImpl;
@useResult
$Res call({
 String from, String to, String? baseId, bool executed
});




}
/// @nodoc
class _$FlightFilterCopyWithImpl<$Res>
    implements $FlightFilterCopyWith<$Res> {
  _$FlightFilterCopyWithImpl(this._self, this._then);

  final FlightFilter _self;
  final $Res Function(FlightFilter) _then;

/// Create a copy of FlightFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? from = null,Object? to = null,Object? baseId = freezed,Object? executed = null,}) {
  return _then(_self.copyWith(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,baseId: freezed == baseId ? _self.baseId : baseId // ignore: cast_nullable_to_non_nullable
as String?,executed: null == executed ? _self.executed : executed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FlightFilter].
extension FlightFilterPatterns on FlightFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlightFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlightFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlightFilter value)  $default,){
final _that = this;
switch (_that) {
case _FlightFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlightFilter value)?  $default,){
final _that = this;
switch (_that) {
case _FlightFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String from,  String to,  String? baseId,  bool executed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlightFilter() when $default != null:
return $default(_that.from,_that.to,_that.baseId,_that.executed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String from,  String to,  String? baseId,  bool executed)  $default,) {final _that = this;
switch (_that) {
case _FlightFilter():
return $default(_that.from,_that.to,_that.baseId,_that.executed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String from,  String to,  String? baseId,  bool executed)?  $default,) {final _that = this;
switch (_that) {
case _FlightFilter() when $default != null:
return $default(_that.from,_that.to,_that.baseId,_that.executed);case _:
  return null;

}
}

}

/// @nodoc


class _FlightFilter implements FlightFilter {
  const _FlightFilter({required this.from, required this.to, this.baseId, required this.executed});
  

/// 起止营业日（`yyyy-MM-dd`）。
@override final  String from;
@override final  String to;
/// 跳伞地点；null = 全部。
@override final  String? baseId;
/// true = 已执行，false = 未完成。
@override final  bool executed;

/// Create a copy of FlightFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightFilterCopyWith<_FlightFilter> get copyWith => __$FlightFilterCopyWithImpl<_FlightFilter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlightFilter&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.executed, executed) || other.executed == executed));
}


@override
int get hashCode => Object.hash(runtimeType,from,to,baseId,executed);

@override
String toString() {
  return 'FlightFilter(from: $from, to: $to, baseId: $baseId, executed: $executed)';
}


}

/// @nodoc
abstract mixin class _$FlightFilterCopyWith<$Res> implements $FlightFilterCopyWith<$Res> {
  factory _$FlightFilterCopyWith(_FlightFilter value, $Res Function(_FlightFilter) _then) = __$FlightFilterCopyWithImpl;
@override @useResult
$Res call({
 String from, String to, String? baseId, bool executed
});




}
/// @nodoc
class __$FlightFilterCopyWithImpl<$Res>
    implements _$FlightFilterCopyWith<$Res> {
  __$FlightFilterCopyWithImpl(this._self, this._then);

  final _FlightFilter _self;
  final $Res Function(_FlightFilter) _then;

/// Create a copy of FlightFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,Object? baseId = freezed,Object? executed = null,}) {
  return _then(_FlightFilter(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,baseId: freezed == baseId ? _self.baseId : baseId // ignore: cast_nullable_to_non_nullable
as String?,executed: null == executed ? _self.executed : executed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$FlightBoard {

 List<Flight> get flights; List<OperationalOption> get bases;/// 航班 id → 名单。读失败的航班没有条目，卡片上显示"—"。
 Map<String, Roster> get rosters;
/// Create a copy of FlightBoard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightBoardCopyWith<FlightBoard> get copyWith => _$FlightBoardCopyWithImpl<FlightBoard>(this as FlightBoard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlightBoard&&const DeepCollectionEquality().equals(other.flights, flights)&&const DeepCollectionEquality().equals(other.bases, bases)&&const DeepCollectionEquality().equals(other.rosters, rosters));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(flights),const DeepCollectionEquality().hash(bases),const DeepCollectionEquality().hash(rosters));

@override
String toString() {
  return 'FlightBoard(flights: $flights, bases: $bases, rosters: $rosters)';
}


}

/// @nodoc
abstract mixin class $FlightBoardCopyWith<$Res>  {
  factory $FlightBoardCopyWith(FlightBoard value, $Res Function(FlightBoard) _then) = _$FlightBoardCopyWithImpl;
@useResult
$Res call({
 List<Flight> flights, List<OperationalOption> bases, Map<String, Roster> rosters
});




}
/// @nodoc
class _$FlightBoardCopyWithImpl<$Res>
    implements $FlightBoardCopyWith<$Res> {
  _$FlightBoardCopyWithImpl(this._self, this._then);

  final FlightBoard _self;
  final $Res Function(FlightBoard) _then;

/// Create a copy of FlightBoard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flights = null,Object? bases = null,Object? rosters = null,}) {
  return _then(_self.copyWith(
flights: null == flights ? _self.flights : flights // ignore: cast_nullable_to_non_nullable
as List<Flight>,bases: null == bases ? _self.bases : bases // ignore: cast_nullable_to_non_nullable
as List<OperationalOption>,rosters: null == rosters ? _self.rosters : rosters // ignore: cast_nullable_to_non_nullable
as Map<String, Roster>,
  ));
}

}


/// Adds pattern-matching-related methods to [FlightBoard].
extension FlightBoardPatterns on FlightBoard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlightBoard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlightBoard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlightBoard value)  $default,){
final _that = this;
switch (_that) {
case _FlightBoard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlightBoard value)?  $default,){
final _that = this;
switch (_that) {
case _FlightBoard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Flight> flights,  List<OperationalOption> bases,  Map<String, Roster> rosters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlightBoard() when $default != null:
return $default(_that.flights,_that.bases,_that.rosters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Flight> flights,  List<OperationalOption> bases,  Map<String, Roster> rosters)  $default,) {final _that = this;
switch (_that) {
case _FlightBoard():
return $default(_that.flights,_that.bases,_that.rosters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Flight> flights,  List<OperationalOption> bases,  Map<String, Roster> rosters)?  $default,) {final _that = this;
switch (_that) {
case _FlightBoard() when $default != null:
return $default(_that.flights,_that.bases,_that.rosters);case _:
  return null;

}
}

}

/// @nodoc


class _FlightBoard implements FlightBoard {
  const _FlightBoard({required final  List<Flight> flights, required final  List<OperationalOption> bases, required final  Map<String, Roster> rosters}): _flights = flights,_bases = bases,_rosters = rosters;
  

 final  List<Flight> _flights;
@override List<Flight> get flights {
  if (_flights is EqualUnmodifiableListView) return _flights;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_flights);
}

 final  List<OperationalOption> _bases;
@override List<OperationalOption> get bases {
  if (_bases is EqualUnmodifiableListView) return _bases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bases);
}

/// 航班 id → 名单。读失败的航班没有条目，卡片上显示"—"。
 final  Map<String, Roster> _rosters;
/// 航班 id → 名单。读失败的航班没有条目，卡片上显示"—"。
@override Map<String, Roster> get rosters {
  if (_rosters is EqualUnmodifiableMapView) return _rosters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_rosters);
}


/// Create a copy of FlightBoard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightBoardCopyWith<_FlightBoard> get copyWith => __$FlightBoardCopyWithImpl<_FlightBoard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlightBoard&&const DeepCollectionEquality().equals(other._flights, _flights)&&const DeepCollectionEquality().equals(other._bases, _bases)&&const DeepCollectionEquality().equals(other._rosters, _rosters));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_flights),const DeepCollectionEquality().hash(_bases),const DeepCollectionEquality().hash(_rosters));

@override
String toString() {
  return 'FlightBoard(flights: $flights, bases: $bases, rosters: $rosters)';
}


}

/// @nodoc
abstract mixin class _$FlightBoardCopyWith<$Res> implements $FlightBoardCopyWith<$Res> {
  factory _$FlightBoardCopyWith(_FlightBoard value, $Res Function(_FlightBoard) _then) = __$FlightBoardCopyWithImpl;
@override @useResult
$Res call({
 List<Flight> flights, List<OperationalOption> bases, Map<String, Roster> rosters
});




}
/// @nodoc
class __$FlightBoardCopyWithImpl<$Res>
    implements _$FlightBoardCopyWith<$Res> {
  __$FlightBoardCopyWithImpl(this._self, this._then);

  final _FlightBoard _self;
  final $Res Function(_FlightBoard) _then;

/// Create a copy of FlightBoard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flights = null,Object? bases = null,Object? rosters = null,}) {
  return _then(_FlightBoard(
flights: null == flights ? _self._flights : flights // ignore: cast_nullable_to_non_nullable
as List<Flight>,bases: null == bases ? _self._bases : bases // ignore: cast_nullable_to_non_nullable
as List<OperationalOption>,rosters: null == rosters ? _self._rosters : rosters // ignore: cast_nullable_to_non_nullable
as Map<String, Roster>,
  ));
}


}

/// @nodoc
mixin _$FlightOptions {

 List<OperationalOption> get bases; List<OperationalOption> get aircraft;
/// Create a copy of FlightOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightOptionsCopyWith<FlightOptions> get copyWith => _$FlightOptionsCopyWithImpl<FlightOptions>(this as FlightOptions, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlightOptions&&const DeepCollectionEquality().equals(other.bases, bases)&&const DeepCollectionEquality().equals(other.aircraft, aircraft));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(bases),const DeepCollectionEquality().hash(aircraft));

@override
String toString() {
  return 'FlightOptions(bases: $bases, aircraft: $aircraft)';
}


}

/// @nodoc
abstract mixin class $FlightOptionsCopyWith<$Res>  {
  factory $FlightOptionsCopyWith(FlightOptions value, $Res Function(FlightOptions) _then) = _$FlightOptionsCopyWithImpl;
@useResult
$Res call({
 List<OperationalOption> bases, List<OperationalOption> aircraft
});




}
/// @nodoc
class _$FlightOptionsCopyWithImpl<$Res>
    implements $FlightOptionsCopyWith<$Res> {
  _$FlightOptionsCopyWithImpl(this._self, this._then);

  final FlightOptions _self;
  final $Res Function(FlightOptions) _then;

/// Create a copy of FlightOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bases = null,Object? aircraft = null,}) {
  return _then(_self.copyWith(
bases: null == bases ? _self.bases : bases // ignore: cast_nullable_to_non_nullable
as List<OperationalOption>,aircraft: null == aircraft ? _self.aircraft : aircraft // ignore: cast_nullable_to_non_nullable
as List<OperationalOption>,
  ));
}

}


/// Adds pattern-matching-related methods to [FlightOptions].
extension FlightOptionsPatterns on FlightOptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlightOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlightOptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlightOptions value)  $default,){
final _that = this;
switch (_that) {
case _FlightOptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlightOptions value)?  $default,){
final _that = this;
switch (_that) {
case _FlightOptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<OperationalOption> bases,  List<OperationalOption> aircraft)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlightOptions() when $default != null:
return $default(_that.bases,_that.aircraft);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<OperationalOption> bases,  List<OperationalOption> aircraft)  $default,) {final _that = this;
switch (_that) {
case _FlightOptions():
return $default(_that.bases,_that.aircraft);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<OperationalOption> bases,  List<OperationalOption> aircraft)?  $default,) {final _that = this;
switch (_that) {
case _FlightOptions() when $default != null:
return $default(_that.bases,_that.aircraft);case _:
  return null;

}
}

}

/// @nodoc


class _FlightOptions implements FlightOptions {
  const _FlightOptions({required final  List<OperationalOption> bases, required final  List<OperationalOption> aircraft}): _bases = bases,_aircraft = aircraft;
  

 final  List<OperationalOption> _bases;
@override List<OperationalOption> get bases {
  if (_bases is EqualUnmodifiableListView) return _bases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bases);
}

 final  List<OperationalOption> _aircraft;
@override List<OperationalOption> get aircraft {
  if (_aircraft is EqualUnmodifiableListView) return _aircraft;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_aircraft);
}


/// Create a copy of FlightOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightOptionsCopyWith<_FlightOptions> get copyWith => __$FlightOptionsCopyWithImpl<_FlightOptions>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlightOptions&&const DeepCollectionEquality().equals(other._bases, _bases)&&const DeepCollectionEquality().equals(other._aircraft, _aircraft));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_bases),const DeepCollectionEquality().hash(_aircraft));

@override
String toString() {
  return 'FlightOptions(bases: $bases, aircraft: $aircraft)';
}


}

/// @nodoc
abstract mixin class _$FlightOptionsCopyWith<$Res> implements $FlightOptionsCopyWith<$Res> {
  factory _$FlightOptionsCopyWith(_FlightOptions value, $Res Function(_FlightOptions) _then) = __$FlightOptionsCopyWithImpl;
@override @useResult
$Res call({
 List<OperationalOption> bases, List<OperationalOption> aircraft
});




}
/// @nodoc
class __$FlightOptionsCopyWithImpl<$Res>
    implements _$FlightOptionsCopyWith<$Res> {
  __$FlightOptionsCopyWithImpl(this._self, this._then);

  final _FlightOptions _self;
  final $Res Function(_FlightOptions) _then;

/// Create a copy of FlightOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bases = null,Object? aircraft = null,}) {
  return _then(_FlightOptions(
bases: null == bases ? _self._bases : bases // ignore: cast_nullable_to_non_nullable
as List<OperationalOption>,aircraft: null == aircraft ? _self._aircraft : aircraft // ignore: cast_nullable_to_non_nullable
as List<OperationalOption>,
  ));
}


}

// dart format on
