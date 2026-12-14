// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'operator_mode_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OperatorModeDto {

 bool get corrected; bool get managementEnabled; bool get managementAvailable;
/// Create a copy of OperatorModeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OperatorModeDtoCopyWith<OperatorModeDto> get copyWith => _$OperatorModeDtoCopyWithImpl<OperatorModeDto>(this as OperatorModeDto, _$identity);

  /// Serializes this OperatorModeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OperatorModeDto&&(identical(other.corrected, corrected) || other.corrected == corrected)&&(identical(other.managementEnabled, managementEnabled) || other.managementEnabled == managementEnabled)&&(identical(other.managementAvailable, managementAvailable) || other.managementAvailable == managementAvailable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,corrected,managementEnabled,managementAvailable);

@override
String toString() {
  return 'OperatorModeDto(corrected: $corrected, managementEnabled: $managementEnabled, managementAvailable: $managementAvailable)';
}


}

/// @nodoc
abstract mixin class $OperatorModeDtoCopyWith<$Res>  {
  factory $OperatorModeDtoCopyWith(OperatorModeDto value, $Res Function(OperatorModeDto) _then) = _$OperatorModeDtoCopyWithImpl;
@useResult
$Res call({
 bool corrected, bool managementEnabled, bool managementAvailable
});




}
/// @nodoc
class _$OperatorModeDtoCopyWithImpl<$Res>
    implements $OperatorModeDtoCopyWith<$Res> {
  _$OperatorModeDtoCopyWithImpl(this._self, this._then);

  final OperatorModeDto _self;
  final $Res Function(OperatorModeDto) _then;

/// Create a copy of OperatorModeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? corrected = null,Object? managementEnabled = null,Object? managementAvailable = null,}) {
  return _then(_self.copyWith(
corrected: null == corrected ? _self.corrected : corrected // ignore: cast_nullable_to_non_nullable
as bool,managementEnabled: null == managementEnabled ? _self.managementEnabled : managementEnabled // ignore: cast_nullable_to_non_nullable
as bool,managementAvailable: null == managementAvailable ? _self.managementAvailable : managementAvailable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OperatorModeDto].
extension OperatorModeDtoPatterns on OperatorModeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OperatorModeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OperatorModeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OperatorModeDto value)  $default,){
final _that = this;
switch (_that) {
case _OperatorModeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OperatorModeDto value)?  $default,){
final _that = this;
switch (_that) {
case _OperatorModeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool corrected,  bool managementEnabled,  bool managementAvailable)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OperatorModeDto() when $default != null:
return $default(_that.corrected,_that.managementEnabled,_that.managementAvailable);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool corrected,  bool managementEnabled,  bool managementAvailable)  $default,) {final _that = this;
switch (_that) {
case _OperatorModeDto():
return $default(_that.corrected,_that.managementEnabled,_that.managementAvailable);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool corrected,  bool managementEnabled,  bool managementAvailable)?  $default,) {final _that = this;
switch (_that) {
case _OperatorModeDto() when $default != null:
return $default(_that.corrected,_that.managementEnabled,_that.managementAvailable);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OperatorModeDto extends OperatorModeDto {
  const _OperatorModeDto({this.corrected = false, this.managementEnabled = false, this.managementAvailable = false}): super._();
  factory _OperatorModeDto.fromJson(Map<String, dynamic> json) => _$OperatorModeDtoFromJson(json);

@override@JsonKey() final  bool corrected;
@override@JsonKey() final  bool managementEnabled;
@override@JsonKey() final  bool managementAvailable;

/// Create a copy of OperatorModeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OperatorModeDtoCopyWith<_OperatorModeDto> get copyWith => __$OperatorModeDtoCopyWithImpl<_OperatorModeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OperatorModeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OperatorModeDto&&(identical(other.corrected, corrected) || other.corrected == corrected)&&(identical(other.managementEnabled, managementEnabled) || other.managementEnabled == managementEnabled)&&(identical(other.managementAvailable, managementAvailable) || other.managementAvailable == managementAvailable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,corrected,managementEnabled,managementAvailable);

@override
String toString() {
  return 'OperatorModeDto(corrected: $corrected, managementEnabled: $managementEnabled, managementAvailable: $managementAvailable)';
}


}

/// @nodoc
abstract mixin class _$OperatorModeDtoCopyWith<$Res> implements $OperatorModeDtoCopyWith<$Res> {
  factory _$OperatorModeDtoCopyWith(_OperatorModeDto value, $Res Function(_OperatorModeDto) _then) = __$OperatorModeDtoCopyWithImpl;
@override @useResult
$Res call({
 bool corrected, bool managementEnabled, bool managementAvailable
});




}
/// @nodoc
class __$OperatorModeDtoCopyWithImpl<$Res>
    implements _$OperatorModeDtoCopyWith<$Res> {
  __$OperatorModeDtoCopyWithImpl(this._self, this._then);

  final _OperatorModeDto _self;
  final $Res Function(_OperatorModeDto) _then;

/// Create a copy of OperatorModeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? corrected = null,Object? managementEnabled = null,Object? managementAvailable = null,}) {
  return _then(_OperatorModeDto(
corrected: null == corrected ? _self.corrected : corrected // ignore: cast_nullable_to_non_nullable
as bool,managementEnabled: null == managementEnabled ? _self.managementEnabled : managementEnabled // ignore: cast_nullable_to_non_nullable
as bool,managementAvailable: null == managementAvailable ? _self.managementAvailable : managementAvailable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
