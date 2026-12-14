// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StaffSession {

 StaffAccount get account; BusinessRules get rules;
/// Create a copy of StaffSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffSessionCopyWith<StaffSession> get copyWith => _$StaffSessionCopyWithImpl<StaffSession>(this as StaffSession, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffSession&&(identical(other.account, account) || other.account == account)&&(identical(other.rules, rules) || other.rules == rules));
}


@override
int get hashCode => Object.hash(runtimeType,account,rules);

@override
String toString() {
  return 'StaffSession(account: $account, rules: $rules)';
}


}

/// @nodoc
abstract mixin class $StaffSessionCopyWith<$Res>  {
  factory $StaffSessionCopyWith(StaffSession value, $Res Function(StaffSession) _then) = _$StaffSessionCopyWithImpl;
@useResult
$Res call({
 StaffAccount account, BusinessRules rules
});


$StaffAccountCopyWith<$Res> get account;$BusinessRulesCopyWith<$Res> get rules;

}
/// @nodoc
class _$StaffSessionCopyWithImpl<$Res>
    implements $StaffSessionCopyWith<$Res> {
  _$StaffSessionCopyWithImpl(this._self, this._then);

  final StaffSession _self;
  final $Res Function(StaffSession) _then;

/// Create a copy of StaffSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? account = null,Object? rules = null,}) {
  return _then(_self.copyWith(
account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as StaffAccount,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as BusinessRules,
  ));
}
/// Create a copy of StaffSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StaffAccountCopyWith<$Res> get account {
  
  return $StaffAccountCopyWith<$Res>(_self.account, (value) {
    return _then(_self.copyWith(account: value));
  });
}/// Create a copy of StaffSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BusinessRulesCopyWith<$Res> get rules {
  
  return $BusinessRulesCopyWith<$Res>(_self.rules, (value) {
    return _then(_self.copyWith(rules: value));
  });
}
}


/// Adds pattern-matching-related methods to [StaffSession].
extension StaffSessionPatterns on StaffSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffSession value)  $default,){
final _that = this;
switch (_that) {
case _StaffSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffSession value)?  $default,){
final _that = this;
switch (_that) {
case _StaffSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StaffAccount account,  BusinessRules rules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffSession() when $default != null:
return $default(_that.account,_that.rules);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StaffAccount account,  BusinessRules rules)  $default,) {final _that = this;
switch (_that) {
case _StaffSession():
return $default(_that.account,_that.rules);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StaffAccount account,  BusinessRules rules)?  $default,) {final _that = this;
switch (_that) {
case _StaffSession() when $default != null:
return $default(_that.account,_that.rules);case _:
  return null;

}
}

}

/// @nodoc


class _StaffSession extends StaffSession {
  const _StaffSession({required this.account, required this.rules}): super._();
  

@override final  StaffAccount account;
@override final  BusinessRules rules;

/// Create a copy of StaffSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffSessionCopyWith<_StaffSession> get copyWith => __$StaffSessionCopyWithImpl<_StaffSession>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffSession&&(identical(other.account, account) || other.account == account)&&(identical(other.rules, rules) || other.rules == rules));
}


@override
int get hashCode => Object.hash(runtimeType,account,rules);

@override
String toString() {
  return 'StaffSession(account: $account, rules: $rules)';
}


}

/// @nodoc
abstract mixin class _$StaffSessionCopyWith<$Res> implements $StaffSessionCopyWith<$Res> {
  factory _$StaffSessionCopyWith(_StaffSession value, $Res Function(_StaffSession) _then) = __$StaffSessionCopyWithImpl;
@override @useResult
$Res call({
 StaffAccount account, BusinessRules rules
});


@override $StaffAccountCopyWith<$Res> get account;@override $BusinessRulesCopyWith<$Res> get rules;

}
/// @nodoc
class __$StaffSessionCopyWithImpl<$Res>
    implements _$StaffSessionCopyWith<$Res> {
  __$StaffSessionCopyWithImpl(this._self, this._then);

  final _StaffSession _self;
  final $Res Function(_StaffSession) _then;

/// Create a copy of StaffSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? account = null,Object? rules = null,}) {
  return _then(_StaffSession(
account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as StaffAccount,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as BusinessRules,
  ));
}

/// Create a copy of StaffSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StaffAccountCopyWith<$Res> get account {
  
  return $StaffAccountCopyWith<$Res>(_self.account, (value) {
    return _then(_self.copyWith(account: value));
  });
}/// Create a copy of StaffSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BusinessRulesCopyWith<$Res> get rules {
  
  return $BusinessRulesCopyWith<$Res>(_self.rules, (value) {
    return _then(_self.copyWith(rules: value));
  });
}
}

// dart format on
