// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'managed_account.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ManagedAccount {

 StaffAccount get account; DateTime get validFrom;/// null 表示不设有效期限。
 DateTime? get validUntil;
/// Create a copy of ManagedAccount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManagedAccountCopyWith<ManagedAccount> get copyWith => _$ManagedAccountCopyWithImpl<ManagedAccount>(this as ManagedAccount, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManagedAccount&&(identical(other.account, account) || other.account == account)&&(identical(other.validFrom, validFrom) || other.validFrom == validFrom)&&(identical(other.validUntil, validUntil) || other.validUntil == validUntil));
}


@override
int get hashCode => Object.hash(runtimeType,account,validFrom,validUntil);

@override
String toString() {
  return 'ManagedAccount(account: $account, validFrom: $validFrom, validUntil: $validUntil)';
}


}

/// @nodoc
abstract mixin class $ManagedAccountCopyWith<$Res>  {
  factory $ManagedAccountCopyWith(ManagedAccount value, $Res Function(ManagedAccount) _then) = _$ManagedAccountCopyWithImpl;
@useResult
$Res call({
 StaffAccount account, DateTime validFrom, DateTime? validUntil
});


$StaffAccountCopyWith<$Res> get account;

}
/// @nodoc
class _$ManagedAccountCopyWithImpl<$Res>
    implements $ManagedAccountCopyWith<$Res> {
  _$ManagedAccountCopyWithImpl(this._self, this._then);

  final ManagedAccount _self;
  final $Res Function(ManagedAccount) _then;

/// Create a copy of ManagedAccount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? account = null,Object? validFrom = null,Object? validUntil = freezed,}) {
  return _then(_self.copyWith(
account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as StaffAccount,validFrom: null == validFrom ? _self.validFrom : validFrom // ignore: cast_nullable_to_non_nullable
as DateTime,validUntil: freezed == validUntil ? _self.validUntil : validUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of ManagedAccount
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StaffAccountCopyWith<$Res> get account {
  
  return $StaffAccountCopyWith<$Res>(_self.account, (value) {
    return _then(_self.copyWith(account: value));
  });
}
}


/// Adds pattern-matching-related methods to [ManagedAccount].
extension ManagedAccountPatterns on ManagedAccount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManagedAccount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManagedAccount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManagedAccount value)  $default,){
final _that = this;
switch (_that) {
case _ManagedAccount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManagedAccount value)?  $default,){
final _that = this;
switch (_that) {
case _ManagedAccount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StaffAccount account,  DateTime validFrom,  DateTime? validUntil)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManagedAccount() when $default != null:
return $default(_that.account,_that.validFrom,_that.validUntil);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StaffAccount account,  DateTime validFrom,  DateTime? validUntil)  $default,) {final _that = this;
switch (_that) {
case _ManagedAccount():
return $default(_that.account,_that.validFrom,_that.validUntil);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StaffAccount account,  DateTime validFrom,  DateTime? validUntil)?  $default,) {final _that = this;
switch (_that) {
case _ManagedAccount() when $default != null:
return $default(_that.account,_that.validFrom,_that.validUntil);case _:
  return null;

}
}

}

/// @nodoc


class _ManagedAccount extends ManagedAccount {
  const _ManagedAccount({required this.account, required this.validFrom, this.validUntil}): super._();
  

@override final  StaffAccount account;
@override final  DateTime validFrom;
/// null 表示不设有效期限。
@override final  DateTime? validUntil;

/// Create a copy of ManagedAccount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManagedAccountCopyWith<_ManagedAccount> get copyWith => __$ManagedAccountCopyWithImpl<_ManagedAccount>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManagedAccount&&(identical(other.account, account) || other.account == account)&&(identical(other.validFrom, validFrom) || other.validFrom == validFrom)&&(identical(other.validUntil, validUntil) || other.validUntil == validUntil));
}


@override
int get hashCode => Object.hash(runtimeType,account,validFrom,validUntil);

@override
String toString() {
  return 'ManagedAccount(account: $account, validFrom: $validFrom, validUntil: $validUntil)';
}


}

/// @nodoc
abstract mixin class _$ManagedAccountCopyWith<$Res> implements $ManagedAccountCopyWith<$Res> {
  factory _$ManagedAccountCopyWith(_ManagedAccount value, $Res Function(_ManagedAccount) _then) = __$ManagedAccountCopyWithImpl;
@override @useResult
$Res call({
 StaffAccount account, DateTime validFrom, DateTime? validUntil
});


@override $StaffAccountCopyWith<$Res> get account;

}
/// @nodoc
class __$ManagedAccountCopyWithImpl<$Res>
    implements _$ManagedAccountCopyWith<$Res> {
  __$ManagedAccountCopyWithImpl(this._self, this._then);

  final _ManagedAccount _self;
  final $Res Function(_ManagedAccount) _then;

/// Create a copy of ManagedAccount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? account = null,Object? validFrom = null,Object? validUntil = freezed,}) {
  return _then(_ManagedAccount(
account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as StaffAccount,validFrom: null == validFrom ? _self.validFrom : validFrom // ignore: cast_nullable_to_non_nullable
as DateTime,validUntil: freezed == validUntil ? _self.validUntil : validUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of ManagedAccount
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StaffAccountCopyWith<$Res> get account {
  
  return $StaffAccountCopyWith<$Res>(_self.account, (value) {
    return _then(_self.copyWith(account: value));
  });
}
}

// dart format on
