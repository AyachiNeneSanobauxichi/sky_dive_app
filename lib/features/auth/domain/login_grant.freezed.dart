// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_grant.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoginGrant {

 String get accessToken;/// 到期时间（服务端 ISO-8601 原串）。
 String get expiresAt;/// 是否必须先改密（临时密码首次登录）。
 bool get passwordChangeRequired; int get accountRevision;
/// Create a copy of LoginGrant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginGrantCopyWith<LoginGrant> get copyWith => _$LoginGrantCopyWithImpl<LoginGrant>(this as LoginGrant, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginGrant&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.passwordChangeRequired, passwordChangeRequired) || other.passwordChangeRequired == passwordChangeRequired)&&(identical(other.accountRevision, accountRevision) || other.accountRevision == accountRevision));
}


@override
int get hashCode => Object.hash(runtimeType,accessToken,expiresAt,passwordChangeRequired,accountRevision);

@override
String toString() {
  return 'LoginGrant(accessToken: $accessToken, expiresAt: $expiresAt, passwordChangeRequired: $passwordChangeRequired, accountRevision: $accountRevision)';
}


}

/// @nodoc
abstract mixin class $LoginGrantCopyWith<$Res>  {
  factory $LoginGrantCopyWith(LoginGrant value, $Res Function(LoginGrant) _then) = _$LoginGrantCopyWithImpl;
@useResult
$Res call({
 String accessToken, String expiresAt, bool passwordChangeRequired, int accountRevision
});




}
/// @nodoc
class _$LoginGrantCopyWithImpl<$Res>
    implements $LoginGrantCopyWith<$Res> {
  _$LoginGrantCopyWithImpl(this._self, this._then);

  final LoginGrant _self;
  final $Res Function(LoginGrant) _then;

/// Create a copy of LoginGrant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accessToken = null,Object? expiresAt = null,Object? passwordChangeRequired = null,Object? accountRevision = null,}) {
  return _then(_self.copyWith(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String,passwordChangeRequired: null == passwordChangeRequired ? _self.passwordChangeRequired : passwordChangeRequired // ignore: cast_nullable_to_non_nullable
as bool,accountRevision: null == accountRevision ? _self.accountRevision : accountRevision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginGrant].
extension LoginGrantPatterns on LoginGrant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginGrant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginGrant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginGrant value)  $default,){
final _that = this;
switch (_that) {
case _LoginGrant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginGrant value)?  $default,){
final _that = this;
switch (_that) {
case _LoginGrant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accessToken,  String expiresAt,  bool passwordChangeRequired,  int accountRevision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginGrant() when $default != null:
return $default(_that.accessToken,_that.expiresAt,_that.passwordChangeRequired,_that.accountRevision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accessToken,  String expiresAt,  bool passwordChangeRequired,  int accountRevision)  $default,) {final _that = this;
switch (_that) {
case _LoginGrant():
return $default(_that.accessToken,_that.expiresAt,_that.passwordChangeRequired,_that.accountRevision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accessToken,  String expiresAt,  bool passwordChangeRequired,  int accountRevision)?  $default,) {final _that = this;
switch (_that) {
case _LoginGrant() when $default != null:
return $default(_that.accessToken,_that.expiresAt,_that.passwordChangeRequired,_that.accountRevision);case _:
  return null;

}
}

}

/// @nodoc


class _LoginGrant implements LoginGrant {
  const _LoginGrant({required this.accessToken, required this.expiresAt, required this.passwordChangeRequired, required this.accountRevision});
  

@override final  String accessToken;
/// 到期时间（服务端 ISO-8601 原串）。
@override final  String expiresAt;
/// 是否必须先改密（临时密码首次登录）。
@override final  bool passwordChangeRequired;
@override final  int accountRevision;

/// Create a copy of LoginGrant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginGrantCopyWith<_LoginGrant> get copyWith => __$LoginGrantCopyWithImpl<_LoginGrant>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginGrant&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.passwordChangeRequired, passwordChangeRequired) || other.passwordChangeRequired == passwordChangeRequired)&&(identical(other.accountRevision, accountRevision) || other.accountRevision == accountRevision));
}


@override
int get hashCode => Object.hash(runtimeType,accessToken,expiresAt,passwordChangeRequired,accountRevision);

@override
String toString() {
  return 'LoginGrant(accessToken: $accessToken, expiresAt: $expiresAt, passwordChangeRequired: $passwordChangeRequired, accountRevision: $accountRevision)';
}


}

/// @nodoc
abstract mixin class _$LoginGrantCopyWith<$Res> implements $LoginGrantCopyWith<$Res> {
  factory _$LoginGrantCopyWith(_LoginGrant value, $Res Function(_LoginGrant) _then) = __$LoginGrantCopyWithImpl;
@override @useResult
$Res call({
 String accessToken, String expiresAt, bool passwordChangeRequired, int accountRevision
});




}
/// @nodoc
class __$LoginGrantCopyWithImpl<$Res>
    implements _$LoginGrantCopyWith<$Res> {
  __$LoginGrantCopyWithImpl(this._self, this._then);

  final _LoginGrant _self;
  final $Res Function(_LoginGrant) _then;

/// Create a copy of LoginGrant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accessToken = null,Object? expiresAt = null,Object? passwordChangeRequired = null,Object? accountRevision = null,}) {
  return _then(_LoginGrant(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String,passwordChangeRequired: null == passwordChangeRequired ? _self.passwordChangeRequired : passwordChangeRequired // ignore: cast_nullable_to_non_nullable
as bool,accountRevision: null == accountRevision ? _self.accountRevision : accountRevision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$SessionStatus {

 int get accountRevision; bool get passwordChangeRequired;
/// Create a copy of SessionStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionStatusCopyWith<SessionStatus> get copyWith => _$SessionStatusCopyWithImpl<SessionStatus>(this as SessionStatus, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionStatus&&(identical(other.accountRevision, accountRevision) || other.accountRevision == accountRevision)&&(identical(other.passwordChangeRequired, passwordChangeRequired) || other.passwordChangeRequired == passwordChangeRequired));
}


@override
int get hashCode => Object.hash(runtimeType,accountRevision,passwordChangeRequired);

@override
String toString() {
  return 'SessionStatus(accountRevision: $accountRevision, passwordChangeRequired: $passwordChangeRequired)';
}


}

/// @nodoc
abstract mixin class $SessionStatusCopyWith<$Res>  {
  factory $SessionStatusCopyWith(SessionStatus value, $Res Function(SessionStatus) _then) = _$SessionStatusCopyWithImpl;
@useResult
$Res call({
 int accountRevision, bool passwordChangeRequired
});




}
/// @nodoc
class _$SessionStatusCopyWithImpl<$Res>
    implements $SessionStatusCopyWith<$Res> {
  _$SessionStatusCopyWithImpl(this._self, this._then);

  final SessionStatus _self;
  final $Res Function(SessionStatus) _then;

/// Create a copy of SessionStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountRevision = null,Object? passwordChangeRequired = null,}) {
  return _then(_self.copyWith(
accountRevision: null == accountRevision ? _self.accountRevision : accountRevision // ignore: cast_nullable_to_non_nullable
as int,passwordChangeRequired: null == passwordChangeRequired ? _self.passwordChangeRequired : passwordChangeRequired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionStatus].
extension SessionStatusPatterns on SessionStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionStatus value)  $default,){
final _that = this;
switch (_that) {
case _SessionStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionStatus value)?  $default,){
final _that = this;
switch (_that) {
case _SessionStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int accountRevision,  bool passwordChangeRequired)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionStatus() when $default != null:
return $default(_that.accountRevision,_that.passwordChangeRequired);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int accountRevision,  bool passwordChangeRequired)  $default,) {final _that = this;
switch (_that) {
case _SessionStatus():
return $default(_that.accountRevision,_that.passwordChangeRequired);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int accountRevision,  bool passwordChangeRequired)?  $default,) {final _that = this;
switch (_that) {
case _SessionStatus() when $default != null:
return $default(_that.accountRevision,_that.passwordChangeRequired);case _:
  return null;

}
}

}

/// @nodoc


class _SessionStatus implements SessionStatus {
  const _SessionStatus({required this.accountRevision, required this.passwordChangeRequired});
  

@override final  int accountRevision;
@override final  bool passwordChangeRequired;

/// Create a copy of SessionStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionStatusCopyWith<_SessionStatus> get copyWith => __$SessionStatusCopyWithImpl<_SessionStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionStatus&&(identical(other.accountRevision, accountRevision) || other.accountRevision == accountRevision)&&(identical(other.passwordChangeRequired, passwordChangeRequired) || other.passwordChangeRequired == passwordChangeRequired));
}


@override
int get hashCode => Object.hash(runtimeType,accountRevision,passwordChangeRequired);

@override
String toString() {
  return 'SessionStatus(accountRevision: $accountRevision, passwordChangeRequired: $passwordChangeRequired)';
}


}

/// @nodoc
abstract mixin class _$SessionStatusCopyWith<$Res> implements $SessionStatusCopyWith<$Res> {
  factory _$SessionStatusCopyWith(_SessionStatus value, $Res Function(_SessionStatus) _then) = __$SessionStatusCopyWithImpl;
@override @useResult
$Res call({
 int accountRevision, bool passwordChangeRequired
});




}
/// @nodoc
class __$SessionStatusCopyWithImpl<$Res>
    implements _$SessionStatusCopyWith<$Res> {
  __$SessionStatusCopyWithImpl(this._self, this._then);

  final _SessionStatus _self;
  final $Res Function(_SessionStatus) _then;

/// Create a copy of SessionStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountRevision = null,Object? passwordChangeRequired = null,}) {
  return _then(_SessionStatus(
accountRevision: null == accountRevision ? _self.accountRevision : accountRevision // ignore: cast_nullable_to_non_nullable
as int,passwordChangeRequired: null == passwordChangeRequired ? _self.passwordChangeRequired : passwordChangeRequired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
