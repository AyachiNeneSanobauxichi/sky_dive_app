// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'registration_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RegistrationRecord {

 Participation get participation; BookingDetails get booking;
/// Create a copy of RegistrationRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegistrationRecordCopyWith<RegistrationRecord> get copyWith => _$RegistrationRecordCopyWithImpl<RegistrationRecord>(this as RegistrationRecord, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegistrationRecord&&(identical(other.participation, participation) || other.participation == participation)&&(identical(other.booking, booking) || other.booking == booking));
}


@override
int get hashCode => Object.hash(runtimeType,participation,booking);

@override
String toString() {
  return 'RegistrationRecord(participation: $participation, booking: $booking)';
}


}

/// @nodoc
abstract mixin class $RegistrationRecordCopyWith<$Res>  {
  factory $RegistrationRecordCopyWith(RegistrationRecord value, $Res Function(RegistrationRecord) _then) = _$RegistrationRecordCopyWithImpl;
@useResult
$Res call({
 Participation participation, BookingDetails booking
});


$ParticipationCopyWith<$Res> get participation;$BookingDetailsCopyWith<$Res> get booking;

}
/// @nodoc
class _$RegistrationRecordCopyWithImpl<$Res>
    implements $RegistrationRecordCopyWith<$Res> {
  _$RegistrationRecordCopyWithImpl(this._self, this._then);

  final RegistrationRecord _self;
  final $Res Function(RegistrationRecord) _then;

/// Create a copy of RegistrationRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? participation = null,Object? booking = null,}) {
  return _then(_self.copyWith(
participation: null == participation ? _self.participation : participation // ignore: cast_nullable_to_non_nullable
as Participation,booking: null == booking ? _self.booking : booking // ignore: cast_nullable_to_non_nullable
as BookingDetails,
  ));
}
/// Create a copy of RegistrationRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipationCopyWith<$Res> get participation {
  
  return $ParticipationCopyWith<$Res>(_self.participation, (value) {
    return _then(_self.copyWith(participation: value));
  });
}/// Create a copy of RegistrationRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingDetailsCopyWith<$Res> get booking {
  
  return $BookingDetailsCopyWith<$Res>(_self.booking, (value) {
    return _then(_self.copyWith(booking: value));
  });
}
}


/// Adds pattern-matching-related methods to [RegistrationRecord].
extension RegistrationRecordPatterns on RegistrationRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegistrationRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegistrationRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegistrationRecord value)  $default,){
final _that = this;
switch (_that) {
case _RegistrationRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegistrationRecord value)?  $default,){
final _that = this;
switch (_that) {
case _RegistrationRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Participation participation,  BookingDetails booking)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegistrationRecord() when $default != null:
return $default(_that.participation,_that.booking);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Participation participation,  BookingDetails booking)  $default,) {final _that = this;
switch (_that) {
case _RegistrationRecord():
return $default(_that.participation,_that.booking);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Participation participation,  BookingDetails booking)?  $default,) {final _that = this;
switch (_that) {
case _RegistrationRecord() when $default != null:
return $default(_that.participation,_that.booking);case _:
  return null;

}
}

}

/// @nodoc


class _RegistrationRecord implements RegistrationRecord {
  const _RegistrationRecord({required this.participation, required this.booking});
  

@override final  Participation participation;
@override final  BookingDetails booking;

/// Create a copy of RegistrationRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegistrationRecordCopyWith<_RegistrationRecord> get copyWith => __$RegistrationRecordCopyWithImpl<_RegistrationRecord>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegistrationRecord&&(identical(other.participation, participation) || other.participation == participation)&&(identical(other.booking, booking) || other.booking == booking));
}


@override
int get hashCode => Object.hash(runtimeType,participation,booking);

@override
String toString() {
  return 'RegistrationRecord(participation: $participation, booking: $booking)';
}


}

/// @nodoc
abstract mixin class _$RegistrationRecordCopyWith<$Res> implements $RegistrationRecordCopyWith<$Res> {
  factory _$RegistrationRecordCopyWith(_RegistrationRecord value, $Res Function(_RegistrationRecord) _then) = __$RegistrationRecordCopyWithImpl;
@override @useResult
$Res call({
 Participation participation, BookingDetails booking
});


@override $ParticipationCopyWith<$Res> get participation;@override $BookingDetailsCopyWith<$Res> get booking;

}
/// @nodoc
class __$RegistrationRecordCopyWithImpl<$Res>
    implements _$RegistrationRecordCopyWith<$Res> {
  __$RegistrationRecordCopyWithImpl(this._self, this._then);

  final _RegistrationRecord _self;
  final $Res Function(_RegistrationRecord) _then;

/// Create a copy of RegistrationRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? participation = null,Object? booking = null,}) {
  return _then(_RegistrationRecord(
participation: null == participation ? _self.participation : participation // ignore: cast_nullable_to_non_nullable
as Participation,booking: null == booking ? _self.booking : booking // ignore: cast_nullable_to_non_nullable
as BookingDetails,
  ));
}

/// Create a copy of RegistrationRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParticipationCopyWith<$Res> get participation {
  
  return $ParticipationCopyWith<$Res>(_self.participation, (value) {
    return _then(_self.copyWith(participation: value));
  });
}/// Create a copy of RegistrationRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingDetailsCopyWith<$Res> get booking {
  
  return $BookingDetailsCopyWith<$Res>(_self.booking, (value) {
    return _then(_self.copyWith(booking: value));
  });
}
}

// dart format on
