// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_account_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StaffAccountDto {

 String get accountId; String get loginName; String get displayName; String get nickname; String get phone; bool get allowsScreenshots; bool get enabled; int get revision; List<String> get identities; Map<String, List<String>> get modulePermissions; double? get height; double? get weight; int? get gender; int? get jumpCount; String? get biography;@JsonKey(name: "avatarURL") String? get avatarUrl;
/// Create a copy of StaffAccountDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffAccountDtoCopyWith<StaffAccountDto> get copyWith => _$StaffAccountDtoCopyWithImpl<StaffAccountDto>(this as StaffAccountDto, _$identity);

  /// Serializes this StaffAccountDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffAccountDto&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.loginName, loginName) || other.loginName == loginName)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.allowsScreenshots, allowsScreenshots) || other.allowsScreenshots == allowsScreenshots)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.revision, revision) || other.revision == revision)&&const DeepCollectionEquality().equals(other.identities, identities)&&const DeepCollectionEquality().equals(other.modulePermissions, modulePermissions)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.jumpCount, jumpCount) || other.jumpCount == jumpCount)&&(identical(other.biography, biography) || other.biography == biography)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accountId,loginName,displayName,nickname,phone,allowsScreenshots,enabled,revision,const DeepCollectionEquality().hash(identities),const DeepCollectionEquality().hash(modulePermissions),height,weight,gender,jumpCount,biography,avatarUrl);

@override
String toString() {
  return 'StaffAccountDto(accountId: $accountId, loginName: $loginName, displayName: $displayName, nickname: $nickname, phone: $phone, allowsScreenshots: $allowsScreenshots, enabled: $enabled, revision: $revision, identities: $identities, modulePermissions: $modulePermissions, height: $height, weight: $weight, gender: $gender, jumpCount: $jumpCount, biography: $biography, avatarUrl: $avatarUrl)';
}


}

/// @nodoc
abstract mixin class $StaffAccountDtoCopyWith<$Res>  {
  factory $StaffAccountDtoCopyWith(StaffAccountDto value, $Res Function(StaffAccountDto) _then) = _$StaffAccountDtoCopyWithImpl;
@useResult
$Res call({
 String accountId, String loginName, String displayName, String nickname, String phone, bool allowsScreenshots, bool enabled, int revision, List<String> identities, Map<String, List<String>> modulePermissions, double? height, double? weight, int? gender, int? jumpCount, String? biography,@JsonKey(name: "avatarURL") String? avatarUrl
});




}
/// @nodoc
class _$StaffAccountDtoCopyWithImpl<$Res>
    implements $StaffAccountDtoCopyWith<$Res> {
  _$StaffAccountDtoCopyWithImpl(this._self, this._then);

  final StaffAccountDto _self;
  final $Res Function(StaffAccountDto) _then;

/// Create a copy of StaffAccountDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountId = null,Object? loginName = null,Object? displayName = null,Object? nickname = null,Object? phone = null,Object? allowsScreenshots = null,Object? enabled = null,Object? revision = null,Object? identities = null,Object? modulePermissions = null,Object? height = freezed,Object? weight = freezed,Object? gender = freezed,Object? jumpCount = freezed,Object? biography = freezed,Object? avatarUrl = freezed,}) {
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
as List<String>,modulePermissions: null == modulePermissions ? _self.modulePermissions : modulePermissions // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,jumpCount: freezed == jumpCount ? _self.jumpCount : jumpCount // ignore: cast_nullable_to_non_nullable
as int?,biography: freezed == biography ? _self.biography : biography // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffAccountDto].
extension StaffAccountDtoPatterns on StaffAccountDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffAccountDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffAccountDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffAccountDto value)  $default,){
final _that = this;
switch (_that) {
case _StaffAccountDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffAccountDto value)?  $default,){
final _that = this;
switch (_that) {
case _StaffAccountDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accountId,  String loginName,  String displayName,  String nickname,  String phone,  bool allowsScreenshots,  bool enabled,  int revision,  List<String> identities,  Map<String, List<String>> modulePermissions,  double? height,  double? weight,  int? gender,  int? jumpCount,  String? biography, @JsonKey(name: "avatarURL")  String? avatarUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffAccountDto() when $default != null:
return $default(_that.accountId,_that.loginName,_that.displayName,_that.nickname,_that.phone,_that.allowsScreenshots,_that.enabled,_that.revision,_that.identities,_that.modulePermissions,_that.height,_that.weight,_that.gender,_that.jumpCount,_that.biography,_that.avatarUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accountId,  String loginName,  String displayName,  String nickname,  String phone,  bool allowsScreenshots,  bool enabled,  int revision,  List<String> identities,  Map<String, List<String>> modulePermissions,  double? height,  double? weight,  int? gender,  int? jumpCount,  String? biography, @JsonKey(name: "avatarURL")  String? avatarUrl)  $default,) {final _that = this;
switch (_that) {
case _StaffAccountDto():
return $default(_that.accountId,_that.loginName,_that.displayName,_that.nickname,_that.phone,_that.allowsScreenshots,_that.enabled,_that.revision,_that.identities,_that.modulePermissions,_that.height,_that.weight,_that.gender,_that.jumpCount,_that.biography,_that.avatarUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accountId,  String loginName,  String displayName,  String nickname,  String phone,  bool allowsScreenshots,  bool enabled,  int revision,  List<String> identities,  Map<String, List<String>> modulePermissions,  double? height,  double? weight,  int? gender,  int? jumpCount,  String? biography, @JsonKey(name: "avatarURL")  String? avatarUrl)?  $default,) {final _that = this;
switch (_that) {
case _StaffAccountDto() when $default != null:
return $default(_that.accountId,_that.loginName,_that.displayName,_that.nickname,_that.phone,_that.allowsScreenshots,_that.enabled,_that.revision,_that.identities,_that.modulePermissions,_that.height,_that.weight,_that.gender,_that.jumpCount,_that.biography,_that.avatarUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffAccountDto extends StaffAccountDto {
  const _StaffAccountDto({required this.accountId, required this.loginName, required this.displayName, this.nickname = "", this.phone = "", this.allowsScreenshots = false, this.enabled = true, required this.revision, final  List<String> identities = const <String>[], final  Map<String, List<String>> modulePermissions = const <String, List<String>>{}, this.height, this.weight, this.gender, this.jumpCount, this.biography, @JsonKey(name: "avatarURL") this.avatarUrl}): _identities = identities,_modulePermissions = modulePermissions,super._();
  factory _StaffAccountDto.fromJson(Map<String, dynamic> json) => _$StaffAccountDtoFromJson(json);

@override final  String accountId;
@override final  String loginName;
@override final  String displayName;
@override@JsonKey() final  String nickname;
@override@JsonKey() final  String phone;
@override@JsonKey() final  bool allowsScreenshots;
@override@JsonKey() final  bool enabled;
@override final  int revision;
 final  List<String> _identities;
@override@JsonKey() List<String> get identities {
  if (_identities is EqualUnmodifiableListView) return _identities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_identities);
}

 final  Map<String, List<String>> _modulePermissions;
@override@JsonKey() Map<String, List<String>> get modulePermissions {
  if (_modulePermissions is EqualUnmodifiableMapView) return _modulePermissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_modulePermissions);
}

@override final  double? height;
@override final  double? weight;
@override final  int? gender;
@override final  int? jumpCount;
@override final  String? biography;
@override@JsonKey(name: "avatarURL") final  String? avatarUrl;

/// Create a copy of StaffAccountDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffAccountDtoCopyWith<_StaffAccountDto> get copyWith => __$StaffAccountDtoCopyWithImpl<_StaffAccountDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffAccountDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffAccountDto&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.loginName, loginName) || other.loginName == loginName)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.allowsScreenshots, allowsScreenshots) || other.allowsScreenshots == allowsScreenshots)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.revision, revision) || other.revision == revision)&&const DeepCollectionEquality().equals(other._identities, _identities)&&const DeepCollectionEquality().equals(other._modulePermissions, _modulePermissions)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.jumpCount, jumpCount) || other.jumpCount == jumpCount)&&(identical(other.biography, biography) || other.biography == biography)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accountId,loginName,displayName,nickname,phone,allowsScreenshots,enabled,revision,const DeepCollectionEquality().hash(_identities),const DeepCollectionEquality().hash(_modulePermissions),height,weight,gender,jumpCount,biography,avatarUrl);

@override
String toString() {
  return 'StaffAccountDto(accountId: $accountId, loginName: $loginName, displayName: $displayName, nickname: $nickname, phone: $phone, allowsScreenshots: $allowsScreenshots, enabled: $enabled, revision: $revision, identities: $identities, modulePermissions: $modulePermissions, height: $height, weight: $weight, gender: $gender, jumpCount: $jumpCount, biography: $biography, avatarUrl: $avatarUrl)';
}


}

/// @nodoc
abstract mixin class _$StaffAccountDtoCopyWith<$Res> implements $StaffAccountDtoCopyWith<$Res> {
  factory _$StaffAccountDtoCopyWith(_StaffAccountDto value, $Res Function(_StaffAccountDto) _then) = __$StaffAccountDtoCopyWithImpl;
@override @useResult
$Res call({
 String accountId, String loginName, String displayName, String nickname, String phone, bool allowsScreenshots, bool enabled, int revision, List<String> identities, Map<String, List<String>> modulePermissions, double? height, double? weight, int? gender, int? jumpCount, String? biography,@JsonKey(name: "avatarURL") String? avatarUrl
});




}
/// @nodoc
class __$StaffAccountDtoCopyWithImpl<$Res>
    implements _$StaffAccountDtoCopyWith<$Res> {
  __$StaffAccountDtoCopyWithImpl(this._self, this._then);

  final _StaffAccountDto _self;
  final $Res Function(_StaffAccountDto) _then;

/// Create a copy of StaffAccountDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountId = null,Object? loginName = null,Object? displayName = null,Object? nickname = null,Object? phone = null,Object? allowsScreenshots = null,Object? enabled = null,Object? revision = null,Object? identities = null,Object? modulePermissions = null,Object? height = freezed,Object? weight = freezed,Object? gender = freezed,Object? jumpCount = freezed,Object? biography = freezed,Object? avatarUrl = freezed,}) {
  return _then(_StaffAccountDto(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,loginName: null == loginName ? _self.loginName : loginName // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,allowsScreenshots: null == allowsScreenshots ? _self.allowsScreenshots : allowsScreenshots // ignore: cast_nullable_to_non_nullable
as bool,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,identities: null == identities ? _self._identities : identities // ignore: cast_nullable_to_non_nullable
as List<String>,modulePermissions: null == modulePermissions ? _self._modulePermissions : modulePermissions // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,jumpCount: freezed == jumpCount ? _self.jumpCount : jumpCount // ignore: cast_nullable_to_non_nullable
as int?,biography: freezed == biography ? _self.biography : biography // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
