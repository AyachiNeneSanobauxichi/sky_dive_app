// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginRequestDto {

 String get loginName; String get password;
/// Create a copy of LoginRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginRequestDtoCopyWith<LoginRequestDto> get copyWith => _$LoginRequestDtoCopyWithImpl<LoginRequestDto>(this as LoginRequestDto, _$identity);

  /// Serializes this LoginRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginRequestDto&&(identical(other.loginName, loginName) || other.loginName == loginName)&&(identical(other.password, password) || other.password == password));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,loginName,password);

@override
String toString() {
  return 'LoginRequestDto(loginName: $loginName, password: $password)';
}


}

/// @nodoc
abstract mixin class $LoginRequestDtoCopyWith<$Res>  {
  factory $LoginRequestDtoCopyWith(LoginRequestDto value, $Res Function(LoginRequestDto) _then) = _$LoginRequestDtoCopyWithImpl;
@useResult
$Res call({
 String loginName, String password
});




}
/// @nodoc
class _$LoginRequestDtoCopyWithImpl<$Res>
    implements $LoginRequestDtoCopyWith<$Res> {
  _$LoginRequestDtoCopyWithImpl(this._self, this._then);

  final LoginRequestDto _self;
  final $Res Function(LoginRequestDto) _then;

/// Create a copy of LoginRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loginName = null,Object? password = null,}) {
  return _then(_self.copyWith(
loginName: null == loginName ? _self.loginName : loginName // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginRequestDto].
extension LoginRequestDtoPatterns on LoginRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _LoginRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _LoginRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String loginName,  String password)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginRequestDto() when $default != null:
return $default(_that.loginName,_that.password);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String loginName,  String password)  $default,) {final _that = this;
switch (_that) {
case _LoginRequestDto():
return $default(_that.loginName,_that.password);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String loginName,  String password)?  $default,) {final _that = this;
switch (_that) {
case _LoginRequestDto() when $default != null:
return $default(_that.loginName,_that.password);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoginRequestDto implements LoginRequestDto {
  const _LoginRequestDto({required this.loginName, required this.password});
  factory _LoginRequestDto.fromJson(Map<String, dynamic> json) => _$LoginRequestDtoFromJson(json);

@override final  String loginName;
@override final  String password;

/// Create a copy of LoginRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginRequestDtoCopyWith<_LoginRequestDto> get copyWith => __$LoginRequestDtoCopyWithImpl<_LoginRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoginRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginRequestDto&&(identical(other.loginName, loginName) || other.loginName == loginName)&&(identical(other.password, password) || other.password == password));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,loginName,password);

@override
String toString() {
  return 'LoginRequestDto(loginName: $loginName, password: $password)';
}


}

/// @nodoc
abstract mixin class _$LoginRequestDtoCopyWith<$Res> implements $LoginRequestDtoCopyWith<$Res> {
  factory _$LoginRequestDtoCopyWith(_LoginRequestDto value, $Res Function(_LoginRequestDto) _then) = __$LoginRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String loginName, String password
});




}
/// @nodoc
class __$LoginRequestDtoCopyWithImpl<$Res>
    implements _$LoginRequestDtoCopyWith<$Res> {
  __$LoginRequestDtoCopyWithImpl(this._self, this._then);

  final _LoginRequestDto _self;
  final $Res Function(_LoginRequestDto) _then;

/// Create a copy of LoginRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loginName = null,Object? password = null,}) {
  return _then(_LoginRequestDto(
loginName: null == loginName ? _self.loginName : loginName // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$LoginResponseDto {

 String get accessToken; String get expiresAt; bool get passwordChangeRequired; int get accountRevision;
/// Create a copy of LoginResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginResponseDtoCopyWith<LoginResponseDto> get copyWith => _$LoginResponseDtoCopyWithImpl<LoginResponseDto>(this as LoginResponseDto, _$identity);

  /// Serializes this LoginResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginResponseDto&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.passwordChangeRequired, passwordChangeRequired) || other.passwordChangeRequired == passwordChangeRequired)&&(identical(other.accountRevision, accountRevision) || other.accountRevision == accountRevision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accessToken,expiresAt,passwordChangeRequired,accountRevision);

@override
String toString() {
  return 'LoginResponseDto(accessToken: $accessToken, expiresAt: $expiresAt, passwordChangeRequired: $passwordChangeRequired, accountRevision: $accountRevision)';
}


}

/// @nodoc
abstract mixin class $LoginResponseDtoCopyWith<$Res>  {
  factory $LoginResponseDtoCopyWith(LoginResponseDto value, $Res Function(LoginResponseDto) _then) = _$LoginResponseDtoCopyWithImpl;
@useResult
$Res call({
 String accessToken, String expiresAt, bool passwordChangeRequired, int accountRevision
});




}
/// @nodoc
class _$LoginResponseDtoCopyWithImpl<$Res>
    implements $LoginResponseDtoCopyWith<$Res> {
  _$LoginResponseDtoCopyWithImpl(this._self, this._then);

  final LoginResponseDto _self;
  final $Res Function(LoginResponseDto) _then;

/// Create a copy of LoginResponseDto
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


/// Adds pattern-matching-related methods to [LoginResponseDto].
extension LoginResponseDtoPatterns on LoginResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _LoginResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _LoginResponseDto() when $default != null:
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
case _LoginResponseDto() when $default != null:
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
case _LoginResponseDto():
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
case _LoginResponseDto() when $default != null:
return $default(_that.accessToken,_that.expiresAt,_that.passwordChangeRequired,_that.accountRevision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoginResponseDto extends LoginResponseDto {
  const _LoginResponseDto({required this.accessToken, required this.expiresAt, this.passwordChangeRequired = false, this.accountRevision = 0}): super._();
  factory _LoginResponseDto.fromJson(Map<String, dynamic> json) => _$LoginResponseDtoFromJson(json);

@override final  String accessToken;
@override final  String expiresAt;
@override@JsonKey() final  bool passwordChangeRequired;
@override@JsonKey() final  int accountRevision;

/// Create a copy of LoginResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginResponseDtoCopyWith<_LoginResponseDto> get copyWith => __$LoginResponseDtoCopyWithImpl<_LoginResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoginResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginResponseDto&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.passwordChangeRequired, passwordChangeRequired) || other.passwordChangeRequired == passwordChangeRequired)&&(identical(other.accountRevision, accountRevision) || other.accountRevision == accountRevision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accessToken,expiresAt,passwordChangeRequired,accountRevision);

@override
String toString() {
  return 'LoginResponseDto(accessToken: $accessToken, expiresAt: $expiresAt, passwordChangeRequired: $passwordChangeRequired, accountRevision: $accountRevision)';
}


}

/// @nodoc
abstract mixin class _$LoginResponseDtoCopyWith<$Res> implements $LoginResponseDtoCopyWith<$Res> {
  factory _$LoginResponseDtoCopyWith(_LoginResponseDto value, $Res Function(_LoginResponseDto) _then) = __$LoginResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String accessToken, String expiresAt, bool passwordChangeRequired, int accountRevision
});




}
/// @nodoc
class __$LoginResponseDtoCopyWithImpl<$Res>
    implements _$LoginResponseDtoCopyWith<$Res> {
  __$LoginResponseDtoCopyWithImpl(this._self, this._then);

  final _LoginResponseDto _self;
  final $Res Function(_LoginResponseDto) _then;

/// Create a copy of LoginResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accessToken = null,Object? expiresAt = null,Object? passwordChangeRequired = null,Object? accountRevision = null,}) {
  return _then(_LoginResponseDto(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String,passwordChangeRequired: null == passwordChangeRequired ? _self.passwordChangeRequired : passwordChangeRequired // ignore: cast_nullable_to_non_nullable
as bool,accountRevision: null == accountRevision ? _self.accountRevision : accountRevision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SessionStatusDto {

 int get accountRevision; bool get passwordChangeRequired;
/// Create a copy of SessionStatusDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionStatusDtoCopyWith<SessionStatusDto> get copyWith => _$SessionStatusDtoCopyWithImpl<SessionStatusDto>(this as SessionStatusDto, _$identity);

  /// Serializes this SessionStatusDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionStatusDto&&(identical(other.accountRevision, accountRevision) || other.accountRevision == accountRevision)&&(identical(other.passwordChangeRequired, passwordChangeRequired) || other.passwordChangeRequired == passwordChangeRequired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accountRevision,passwordChangeRequired);

@override
String toString() {
  return 'SessionStatusDto(accountRevision: $accountRevision, passwordChangeRequired: $passwordChangeRequired)';
}


}

/// @nodoc
abstract mixin class $SessionStatusDtoCopyWith<$Res>  {
  factory $SessionStatusDtoCopyWith(SessionStatusDto value, $Res Function(SessionStatusDto) _then) = _$SessionStatusDtoCopyWithImpl;
@useResult
$Res call({
 int accountRevision, bool passwordChangeRequired
});




}
/// @nodoc
class _$SessionStatusDtoCopyWithImpl<$Res>
    implements $SessionStatusDtoCopyWith<$Res> {
  _$SessionStatusDtoCopyWithImpl(this._self, this._then);

  final SessionStatusDto _self;
  final $Res Function(SessionStatusDto) _then;

/// Create a copy of SessionStatusDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountRevision = null,Object? passwordChangeRequired = null,}) {
  return _then(_self.copyWith(
accountRevision: null == accountRevision ? _self.accountRevision : accountRevision // ignore: cast_nullable_to_non_nullable
as int,passwordChangeRequired: null == passwordChangeRequired ? _self.passwordChangeRequired : passwordChangeRequired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionStatusDto].
extension SessionStatusDtoPatterns on SessionStatusDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionStatusDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionStatusDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionStatusDto value)  $default,){
final _that = this;
switch (_that) {
case _SessionStatusDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionStatusDto value)?  $default,){
final _that = this;
switch (_that) {
case _SessionStatusDto() when $default != null:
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
case _SessionStatusDto() when $default != null:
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
case _SessionStatusDto():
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
case _SessionStatusDto() when $default != null:
return $default(_that.accountRevision,_that.passwordChangeRequired);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionStatusDto extends SessionStatusDto {
  const _SessionStatusDto({required this.accountRevision, this.passwordChangeRequired = false}): super._();
  factory _SessionStatusDto.fromJson(Map<String, dynamic> json) => _$SessionStatusDtoFromJson(json);

@override final  int accountRevision;
@override@JsonKey() final  bool passwordChangeRequired;

/// Create a copy of SessionStatusDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionStatusDtoCopyWith<_SessionStatusDto> get copyWith => __$SessionStatusDtoCopyWithImpl<_SessionStatusDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionStatusDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionStatusDto&&(identical(other.accountRevision, accountRevision) || other.accountRevision == accountRevision)&&(identical(other.passwordChangeRequired, passwordChangeRequired) || other.passwordChangeRequired == passwordChangeRequired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accountRevision,passwordChangeRequired);

@override
String toString() {
  return 'SessionStatusDto(accountRevision: $accountRevision, passwordChangeRequired: $passwordChangeRequired)';
}


}

/// @nodoc
abstract mixin class _$SessionStatusDtoCopyWith<$Res> implements $SessionStatusDtoCopyWith<$Res> {
  factory _$SessionStatusDtoCopyWith(_SessionStatusDto value, $Res Function(_SessionStatusDto) _then) = __$SessionStatusDtoCopyWithImpl;
@override @useResult
$Res call({
 int accountRevision, bool passwordChangeRequired
});




}
/// @nodoc
class __$SessionStatusDtoCopyWithImpl<$Res>
    implements _$SessionStatusDtoCopyWith<$Res> {
  __$SessionStatusDtoCopyWithImpl(this._self, this._then);

  final _SessionStatusDto _self;
  final $Res Function(_SessionStatusDto) _then;

/// Create a copy of SessionStatusDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountRevision = null,Object? passwordChangeRequired = null,}) {
  return _then(_SessionStatusDto(
accountRevision: null == accountRevision ? _self.accountRevision : accountRevision // ignore: cast_nullable_to_non_nullable
as int,passwordChangeRequired: null == passwordChangeRequired ? _self.passwordChangeRequired : passwordChangeRequired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$PasswordChangeRequestDto {

 String get currentPassword; String get newPassword; int get revision;
/// Create a copy of PasswordChangeRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PasswordChangeRequestDtoCopyWith<PasswordChangeRequestDto> get copyWith => _$PasswordChangeRequestDtoCopyWithImpl<PasswordChangeRequestDto>(this as PasswordChangeRequestDto, _$identity);

  /// Serializes this PasswordChangeRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordChangeRequestDto&&(identical(other.currentPassword, currentPassword) || other.currentPassword == currentPassword)&&(identical(other.newPassword, newPassword) || other.newPassword == newPassword)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentPassword,newPassword,revision);

@override
String toString() {
  return 'PasswordChangeRequestDto(currentPassword: $currentPassword, newPassword: $newPassword, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $PasswordChangeRequestDtoCopyWith<$Res>  {
  factory $PasswordChangeRequestDtoCopyWith(PasswordChangeRequestDto value, $Res Function(PasswordChangeRequestDto) _then) = _$PasswordChangeRequestDtoCopyWithImpl;
@useResult
$Res call({
 String currentPassword, String newPassword, int revision
});




}
/// @nodoc
class _$PasswordChangeRequestDtoCopyWithImpl<$Res>
    implements $PasswordChangeRequestDtoCopyWith<$Res> {
  _$PasswordChangeRequestDtoCopyWithImpl(this._self, this._then);

  final PasswordChangeRequestDto _self;
  final $Res Function(PasswordChangeRequestDto) _then;

/// Create a copy of PasswordChangeRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentPassword = null,Object? newPassword = null,Object? revision = null,}) {
  return _then(_self.copyWith(
currentPassword: null == currentPassword ? _self.currentPassword : currentPassword // ignore: cast_nullable_to_non_nullable
as String,newPassword: null == newPassword ? _self.newPassword : newPassword // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PasswordChangeRequestDto].
extension PasswordChangeRequestDtoPatterns on PasswordChangeRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PasswordChangeRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PasswordChangeRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PasswordChangeRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _PasswordChangeRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PasswordChangeRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _PasswordChangeRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String currentPassword,  String newPassword,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PasswordChangeRequestDto() when $default != null:
return $default(_that.currentPassword,_that.newPassword,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String currentPassword,  String newPassword,  int revision)  $default,) {final _that = this;
switch (_that) {
case _PasswordChangeRequestDto():
return $default(_that.currentPassword,_that.newPassword,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String currentPassword,  String newPassword,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _PasswordChangeRequestDto() when $default != null:
return $default(_that.currentPassword,_that.newPassword,_that.revision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PasswordChangeRequestDto implements PasswordChangeRequestDto {
  const _PasswordChangeRequestDto({required this.currentPassword, required this.newPassword, required this.revision});
  factory _PasswordChangeRequestDto.fromJson(Map<String, dynamic> json) => _$PasswordChangeRequestDtoFromJson(json);

@override final  String currentPassword;
@override final  String newPassword;
@override final  int revision;

/// Create a copy of PasswordChangeRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PasswordChangeRequestDtoCopyWith<_PasswordChangeRequestDto> get copyWith => __$PasswordChangeRequestDtoCopyWithImpl<_PasswordChangeRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PasswordChangeRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PasswordChangeRequestDto&&(identical(other.currentPassword, currentPassword) || other.currentPassword == currentPassword)&&(identical(other.newPassword, newPassword) || other.newPassword == newPassword)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentPassword,newPassword,revision);

@override
String toString() {
  return 'PasswordChangeRequestDto(currentPassword: $currentPassword, newPassword: $newPassword, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$PasswordChangeRequestDtoCopyWith<$Res> implements $PasswordChangeRequestDtoCopyWith<$Res> {
  factory _$PasswordChangeRequestDtoCopyWith(_PasswordChangeRequestDto value, $Res Function(_PasswordChangeRequestDto) _then) = __$PasswordChangeRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String currentPassword, String newPassword, int revision
});




}
/// @nodoc
class __$PasswordChangeRequestDtoCopyWithImpl<$Res>
    implements _$PasswordChangeRequestDtoCopyWith<$Res> {
  __$PasswordChangeRequestDtoCopyWithImpl(this._self, this._then);

  final _PasswordChangeRequestDto _self;
  final $Res Function(_PasswordChangeRequestDto) _then;

/// Create a copy of PasswordChangeRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentPassword = null,Object? newPassword = null,Object? revision = null,}) {
  return _then(_PasswordChangeRequestDto(
currentPassword: null == currentPassword ? _self.currentPassword : currentPassword // ignore: cast_nullable_to_non_nullable
as String,newPassword: null == newPassword ? _self.newPassword : newPassword // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
