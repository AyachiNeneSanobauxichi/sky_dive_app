// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'roster_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RosterView {

 Flight get flight; Roster get roster;/// 员工的可选身份来自这里（名单成员只带了当前身份）。
 List<FlightStaff> get staff; List<MainParachute> get parachutes;
/// Create a copy of RosterView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RosterViewCopyWith<RosterView> get copyWith => _$RosterViewCopyWithImpl<RosterView>(this as RosterView, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RosterView&&(identical(other.flight, flight) || other.flight == flight)&&(identical(other.roster, roster) || other.roster == roster)&&const DeepCollectionEquality().equals(other.staff, staff)&&const DeepCollectionEquality().equals(other.parachutes, parachutes));
}


@override
int get hashCode => Object.hash(runtimeType,flight,roster,const DeepCollectionEquality().hash(staff),const DeepCollectionEquality().hash(parachutes));

@override
String toString() {
  return 'RosterView(flight: $flight, roster: $roster, staff: $staff, parachutes: $parachutes)';
}


}

/// @nodoc
abstract mixin class $RosterViewCopyWith<$Res>  {
  factory $RosterViewCopyWith(RosterView value, $Res Function(RosterView) _then) = _$RosterViewCopyWithImpl;
@useResult
$Res call({
 Flight flight, Roster roster, List<FlightStaff> staff, List<MainParachute> parachutes
});


$FlightCopyWith<$Res> get flight;$RosterCopyWith<$Res> get roster;

}
/// @nodoc
class _$RosterViewCopyWithImpl<$Res>
    implements $RosterViewCopyWith<$Res> {
  _$RosterViewCopyWithImpl(this._self, this._then);

  final RosterView _self;
  final $Res Function(RosterView) _then;

/// Create a copy of RosterView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flight = null,Object? roster = null,Object? staff = null,Object? parachutes = null,}) {
  return _then(_self.copyWith(
flight: null == flight ? _self.flight : flight // ignore: cast_nullable_to_non_nullable
as Flight,roster: null == roster ? _self.roster : roster // ignore: cast_nullable_to_non_nullable
as Roster,staff: null == staff ? _self.staff : staff // ignore: cast_nullable_to_non_nullable
as List<FlightStaff>,parachutes: null == parachutes ? _self.parachutes : parachutes // ignore: cast_nullable_to_non_nullable
as List<MainParachute>,
  ));
}
/// Create a copy of RosterView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FlightCopyWith<$Res> get flight {
  
  return $FlightCopyWith<$Res>(_self.flight, (value) {
    return _then(_self.copyWith(flight: value));
  });
}/// Create a copy of RosterView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RosterCopyWith<$Res> get roster {
  
  return $RosterCopyWith<$Res>(_self.roster, (value) {
    return _then(_self.copyWith(roster: value));
  });
}
}


/// Adds pattern-matching-related methods to [RosterView].
extension RosterViewPatterns on RosterView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RosterView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RosterView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RosterView value)  $default,){
final _that = this;
switch (_that) {
case _RosterView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RosterView value)?  $default,){
final _that = this;
switch (_that) {
case _RosterView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Flight flight,  Roster roster,  List<FlightStaff> staff,  List<MainParachute> parachutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RosterView() when $default != null:
return $default(_that.flight,_that.roster,_that.staff,_that.parachutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Flight flight,  Roster roster,  List<FlightStaff> staff,  List<MainParachute> parachutes)  $default,) {final _that = this;
switch (_that) {
case _RosterView():
return $default(_that.flight,_that.roster,_that.staff,_that.parachutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Flight flight,  Roster roster,  List<FlightStaff> staff,  List<MainParachute> parachutes)?  $default,) {final _that = this;
switch (_that) {
case _RosterView() when $default != null:
return $default(_that.flight,_that.roster,_that.staff,_that.parachutes);case _:
  return null;

}
}

}

/// @nodoc


class _RosterView implements RosterView {
  const _RosterView({required this.flight, required this.roster, required final  List<FlightStaff> staff, required final  List<MainParachute> parachutes}): _staff = staff,_parachutes = parachutes;
  

@override final  Flight flight;
@override final  Roster roster;
/// 员工的可选身份来自这里（名单成员只带了当前身份）。
 final  List<FlightStaff> _staff;
/// 员工的可选身份来自这里（名单成员只带了当前身份）。
@override List<FlightStaff> get staff {
  if (_staff is EqualUnmodifiableListView) return _staff;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_staff);
}

 final  List<MainParachute> _parachutes;
@override List<MainParachute> get parachutes {
  if (_parachutes is EqualUnmodifiableListView) return _parachutes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parachutes);
}


/// Create a copy of RosterView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RosterViewCopyWith<_RosterView> get copyWith => __$RosterViewCopyWithImpl<_RosterView>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RosterView&&(identical(other.flight, flight) || other.flight == flight)&&(identical(other.roster, roster) || other.roster == roster)&&const DeepCollectionEquality().equals(other._staff, _staff)&&const DeepCollectionEquality().equals(other._parachutes, _parachutes));
}


@override
int get hashCode => Object.hash(runtimeType,flight,roster,const DeepCollectionEquality().hash(_staff),const DeepCollectionEquality().hash(_parachutes));

@override
String toString() {
  return 'RosterView(flight: $flight, roster: $roster, staff: $staff, parachutes: $parachutes)';
}


}

/// @nodoc
abstract mixin class _$RosterViewCopyWith<$Res> implements $RosterViewCopyWith<$Res> {
  factory _$RosterViewCopyWith(_RosterView value, $Res Function(_RosterView) _then) = __$RosterViewCopyWithImpl;
@override @useResult
$Res call({
 Flight flight, Roster roster, List<FlightStaff> staff, List<MainParachute> parachutes
});


@override $FlightCopyWith<$Res> get flight;@override $RosterCopyWith<$Res> get roster;

}
/// @nodoc
class __$RosterViewCopyWithImpl<$Res>
    implements _$RosterViewCopyWith<$Res> {
  __$RosterViewCopyWithImpl(this._self, this._then);

  final _RosterView _self;
  final $Res Function(_RosterView) _then;

/// Create a copy of RosterView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flight = null,Object? roster = null,Object? staff = null,Object? parachutes = null,}) {
  return _then(_RosterView(
flight: null == flight ? _self.flight : flight // ignore: cast_nullable_to_non_nullable
as Flight,roster: null == roster ? _self.roster : roster // ignore: cast_nullable_to_non_nullable
as Roster,staff: null == staff ? _self._staff : staff // ignore: cast_nullable_to_non_nullable
as List<FlightStaff>,parachutes: null == parachutes ? _self._parachutes : parachutes // ignore: cast_nullable_to_non_nullable
as List<MainParachute>,
  ));
}

/// Create a copy of RosterView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FlightCopyWith<$Res> get flight {
  
  return $FlightCopyWith<$Res>(_self.flight, (value) {
    return _then(_self.copyWith(flight: value));
  });
}/// Create a copy of RosterView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RosterCopyWith<$Res> get roster {
  
  return $RosterCopyWith<$Res>(_self.roster, (value) {
    return _then(_self.copyWith(roster: value));
  });
}
}

// dart format on
