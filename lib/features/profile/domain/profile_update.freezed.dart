// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_update.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileUpdate {

 String get displayName; String get nickname; String get phone; double? get height; double? get weight; StaffGender? get gender;/// 是否提交官网公开资料（本人有 `profile.publish` 或为超级管理员）。
 bool get publicFieldsPresent; int? get jumpCount; String? get biography;/// 新头像（已压缩 JPEG 的 base64）；null 表示保留原头像。
 String? get avatarBase64; bool get removeAvatar;/// 管理开关；null 表示不改。
 bool? get managementEnabled;/// 账号版本号（乐观锁）：别人刚改过这个账号时服务端返回冲突，而不是悄悄覆盖。
 int get revision;
/// Create a copy of ProfileUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileUpdateCopyWith<ProfileUpdate> get copyWith => _$ProfileUpdateCopyWithImpl<ProfileUpdate>(this as ProfileUpdate, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileUpdate&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.publicFieldsPresent, publicFieldsPresent) || other.publicFieldsPresent == publicFieldsPresent)&&(identical(other.jumpCount, jumpCount) || other.jumpCount == jumpCount)&&(identical(other.biography, biography) || other.biography == biography)&&(identical(other.avatarBase64, avatarBase64) || other.avatarBase64 == avatarBase64)&&(identical(other.removeAvatar, removeAvatar) || other.removeAvatar == removeAvatar)&&(identical(other.managementEnabled, managementEnabled) || other.managementEnabled == managementEnabled)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,displayName,nickname,phone,height,weight,gender,publicFieldsPresent,jumpCount,biography,avatarBase64,removeAvatar,managementEnabled,revision);

@override
String toString() {
  return 'ProfileUpdate(displayName: $displayName, nickname: $nickname, phone: $phone, height: $height, weight: $weight, gender: $gender, publicFieldsPresent: $publicFieldsPresent, jumpCount: $jumpCount, biography: $biography, avatarBase64: $avatarBase64, removeAvatar: $removeAvatar, managementEnabled: $managementEnabled, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $ProfileUpdateCopyWith<$Res>  {
  factory $ProfileUpdateCopyWith(ProfileUpdate value, $Res Function(ProfileUpdate) _then) = _$ProfileUpdateCopyWithImpl;
@useResult
$Res call({
 String displayName, String nickname, String phone, double? height, double? weight, StaffGender? gender, bool publicFieldsPresent, int? jumpCount, String? biography, String? avatarBase64, bool removeAvatar, bool? managementEnabled, int revision
});




}
/// @nodoc
class _$ProfileUpdateCopyWithImpl<$Res>
    implements $ProfileUpdateCopyWith<$Res> {
  _$ProfileUpdateCopyWithImpl(this._self, this._then);

  final ProfileUpdate _self;
  final $Res Function(ProfileUpdate) _then;

/// Create a copy of ProfileUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? displayName = null,Object? nickname = null,Object? phone = null,Object? height = freezed,Object? weight = freezed,Object? gender = freezed,Object? publicFieldsPresent = null,Object? jumpCount = freezed,Object? biography = freezed,Object? avatarBase64 = freezed,Object? removeAvatar = null,Object? managementEnabled = freezed,Object? revision = null,}) {
  return _then(_self.copyWith(
displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as StaffGender?,publicFieldsPresent: null == publicFieldsPresent ? _self.publicFieldsPresent : publicFieldsPresent // ignore: cast_nullable_to_non_nullable
as bool,jumpCount: freezed == jumpCount ? _self.jumpCount : jumpCount // ignore: cast_nullable_to_non_nullable
as int?,biography: freezed == biography ? _self.biography : biography // ignore: cast_nullable_to_non_nullable
as String?,avatarBase64: freezed == avatarBase64 ? _self.avatarBase64 : avatarBase64 // ignore: cast_nullable_to_non_nullable
as String?,removeAvatar: null == removeAvatar ? _self.removeAvatar : removeAvatar // ignore: cast_nullable_to_non_nullable
as bool,managementEnabled: freezed == managementEnabled ? _self.managementEnabled : managementEnabled // ignore: cast_nullable_to_non_nullable
as bool?,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileUpdate].
extension ProfileUpdatePatterns on ProfileUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileUpdate value)  $default,){
final _that = this;
switch (_that) {
case _ProfileUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String displayName,  String nickname,  String phone,  double? height,  double? weight,  StaffGender? gender,  bool publicFieldsPresent,  int? jumpCount,  String? biography,  String? avatarBase64,  bool removeAvatar,  bool? managementEnabled,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileUpdate() when $default != null:
return $default(_that.displayName,_that.nickname,_that.phone,_that.height,_that.weight,_that.gender,_that.publicFieldsPresent,_that.jumpCount,_that.biography,_that.avatarBase64,_that.removeAvatar,_that.managementEnabled,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String displayName,  String nickname,  String phone,  double? height,  double? weight,  StaffGender? gender,  bool publicFieldsPresent,  int? jumpCount,  String? biography,  String? avatarBase64,  bool removeAvatar,  bool? managementEnabled,  int revision)  $default,) {final _that = this;
switch (_that) {
case _ProfileUpdate():
return $default(_that.displayName,_that.nickname,_that.phone,_that.height,_that.weight,_that.gender,_that.publicFieldsPresent,_that.jumpCount,_that.biography,_that.avatarBase64,_that.removeAvatar,_that.managementEnabled,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String displayName,  String nickname,  String phone,  double? height,  double? weight,  StaffGender? gender,  bool publicFieldsPresent,  int? jumpCount,  String? biography,  String? avatarBase64,  bool removeAvatar,  bool? managementEnabled,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _ProfileUpdate() when $default != null:
return $default(_that.displayName,_that.nickname,_that.phone,_that.height,_that.weight,_that.gender,_that.publicFieldsPresent,_that.jumpCount,_that.biography,_that.avatarBase64,_that.removeAvatar,_that.managementEnabled,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileUpdate implements ProfileUpdate {
  const _ProfileUpdate({required this.displayName, required this.nickname, required this.phone, this.height, this.weight, this.gender, this.publicFieldsPresent = false, this.jumpCount, this.biography, this.avatarBase64, this.removeAvatar = false, this.managementEnabled, required this.revision});
  

@override final  String displayName;
@override final  String nickname;
@override final  String phone;
@override final  double? height;
@override final  double? weight;
@override final  StaffGender? gender;
/// 是否提交官网公开资料（本人有 `profile.publish` 或为超级管理员）。
@override@JsonKey() final  bool publicFieldsPresent;
@override final  int? jumpCount;
@override final  String? biography;
/// 新头像（已压缩 JPEG 的 base64）；null 表示保留原头像。
@override final  String? avatarBase64;
@override@JsonKey() final  bool removeAvatar;
/// 管理开关；null 表示不改。
@override final  bool? managementEnabled;
/// 账号版本号（乐观锁）：别人刚改过这个账号时服务端返回冲突，而不是悄悄覆盖。
@override final  int revision;

/// Create a copy of ProfileUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileUpdateCopyWith<_ProfileUpdate> get copyWith => __$ProfileUpdateCopyWithImpl<_ProfileUpdate>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileUpdate&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.publicFieldsPresent, publicFieldsPresent) || other.publicFieldsPresent == publicFieldsPresent)&&(identical(other.jumpCount, jumpCount) || other.jumpCount == jumpCount)&&(identical(other.biography, biography) || other.biography == biography)&&(identical(other.avatarBase64, avatarBase64) || other.avatarBase64 == avatarBase64)&&(identical(other.removeAvatar, removeAvatar) || other.removeAvatar == removeAvatar)&&(identical(other.managementEnabled, managementEnabled) || other.managementEnabled == managementEnabled)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,displayName,nickname,phone,height,weight,gender,publicFieldsPresent,jumpCount,biography,avatarBase64,removeAvatar,managementEnabled,revision);

@override
String toString() {
  return 'ProfileUpdate(displayName: $displayName, nickname: $nickname, phone: $phone, height: $height, weight: $weight, gender: $gender, publicFieldsPresent: $publicFieldsPresent, jumpCount: $jumpCount, biography: $biography, avatarBase64: $avatarBase64, removeAvatar: $removeAvatar, managementEnabled: $managementEnabled, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$ProfileUpdateCopyWith<$Res> implements $ProfileUpdateCopyWith<$Res> {
  factory _$ProfileUpdateCopyWith(_ProfileUpdate value, $Res Function(_ProfileUpdate) _then) = __$ProfileUpdateCopyWithImpl;
@override @useResult
$Res call({
 String displayName, String nickname, String phone, double? height, double? weight, StaffGender? gender, bool publicFieldsPresent, int? jumpCount, String? biography, String? avatarBase64, bool removeAvatar, bool? managementEnabled, int revision
});




}
/// @nodoc
class __$ProfileUpdateCopyWithImpl<$Res>
    implements _$ProfileUpdateCopyWith<$Res> {
  __$ProfileUpdateCopyWithImpl(this._self, this._then);

  final _ProfileUpdate _self;
  final $Res Function(_ProfileUpdate) _then;

/// Create a copy of ProfileUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? displayName = null,Object? nickname = null,Object? phone = null,Object? height = freezed,Object? weight = freezed,Object? gender = freezed,Object? publicFieldsPresent = null,Object? jumpCount = freezed,Object? biography = freezed,Object? avatarBase64 = freezed,Object? removeAvatar = null,Object? managementEnabled = freezed,Object? revision = null,}) {
  return _then(_ProfileUpdate(
displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as StaffGender?,publicFieldsPresent: null == publicFieldsPresent ? _self.publicFieldsPresent : publicFieldsPresent // ignore: cast_nullable_to_non_nullable
as bool,jumpCount: freezed == jumpCount ? _self.jumpCount : jumpCount // ignore: cast_nullable_to_non_nullable
as int?,biography: freezed == biography ? _self.biography : biography // ignore: cast_nullable_to_non_nullable
as String?,avatarBase64: freezed == avatarBase64 ? _self.avatarBase64 : avatarBase64 // ignore: cast_nullable_to_non_nullable
as String?,removeAvatar: null == removeAvatar ? _self.removeAvatar : removeAvatar // ignore: cast_nullable_to_non_nullable
as bool,managementEnabled: freezed == managementEnabled ? _self.managementEnabled : managementEnabled // ignore: cast_nullable_to_non_nullable
as bool?,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
