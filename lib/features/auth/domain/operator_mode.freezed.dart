// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'operator_mode.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OperatorMode {

 bool get corrected; bool get managementEnabled; bool get managementAvailable;
/// Create a copy of OperatorMode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OperatorModeCopyWith<OperatorMode> get copyWith => _$OperatorModeCopyWithImpl<OperatorMode>(this as OperatorMode, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OperatorMode&&(identical(other.corrected, corrected) || other.corrected == corrected)&&(identical(other.managementEnabled, managementEnabled) || other.managementEnabled == managementEnabled)&&(identical(other.managementAvailable, managementAvailable) || other.managementAvailable == managementAvailable));
}


@override
int get hashCode => Object.hash(runtimeType,corrected,managementEnabled,managementAvailable);

@override
String toString() {
  return 'OperatorMode(corrected: $corrected, managementEnabled: $managementEnabled, managementAvailable: $managementAvailable)';
}


}

/// @nodoc
abstract mixin class $OperatorModeCopyWith<$Res>  {
  factory $OperatorModeCopyWith(OperatorMode value, $Res Function(OperatorMode) _then) = _$OperatorModeCopyWithImpl;
@useResult
$Res call({
 bool corrected, bool managementEnabled, bool managementAvailable
});




}
/// @nodoc
class _$OperatorModeCopyWithImpl<$Res>
    implements $OperatorModeCopyWith<$Res> {
  _$OperatorModeCopyWithImpl(this._self, this._then);

  final OperatorMode _self;
  final $Res Function(OperatorMode) _then;

/// Create a copy of OperatorMode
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


/// Adds pattern-matching-related methods to [OperatorMode].
extension OperatorModePatterns on OperatorMode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OperatorMode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OperatorMode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OperatorMode value)  $default,){
final _that = this;
switch (_that) {
case _OperatorMode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OperatorMode value)?  $default,){
final _that = this;
switch (_that) {
case _OperatorMode() when $default != null:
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
case _OperatorMode() when $default != null:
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
case _OperatorMode():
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
case _OperatorMode() when $default != null:
return $default(_that.corrected,_that.managementEnabled,_that.managementAvailable);case _:
  return null;

}
}

}

/// @nodoc


class _OperatorMode implements OperatorMode {
  const _OperatorMode({required this.corrected, required this.managementEnabled, required this.managementAvailable});
  

@override final  bool corrected;
@override final  bool managementEnabled;
@override final  bool managementAvailable;

/// Create a copy of OperatorMode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OperatorModeCopyWith<_OperatorMode> get copyWith => __$OperatorModeCopyWithImpl<_OperatorMode>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OperatorMode&&(identical(other.corrected, corrected) || other.corrected == corrected)&&(identical(other.managementEnabled, managementEnabled) || other.managementEnabled == managementEnabled)&&(identical(other.managementAvailable, managementAvailable) || other.managementAvailable == managementAvailable));
}


@override
int get hashCode => Object.hash(runtimeType,corrected,managementEnabled,managementAvailable);

@override
String toString() {
  return 'OperatorMode(corrected: $corrected, managementEnabled: $managementEnabled, managementAvailable: $managementAvailable)';
}


}

/// @nodoc
abstract mixin class _$OperatorModeCopyWith<$Res> implements $OperatorModeCopyWith<$Res> {
  factory _$OperatorModeCopyWith(_OperatorMode value, $Res Function(_OperatorMode) _then) = __$OperatorModeCopyWithImpl;
@override @useResult
$Res call({
 bool corrected, bool managementEnabled, bool managementAvailable
});




}
/// @nodoc
class __$OperatorModeCopyWithImpl<$Res>
    implements _$OperatorModeCopyWith<$Res> {
  __$OperatorModeCopyWithImpl(this._self, this._then);

  final _OperatorMode _self;
  final $Res Function(_OperatorMode) _then;

/// Create a copy of OperatorMode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? corrected = null,Object? managementEnabled = null,Object? managementAvailable = null,}) {
  return _then(_OperatorMode(
corrected: null == corrected ? _self.corrected : corrected // ignore: cast_nullable_to_non_nullable
as bool,managementEnabled: null == managementEnabled ? _self.managementEnabled : managementEnabled // ignore: cast_nullable_to_non_nullable
as bool,managementAvailable: null == managementAvailable ? _self.managementAvailable : managementAvailable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
