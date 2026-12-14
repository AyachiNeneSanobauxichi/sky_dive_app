// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_account.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StaffAccount {

 String get accountId; String get loginName;/// 真实姓名。编辑与提交都用它。
 String get displayName; String get nickname; String get phone;/// 是否允许截屏 / 录屏。超级管理员恒为允许。
 bool get allowsScreenshots; bool get enabled; int get revision; Set<String> get identities;/// 模块码 → 该模块已授权的操作（`use` / `add` / `modify` / `delete` …）。
 Map<String, Set<String>> get modulePermissions; double? get height; double? get weight;/// 1 男 / 2 女 / 3 其他；null 未填。
 int? get gender; int? get jumpCount; String? get biography;/// 头像的**相对**路径（需带业务令牌下载），null 表示没有头像。
 String? get avatarPath;
/// Create a copy of StaffAccount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffAccountCopyWith<StaffAccount> get copyWith => _$StaffAccountCopyWithImpl<StaffAccount>(this as StaffAccount, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffAccount&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.loginName, loginName) || other.loginName == loginName)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.allowsScreenshots, allowsScreenshots) || other.allowsScreenshots == allowsScreenshots)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.revision, revision) || other.revision == revision)&&const DeepCollectionEquality().equals(other.identities, identities)&&const DeepCollectionEquality().equals(other.modulePermissions, modulePermissions)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.jumpCount, jumpCount) || other.jumpCount == jumpCount)&&(identical(other.biography, biography) || other.biography == biography)&&(identical(other.avatarPath, avatarPath) || other.avatarPath == avatarPath));
}


@override
int get hashCode => Object.hash(runtimeType,accountId,loginName,displayName,nickname,phone,allowsScreenshots,enabled,revision,const DeepCollectionEquality().hash(identities),const DeepCollectionEquality().hash(modulePermissions),height,weight,gender,jumpCount,biography,avatarPath);

@override
String toString() {
  return 'StaffAccount(accountId: $accountId, loginName: $loginName, displayName: $displayName, nickname: $nickname, phone: $phone, allowsScreenshots: $allowsScreenshots, enabled: $enabled, revision: $revision, identities: $identities, modulePermissions: $modulePermissions, height: $height, weight: $weight, gender: $gender, jumpCount: $jumpCount, biography: $biography, avatarPath: $avatarPath)';
}


}

/// @nodoc
abstract mixin class $StaffAccountCopyWith<$Res>  {
  factory $StaffAccountCopyWith(StaffAccount value, $Res Function(StaffAccount) _then) = _$StaffAccountCopyWithImpl;
@useResult
$Res call({
 String accountId, String loginName, String displayName, String nickname, String phone, bool allowsScreenshots, bool enabled, int revision, Set<String> identities, Map<String, Set<String>> modulePermissions, double? height, double? weight, int? gender, int? jumpCount, String? biography, String? avatarPath
});




}
/// @nodoc
class _$StaffAccountCopyWithImpl<$Res>
    implements $StaffAccountCopyWith<$Res> {
  _$StaffAccountCopyWithImpl(this._self, this._then);

  final StaffAccount _self;
  final $Res Function(StaffAccount) _then;

/// Create a copy of StaffAccount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountId = null,Object? loginName = null,Object? displayName = null,Object? nickname = null,Object? phone = null,Object? allowsScreenshots = null,Object? enabled = null,Object? revision = null,Object? identities = null,Object? modulePermissions = null,Object? height = freezed,Object? weight = freezed,Object? gender = freezed,Object? jumpCount = freezed,Object? biography = freezed,Object? avatarPath = freezed,}) {
  return _then(_self.copyWith(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,loginName: null == loginName ? _self.loginName : loginName // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,allowsScreenshots: null == allowsScreenshots ? _self.allowsScreenshots : allowsScreenshots // ignore: cast_nullable_to_non_nullable
as bool,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,identities: null == identities ? _self.identities : identities // ignore: cast_nullable_to_non_nullable
as Set<String>,modulePermissions: null == modulePermissions ? _self.modulePermissions : modulePermissions // ignore: cast_nullable_to_non_nullable
as Map<String, Set<String>>,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,jumpCount: freezed == jumpCount ? _self.jumpCount : jumpCount // ignore: cast_nullable_to_non_nullable
as int?,biography: freezed == biography ? _self.biography : biography // ignore: cast_nullable_to_non_nullable
as String?,avatarPath: freezed == avatarPath ? _self.avatarPath : avatarPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffAccount].
extension StaffAccountPatterns on StaffAccount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffAccount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffAccount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffAccount value)  $default,){
final _that = this;
switch (_that) {
case _StaffAccount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffAccount value)?  $default,){
final _that = this;
switch (_that) {
case _StaffAccount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accountId,  String loginName,  String displayName,  String nickname,  String phone,  bool allowsScreenshots,  bool enabled,  int revision,  Set<String> identities,  Map<String, Set<String>> modulePermissions,  double? height,  double? weight,  int? gender,  int? jumpCount,  String? biography,  String? avatarPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffAccount() when $default != null:
return $default(_that.accountId,_that.loginName,_that.displayName,_that.nickname,_that.phone,_that.allowsScreenshots,_that.enabled,_that.revision,_that.identities,_that.modulePermissions,_that.height,_that.weight,_that.gender,_that.jumpCount,_that.biography,_that.avatarPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accountId,  String loginName,  String displayName,  String nickname,  String phone,  bool allowsScreenshots,  bool enabled,  int revision,  Set<String> identities,  Map<String, Set<String>> modulePermissions,  double? height,  double? weight,  int? gender,  int? jumpCount,  String? biography,  String? avatarPath)  $default,) {final _that = this;
switch (_that) {
case _StaffAccount():
return $default(_that.accountId,_that.loginName,_that.displayName,_that.nickname,_that.phone,_that.allowsScreenshots,_that.enabled,_that.revision,_that.identities,_that.modulePermissions,_that.height,_that.weight,_that.gender,_that.jumpCount,_that.biography,_that.avatarPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accountId,  String loginName,  String displayName,  String nickname,  String phone,  bool allowsScreenshots,  bool enabled,  int revision,  Set<String> identities,  Map<String, Set<String>> modulePermissions,  double? height,  double? weight,  int? gender,  int? jumpCount,  String? biography,  String? avatarPath)?  $default,) {final _that = this;
switch (_that) {
case _StaffAccount() when $default != null:
return $default(_that.accountId,_that.loginName,_that.displayName,_that.nickname,_that.phone,_that.allowsScreenshots,_that.enabled,_that.revision,_that.identities,_that.modulePermissions,_that.height,_that.weight,_that.gender,_that.jumpCount,_that.biography,_that.avatarPath);case _:
  return null;

}
}

}

/// @nodoc


class _StaffAccount extends StaffAccount {
  const _StaffAccount({required this.accountId, required this.loginName, required this.displayName, this.nickname = "", this.phone = "", this.allowsScreenshots = false, this.enabled = true, required this.revision, final  Set<String> identities = const <String>{}, final  Map<String, Set<String>> modulePermissions = const <String, Set<String>>{}, this.height, this.weight, this.gender, this.jumpCount, this.biography, this.avatarPath}): _identities = identities,_modulePermissions = modulePermissions,super._();
  

@override final  String accountId;
@override final  String loginName;
/// 真实姓名。编辑与提交都用它。
@override final  String displayName;
@override@JsonKey() final  String nickname;
@override@JsonKey() final  String phone;
/// 是否允许截屏 / 录屏。超级管理员恒为允许。
@override@JsonKey() final  bool allowsScreenshots;
@override@JsonKey() final  bool enabled;
@override final  int revision;
 final  Set<String> _identities;
@override@JsonKey() Set<String> get identities {
  if (_identities is EqualUnmodifiableSetView) return _identities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_identities);
}

/// 模块码 → 该模块已授权的操作（`use` / `add` / `modify` / `delete` …）。
 final  Map<String, Set<String>> _modulePermissions;
/// 模块码 → 该模块已授权的操作（`use` / `add` / `modify` / `delete` …）。
@override@JsonKey() Map<String, Set<String>> get modulePermissions {
  if (_modulePermissions is EqualUnmodifiableMapView) return _modulePermissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_modulePermissions);
}

@override final  double? height;
@override final  double? weight;
/// 1 男 / 2 女 / 3 其他；null 未填。
@override final  int? gender;
@override final  int? jumpCount;
@override final  String? biography;
/// 头像的**相对**路径（需带业务令牌下载），null 表示没有头像。
@override final  String? avatarPath;

/// Create a copy of StaffAccount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffAccountCopyWith<_StaffAccount> get copyWith => __$StaffAccountCopyWithImpl<_StaffAccount>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffAccount&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.loginName, loginName) || other.loginName == loginName)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.allowsScreenshots, allowsScreenshots) || other.allowsScreenshots == allowsScreenshots)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.revision, revision) || other.revision == revision)&&const DeepCollectionEquality().equals(other._identities, _identities)&&const DeepCollectionEquality().equals(other._modulePermissions, _modulePermissions)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.jumpCount, jumpCount) || other.jumpCount == jumpCount)&&(identical(other.biography, biography) || other.biography == biography)&&(identical(other.avatarPath, avatarPath) || other.avatarPath == avatarPath));
}


@override
int get hashCode => Object.hash(runtimeType,accountId,loginName,displayName,nickname,phone,allowsScreenshots,enabled,revision,const DeepCollectionEquality().hash(_identities),const DeepCollectionEquality().hash(_modulePermissions),height,weight,gender,jumpCount,biography,avatarPath);

@override
String toString() {
  return 'StaffAccount(accountId: $accountId, loginName: $loginName, displayName: $displayName, nickname: $nickname, phone: $phone, allowsScreenshots: $allowsScreenshots, enabled: $enabled, revision: $revision, identities: $identities, modulePermissions: $modulePermissions, height: $height, weight: $weight, gender: $gender, jumpCount: $jumpCount, biography: $biography, avatarPath: $avatarPath)';
}


}

/// @nodoc
abstract mixin class _$StaffAccountCopyWith<$Res> implements $StaffAccountCopyWith<$Res> {
  factory _$StaffAccountCopyWith(_StaffAccount value, $Res Function(_StaffAccount) _then) = __$StaffAccountCopyWithImpl;
@override @useResult
$Res call({
 String accountId, String loginName, String displayName, String nickname, String phone, bool allowsScreenshots, bool enabled, int revision, Set<String> identities, Map<String, Set<String>> modulePermissions, double? height, double? weight, int? gender, int? jumpCount, String? biography, String? avatarPath
});




}
/// @nodoc
class __$StaffAccountCopyWithImpl<$Res>
    implements _$StaffAccountCopyWith<$Res> {
  __$StaffAccountCopyWithImpl(this._self, this._then);

  final _StaffAccount _self;
  final $Res Function(_StaffAccount) _then;

/// Create a copy of StaffAccount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountId = null,Object? loginName = null,Object? displayName = null,Object? nickname = null,Object? phone = null,Object? allowsScreenshots = null,Object? enabled = null,Object? revision = null,Object? identities = null,Object? modulePermissions = null,Object? height = freezed,Object? weight = freezed,Object? gender = freezed,Object? jumpCount = freezed,Object? biography = freezed,Object? avatarPath = freezed,}) {
  return _then(_StaffAccount(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,loginName: null == loginName ? _self.loginName : loginName // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,allowsScreenshots: null == allowsScreenshots ? _self.allowsScreenshots : allowsScreenshots // ignore: cast_nullable_to_non_nullable
as bool,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,identities: null == identities ? _self._identities : identities // ignore: cast_nullable_to_non_nullable
as Set<String>,modulePermissions: null == modulePermissions ? _self._modulePermissions : modulePermissions // ignore: cast_nullable_to_non_nullable
as Map<String, Set<String>>,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,jumpCount: freezed == jumpCount ? _self.jumpCount : jumpCount // ignore: cast_nullable_to_non_nullable
as int?,biography: freezed == biography ? _self.biography : biography // ignore: cast_nullable_to_non_nullable
as String?,avatarPath: freezed == avatarPath ? _self.avatarPath : avatarPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
