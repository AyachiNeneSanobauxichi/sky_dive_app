// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState()';
}


}

/// @nodoc
class $AuthStateCopyWith<$Res>  {
$AuthStateCopyWith(AuthState _, $Res Function(AuthState) __);
}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Unauthenticated value)?  unauthenticated,TResult Function( PasswordChangeRequired value)?  passwordChangeRequired,TResult Function( Authenticated value)?  authenticated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Unauthenticated() when unauthenticated != null:
return unauthenticated(_that);case PasswordChangeRequired() when passwordChangeRequired != null:
return passwordChangeRequired(_that);case Authenticated() when authenticated != null:
return authenticated(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Unauthenticated value)  unauthenticated,required TResult Function( PasswordChangeRequired value)  passwordChangeRequired,required TResult Function( Authenticated value)  authenticated,}){
final _that = this;
switch (_that) {
case Unauthenticated():
return unauthenticated(_that);case PasswordChangeRequired():
return passwordChangeRequired(_that);case Authenticated():
return authenticated(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Unauthenticated value)?  unauthenticated,TResult? Function( PasswordChangeRequired value)?  passwordChangeRequired,TResult? Function( Authenticated value)?  authenticated,}){
final _that = this;
switch (_that) {
case Unauthenticated() when unauthenticated != null:
return unauthenticated(_that);case PasswordChangeRequired() when passwordChangeRequired != null:
return passwordChangeRequired(_that);case Authenticated() when authenticated != null:
return authenticated(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( SignedOutReason reason)?  unauthenticated,TResult Function( int accountRevision)?  passwordChangeRequired,TResult Function( StaffSession session)?  authenticated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Unauthenticated() when unauthenticated != null:
return unauthenticated(_that.reason);case PasswordChangeRequired() when passwordChangeRequired != null:
return passwordChangeRequired(_that.accountRevision);case Authenticated() when authenticated != null:
return authenticated(_that.session);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( SignedOutReason reason)  unauthenticated,required TResult Function( int accountRevision)  passwordChangeRequired,required TResult Function( StaffSession session)  authenticated,}) {final _that = this;
switch (_that) {
case Unauthenticated():
return unauthenticated(_that.reason);case PasswordChangeRequired():
return passwordChangeRequired(_that.accountRevision);case Authenticated():
return authenticated(_that.session);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( SignedOutReason reason)?  unauthenticated,TResult? Function( int accountRevision)?  passwordChangeRequired,TResult? Function( StaffSession session)?  authenticated,}) {final _that = this;
switch (_that) {
case Unauthenticated() when unauthenticated != null:
return unauthenticated(_that.reason);case PasswordChangeRequired() when passwordChangeRequired != null:
return passwordChangeRequired(_that.accountRevision);case Authenticated() when authenticated != null:
return authenticated(_that.session);case _:
  return null;

}
}

}

/// @nodoc


class Unauthenticated extends AuthState {
  const Unauthenticated({this.reason = SignedOutReason.none}): super._();
  

@JsonKey() final  SignedOutReason reason;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnauthenticatedCopyWith<Unauthenticated> get copyWith => _$UnauthenticatedCopyWithImpl<Unauthenticated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Unauthenticated&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'AuthState.unauthenticated(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $UnauthenticatedCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory $UnauthenticatedCopyWith(Unauthenticated value, $Res Function(Unauthenticated) _then) = _$UnauthenticatedCopyWithImpl;
@useResult
$Res call({
 SignedOutReason reason
});




}
/// @nodoc
class _$UnauthenticatedCopyWithImpl<$Res>
    implements $UnauthenticatedCopyWith<$Res> {
  _$UnauthenticatedCopyWithImpl(this._self, this._then);

  final Unauthenticated _self;
  final $Res Function(Unauthenticated) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(Unauthenticated(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as SignedOutReason,
  ));
}


}

/// @nodoc


class PasswordChangeRequired extends AuthState {
  const PasswordChangeRequired({required this.accountRevision}): super._();
  

/// 账号当前版本号，改密请求要带上做乐观锁。
 final  int accountRevision;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PasswordChangeRequiredCopyWith<PasswordChangeRequired> get copyWith => _$PasswordChangeRequiredCopyWithImpl<PasswordChangeRequired>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordChangeRequired&&(identical(other.accountRevision, accountRevision) || other.accountRevision == accountRevision));
}


@override
int get hashCode => Object.hash(runtimeType,accountRevision);

@override
String toString() {
  return 'AuthState.passwordChangeRequired(accountRevision: $accountRevision)';
}


}

/// @nodoc
abstract mixin class $PasswordChangeRequiredCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory $PasswordChangeRequiredCopyWith(PasswordChangeRequired value, $Res Function(PasswordChangeRequired) _then) = _$PasswordChangeRequiredCopyWithImpl;
@useResult
$Res call({
 int accountRevision
});




}
/// @nodoc
class _$PasswordChangeRequiredCopyWithImpl<$Res>
    implements $PasswordChangeRequiredCopyWith<$Res> {
  _$PasswordChangeRequiredCopyWithImpl(this._self, this._then);

  final PasswordChangeRequired _self;
  final $Res Function(PasswordChangeRequired) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountRevision = null,}) {
  return _then(PasswordChangeRequired(
accountRevision: null == accountRevision ? _self.accountRevision : accountRevision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class Authenticated extends AuthState {
  const Authenticated(this.session): super._();
  

 final  StaffSession session;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthenticatedCopyWith<Authenticated> get copyWith => _$AuthenticatedCopyWithImpl<Authenticated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Authenticated&&(identical(other.session, session) || other.session == session));
}


@override
int get hashCode => Object.hash(runtimeType,session);

@override
String toString() {
  return 'AuthState.authenticated(session: $session)';
}


}

/// @nodoc
abstract mixin class $AuthenticatedCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory $AuthenticatedCopyWith(Authenticated value, $Res Function(Authenticated) _then) = _$AuthenticatedCopyWithImpl;
@useResult
$Res call({
 StaffSession session
});


$StaffSessionCopyWith<$Res> get session;

}
/// @nodoc
class _$AuthenticatedCopyWithImpl<$Res>
    implements $AuthenticatedCopyWith<$Res> {
  _$AuthenticatedCopyWithImpl(this._self, this._then);

  final Authenticated _self;
  final $Res Function(Authenticated) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? session = null,}) {
  return _then(Authenticated(
null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as StaffSession,
  ));
}

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StaffSessionCopyWith<$Res> get session {
  
  return $StaffSessionCopyWith<$Res>(_self.session, (value) {
    return _then(_self.copyWith(session: value));
  });
}
}

// dart format on
