// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_update_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileUpdateDto {

 String get displayName; String get nickname; String get phone; int get revision; double? get height; double? get weight; int? get gender; bool get profileFieldsPresent; bool get publicFieldsPresent; int? get jumpCount; String? get biography; String? get avatarBase64; bool get removeAvatar; bool? get managementEnabled;
/// Create a copy of ProfileUpdateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileUpdateDtoCopyWith<ProfileUpdateDto> get copyWith => _$ProfileUpdateDtoCopyWithImpl<ProfileUpdateDto>(this as ProfileUpdateDto, _$identity);

  /// Serializes this ProfileUpdateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileUpdateDto&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.profileFieldsPresent, profileFieldsPresent) || other.profileFieldsPresent == profileFieldsPresent)&&(identical(other.publicFieldsPresent, publicFieldsPresent) || other.publicFieldsPresent == publicFieldsPresent)&&(identical(other.jumpCount, jumpCount) || other.jumpCount == jumpCount)&&(identical(other.biography, biography) || other.biography == biography)&&(identical(other.avatarBase64, avatarBase64) || other.avatarBase64 == avatarBase64)&&(identical(other.removeAvatar, removeAvatar) || other.removeAvatar == removeAvatar)&&(identical(other.managementEnabled, managementEnabled) || other.managementEnabled == managementEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,displayName,nickname,phone,revision,height,weight,gender,profileFieldsPresent,publicFieldsPresent,jumpCount,biography,avatarBase64,removeAvatar,managementEnabled);

@override
String toString() {
  return 'ProfileUpdateDto(displayName: $displayName, nickname: $nickname, phone: $phone, revision: $revision, height: $height, weight: $weight, gender: $gender, profileFieldsPresent: $profileFieldsPresent, publicFieldsPresent: $publicFieldsPresent, jumpCount: $jumpCount, biography: $biography, avatarBase64: $avatarBase64, removeAvatar: $removeAvatar, managementEnabled: $managementEnabled)';
}


}

/// @nodoc
abstract mixin class $ProfileUpdateDtoCopyWith<$Res>  {
  factory $ProfileUpdateDtoCopyWith(ProfileUpdateDto value, $Res Function(ProfileUpdateDto) _then) = _$ProfileUpdateDtoCopyWithImpl;
@useResult
$Res call({
 String displayName, String nickname, String phone, int revision, double? height, double? weight, int? gender, bool profileFieldsPresent, bool publicFieldsPresent, int? jumpCount, String? biography, String? avatarBase64, bool removeAvatar, bool? managementEnabled
});




}
/// @nodoc
class _$ProfileUpdateDtoCopyWithImpl<$Res>
    implements $ProfileUpdateDtoCopyWith<$Res> {
  _$ProfileUpdateDtoCopyWithImpl(this._self, this._then);

  final ProfileUpdateDto _self;
  final $Res Function(ProfileUpdateDto) _then;

/// Create a copy of ProfileUpdateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? displayName = null,Object? nickname = null,Object? phone = null,Object? revision = null,Object? height = freezed,Object? weight = freezed,Object? gender = freezed,Object? profileFieldsPresent = null,Object? publicFieldsPresent = null,Object? jumpCount = freezed,Object? biography = freezed,Object? avatarBase64 = freezed,Object? removeAvatar = null,Object? managementEnabled = freezed,}) {
  return _then(_self.copyWith(
displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,profileFieldsPresent: null == profileFieldsPresent ? _self.profileFieldsPresent : profileFieldsPresent // ignore: cast_nullable_to_non_nullable
as bool,publicFieldsPresent: null == publicFieldsPresent ? _self.publicFieldsPresent : publicFieldsPresent // ignore: cast_nullable_to_non_nullable
as bool,jumpCount: freezed == jumpCount ? _self.jumpCount : jumpCount // ignore: cast_nullable_to_non_nullable
as int?,biography: freezed == biography ? _self.biography : biography // ignore: cast_nullable_to_non_nullable
as String?,avatarBase64: freezed == avatarBase64 ? _self.avatarBase64 : avatarBase64 // ignore: cast_nullable_to_non_nullable
as String?,removeAvatar: null == removeAvatar ? _self.removeAvatar : removeAvatar // ignore: cast_nullable_to_non_nullable
as bool,managementEnabled: freezed == managementEnabled ? _self.managementEnabled : managementEnabled // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileUpdateDto].
extension ProfileUpdateDtoPatterns on ProfileUpdateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileUpdateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileUpdateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileUpdateDto value)  $default,){
final _that = this;
switch (_that) {
case _ProfileUpdateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileUpdateDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileUpdateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String displayName,  String nickname,  String phone,  int revision,  double? height,  double? weight,  int? gender,  bool profileFieldsPresent,  bool publicFieldsPresent,  int? jumpCount,  String? biography,  String? avatarBase64,  bool removeAvatar,  bool? managementEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileUpdateDto() when $default != null:
return $default(_that.displayName,_that.nickname,_that.phone,_that.revision,_that.height,_that.weight,_that.gender,_that.profileFieldsPresent,_that.publicFieldsPresent,_that.jumpCount,_that.biography,_that.avatarBase64,_that.removeAvatar,_that.managementEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String displayName,  String nickname,  String phone,  int revision,  double? height,  double? weight,  int? gender,  bool profileFieldsPresent,  bool publicFieldsPresent,  int? jumpCount,  String? biography,  String? avatarBase64,  bool removeAvatar,  bool? managementEnabled)  $default,) {final _that = this;
switch (_that) {
case _ProfileUpdateDto():
return $default(_that.displayName,_that.nickname,_that.phone,_that.revision,_that.height,_that.weight,_that.gender,_that.profileFieldsPresent,_that.publicFieldsPresent,_that.jumpCount,_that.biography,_that.avatarBase64,_that.removeAvatar,_that.managementEnabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String displayName,  String nickname,  String phone,  int revision,  double? height,  double? weight,  int? gender,  bool profileFieldsPresent,  bool publicFieldsPresent,  int? jumpCount,  String? biography,  String? avatarBase64,  bool removeAvatar,  bool? managementEnabled)?  $default,) {final _that = this;
switch (_that) {
case _ProfileUpdateDto() when $default != null:
return $default(_that.displayName,_that.nickname,_that.phone,_that.revision,_that.height,_that.weight,_that.gender,_that.profileFieldsPresent,_that.publicFieldsPresent,_that.jumpCount,_that.biography,_that.avatarBase64,_that.removeAvatar,_that.managementEnabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileUpdateDto implements ProfileUpdateDto {
  const _ProfileUpdateDto({required this.displayName, required this.nickname, required this.phone, required this.revision, this.height, this.weight, this.gender, this.profileFieldsPresent = true, this.publicFieldsPresent = false, this.jumpCount, this.biography, this.avatarBase64, this.removeAvatar = false, this.managementEnabled});
  factory _ProfileUpdateDto.fromJson(Map<String, dynamic> json) => _$ProfileUpdateDtoFromJson(json);

@override final  String displayName;
@override final  String nickname;
@override final  String phone;
@override final  int revision;
@override final  double? height;
@override final  double? weight;
@override final  int? gender;
@override@JsonKey() final  bool profileFieldsPresent;
@override@JsonKey() final  bool publicFieldsPresent;
@override final  int? jumpCount;
@override final  String? biography;
@override final  String? avatarBase64;
@override@JsonKey() final  bool removeAvatar;
@override final  bool? managementEnabled;

/// Create a copy of ProfileUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileUpdateDtoCopyWith<_ProfileUpdateDto> get copyWith => __$ProfileUpdateDtoCopyWithImpl<_ProfileUpdateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileUpdateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileUpdateDto&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.profileFieldsPresent, profileFieldsPresent) || other.profileFieldsPresent == profileFieldsPresent)&&(identical(other.publicFieldsPresent, publicFieldsPresent) || other.publicFieldsPresent == publicFieldsPresent)&&(identical(other.jumpCount, jumpCount) || other.jumpCount == jumpCount)&&(identical(other.biography, biography) || other.biography == biography)&&(identical(other.avatarBase64, avatarBase64) || other.avatarBase64 == avatarBase64)&&(identical(other.removeAvatar, removeAvatar) || other.removeAvatar == removeAvatar)&&(identical(other.managementEnabled, managementEnabled) || other.managementEnabled == managementEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,displayName,nickname,phone,revision,height,weight,gender,profileFieldsPresent,publicFieldsPresent,jumpCount,biography,avatarBase64,removeAvatar,managementEnabled);

@override
String toString() {
  return 'ProfileUpdateDto(displayName: $displayName, nickname: $nickname, phone: $phone, revision: $revision, height: $height, weight: $weight, gender: $gender, profileFieldsPresent: $profileFieldsPresent, publicFieldsPresent: $publicFieldsPresent, jumpCount: $jumpCount, biography: $biography, avatarBase64: $avatarBase64, removeAvatar: $removeAvatar, managementEnabled: $managementEnabled)';
}


}

/// @nodoc
abstract mixin class _$ProfileUpdateDtoCopyWith<$Res> implements $ProfileUpdateDtoCopyWith<$Res> {
  factory _$ProfileUpdateDtoCopyWith(_ProfileUpdateDto value, $Res Function(_ProfileUpdateDto) _then) = __$ProfileUpdateDtoCopyWithImpl;
@override @useResult
$Res call({
 String displayName, String nickname, String phone, int revision, double? height, double? weight, int? gender, bool profileFieldsPresent, bool publicFieldsPresent, int? jumpCount, String? biography, String? avatarBase64, bool removeAvatar, bool? managementEnabled
});




}
/// @nodoc
class __$ProfileUpdateDtoCopyWithImpl<$Res>
    implements _$ProfileUpdateDtoCopyWith<$Res> {
  __$ProfileUpdateDtoCopyWithImpl(this._self, this._then);

  final _ProfileUpdateDto _self;
  final $Res Function(_ProfileUpdateDto) _then;

/// Create a copy of ProfileUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? displayName = null,Object? nickname = null,Object? phone = null,Object? revision = null,Object? height = freezed,Object? weight = freezed,Object? gender = freezed,Object? profileFieldsPresent = null,Object? publicFieldsPresent = null,Object? jumpCount = freezed,Object? biography = freezed,Object? avatarBase64 = freezed,Object? removeAvatar = null,Object? managementEnabled = freezed,}) {
  return _then(_ProfileUpdateDto(
displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,profileFieldsPresent: null == profileFieldsPresent ? _self.profileFieldsPresent : profileFieldsPresent // ignore: cast_nullable_to_non_nullable
as bool,publicFieldsPresent: null == publicFieldsPresent ? _self.publicFieldsPresent : publicFieldsPresent // ignore: cast_nullable_to_non_nullable
as bool,jumpCount: freezed == jumpCount ? _self.jumpCount : jumpCount // ignore: cast_nullable_to_non_nullable
as int?,biography: freezed == biography ? _self.biography : biography // ignore: cast_nullable_to_non_nullable
as String?,avatarBase64: freezed == avatarBase64 ? _self.avatarBase64 : avatarBase64 // ignore: cast_nullable_to_non_nullable
as String?,removeAvatar: null == removeAvatar ? _self.removeAvatar : removeAvatar // ignore: cast_nullable_to_non_nullable
as bool,managementEnabled: freezed == managementEnabled ? _self.managementEnabled : managementEnabled // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
