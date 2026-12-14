// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'roster_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RosterMemberDto {

 String get memberId; String get kind; String? get bookingId; String? get participationId; String? get accountId; String? get placeholderId; String get displayName; String? get identity; bool get boarding; double get weightKg; int get cameraRequired; String? get equipmentId; double? get height; int? get gender; String? get groupName; bool? get paid; String? get fsId; String? get fsParticipationId; String? get nickname;@JsonKey(name: "avatarURL") String? get avatarUrl;
/// Create a copy of RosterMemberDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RosterMemberDtoCopyWith<RosterMemberDto> get copyWith => _$RosterMemberDtoCopyWithImpl<RosterMemberDto>(this as RosterMemberDto, _$identity);

  /// Serializes this RosterMemberDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RosterMemberDto&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.participationId, participationId) || other.participationId == participationId)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.placeholderId, placeholderId) || other.placeholderId == placeholderId)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.boarding, boarding) || other.boarding == boarding)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.cameraRequired, cameraRequired) || other.cameraRequired == cameraRequired)&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.height, height) || other.height == height)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.fsId, fsId) || other.fsId == fsId)&&(identical(other.fsParticipationId, fsParticipationId) || other.fsParticipationId == fsParticipationId)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,memberId,kind,bookingId,participationId,accountId,placeholderId,displayName,identity,boarding,weightKg,cameraRequired,equipmentId,height,gender,groupName,paid,fsId,fsParticipationId,nickname,avatarUrl]);

@override
String toString() {
  return 'RosterMemberDto(memberId: $memberId, kind: $kind, bookingId: $bookingId, participationId: $participationId, accountId: $accountId, placeholderId: $placeholderId, displayName: $displayName, identity: $identity, boarding: $boarding, weightKg: $weightKg, cameraRequired: $cameraRequired, equipmentId: $equipmentId, height: $height, gender: $gender, groupName: $groupName, paid: $paid, fsId: $fsId, fsParticipationId: $fsParticipationId, nickname: $nickname, avatarUrl: $avatarUrl)';
}


}

/// @nodoc
abstract mixin class $RosterMemberDtoCopyWith<$Res>  {
  factory $RosterMemberDtoCopyWith(RosterMemberDto value, $Res Function(RosterMemberDto) _then) = _$RosterMemberDtoCopyWithImpl;
@useResult
$Res call({
 String memberId, String kind, String? bookingId, String? participationId, String? accountId, String? placeholderId, String displayName, String? identity, bool boarding, double weightKg, int cameraRequired, String? equipmentId, double? height, int? gender, String? groupName, bool? paid, String? fsId, String? fsParticipationId, String? nickname,@JsonKey(name: "avatarURL") String? avatarUrl
});




}
/// @nodoc
class _$RosterMemberDtoCopyWithImpl<$Res>
    implements $RosterMemberDtoCopyWith<$Res> {
  _$RosterMemberDtoCopyWithImpl(this._self, this._then);

  final RosterMemberDto _self;
  final $Res Function(RosterMemberDto) _then;

/// Create a copy of RosterMemberDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? memberId = null,Object? kind = null,Object? bookingId = freezed,Object? participationId = freezed,Object? accountId = freezed,Object? placeholderId = freezed,Object? displayName = null,Object? identity = freezed,Object? boarding = null,Object? weightKg = null,Object? cameraRequired = null,Object? equipmentId = freezed,Object? height = freezed,Object? gender = freezed,Object? groupName = freezed,Object? paid = freezed,Object? fsId = freezed,Object? fsParticipationId = freezed,Object? nickname = freezed,Object? avatarUrl = freezed,}) {
  return _then(_self.copyWith(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,bookingId: freezed == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String?,participationId: freezed == participationId ? _self.participationId : participationId // ignore: cast_nullable_to_non_nullable
as String?,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,placeholderId: freezed == placeholderId ? _self.placeholderId : placeholderId // ignore: cast_nullable_to_non_nullable
as String?,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,identity: freezed == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as String?,boarding: null == boarding ? _self.boarding : boarding // ignore: cast_nullable_to_non_nullable
as bool,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,cameraRequired: null == cameraRequired ? _self.cameraRequired : cameraRequired // ignore: cast_nullable_to_non_nullable
as int,equipmentId: freezed == equipmentId ? _self.equipmentId : equipmentId // ignore: cast_nullable_to_non_nullable
as String?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,groupName: freezed == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String?,paid: freezed == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as bool?,fsId: freezed == fsId ? _self.fsId : fsId // ignore: cast_nullable_to_non_nullable
as String?,fsParticipationId: freezed == fsParticipationId ? _self.fsParticipationId : fsParticipationId // ignore: cast_nullable_to_non_nullable
as String?,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RosterMemberDto].
extension RosterMemberDtoPatterns on RosterMemberDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RosterMemberDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RosterMemberDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RosterMemberDto value)  $default,){
final _that = this;
switch (_that) {
case _RosterMemberDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RosterMemberDto value)?  $default,){
final _that = this;
switch (_that) {
case _RosterMemberDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String memberId,  String kind,  String? bookingId,  String? participationId,  String? accountId,  String? placeholderId,  String displayName,  String? identity,  bool boarding,  double weightKg,  int cameraRequired,  String? equipmentId,  double? height,  int? gender,  String? groupName,  bool? paid,  String? fsId,  String? fsParticipationId,  String? nickname, @JsonKey(name: "avatarURL")  String? avatarUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RosterMemberDto() when $default != null:
return $default(_that.memberId,_that.kind,_that.bookingId,_that.participationId,_that.accountId,_that.placeholderId,_that.displayName,_that.identity,_that.boarding,_that.weightKg,_that.cameraRequired,_that.equipmentId,_that.height,_that.gender,_that.groupName,_that.paid,_that.fsId,_that.fsParticipationId,_that.nickname,_that.avatarUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String memberId,  String kind,  String? bookingId,  String? participationId,  String? accountId,  String? placeholderId,  String displayName,  String? identity,  bool boarding,  double weightKg,  int cameraRequired,  String? equipmentId,  double? height,  int? gender,  String? groupName,  bool? paid,  String? fsId,  String? fsParticipationId,  String? nickname, @JsonKey(name: "avatarURL")  String? avatarUrl)  $default,) {final _that = this;
switch (_that) {
case _RosterMemberDto():
return $default(_that.memberId,_that.kind,_that.bookingId,_that.participationId,_that.accountId,_that.placeholderId,_that.displayName,_that.identity,_that.boarding,_that.weightKg,_that.cameraRequired,_that.equipmentId,_that.height,_that.gender,_that.groupName,_that.paid,_that.fsId,_that.fsParticipationId,_that.nickname,_that.avatarUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String memberId,  String kind,  String? bookingId,  String? participationId,  String? accountId,  String? placeholderId,  String displayName,  String? identity,  bool boarding,  double weightKg,  int cameraRequired,  String? equipmentId,  double? height,  int? gender,  String? groupName,  bool? paid,  String? fsId,  String? fsParticipationId,  String? nickname, @JsonKey(name: "avatarURL")  String? avatarUrl)?  $default,) {final _that = this;
switch (_that) {
case _RosterMemberDto() when $default != null:
return $default(_that.memberId,_that.kind,_that.bookingId,_that.participationId,_that.accountId,_that.placeholderId,_that.displayName,_that.identity,_that.boarding,_that.weightKg,_that.cameraRequired,_that.equipmentId,_that.height,_that.gender,_that.groupName,_that.paid,_that.fsId,_that.fsParticipationId,_that.nickname,_that.avatarUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RosterMemberDto extends RosterMemberDto {
  const _RosterMemberDto({required this.memberId, required this.kind, this.bookingId, this.participationId, this.accountId, this.placeholderId, this.displayName = "", this.identity, this.boarding = true, this.weightKg = 0, this.cameraRequired = 0, this.equipmentId, this.height, this.gender, this.groupName, this.paid, this.fsId, this.fsParticipationId, this.nickname, @JsonKey(name: "avatarURL") this.avatarUrl}): super._();
  factory _RosterMemberDto.fromJson(Map<String, dynamic> json) => _$RosterMemberDtoFromJson(json);

@override final  String memberId;
@override final  String kind;
@override final  String? bookingId;
@override final  String? participationId;
@override final  String? accountId;
@override final  String? placeholderId;
@override@JsonKey() final  String displayName;
@override final  String? identity;
@override@JsonKey() final  bool boarding;
@override@JsonKey() final  double weightKg;
@override@JsonKey() final  int cameraRequired;
@override final  String? equipmentId;
@override final  double? height;
@override final  int? gender;
@override final  String? groupName;
@override final  bool? paid;
@override final  String? fsId;
@override final  String? fsParticipationId;
@override final  String? nickname;
@override@JsonKey(name: "avatarURL") final  String? avatarUrl;

/// Create a copy of RosterMemberDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RosterMemberDtoCopyWith<_RosterMemberDto> get copyWith => __$RosterMemberDtoCopyWithImpl<_RosterMemberDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RosterMemberDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RosterMemberDto&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.participationId, participationId) || other.participationId == participationId)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.placeholderId, placeholderId) || other.placeholderId == placeholderId)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.boarding, boarding) || other.boarding == boarding)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.cameraRequired, cameraRequired) || other.cameraRequired == cameraRequired)&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.height, height) || other.height == height)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.fsId, fsId) || other.fsId == fsId)&&(identical(other.fsParticipationId, fsParticipationId) || other.fsParticipationId == fsParticipationId)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,memberId,kind,bookingId,participationId,accountId,placeholderId,displayName,identity,boarding,weightKg,cameraRequired,equipmentId,height,gender,groupName,paid,fsId,fsParticipationId,nickname,avatarUrl]);

@override
String toString() {
  return 'RosterMemberDto(memberId: $memberId, kind: $kind, bookingId: $bookingId, participationId: $participationId, accountId: $accountId, placeholderId: $placeholderId, displayName: $displayName, identity: $identity, boarding: $boarding, weightKg: $weightKg, cameraRequired: $cameraRequired, equipmentId: $equipmentId, height: $height, gender: $gender, groupName: $groupName, paid: $paid, fsId: $fsId, fsParticipationId: $fsParticipationId, nickname: $nickname, avatarUrl: $avatarUrl)';
}


}

/// @nodoc
abstract mixin class _$RosterMemberDtoCopyWith<$Res> implements $RosterMemberDtoCopyWith<$Res> {
  factory _$RosterMemberDtoCopyWith(_RosterMemberDto value, $Res Function(_RosterMemberDto) _then) = __$RosterMemberDtoCopyWithImpl;
@override @useResult
$Res call({
 String memberId, String kind, String? bookingId, String? participationId, String? accountId, String? placeholderId, String displayName, String? identity, bool boarding, double weightKg, int cameraRequired, String? equipmentId, double? height, int? gender, String? groupName, bool? paid, String? fsId, String? fsParticipationId, String? nickname,@JsonKey(name: "avatarURL") String? avatarUrl
});




}
/// @nodoc
class __$RosterMemberDtoCopyWithImpl<$Res>
    implements _$RosterMemberDtoCopyWith<$Res> {
  __$RosterMemberDtoCopyWithImpl(this._self, this._then);

  final _RosterMemberDto _self;
  final $Res Function(_RosterMemberDto) _then;

/// Create a copy of RosterMemberDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? memberId = null,Object? kind = null,Object? bookingId = freezed,Object? participationId = freezed,Object? accountId = freezed,Object? placeholderId = freezed,Object? displayName = null,Object? identity = freezed,Object? boarding = null,Object? weightKg = null,Object? cameraRequired = null,Object? equipmentId = freezed,Object? height = freezed,Object? gender = freezed,Object? groupName = freezed,Object? paid = freezed,Object? fsId = freezed,Object? fsParticipationId = freezed,Object? nickname = freezed,Object? avatarUrl = freezed,}) {
  return _then(_RosterMemberDto(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,bookingId: freezed == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String?,participationId: freezed == participationId ? _self.participationId : participationId // ignore: cast_nullable_to_non_nullable
as String?,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,placeholderId: freezed == placeholderId ? _self.placeholderId : placeholderId // ignore: cast_nullable_to_non_nullable
as String?,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,identity: freezed == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as String?,boarding: null == boarding ? _self.boarding : boarding // ignore: cast_nullable_to_non_nullable
as bool,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,cameraRequired: null == cameraRequired ? _self.cameraRequired : cameraRequired // ignore: cast_nullable_to_non_nullable
as int,equipmentId: freezed == equipmentId ? _self.equipmentId : equipmentId // ignore: cast_nullable_to_non_nullable
as String?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,groupName: freezed == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String?,paid: freezed == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as bool?,fsId: freezed == fsId ? _self.fsId : fsId // ignore: cast_nullable_to_non_nullable
as String?,fsParticipationId: freezed == fsParticipationId ? _self.fsParticipationId : fsParticipationId // ignore: cast_nullable_to_non_nullable
as String?,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TandemPairDto {

 String get visitorMemberId; String get instructorMemberId;
/// Create a copy of TandemPairDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TandemPairDtoCopyWith<TandemPairDto> get copyWith => _$TandemPairDtoCopyWithImpl<TandemPairDto>(this as TandemPairDto, _$identity);

  /// Serializes this TandemPairDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TandemPairDto&&(identical(other.visitorMemberId, visitorMemberId) || other.visitorMemberId == visitorMemberId)&&(identical(other.instructorMemberId, instructorMemberId) || other.instructorMemberId == instructorMemberId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,visitorMemberId,instructorMemberId);

@override
String toString() {
  return 'TandemPairDto(visitorMemberId: $visitorMemberId, instructorMemberId: $instructorMemberId)';
}


}

/// @nodoc
abstract mixin class $TandemPairDtoCopyWith<$Res>  {
  factory $TandemPairDtoCopyWith(TandemPairDto value, $Res Function(TandemPairDto) _then) = _$TandemPairDtoCopyWithImpl;
@useResult
$Res call({
 String visitorMemberId, String instructorMemberId
});




}
/// @nodoc
class _$TandemPairDtoCopyWithImpl<$Res>
    implements $TandemPairDtoCopyWith<$Res> {
  _$TandemPairDtoCopyWithImpl(this._self, this._then);

  final TandemPairDto _self;
  final $Res Function(TandemPairDto) _then;

/// Create a copy of TandemPairDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? visitorMemberId = null,Object? instructorMemberId = null,}) {
  return _then(_self.copyWith(
visitorMemberId: null == visitorMemberId ? _self.visitorMemberId : visitorMemberId // ignore: cast_nullable_to_non_nullable
as String,instructorMemberId: null == instructorMemberId ? _self.instructorMemberId : instructorMemberId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TandemPairDto].
extension TandemPairDtoPatterns on TandemPairDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TandemPairDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TandemPairDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TandemPairDto value)  $default,){
final _that = this;
switch (_that) {
case _TandemPairDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TandemPairDto value)?  $default,){
final _that = this;
switch (_that) {
case _TandemPairDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String visitorMemberId,  String instructorMemberId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TandemPairDto() when $default != null:
return $default(_that.visitorMemberId,_that.instructorMemberId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String visitorMemberId,  String instructorMemberId)  $default,) {final _that = this;
switch (_that) {
case _TandemPairDto():
return $default(_that.visitorMemberId,_that.instructorMemberId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String visitorMemberId,  String instructorMemberId)?  $default,) {final _that = this;
switch (_that) {
case _TandemPairDto() when $default != null:
return $default(_that.visitorMemberId,_that.instructorMemberId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TandemPairDto extends TandemPairDto {
  const _TandemPairDto({required this.visitorMemberId, required this.instructorMemberId}): super._();
  factory _TandemPairDto.fromJson(Map<String, dynamic> json) => _$TandemPairDtoFromJson(json);

@override final  String visitorMemberId;
@override final  String instructorMemberId;

/// Create a copy of TandemPairDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TandemPairDtoCopyWith<_TandemPairDto> get copyWith => __$TandemPairDtoCopyWithImpl<_TandemPairDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TandemPairDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TandemPairDto&&(identical(other.visitorMemberId, visitorMemberId) || other.visitorMemberId == visitorMemberId)&&(identical(other.instructorMemberId, instructorMemberId) || other.instructorMemberId == instructorMemberId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,visitorMemberId,instructorMemberId);

@override
String toString() {
  return 'TandemPairDto(visitorMemberId: $visitorMemberId, instructorMemberId: $instructorMemberId)';
}


}

/// @nodoc
abstract mixin class _$TandemPairDtoCopyWith<$Res> implements $TandemPairDtoCopyWith<$Res> {
  factory _$TandemPairDtoCopyWith(_TandemPairDto value, $Res Function(_TandemPairDto) _then) = __$TandemPairDtoCopyWithImpl;
@override @useResult
$Res call({
 String visitorMemberId, String instructorMemberId
});




}
/// @nodoc
class __$TandemPairDtoCopyWithImpl<$Res>
    implements _$TandemPairDtoCopyWith<$Res> {
  __$TandemPairDtoCopyWithImpl(this._self, this._then);

  final _TandemPairDto _self;
  final $Res Function(_TandemPairDto) _then;

/// Create a copy of TandemPairDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? visitorMemberId = null,Object? instructorMemberId = null,}) {
  return _then(_TandemPairDto(
visitorMemberId: null == visitorMemberId ? _self.visitorMemberId : visitorMemberId // ignore: cast_nullable_to_non_nullable
as String,instructorMemberId: null == instructorMemberId ? _self.instructorMemberId : instructorMemberId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CameraPairDto {

 String get visitorMemberId; String get cameraMemberId;
/// Create a copy of CameraPairDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CameraPairDtoCopyWith<CameraPairDto> get copyWith => _$CameraPairDtoCopyWithImpl<CameraPairDto>(this as CameraPairDto, _$identity);

  /// Serializes this CameraPairDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CameraPairDto&&(identical(other.visitorMemberId, visitorMemberId) || other.visitorMemberId == visitorMemberId)&&(identical(other.cameraMemberId, cameraMemberId) || other.cameraMemberId == cameraMemberId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,visitorMemberId,cameraMemberId);

@override
String toString() {
  return 'CameraPairDto(visitorMemberId: $visitorMemberId, cameraMemberId: $cameraMemberId)';
}


}

/// @nodoc
abstract mixin class $CameraPairDtoCopyWith<$Res>  {
  factory $CameraPairDtoCopyWith(CameraPairDto value, $Res Function(CameraPairDto) _then) = _$CameraPairDtoCopyWithImpl;
@useResult
$Res call({
 String visitorMemberId, String cameraMemberId
});




}
/// @nodoc
class _$CameraPairDtoCopyWithImpl<$Res>
    implements $CameraPairDtoCopyWith<$Res> {
  _$CameraPairDtoCopyWithImpl(this._self, this._then);

  final CameraPairDto _self;
  final $Res Function(CameraPairDto) _then;

/// Create a copy of CameraPairDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? visitorMemberId = null,Object? cameraMemberId = null,}) {
  return _then(_self.copyWith(
visitorMemberId: null == visitorMemberId ? _self.visitorMemberId : visitorMemberId // ignore: cast_nullable_to_non_nullable
as String,cameraMemberId: null == cameraMemberId ? _self.cameraMemberId : cameraMemberId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CameraPairDto].
extension CameraPairDtoPatterns on CameraPairDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CameraPairDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CameraPairDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CameraPairDto value)  $default,){
final _that = this;
switch (_that) {
case _CameraPairDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CameraPairDto value)?  $default,){
final _that = this;
switch (_that) {
case _CameraPairDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String visitorMemberId,  String cameraMemberId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CameraPairDto() when $default != null:
return $default(_that.visitorMemberId,_that.cameraMemberId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String visitorMemberId,  String cameraMemberId)  $default,) {final _that = this;
switch (_that) {
case _CameraPairDto():
return $default(_that.visitorMemberId,_that.cameraMemberId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String visitorMemberId,  String cameraMemberId)?  $default,) {final _that = this;
switch (_that) {
case _CameraPairDto() when $default != null:
return $default(_that.visitorMemberId,_that.cameraMemberId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CameraPairDto extends CameraPairDto {
  const _CameraPairDto({required this.visitorMemberId, required this.cameraMemberId}): super._();
  factory _CameraPairDto.fromJson(Map<String, dynamic> json) => _$CameraPairDtoFromJson(json);

@override final  String visitorMemberId;
@override final  String cameraMemberId;

/// Create a copy of CameraPairDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CameraPairDtoCopyWith<_CameraPairDto> get copyWith => __$CameraPairDtoCopyWithImpl<_CameraPairDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CameraPairDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CameraPairDto&&(identical(other.visitorMemberId, visitorMemberId) || other.visitorMemberId == visitorMemberId)&&(identical(other.cameraMemberId, cameraMemberId) || other.cameraMemberId == cameraMemberId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,visitorMemberId,cameraMemberId);

@override
String toString() {
  return 'CameraPairDto(visitorMemberId: $visitorMemberId, cameraMemberId: $cameraMemberId)';
}


}

/// @nodoc
abstract mixin class _$CameraPairDtoCopyWith<$Res> implements $CameraPairDtoCopyWith<$Res> {
  factory _$CameraPairDtoCopyWith(_CameraPairDto value, $Res Function(_CameraPairDto) _then) = __$CameraPairDtoCopyWithImpl;
@override @useResult
$Res call({
 String visitorMemberId, String cameraMemberId
});




}
/// @nodoc
class __$CameraPairDtoCopyWithImpl<$Res>
    implements _$CameraPairDtoCopyWith<$Res> {
  __$CameraPairDtoCopyWithImpl(this._self, this._then);

  final _CameraPairDto _self;
  final $Res Function(_CameraPairDto) _then;

/// Create a copy of CameraPairDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? visitorMemberId = null,Object? cameraMemberId = null,}) {
  return _then(_CameraPairDto(
visitorMemberId: null == visitorMemberId ? _self.visitorMemberId : visitorMemberId // ignore: cast_nullable_to_non_nullable
as String,cameraMemberId: null == cameraMemberId ? _self.cameraMemberId : cameraMemberId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RosterValidationDto {

 int get boardingCount; double get loadKg; int get pilotCount; List<String> get issues;
/// Create a copy of RosterValidationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RosterValidationDtoCopyWith<RosterValidationDto> get copyWith => _$RosterValidationDtoCopyWithImpl<RosterValidationDto>(this as RosterValidationDto, _$identity);

  /// Serializes this RosterValidationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RosterValidationDto&&(identical(other.boardingCount, boardingCount) || other.boardingCount == boardingCount)&&(identical(other.loadKg, loadKg) || other.loadKg == loadKg)&&(identical(other.pilotCount, pilotCount) || other.pilotCount == pilotCount)&&const DeepCollectionEquality().equals(other.issues, issues));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,boardingCount,loadKg,pilotCount,const DeepCollectionEquality().hash(issues));

@override
String toString() {
  return 'RosterValidationDto(boardingCount: $boardingCount, loadKg: $loadKg, pilotCount: $pilotCount, issues: $issues)';
}


}

/// @nodoc
abstract mixin class $RosterValidationDtoCopyWith<$Res>  {
  factory $RosterValidationDtoCopyWith(RosterValidationDto value, $Res Function(RosterValidationDto) _then) = _$RosterValidationDtoCopyWithImpl;
@useResult
$Res call({
 int boardingCount, double loadKg, int pilotCount, List<String> issues
});




}
/// @nodoc
class _$RosterValidationDtoCopyWithImpl<$Res>
    implements $RosterValidationDtoCopyWith<$Res> {
  _$RosterValidationDtoCopyWithImpl(this._self, this._then);

  final RosterValidationDto _self;
  final $Res Function(RosterValidationDto) _then;

/// Create a copy of RosterValidationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? boardingCount = null,Object? loadKg = null,Object? pilotCount = null,Object? issues = null,}) {
  return _then(_self.copyWith(
boardingCount: null == boardingCount ? _self.boardingCount : boardingCount // ignore: cast_nullable_to_non_nullable
as int,loadKg: null == loadKg ? _self.loadKg : loadKg // ignore: cast_nullable_to_non_nullable
as double,pilotCount: null == pilotCount ? _self.pilotCount : pilotCount // ignore: cast_nullable_to_non_nullable
as int,issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [RosterValidationDto].
extension RosterValidationDtoPatterns on RosterValidationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RosterValidationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RosterValidationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RosterValidationDto value)  $default,){
final _that = this;
switch (_that) {
case _RosterValidationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RosterValidationDto value)?  $default,){
final _that = this;
switch (_that) {
case _RosterValidationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int boardingCount,  double loadKg,  int pilotCount,  List<String> issues)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RosterValidationDto() when $default != null:
return $default(_that.boardingCount,_that.loadKg,_that.pilotCount,_that.issues);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int boardingCount,  double loadKg,  int pilotCount,  List<String> issues)  $default,) {final _that = this;
switch (_that) {
case _RosterValidationDto():
return $default(_that.boardingCount,_that.loadKg,_that.pilotCount,_that.issues);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int boardingCount,  double loadKg,  int pilotCount,  List<String> issues)?  $default,) {final _that = this;
switch (_that) {
case _RosterValidationDto() when $default != null:
return $default(_that.boardingCount,_that.loadKg,_that.pilotCount,_that.issues);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RosterValidationDto implements RosterValidationDto {
  const _RosterValidationDto({this.boardingCount = 0, this.loadKg = 0, this.pilotCount = 0, final  List<String> issues = const <String>[]}): _issues = issues;
  factory _RosterValidationDto.fromJson(Map<String, dynamic> json) => _$RosterValidationDtoFromJson(json);

@override@JsonKey() final  int boardingCount;
@override@JsonKey() final  double loadKg;
@override@JsonKey() final  int pilotCount;
 final  List<String> _issues;
@override@JsonKey() List<String> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}


/// Create a copy of RosterValidationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RosterValidationDtoCopyWith<_RosterValidationDto> get copyWith => __$RosterValidationDtoCopyWithImpl<_RosterValidationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RosterValidationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RosterValidationDto&&(identical(other.boardingCount, boardingCount) || other.boardingCount == boardingCount)&&(identical(other.loadKg, loadKg) || other.loadKg == loadKg)&&(identical(other.pilotCount, pilotCount) || other.pilotCount == pilotCount)&&const DeepCollectionEquality().equals(other._issues, _issues));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,boardingCount,loadKg,pilotCount,const DeepCollectionEquality().hash(_issues));

@override
String toString() {
  return 'RosterValidationDto(boardingCount: $boardingCount, loadKg: $loadKg, pilotCount: $pilotCount, issues: $issues)';
}


}

/// @nodoc
abstract mixin class _$RosterValidationDtoCopyWith<$Res> implements $RosterValidationDtoCopyWith<$Res> {
  factory _$RosterValidationDtoCopyWith(_RosterValidationDto value, $Res Function(_RosterValidationDto) _then) = __$RosterValidationDtoCopyWithImpl;
@override @useResult
$Res call({
 int boardingCount, double loadKg, int pilotCount, List<String> issues
});




}
/// @nodoc
class __$RosterValidationDtoCopyWithImpl<$Res>
    implements _$RosterValidationDtoCopyWith<$Res> {
  __$RosterValidationDtoCopyWithImpl(this._self, this._then);

  final _RosterValidationDto _self;
  final $Res Function(_RosterValidationDto) _then;

/// Create a copy of RosterValidationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? boardingCount = null,Object? loadKg = null,Object? pilotCount = null,Object? issues = null,}) {
  return _then(_RosterValidationDto(
boardingCount: null == boardingCount ? _self.boardingCount : boardingCount // ignore: cast_nullable_to_non_nullable
as int,loadKg: null == loadKg ? _self.loadKg : loadKg // ignore: cast_nullable_to_non_nullable
as double,pilotCount: null == pilotCount ? _self.pilotCount : pilotCount // ignore: cast_nullable_to_non_nullable
as int,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$RosterTeamDto {

 String get id; int get number; List<String> get memberIds;
/// Create a copy of RosterTeamDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RosterTeamDtoCopyWith<RosterTeamDto> get copyWith => _$RosterTeamDtoCopyWithImpl<RosterTeamDto>(this as RosterTeamDto, _$identity);

  /// Serializes this RosterTeamDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RosterTeamDto&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&const DeepCollectionEquality().equals(other.memberIds, memberIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,number,const DeepCollectionEquality().hash(memberIds));

@override
String toString() {
  return 'RosterTeamDto(id: $id, number: $number, memberIds: $memberIds)';
}


}

/// @nodoc
abstract mixin class $RosterTeamDtoCopyWith<$Res>  {
  factory $RosterTeamDtoCopyWith(RosterTeamDto value, $Res Function(RosterTeamDto) _then) = _$RosterTeamDtoCopyWithImpl;
@useResult
$Res call({
 String id, int number, List<String> memberIds
});




}
/// @nodoc
class _$RosterTeamDtoCopyWithImpl<$Res>
    implements $RosterTeamDtoCopyWith<$Res> {
  _$RosterTeamDtoCopyWithImpl(this._self, this._then);

  final RosterTeamDto _self;
  final $Res Function(RosterTeamDto) _then;

/// Create a copy of RosterTeamDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? number = null,Object? memberIds = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,memberIds: null == memberIds ? _self.memberIds : memberIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [RosterTeamDto].
extension RosterTeamDtoPatterns on RosterTeamDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RosterTeamDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RosterTeamDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RosterTeamDto value)  $default,){
final _that = this;
switch (_that) {
case _RosterTeamDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RosterTeamDto value)?  $default,){
final _that = this;
switch (_that) {
case _RosterTeamDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int number,  List<String> memberIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RosterTeamDto() when $default != null:
return $default(_that.id,_that.number,_that.memberIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int number,  List<String> memberIds)  $default,) {final _that = this;
switch (_that) {
case _RosterTeamDto():
return $default(_that.id,_that.number,_that.memberIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int number,  List<String> memberIds)?  $default,) {final _that = this;
switch (_that) {
case _RosterTeamDto() when $default != null:
return $default(_that.id,_that.number,_that.memberIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RosterTeamDto implements RosterTeamDto {
  const _RosterTeamDto({required this.id, required this.number, final  List<String> memberIds = const <String>[]}): _memberIds = memberIds;
  factory _RosterTeamDto.fromJson(Map<String, dynamic> json) => _$RosterTeamDtoFromJson(json);

@override final  String id;
@override final  int number;
 final  List<String> _memberIds;
@override@JsonKey() List<String> get memberIds {
  if (_memberIds is EqualUnmodifiableListView) return _memberIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_memberIds);
}


/// Create a copy of RosterTeamDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RosterTeamDtoCopyWith<_RosterTeamDto> get copyWith => __$RosterTeamDtoCopyWithImpl<_RosterTeamDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RosterTeamDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RosterTeamDto&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&const DeepCollectionEquality().equals(other._memberIds, _memberIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,number,const DeepCollectionEquality().hash(_memberIds));

@override
String toString() {
  return 'RosterTeamDto(id: $id, number: $number, memberIds: $memberIds)';
}


}

/// @nodoc
abstract mixin class _$RosterTeamDtoCopyWith<$Res> implements $RosterTeamDtoCopyWith<$Res> {
  factory _$RosterTeamDtoCopyWith(_RosterTeamDto value, $Res Function(_RosterTeamDto) _then) = __$RosterTeamDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, int number, List<String> memberIds
});




}
/// @nodoc
class __$RosterTeamDtoCopyWithImpl<$Res>
    implements _$RosterTeamDtoCopyWith<$Res> {
  __$RosterTeamDtoCopyWithImpl(this._self, this._then);

  final _RosterTeamDto _self;
  final $Res Function(_RosterTeamDto) _then;

/// Create a copy of RosterTeamDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? number = null,Object? memberIds = null,}) {
  return _then(_RosterTeamDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,memberIds: null == memberIds ? _self._memberIds : memberIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$RosterDto {

 String get flightId; int get revision; String get phase; List<RosterMemberDto> get members; List<TandemPairDto> get tandemPairs; List<CameraPairDto> get cameraPairs; RosterValidationDto get validation; bool get refundReviewRequired; List<RosterTeamDto>? get teams;
/// Create a copy of RosterDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RosterDtoCopyWith<RosterDto> get copyWith => _$RosterDtoCopyWithImpl<RosterDto>(this as RosterDto, _$identity);

  /// Serializes this RosterDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RosterDto&&(identical(other.flightId, flightId) || other.flightId == flightId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other.members, members)&&const DeepCollectionEquality().equals(other.tandemPairs, tandemPairs)&&const DeepCollectionEquality().equals(other.cameraPairs, cameraPairs)&&(identical(other.validation, validation) || other.validation == validation)&&(identical(other.refundReviewRequired, refundReviewRequired) || other.refundReviewRequired == refundReviewRequired)&&const DeepCollectionEquality().equals(other.teams, teams));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,flightId,revision,phase,const DeepCollectionEquality().hash(members),const DeepCollectionEquality().hash(tandemPairs),const DeepCollectionEquality().hash(cameraPairs),validation,refundReviewRequired,const DeepCollectionEquality().hash(teams));

@override
String toString() {
  return 'RosterDto(flightId: $flightId, revision: $revision, phase: $phase, members: $members, tandemPairs: $tandemPairs, cameraPairs: $cameraPairs, validation: $validation, refundReviewRequired: $refundReviewRequired, teams: $teams)';
}


}

/// @nodoc
abstract mixin class $RosterDtoCopyWith<$Res>  {
  factory $RosterDtoCopyWith(RosterDto value, $Res Function(RosterDto) _then) = _$RosterDtoCopyWithImpl;
@useResult
$Res call({
 String flightId, int revision, String phase, List<RosterMemberDto> members, List<TandemPairDto> tandemPairs, List<CameraPairDto> cameraPairs, RosterValidationDto validation, bool refundReviewRequired, List<RosterTeamDto>? teams
});


$RosterValidationDtoCopyWith<$Res> get validation;

}
/// @nodoc
class _$RosterDtoCopyWithImpl<$Res>
    implements $RosterDtoCopyWith<$Res> {
  _$RosterDtoCopyWithImpl(this._self, this._then);

  final RosterDto _self;
  final $Res Function(RosterDto) _then;

/// Create a copy of RosterDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flightId = null,Object? revision = null,Object? phase = null,Object? members = null,Object? tandemPairs = null,Object? cameraPairs = null,Object? validation = null,Object? refundReviewRequired = null,Object? teams = freezed,}) {
  return _then(_self.copyWith(
flightId: null == flightId ? _self.flightId : flightId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as List<RosterMemberDto>,tandemPairs: null == tandemPairs ? _self.tandemPairs : tandemPairs // ignore: cast_nullable_to_non_nullable
as List<TandemPairDto>,cameraPairs: null == cameraPairs ? _self.cameraPairs : cameraPairs // ignore: cast_nullable_to_non_nullable
as List<CameraPairDto>,validation: null == validation ? _self.validation : validation // ignore: cast_nullable_to_non_nullable
as RosterValidationDto,refundReviewRequired: null == refundReviewRequired ? _self.refundReviewRequired : refundReviewRequired // ignore: cast_nullable_to_non_nullable
as bool,teams: freezed == teams ? _self.teams : teams // ignore: cast_nullable_to_non_nullable
as List<RosterTeamDto>?,
  ));
}
/// Create a copy of RosterDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RosterValidationDtoCopyWith<$Res> get validation {
  
  return $RosterValidationDtoCopyWith<$Res>(_self.validation, (value) {
    return _then(_self.copyWith(validation: value));
  });
}
}


/// Adds pattern-matching-related methods to [RosterDto].
extension RosterDtoPatterns on RosterDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RosterDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RosterDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RosterDto value)  $default,){
final _that = this;
switch (_that) {
case _RosterDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RosterDto value)?  $default,){
final _that = this;
switch (_that) {
case _RosterDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String flightId,  int revision,  String phase,  List<RosterMemberDto> members,  List<TandemPairDto> tandemPairs,  List<CameraPairDto> cameraPairs,  RosterValidationDto validation,  bool refundReviewRequired,  List<RosterTeamDto>? teams)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RosterDto() when $default != null:
return $default(_that.flightId,_that.revision,_that.phase,_that.members,_that.tandemPairs,_that.cameraPairs,_that.validation,_that.refundReviewRequired,_that.teams);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String flightId,  int revision,  String phase,  List<RosterMemberDto> members,  List<TandemPairDto> tandemPairs,  List<CameraPairDto> cameraPairs,  RosterValidationDto validation,  bool refundReviewRequired,  List<RosterTeamDto>? teams)  $default,) {final _that = this;
switch (_that) {
case _RosterDto():
return $default(_that.flightId,_that.revision,_that.phase,_that.members,_that.tandemPairs,_that.cameraPairs,_that.validation,_that.refundReviewRequired,_that.teams);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String flightId,  int revision,  String phase,  List<RosterMemberDto> members,  List<TandemPairDto> tandemPairs,  List<CameraPairDto> cameraPairs,  RosterValidationDto validation,  bool refundReviewRequired,  List<RosterTeamDto>? teams)?  $default,) {final _that = this;
switch (_that) {
case _RosterDto() when $default != null:
return $default(_that.flightId,_that.revision,_that.phase,_that.members,_that.tandemPairs,_that.cameraPairs,_that.validation,_that.refundReviewRequired,_that.teams);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RosterDto extends RosterDto {
  const _RosterDto({required this.flightId, required this.revision, required this.phase, final  List<RosterMemberDto> members = const <RosterMemberDto>[], final  List<TandemPairDto> tandemPairs = const <TandemPairDto>[], final  List<CameraPairDto> cameraPairs = const <CameraPairDto>[], required this.validation, this.refundReviewRequired = false, final  List<RosterTeamDto>? teams}): _members = members,_tandemPairs = tandemPairs,_cameraPairs = cameraPairs,_teams = teams,super._();
  factory _RosterDto.fromJson(Map<String, dynamic> json) => _$RosterDtoFromJson(json);

@override final  String flightId;
@override final  int revision;
@override final  String phase;
 final  List<RosterMemberDto> _members;
@override@JsonKey() List<RosterMemberDto> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}

 final  List<TandemPairDto> _tandemPairs;
@override@JsonKey() List<TandemPairDto> get tandemPairs {
  if (_tandemPairs is EqualUnmodifiableListView) return _tandemPairs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tandemPairs);
}

 final  List<CameraPairDto> _cameraPairs;
@override@JsonKey() List<CameraPairDto> get cameraPairs {
  if (_cameraPairs is EqualUnmodifiableListView) return _cameraPairs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cameraPairs);
}

@override final  RosterValidationDto validation;
@override@JsonKey() final  bool refundReviewRequired;
 final  List<RosterTeamDto>? _teams;
@override List<RosterTeamDto>? get teams {
  final value = _teams;
  if (value == null) return null;
  if (_teams is EqualUnmodifiableListView) return _teams;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of RosterDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RosterDtoCopyWith<_RosterDto> get copyWith => __$RosterDtoCopyWithImpl<_RosterDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RosterDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RosterDto&&(identical(other.flightId, flightId) || other.flightId == flightId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other._members, _members)&&const DeepCollectionEquality().equals(other._tandemPairs, _tandemPairs)&&const DeepCollectionEquality().equals(other._cameraPairs, _cameraPairs)&&(identical(other.validation, validation) || other.validation == validation)&&(identical(other.refundReviewRequired, refundReviewRequired) || other.refundReviewRequired == refundReviewRequired)&&const DeepCollectionEquality().equals(other._teams, _teams));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,flightId,revision,phase,const DeepCollectionEquality().hash(_members),const DeepCollectionEquality().hash(_tandemPairs),const DeepCollectionEquality().hash(_cameraPairs),validation,refundReviewRequired,const DeepCollectionEquality().hash(_teams));

@override
String toString() {
  return 'RosterDto(flightId: $flightId, revision: $revision, phase: $phase, members: $members, tandemPairs: $tandemPairs, cameraPairs: $cameraPairs, validation: $validation, refundReviewRequired: $refundReviewRequired, teams: $teams)';
}


}

/// @nodoc
abstract mixin class _$RosterDtoCopyWith<$Res> implements $RosterDtoCopyWith<$Res> {
  factory _$RosterDtoCopyWith(_RosterDto value, $Res Function(_RosterDto) _then) = __$RosterDtoCopyWithImpl;
@override @useResult
$Res call({
 String flightId, int revision, String phase, List<RosterMemberDto> members, List<TandemPairDto> tandemPairs, List<CameraPairDto> cameraPairs, RosterValidationDto validation, bool refundReviewRequired, List<RosterTeamDto>? teams
});


@override $RosterValidationDtoCopyWith<$Res> get validation;

}
/// @nodoc
class __$RosterDtoCopyWithImpl<$Res>
    implements _$RosterDtoCopyWith<$Res> {
  __$RosterDtoCopyWithImpl(this._self, this._then);

  final _RosterDto _self;
  final $Res Function(_RosterDto) _then;

/// Create a copy of RosterDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flightId = null,Object? revision = null,Object? phase = null,Object? members = null,Object? tandemPairs = null,Object? cameraPairs = null,Object? validation = null,Object? refundReviewRequired = null,Object? teams = freezed,}) {
  return _then(_RosterDto(
flightId: null == flightId ? _self.flightId : flightId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String,members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<RosterMemberDto>,tandemPairs: null == tandemPairs ? _self._tandemPairs : tandemPairs // ignore: cast_nullable_to_non_nullable
as List<TandemPairDto>,cameraPairs: null == cameraPairs ? _self._cameraPairs : cameraPairs // ignore: cast_nullable_to_non_nullable
as List<CameraPairDto>,validation: null == validation ? _self.validation : validation // ignore: cast_nullable_to_non_nullable
as RosterValidationDto,refundReviewRequired: null == refundReviewRequired ? _self.refundReviewRequired : refundReviewRequired // ignore: cast_nullable_to_non_nullable
as bool,teams: freezed == teams ? _self._teams : teams // ignore: cast_nullable_to_non_nullable
as List<RosterTeamDto>?,
  ));
}

/// Create a copy of RosterDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RosterValidationDtoCopyWith<$Res> get validation {
  
  return $RosterValidationDtoCopyWith<$Res>(_self.validation, (value) {
    return _then(_self.copyWith(validation: value));
  });
}
}


/// @nodoc
mixin _$MemberInputDto {

 String get memberId; String get kind; String? get bookingId; String? get accountId; String? get placeholderId; String? get identity; bool get boarding; double get weightKg; String? get equipmentId; String? get fsId; String? get fsParticipationId;
/// Create a copy of MemberInputDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberInputDtoCopyWith<MemberInputDto> get copyWith => _$MemberInputDtoCopyWithImpl<MemberInputDto>(this as MemberInputDto, _$identity);

  /// Serializes this MemberInputDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberInputDto&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.placeholderId, placeholderId) || other.placeholderId == placeholderId)&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.boarding, boarding) || other.boarding == boarding)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.fsId, fsId) || other.fsId == fsId)&&(identical(other.fsParticipationId, fsParticipationId) || other.fsParticipationId == fsParticipationId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,memberId,kind,bookingId,accountId,placeholderId,identity,boarding,weightKg,equipmentId,fsId,fsParticipationId);

@override
String toString() {
  return 'MemberInputDto(memberId: $memberId, kind: $kind, bookingId: $bookingId, accountId: $accountId, placeholderId: $placeholderId, identity: $identity, boarding: $boarding, weightKg: $weightKg, equipmentId: $equipmentId, fsId: $fsId, fsParticipationId: $fsParticipationId)';
}


}

/// @nodoc
abstract mixin class $MemberInputDtoCopyWith<$Res>  {
  factory $MemberInputDtoCopyWith(MemberInputDto value, $Res Function(MemberInputDto) _then) = _$MemberInputDtoCopyWithImpl;
@useResult
$Res call({
 String memberId, String kind, String? bookingId, String? accountId, String? placeholderId, String? identity, bool boarding, double weightKg, String? equipmentId, String? fsId, String? fsParticipationId
});




}
/// @nodoc
class _$MemberInputDtoCopyWithImpl<$Res>
    implements $MemberInputDtoCopyWith<$Res> {
  _$MemberInputDtoCopyWithImpl(this._self, this._then);

  final MemberInputDto _self;
  final $Res Function(MemberInputDto) _then;

/// Create a copy of MemberInputDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? memberId = null,Object? kind = null,Object? bookingId = freezed,Object? accountId = freezed,Object? placeholderId = freezed,Object? identity = freezed,Object? boarding = null,Object? weightKg = null,Object? equipmentId = freezed,Object? fsId = freezed,Object? fsParticipationId = freezed,}) {
  return _then(_self.copyWith(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,bookingId: freezed == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String?,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,placeholderId: freezed == placeholderId ? _self.placeholderId : placeholderId // ignore: cast_nullable_to_non_nullable
as String?,identity: freezed == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as String?,boarding: null == boarding ? _self.boarding : boarding // ignore: cast_nullable_to_non_nullable
as bool,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,equipmentId: freezed == equipmentId ? _self.equipmentId : equipmentId // ignore: cast_nullable_to_non_nullable
as String?,fsId: freezed == fsId ? _self.fsId : fsId // ignore: cast_nullable_to_non_nullable
as String?,fsParticipationId: freezed == fsParticipationId ? _self.fsParticipationId : fsParticipationId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberInputDto].
extension MemberInputDtoPatterns on MemberInputDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberInputDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberInputDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberInputDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberInputDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberInputDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberInputDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String memberId,  String kind,  String? bookingId,  String? accountId,  String? placeholderId,  String? identity,  bool boarding,  double weightKg,  String? equipmentId,  String? fsId,  String? fsParticipationId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberInputDto() when $default != null:
return $default(_that.memberId,_that.kind,_that.bookingId,_that.accountId,_that.placeholderId,_that.identity,_that.boarding,_that.weightKg,_that.equipmentId,_that.fsId,_that.fsParticipationId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String memberId,  String kind,  String? bookingId,  String? accountId,  String? placeholderId,  String? identity,  bool boarding,  double weightKg,  String? equipmentId,  String? fsId,  String? fsParticipationId)  $default,) {final _that = this;
switch (_that) {
case _MemberInputDto():
return $default(_that.memberId,_that.kind,_that.bookingId,_that.accountId,_that.placeholderId,_that.identity,_that.boarding,_that.weightKg,_that.equipmentId,_that.fsId,_that.fsParticipationId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String memberId,  String kind,  String? bookingId,  String? accountId,  String? placeholderId,  String? identity,  bool boarding,  double weightKg,  String? equipmentId,  String? fsId,  String? fsParticipationId)?  $default,) {final _that = this;
switch (_that) {
case _MemberInputDto() when $default != null:
return $default(_that.memberId,_that.kind,_that.bookingId,_that.accountId,_that.placeholderId,_that.identity,_that.boarding,_that.weightKg,_that.equipmentId,_that.fsId,_that.fsParticipationId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberInputDto extends MemberInputDto {
  const _MemberInputDto({required this.memberId, required this.kind, this.bookingId, this.accountId, this.placeholderId, this.identity, required this.boarding, required this.weightKg, this.equipmentId, this.fsId, this.fsParticipationId}): super._();
  factory _MemberInputDto.fromJson(Map<String, dynamic> json) => _$MemberInputDtoFromJson(json);

@override final  String memberId;
@override final  String kind;
@override final  String? bookingId;
@override final  String? accountId;
@override final  String? placeholderId;
@override final  String? identity;
@override final  bool boarding;
@override final  double weightKg;
@override final  String? equipmentId;
@override final  String? fsId;
@override final  String? fsParticipationId;

/// Create a copy of MemberInputDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberInputDtoCopyWith<_MemberInputDto> get copyWith => __$MemberInputDtoCopyWithImpl<_MemberInputDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberInputDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberInputDto&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.placeholderId, placeholderId) || other.placeholderId == placeholderId)&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.boarding, boarding) || other.boarding == boarding)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.fsId, fsId) || other.fsId == fsId)&&(identical(other.fsParticipationId, fsParticipationId) || other.fsParticipationId == fsParticipationId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,memberId,kind,bookingId,accountId,placeholderId,identity,boarding,weightKg,equipmentId,fsId,fsParticipationId);

@override
String toString() {
  return 'MemberInputDto(memberId: $memberId, kind: $kind, bookingId: $bookingId, accountId: $accountId, placeholderId: $placeholderId, identity: $identity, boarding: $boarding, weightKg: $weightKg, equipmentId: $equipmentId, fsId: $fsId, fsParticipationId: $fsParticipationId)';
}


}

/// @nodoc
abstract mixin class _$MemberInputDtoCopyWith<$Res> implements $MemberInputDtoCopyWith<$Res> {
  factory _$MemberInputDtoCopyWith(_MemberInputDto value, $Res Function(_MemberInputDto) _then) = __$MemberInputDtoCopyWithImpl;
@override @useResult
$Res call({
 String memberId, String kind, String? bookingId, String? accountId, String? placeholderId, String? identity, bool boarding, double weightKg, String? equipmentId, String? fsId, String? fsParticipationId
});




}
/// @nodoc
class __$MemberInputDtoCopyWithImpl<$Res>
    implements _$MemberInputDtoCopyWith<$Res> {
  __$MemberInputDtoCopyWithImpl(this._self, this._then);

  final _MemberInputDto _self;
  final $Res Function(_MemberInputDto) _then;

/// Create a copy of MemberInputDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? memberId = null,Object? kind = null,Object? bookingId = freezed,Object? accountId = freezed,Object? placeholderId = freezed,Object? identity = freezed,Object? boarding = null,Object? weightKg = null,Object? equipmentId = freezed,Object? fsId = freezed,Object? fsParticipationId = freezed,}) {
  return _then(_MemberInputDto(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,bookingId: freezed == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String?,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,placeholderId: freezed == placeholderId ? _self.placeholderId : placeholderId // ignore: cast_nullable_to_non_nullable
as String?,identity: freezed == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as String?,boarding: null == boarding ? _self.boarding : boarding // ignore: cast_nullable_to_non_nullable
as bool,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,equipmentId: freezed == equipmentId ? _self.equipmentId : equipmentId // ignore: cast_nullable_to_non_nullable
as String?,fsId: freezed == fsId ? _self.fsId : fsId // ignore: cast_nullable_to_non_nullable
as String?,fsParticipationId: freezed == fsParticipationId ? _self.fsParticipationId : fsParticipationId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$RosterFormDto {

 String get requestId; int get revision; List<MemberInputDto> get members; List<TandemPairDto> get tandemPairs; List<CameraPairDto> get cameraPairs;
/// Create a copy of RosterFormDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RosterFormDtoCopyWith<RosterFormDto> get copyWith => _$RosterFormDtoCopyWithImpl<RosterFormDto>(this as RosterFormDto, _$identity);

  /// Serializes this RosterFormDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RosterFormDto&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.revision, revision) || other.revision == revision)&&const DeepCollectionEquality().equals(other.members, members)&&const DeepCollectionEquality().equals(other.tandemPairs, tandemPairs)&&const DeepCollectionEquality().equals(other.cameraPairs, cameraPairs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,revision,const DeepCollectionEquality().hash(members),const DeepCollectionEquality().hash(tandemPairs),const DeepCollectionEquality().hash(cameraPairs));

@override
String toString() {
  return 'RosterFormDto(requestId: $requestId, revision: $revision, members: $members, tandemPairs: $tandemPairs, cameraPairs: $cameraPairs)';
}


}

/// @nodoc
abstract mixin class $RosterFormDtoCopyWith<$Res>  {
  factory $RosterFormDtoCopyWith(RosterFormDto value, $Res Function(RosterFormDto) _then) = _$RosterFormDtoCopyWithImpl;
@useResult
$Res call({
 String requestId, int revision, List<MemberInputDto> members, List<TandemPairDto> tandemPairs, List<CameraPairDto> cameraPairs
});




}
/// @nodoc
class _$RosterFormDtoCopyWithImpl<$Res>
    implements $RosterFormDtoCopyWith<$Res> {
  _$RosterFormDtoCopyWithImpl(this._self, this._then);

  final RosterFormDto _self;
  final $Res Function(RosterFormDto) _then;

/// Create a copy of RosterFormDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requestId = null,Object? revision = null,Object? members = null,Object? tandemPairs = null,Object? cameraPairs = null,}) {
  return _then(_self.copyWith(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as List<MemberInputDto>,tandemPairs: null == tandemPairs ? _self.tandemPairs : tandemPairs // ignore: cast_nullable_to_non_nullable
as List<TandemPairDto>,cameraPairs: null == cameraPairs ? _self.cameraPairs : cameraPairs // ignore: cast_nullable_to_non_nullable
as List<CameraPairDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [RosterFormDto].
extension RosterFormDtoPatterns on RosterFormDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RosterFormDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RosterFormDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RosterFormDto value)  $default,){
final _that = this;
switch (_that) {
case _RosterFormDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RosterFormDto value)?  $default,){
final _that = this;
switch (_that) {
case _RosterFormDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String requestId,  int revision,  List<MemberInputDto> members,  List<TandemPairDto> tandemPairs,  List<CameraPairDto> cameraPairs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RosterFormDto() when $default != null:
return $default(_that.requestId,_that.revision,_that.members,_that.tandemPairs,_that.cameraPairs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String requestId,  int revision,  List<MemberInputDto> members,  List<TandemPairDto> tandemPairs,  List<CameraPairDto> cameraPairs)  $default,) {final _that = this;
switch (_that) {
case _RosterFormDto():
return $default(_that.requestId,_that.revision,_that.members,_that.tandemPairs,_that.cameraPairs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String requestId,  int revision,  List<MemberInputDto> members,  List<TandemPairDto> tandemPairs,  List<CameraPairDto> cameraPairs)?  $default,) {final _that = this;
switch (_that) {
case _RosterFormDto() when $default != null:
return $default(_that.requestId,_that.revision,_that.members,_that.tandemPairs,_that.cameraPairs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RosterFormDto implements RosterFormDto {
  const _RosterFormDto({required this.requestId, required this.revision, required final  List<MemberInputDto> members, required final  List<TandemPairDto> tandemPairs, required final  List<CameraPairDto> cameraPairs}): _members = members,_tandemPairs = tandemPairs,_cameraPairs = cameraPairs;
  factory _RosterFormDto.fromJson(Map<String, dynamic> json) => _$RosterFormDtoFromJson(json);

@override final  String requestId;
@override final  int revision;
 final  List<MemberInputDto> _members;
@override List<MemberInputDto> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}

 final  List<TandemPairDto> _tandemPairs;
@override List<TandemPairDto> get tandemPairs {
  if (_tandemPairs is EqualUnmodifiableListView) return _tandemPairs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tandemPairs);
}

 final  List<CameraPairDto> _cameraPairs;
@override List<CameraPairDto> get cameraPairs {
  if (_cameraPairs is EqualUnmodifiableListView) return _cameraPairs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cameraPairs);
}


/// Create a copy of RosterFormDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RosterFormDtoCopyWith<_RosterFormDto> get copyWith => __$RosterFormDtoCopyWithImpl<_RosterFormDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RosterFormDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RosterFormDto&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.revision, revision) || other.revision == revision)&&const DeepCollectionEquality().equals(other._members, _members)&&const DeepCollectionEquality().equals(other._tandemPairs, _tandemPairs)&&const DeepCollectionEquality().equals(other._cameraPairs, _cameraPairs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,revision,const DeepCollectionEquality().hash(_members),const DeepCollectionEquality().hash(_tandemPairs),const DeepCollectionEquality().hash(_cameraPairs));

@override
String toString() {
  return 'RosterFormDto(requestId: $requestId, revision: $revision, members: $members, tandemPairs: $tandemPairs, cameraPairs: $cameraPairs)';
}


}

/// @nodoc
abstract mixin class _$RosterFormDtoCopyWith<$Res> implements $RosterFormDtoCopyWith<$Res> {
  factory _$RosterFormDtoCopyWith(_RosterFormDto value, $Res Function(_RosterFormDto) _then) = __$RosterFormDtoCopyWithImpl;
@override @useResult
$Res call({
 String requestId, int revision, List<MemberInputDto> members, List<TandemPairDto> tandemPairs, List<CameraPairDto> cameraPairs
});




}
/// @nodoc
class __$RosterFormDtoCopyWithImpl<$Res>
    implements _$RosterFormDtoCopyWith<$Res> {
  __$RosterFormDtoCopyWithImpl(this._self, this._then);

  final _RosterFormDto _self;
  final $Res Function(_RosterFormDto) _then;

/// Create a copy of RosterFormDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requestId = null,Object? revision = null,Object? members = null,Object? tandemPairs = null,Object? cameraPairs = null,}) {
  return _then(_RosterFormDto(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<MemberInputDto>,tandemPairs: null == tandemPairs ? _self._tandemPairs : tandemPairs // ignore: cast_nullable_to_non_nullable
as List<TandemPairDto>,cameraPairs: null == cameraPairs ? _self._cameraPairs : cameraPairs // ignore: cast_nullable_to_non_nullable
as List<CameraPairDto>,
  ));
}


}


/// @nodoc
mixin _$TeamFormDto {

 String get requestId; int get revision; List<String> get memberIds;
/// Create a copy of TeamFormDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamFormDtoCopyWith<TeamFormDto> get copyWith => _$TeamFormDtoCopyWithImpl<TeamFormDto>(this as TeamFormDto, _$identity);

  /// Serializes this TeamFormDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamFormDto&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.revision, revision) || other.revision == revision)&&const DeepCollectionEquality().equals(other.memberIds, memberIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,revision,const DeepCollectionEquality().hash(memberIds));

@override
String toString() {
  return 'TeamFormDto(requestId: $requestId, revision: $revision, memberIds: $memberIds)';
}


}

/// @nodoc
abstract mixin class $TeamFormDtoCopyWith<$Res>  {
  factory $TeamFormDtoCopyWith(TeamFormDto value, $Res Function(TeamFormDto) _then) = _$TeamFormDtoCopyWithImpl;
@useResult
$Res call({
 String requestId, int revision, List<String> memberIds
});




}
/// @nodoc
class _$TeamFormDtoCopyWithImpl<$Res>
    implements $TeamFormDtoCopyWith<$Res> {
  _$TeamFormDtoCopyWithImpl(this._self, this._then);

  final TeamFormDto _self;
  final $Res Function(TeamFormDto) _then;

/// Create a copy of TeamFormDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requestId = null,Object? revision = null,Object? memberIds = null,}) {
  return _then(_self.copyWith(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,memberIds: null == memberIds ? _self.memberIds : memberIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [TeamFormDto].
extension TeamFormDtoPatterns on TeamFormDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamFormDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamFormDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamFormDto value)  $default,){
final _that = this;
switch (_that) {
case _TeamFormDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamFormDto value)?  $default,){
final _that = this;
switch (_that) {
case _TeamFormDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String requestId,  int revision,  List<String> memberIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamFormDto() when $default != null:
return $default(_that.requestId,_that.revision,_that.memberIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String requestId,  int revision,  List<String> memberIds)  $default,) {final _that = this;
switch (_that) {
case _TeamFormDto():
return $default(_that.requestId,_that.revision,_that.memberIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String requestId,  int revision,  List<String> memberIds)?  $default,) {final _that = this;
switch (_that) {
case _TeamFormDto() when $default != null:
return $default(_that.requestId,_that.revision,_that.memberIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeamFormDto implements TeamFormDto {
  const _TeamFormDto({required this.requestId, required this.revision, required final  List<String> memberIds}): _memberIds = memberIds;
  factory _TeamFormDto.fromJson(Map<String, dynamic> json) => _$TeamFormDtoFromJson(json);

@override final  String requestId;
@override final  int revision;
 final  List<String> _memberIds;
@override List<String> get memberIds {
  if (_memberIds is EqualUnmodifiableListView) return _memberIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_memberIds);
}


/// Create a copy of TeamFormDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamFormDtoCopyWith<_TeamFormDto> get copyWith => __$TeamFormDtoCopyWithImpl<_TeamFormDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeamFormDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamFormDto&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.revision, revision) || other.revision == revision)&&const DeepCollectionEquality().equals(other._memberIds, _memberIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,revision,const DeepCollectionEquality().hash(_memberIds));

@override
String toString() {
  return 'TeamFormDto(requestId: $requestId, revision: $revision, memberIds: $memberIds)';
}


}

/// @nodoc
abstract mixin class _$TeamFormDtoCopyWith<$Res> implements $TeamFormDtoCopyWith<$Res> {
  factory _$TeamFormDtoCopyWith(_TeamFormDto value, $Res Function(_TeamFormDto) _then) = __$TeamFormDtoCopyWithImpl;
@override @useResult
$Res call({
 String requestId, int revision, List<String> memberIds
});




}
/// @nodoc
class __$TeamFormDtoCopyWithImpl<$Res>
    implements _$TeamFormDtoCopyWith<$Res> {
  __$TeamFormDtoCopyWithImpl(this._self, this._then);

  final _TeamFormDto _self;
  final $Res Function(_TeamFormDto) _then;

/// Create a copy of TeamFormDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requestId = null,Object? revision = null,Object? memberIds = null,}) {
  return _then(_TeamFormDto(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,memberIds: null == memberIds ? _self._memberIds : memberIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$PhaseFormDto {

 String get requestId; int get revision; String get phase; String? get reason;
/// Create a copy of PhaseFormDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhaseFormDtoCopyWith<PhaseFormDto> get copyWith => _$PhaseFormDtoCopyWithImpl<PhaseFormDto>(this as PhaseFormDto, _$identity);

  /// Serializes this PhaseFormDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhaseFormDto&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,revision,phase,reason);

@override
String toString() {
  return 'PhaseFormDto(requestId: $requestId, revision: $revision, phase: $phase, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $PhaseFormDtoCopyWith<$Res>  {
  factory $PhaseFormDtoCopyWith(PhaseFormDto value, $Res Function(PhaseFormDto) _then) = _$PhaseFormDtoCopyWithImpl;
@useResult
$Res call({
 String requestId, int revision, String phase, String? reason
});




}
/// @nodoc
class _$PhaseFormDtoCopyWithImpl<$Res>
    implements $PhaseFormDtoCopyWith<$Res> {
  _$PhaseFormDtoCopyWithImpl(this._self, this._then);

  final PhaseFormDto _self;
  final $Res Function(PhaseFormDto) _then;

/// Create a copy of PhaseFormDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requestId = null,Object? revision = null,Object? phase = null,Object? reason = freezed,}) {
  return _then(_self.copyWith(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PhaseFormDto].
extension PhaseFormDtoPatterns on PhaseFormDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhaseFormDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhaseFormDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhaseFormDto value)  $default,){
final _that = this;
switch (_that) {
case _PhaseFormDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhaseFormDto value)?  $default,){
final _that = this;
switch (_that) {
case _PhaseFormDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String requestId,  int revision,  String phase,  String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhaseFormDto() when $default != null:
return $default(_that.requestId,_that.revision,_that.phase,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String requestId,  int revision,  String phase,  String? reason)  $default,) {final _that = this;
switch (_that) {
case _PhaseFormDto():
return $default(_that.requestId,_that.revision,_that.phase,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String requestId,  int revision,  String phase,  String? reason)?  $default,) {final _that = this;
switch (_that) {
case _PhaseFormDto() when $default != null:
return $default(_that.requestId,_that.revision,_that.phase,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PhaseFormDto implements PhaseFormDto {
  const _PhaseFormDto({required this.requestId, required this.revision, required this.phase, this.reason});
  factory _PhaseFormDto.fromJson(Map<String, dynamic> json) => _$PhaseFormDtoFromJson(json);

@override final  String requestId;
@override final  int revision;
@override final  String phase;
@override final  String? reason;

/// Create a copy of PhaseFormDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhaseFormDtoCopyWith<_PhaseFormDto> get copyWith => __$PhaseFormDtoCopyWithImpl<_PhaseFormDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhaseFormDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhaseFormDto&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,revision,phase,reason);

@override
String toString() {
  return 'PhaseFormDto(requestId: $requestId, revision: $revision, phase: $phase, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$PhaseFormDtoCopyWith<$Res> implements $PhaseFormDtoCopyWith<$Res> {
  factory _$PhaseFormDtoCopyWith(_PhaseFormDto value, $Res Function(_PhaseFormDto) _then) = __$PhaseFormDtoCopyWithImpl;
@override @useResult
$Res call({
 String requestId, int revision, String phase, String? reason
});




}
/// @nodoc
class __$PhaseFormDtoCopyWithImpl<$Res>
    implements _$PhaseFormDtoCopyWith<$Res> {
  __$PhaseFormDtoCopyWithImpl(this._self, this._then);

  final _PhaseFormDto _self;
  final $Res Function(_PhaseFormDto) _then;

/// Create a copy of PhaseFormDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requestId = null,Object? revision = null,Object? phase = null,Object? reason = freezed,}) {
  return _then(_PhaseFormDto(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
