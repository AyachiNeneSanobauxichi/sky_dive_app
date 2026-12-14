// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Failure {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Failure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Failure()';
}


}

/// @nodoc
class $FailureCopyWith<$Res>  {
$FailureCopyWith(Failure _, $Res Function(Failure) __);
}


/// Adds pattern-matching-related methods to [Failure].
extension FailurePatterns on Failure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NetworkFailure value)?  network,TResult Function( ServerFailure value)?  server,TResult Function( UnauthorizedFailure value)?  unauthorized,TResult Function( GateRequiredFailure value)?  gateRequired,TResult Function( BusinessFailure value)?  business,TResult Function( ContractMismatchFailure value)?  contractMismatch,TResult Function( SecureStorageFailure value)?  secureStorage,TResult Function( UnknownFailure value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NetworkFailure() when network != null:
return network(_that);case ServerFailure() when server != null:
return server(_that);case UnauthorizedFailure() when unauthorized != null:
return unauthorized(_that);case GateRequiredFailure() when gateRequired != null:
return gateRequired(_that);case BusinessFailure() when business != null:
return business(_that);case ContractMismatchFailure() when contractMismatch != null:
return contractMismatch(_that);case SecureStorageFailure() when secureStorage != null:
return secureStorage(_that);case UnknownFailure() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NetworkFailure value)  network,required TResult Function( ServerFailure value)  server,required TResult Function( UnauthorizedFailure value)  unauthorized,required TResult Function( GateRequiredFailure value)  gateRequired,required TResult Function( BusinessFailure value)  business,required TResult Function( ContractMismatchFailure value)  contractMismatch,required TResult Function( SecureStorageFailure value)  secureStorage,required TResult Function( UnknownFailure value)  unknown,}){
final _that = this;
switch (_that) {
case NetworkFailure():
return network(_that);case ServerFailure():
return server(_that);case UnauthorizedFailure():
return unauthorized(_that);case GateRequiredFailure():
return gateRequired(_that);case BusinessFailure():
return business(_that);case ContractMismatchFailure():
return contractMismatch(_that);case SecureStorageFailure():
return secureStorage(_that);case UnknownFailure():
return unknown(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NetworkFailure value)?  network,TResult? Function( ServerFailure value)?  server,TResult? Function( UnauthorizedFailure value)?  unauthorized,TResult? Function( GateRequiredFailure value)?  gateRequired,TResult? Function( BusinessFailure value)?  business,TResult? Function( ContractMismatchFailure value)?  contractMismatch,TResult? Function( SecureStorageFailure value)?  secureStorage,TResult? Function( UnknownFailure value)?  unknown,}){
final _that = this;
switch (_that) {
case NetworkFailure() when network != null:
return network(_that);case ServerFailure() when server != null:
return server(_that);case UnauthorizedFailure() when unauthorized != null:
return unauthorized(_that);case GateRequiredFailure() when gateRequired != null:
return gateRequired(_that);case BusinessFailure() when business != null:
return business(_that);case ContractMismatchFailure() when contractMismatch != null:
return contractMismatch(_that);case SecureStorageFailure() when secureStorage != null:
return secureStorage(_that);case UnknownFailure() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  network,TResult Function( String? message)?  server,TResult Function()?  unauthorized,TResult Function()?  gateRequired,TResult Function( String code,  int? status,  String? message)?  business,TResult Function()?  contractMismatch,TResult Function()?  secureStorage,TResult Function()?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NetworkFailure() when network != null:
return network();case ServerFailure() when server != null:
return server(_that.message);case UnauthorizedFailure() when unauthorized != null:
return unauthorized();case GateRequiredFailure() when gateRequired != null:
return gateRequired();case BusinessFailure() when business != null:
return business(_that.code,_that.status,_that.message);case ContractMismatchFailure() when contractMismatch != null:
return contractMismatch();case SecureStorageFailure() when secureStorage != null:
return secureStorage();case UnknownFailure() when unknown != null:
return unknown();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  network,required TResult Function( String? message)  server,required TResult Function()  unauthorized,required TResult Function()  gateRequired,required TResult Function( String code,  int? status,  String? message)  business,required TResult Function()  contractMismatch,required TResult Function()  secureStorage,required TResult Function()  unknown,}) {final _that = this;
switch (_that) {
case NetworkFailure():
return network();case ServerFailure():
return server(_that.message);case UnauthorizedFailure():
return unauthorized();case GateRequiredFailure():
return gateRequired();case BusinessFailure():
return business(_that.code,_that.status,_that.message);case ContractMismatchFailure():
return contractMismatch();case SecureStorageFailure():
return secureStorage();case UnknownFailure():
return unknown();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  network,TResult? Function( String? message)?  server,TResult? Function()?  unauthorized,TResult? Function()?  gateRequired,TResult? Function( String code,  int? status,  String? message)?  business,TResult? Function()?  contractMismatch,TResult? Function()?  secureStorage,TResult? Function()?  unknown,}) {final _that = this;
switch (_that) {
case NetworkFailure() when network != null:
return network();case ServerFailure() when server != null:
return server(_that.message);case UnauthorizedFailure() when unauthorized != null:
return unauthorized();case GateRequiredFailure() when gateRequired != null:
return gateRequired();case BusinessFailure() when business != null:
return business(_that.code,_that.status,_that.message);case ContractMismatchFailure() when contractMismatch != null:
return contractMismatch();case SecureStorageFailure() when secureStorage != null:
return secureStorage();case UnknownFailure() when unknown != null:
return unknown();case _:
  return null;

}
}

}

/// @nodoc


class NetworkFailure implements Failure {
  const NetworkFailure();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Failure.network()';
}


}




/// @nodoc


class ServerFailure implements Failure {
  const ServerFailure({this.message});
  

 final  String? message;

/// Create a copy of Failure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerFailureCopyWith<ServerFailure> get copyWith => _$ServerFailureCopyWithImpl<ServerFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'Failure.server(message: $message)';
}


}

/// @nodoc
abstract mixin class $ServerFailureCopyWith<$Res> implements $FailureCopyWith<$Res> {
  factory $ServerFailureCopyWith(ServerFailure value, $Res Function(ServerFailure) _then) = _$ServerFailureCopyWithImpl;
@useResult
$Res call({
 String? message
});




}
/// @nodoc
class _$ServerFailureCopyWithImpl<$Res>
    implements $ServerFailureCopyWith<$Res> {
  _$ServerFailureCopyWithImpl(this._self, this._then);

  final ServerFailure _self;
  final $Res Function(ServerFailure) _then;

/// Create a copy of Failure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = freezed,}) {
  return _then(ServerFailure(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class UnauthorizedFailure implements Failure {
  const UnauthorizedFailure();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnauthorizedFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Failure.unauthorized()';
}


}




/// @nodoc


class GateRequiredFailure implements Failure {
  const GateRequiredFailure();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GateRequiredFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Failure.gateRequired()';
}


}




/// @nodoc


class BusinessFailure implements Failure {
  const BusinessFailure({required this.code, this.status, this.message});
  

 final  String code;
 final  int? status;
 final  String? message;

/// Create a copy of Failure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessFailureCopyWith<BusinessFailure> get copyWith => _$BusinessFailureCopyWithImpl<BusinessFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessFailure&&(identical(other.code, code) || other.code == code)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,code,status,message);

@override
String toString() {
  return 'Failure.business(code: $code, status: $status, message: $message)';
}


}

/// @nodoc
abstract mixin class $BusinessFailureCopyWith<$Res> implements $FailureCopyWith<$Res> {
  factory $BusinessFailureCopyWith(BusinessFailure value, $Res Function(BusinessFailure) _then) = _$BusinessFailureCopyWithImpl;
@useResult
$Res call({
 String code, int? status, String? message
});




}
/// @nodoc
class _$BusinessFailureCopyWithImpl<$Res>
    implements $BusinessFailureCopyWith<$Res> {
  _$BusinessFailureCopyWithImpl(this._self, this._then);

  final BusinessFailure _self;
  final $Res Function(BusinessFailure) _then;

/// Create a copy of Failure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,Object? status = freezed,Object? message = freezed,}) {
  return _then(BusinessFailure(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class ContractMismatchFailure implements Failure {
  const ContractMismatchFailure();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContractMismatchFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Failure.contractMismatch()';
}


}




/// @nodoc


class SecureStorageFailure implements Failure {
  const SecureStorageFailure();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecureStorageFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Failure.secureStorage()';
}


}




/// @nodoc


class UnknownFailure implements Failure {
  const UnknownFailure();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnknownFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Failure.unknown()';
}


}




// dart format on
