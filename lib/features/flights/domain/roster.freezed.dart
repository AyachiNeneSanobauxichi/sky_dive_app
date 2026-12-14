// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'roster.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RosterMember {

 String get memberId; RosterMemberKind get kind; String? get bookingId; String? get participationId; String? get accountId; String? get placeholderId; String get displayName;/// 本航班身份（员工）。
 String? get identity;/// 登机 / 地勤。
 bool get boarding; double get weightKg; int get cameraRequired; String? get equipmentId; double? get height;/// 1 男 / 2 女 / 3 其他。
 int? get gender; String? get groupName; bool? get paid; String? get fsId; String? get fsParticipationId; String? get nickname; String? get avatarUrl;
/// Create a copy of RosterMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RosterMemberCopyWith<RosterMember> get copyWith => _$RosterMemberCopyWithImpl<RosterMember>(this as RosterMember, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RosterMember&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.participationId, participationId) || other.participationId == participationId)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.placeholderId, placeholderId) || other.placeholderId == placeholderId)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.boarding, boarding) || other.boarding == boarding)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.cameraRequired, cameraRequired) || other.cameraRequired == cameraRequired)&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.height, height) || other.height == height)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.fsId, fsId) || other.fsId == fsId)&&(identical(other.fsParticipationId, fsParticipationId) || other.fsParticipationId == fsParticipationId)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl));
}


@override
int get hashCode => Object.hashAll([runtimeType,memberId,kind,bookingId,participationId,accountId,placeholderId,displayName,identity,boarding,weightKg,cameraRequired,equipmentId,height,gender,groupName,paid,fsId,fsParticipationId,nickname,avatarUrl]);

@override
String toString() {
  return 'RosterMember(memberId: $memberId, kind: $kind, bookingId: $bookingId, participationId: $participationId, accountId: $accountId, placeholderId: $placeholderId, displayName: $displayName, identity: $identity, boarding: $boarding, weightKg: $weightKg, cameraRequired: $cameraRequired, equipmentId: $equipmentId, height: $height, gender: $gender, groupName: $groupName, paid: $paid, fsId: $fsId, fsParticipationId: $fsParticipationId, nickname: $nickname, avatarUrl: $avatarUrl)';
}


}

/// @nodoc
abstract mixin class $RosterMemberCopyWith<$Res>  {
  factory $RosterMemberCopyWith(RosterMember value, $Res Function(RosterMember) _then) = _$RosterMemberCopyWithImpl;
@useResult
$Res call({
 String memberId, RosterMemberKind kind, String? bookingId, String? participationId, String? accountId, String? placeholderId, String displayName, String? identity, bool boarding, double weightKg, int cameraRequired, String? equipmentId, double? height, int? gender, String? groupName, bool? paid, String? fsId, String? fsParticipationId, String? nickname, String? avatarUrl
});




}
/// @nodoc
class _$RosterMemberCopyWithImpl<$Res>
    implements $RosterMemberCopyWith<$Res> {
  _$RosterMemberCopyWithImpl(this._self, this._then);

  final RosterMember _self;
  final $Res Function(RosterMember) _then;

/// Create a copy of RosterMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? memberId = null,Object? kind = null,Object? bookingId = freezed,Object? participationId = freezed,Object? accountId = freezed,Object? placeholderId = freezed,Object? displayName = null,Object? identity = freezed,Object? boarding = null,Object? weightKg = null,Object? cameraRequired = null,Object? equipmentId = freezed,Object? height = freezed,Object? gender = freezed,Object? groupName = freezed,Object? paid = freezed,Object? fsId = freezed,Object? fsParticipationId = freezed,Object? nickname = freezed,Object? avatarUrl = freezed,}) {
  return _then(_self.copyWith(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as RosterMemberKind,bookingId: freezed == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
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


/// Adds pattern-matching-related methods to [RosterMember].
extension RosterMemberPatterns on RosterMember {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RosterMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RosterMember() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RosterMember value)  $default,){
final _that = this;
switch (_that) {
case _RosterMember():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RosterMember value)?  $default,){
final _that = this;
switch (_that) {
case _RosterMember() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String memberId,  RosterMemberKind kind,  String? bookingId,  String? participationId,  String? accountId,  String? placeholderId,  String displayName,  String? identity,  bool boarding,  double weightKg,  int cameraRequired,  String? equipmentId,  double? height,  int? gender,  String? groupName,  bool? paid,  String? fsId,  String? fsParticipationId,  String? nickname,  String? avatarUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RosterMember() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String memberId,  RosterMemberKind kind,  String? bookingId,  String? participationId,  String? accountId,  String? placeholderId,  String displayName,  String? identity,  bool boarding,  double weightKg,  int cameraRequired,  String? equipmentId,  double? height,  int? gender,  String? groupName,  bool? paid,  String? fsId,  String? fsParticipationId,  String? nickname,  String? avatarUrl)  $default,) {final _that = this;
switch (_that) {
case _RosterMember():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String memberId,  RosterMemberKind kind,  String? bookingId,  String? participationId,  String? accountId,  String? placeholderId,  String displayName,  String? identity,  bool boarding,  double weightKg,  int cameraRequired,  String? equipmentId,  double? height,  int? gender,  String? groupName,  bool? paid,  String? fsId,  String? fsParticipationId,  String? nickname,  String? avatarUrl)?  $default,) {final _that = this;
switch (_that) {
case _RosterMember() when $default != null:
return $default(_that.memberId,_that.kind,_that.bookingId,_that.participationId,_that.accountId,_that.placeholderId,_that.displayName,_that.identity,_that.boarding,_that.weightKg,_that.cameraRequired,_that.equipmentId,_that.height,_that.gender,_that.groupName,_that.paid,_that.fsId,_that.fsParticipationId,_that.nickname,_that.avatarUrl);case _:
  return null;

}
}

}

/// @nodoc


class _RosterMember extends RosterMember {
  const _RosterMember({required this.memberId, required this.kind, this.bookingId, this.participationId, this.accountId, this.placeholderId, required this.displayName, this.identity, required this.boarding, required this.weightKg, required this.cameraRequired, this.equipmentId, this.height, this.gender, this.groupName, this.paid, this.fsId, this.fsParticipationId, this.nickname, this.avatarUrl}): super._();
  

@override final  String memberId;
@override final  RosterMemberKind kind;
@override final  String? bookingId;
@override final  String? participationId;
@override final  String? accountId;
@override final  String? placeholderId;
@override final  String displayName;
/// 本航班身份（员工）。
@override final  String? identity;
/// 登机 / 地勤。
@override final  bool boarding;
@override final  double weightKg;
@override final  int cameraRequired;
@override final  String? equipmentId;
@override final  double? height;
/// 1 男 / 2 女 / 3 其他。
@override final  int? gender;
@override final  String? groupName;
@override final  bool? paid;
@override final  String? fsId;
@override final  String? fsParticipationId;
@override final  String? nickname;
@override final  String? avatarUrl;

/// Create a copy of RosterMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RosterMemberCopyWith<_RosterMember> get copyWith => __$RosterMemberCopyWithImpl<_RosterMember>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RosterMember&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.participationId, participationId) || other.participationId == participationId)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.placeholderId, placeholderId) || other.placeholderId == placeholderId)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.boarding, boarding) || other.boarding == boarding)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.cameraRequired, cameraRequired) || other.cameraRequired == cameraRequired)&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.height, height) || other.height == height)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.fsId, fsId) || other.fsId == fsId)&&(identical(other.fsParticipationId, fsParticipationId) || other.fsParticipationId == fsParticipationId)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl));
}


@override
int get hashCode => Object.hashAll([runtimeType,memberId,kind,bookingId,participationId,accountId,placeholderId,displayName,identity,boarding,weightKg,cameraRequired,equipmentId,height,gender,groupName,paid,fsId,fsParticipationId,nickname,avatarUrl]);

@override
String toString() {
  return 'RosterMember(memberId: $memberId, kind: $kind, bookingId: $bookingId, participationId: $participationId, accountId: $accountId, placeholderId: $placeholderId, displayName: $displayName, identity: $identity, boarding: $boarding, weightKg: $weightKg, cameraRequired: $cameraRequired, equipmentId: $equipmentId, height: $height, gender: $gender, groupName: $groupName, paid: $paid, fsId: $fsId, fsParticipationId: $fsParticipationId, nickname: $nickname, avatarUrl: $avatarUrl)';
}


}

/// @nodoc
abstract mixin class _$RosterMemberCopyWith<$Res> implements $RosterMemberCopyWith<$Res> {
  factory _$RosterMemberCopyWith(_RosterMember value, $Res Function(_RosterMember) _then) = __$RosterMemberCopyWithImpl;
@override @useResult
$Res call({
 String memberId, RosterMemberKind kind, String? bookingId, String? participationId, String? accountId, String? placeholderId, String displayName, String? identity, bool boarding, double weightKg, int cameraRequired, String? equipmentId, double? height, int? gender, String? groupName, bool? paid, String? fsId, String? fsParticipationId, String? nickname, String? avatarUrl
});




}
/// @nodoc
class __$RosterMemberCopyWithImpl<$Res>
    implements _$RosterMemberCopyWith<$Res> {
  __$RosterMemberCopyWithImpl(this._self, this._then);

  final _RosterMember _self;
  final $Res Function(_RosterMember) _then;

/// Create a copy of RosterMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? memberId = null,Object? kind = null,Object? bookingId = freezed,Object? participationId = freezed,Object? accountId = freezed,Object? placeholderId = freezed,Object? displayName = null,Object? identity = freezed,Object? boarding = null,Object? weightKg = null,Object? cameraRequired = null,Object? equipmentId = freezed,Object? height = freezed,Object? gender = freezed,Object? groupName = freezed,Object? paid = freezed,Object? fsId = freezed,Object? fsParticipationId = freezed,Object? nickname = freezed,Object? avatarUrl = freezed,}) {
  return _then(_RosterMember(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as RosterMemberKind,bookingId: freezed == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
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
mixin _$TandemPair {

 String get visitorMemberId; String get instructorMemberId;
/// Create a copy of TandemPair
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TandemPairCopyWith<TandemPair> get copyWith => _$TandemPairCopyWithImpl<TandemPair>(this as TandemPair, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TandemPair&&(identical(other.visitorMemberId, visitorMemberId) || other.visitorMemberId == visitorMemberId)&&(identical(other.instructorMemberId, instructorMemberId) || other.instructorMemberId == instructorMemberId));
}


@override
int get hashCode => Object.hash(runtimeType,visitorMemberId,instructorMemberId);

@override
String toString() {
  return 'TandemPair(visitorMemberId: $visitorMemberId, instructorMemberId: $instructorMemberId)';
}


}

/// @nodoc
abstract mixin class $TandemPairCopyWith<$Res>  {
  factory $TandemPairCopyWith(TandemPair value, $Res Function(TandemPair) _then) = _$TandemPairCopyWithImpl;
@useResult
$Res call({
 String visitorMemberId, String instructorMemberId
});




}
/// @nodoc
class _$TandemPairCopyWithImpl<$Res>
    implements $TandemPairCopyWith<$Res> {
  _$TandemPairCopyWithImpl(this._self, this._then);

  final TandemPair _self;
  final $Res Function(TandemPair) _then;

/// Create a copy of TandemPair
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? visitorMemberId = null,Object? instructorMemberId = null,}) {
  return _then(_self.copyWith(
visitorMemberId: null == visitorMemberId ? _self.visitorMemberId : visitorMemberId // ignore: cast_nullable_to_non_nullable
as String,instructorMemberId: null == instructorMemberId ? _self.instructorMemberId : instructorMemberId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TandemPair].
extension TandemPairPatterns on TandemPair {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TandemPair value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TandemPair() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TandemPair value)  $default,){
final _that = this;
switch (_that) {
case _TandemPair():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TandemPair value)?  $default,){
final _that = this;
switch (_that) {
case _TandemPair() when $default != null:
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
case _TandemPair() when $default != null:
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
case _TandemPair():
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
case _TandemPair() when $default != null:
return $default(_that.visitorMemberId,_that.instructorMemberId);case _:
  return null;

}
}

}

/// @nodoc


class _TandemPair implements TandemPair {
  const _TandemPair({required this.visitorMemberId, required this.instructorMemberId});
  

@override final  String visitorMemberId;
@override final  String instructorMemberId;

/// Create a copy of TandemPair
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TandemPairCopyWith<_TandemPair> get copyWith => __$TandemPairCopyWithImpl<_TandemPair>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TandemPair&&(identical(other.visitorMemberId, visitorMemberId) || other.visitorMemberId == visitorMemberId)&&(identical(other.instructorMemberId, instructorMemberId) || other.instructorMemberId == instructorMemberId));
}


@override
int get hashCode => Object.hash(runtimeType,visitorMemberId,instructorMemberId);

@override
String toString() {
  return 'TandemPair(visitorMemberId: $visitorMemberId, instructorMemberId: $instructorMemberId)';
}


}

/// @nodoc
abstract mixin class _$TandemPairCopyWith<$Res> implements $TandemPairCopyWith<$Res> {
  factory _$TandemPairCopyWith(_TandemPair value, $Res Function(_TandemPair) _then) = __$TandemPairCopyWithImpl;
@override @useResult
$Res call({
 String visitorMemberId, String instructorMemberId
});




}
/// @nodoc
class __$TandemPairCopyWithImpl<$Res>
    implements _$TandemPairCopyWith<$Res> {
  __$TandemPairCopyWithImpl(this._self, this._then);

  final _TandemPair _self;
  final $Res Function(_TandemPair) _then;

/// Create a copy of TandemPair
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? visitorMemberId = null,Object? instructorMemberId = null,}) {
  return _then(_TandemPair(
visitorMemberId: null == visitorMemberId ? _self.visitorMemberId : visitorMemberId // ignore: cast_nullable_to_non_nullable
as String,instructorMemberId: null == instructorMemberId ? _self.instructorMemberId : instructorMemberId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CameraPair {

 String get visitorMemberId; String get cameraMemberId;
/// Create a copy of CameraPair
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CameraPairCopyWith<CameraPair> get copyWith => _$CameraPairCopyWithImpl<CameraPair>(this as CameraPair, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CameraPair&&(identical(other.visitorMemberId, visitorMemberId) || other.visitorMemberId == visitorMemberId)&&(identical(other.cameraMemberId, cameraMemberId) || other.cameraMemberId == cameraMemberId));
}


@override
int get hashCode => Object.hash(runtimeType,visitorMemberId,cameraMemberId);

@override
String toString() {
  return 'CameraPair(visitorMemberId: $visitorMemberId, cameraMemberId: $cameraMemberId)';
}


}

/// @nodoc
abstract mixin class $CameraPairCopyWith<$Res>  {
  factory $CameraPairCopyWith(CameraPair value, $Res Function(CameraPair) _then) = _$CameraPairCopyWithImpl;
@useResult
$Res call({
 String visitorMemberId, String cameraMemberId
});




}
/// @nodoc
class _$CameraPairCopyWithImpl<$Res>
    implements $CameraPairCopyWith<$Res> {
  _$CameraPairCopyWithImpl(this._self, this._then);

  final CameraPair _self;
  final $Res Function(CameraPair) _then;

/// Create a copy of CameraPair
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? visitorMemberId = null,Object? cameraMemberId = null,}) {
  return _then(_self.copyWith(
visitorMemberId: null == visitorMemberId ? _self.visitorMemberId : visitorMemberId // ignore: cast_nullable_to_non_nullable
as String,cameraMemberId: null == cameraMemberId ? _self.cameraMemberId : cameraMemberId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CameraPair].
extension CameraPairPatterns on CameraPair {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CameraPair value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CameraPair() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CameraPair value)  $default,){
final _that = this;
switch (_that) {
case _CameraPair():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CameraPair value)?  $default,){
final _that = this;
switch (_that) {
case _CameraPair() when $default != null:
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
case _CameraPair() when $default != null:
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
case _CameraPair():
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
case _CameraPair() when $default != null:
return $default(_that.visitorMemberId,_that.cameraMemberId);case _:
  return null;

}
}

}

/// @nodoc


class _CameraPair implements CameraPair {
  const _CameraPair({required this.visitorMemberId, required this.cameraMemberId});
  

@override final  String visitorMemberId;
@override final  String cameraMemberId;

/// Create a copy of CameraPair
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CameraPairCopyWith<_CameraPair> get copyWith => __$CameraPairCopyWithImpl<_CameraPair>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CameraPair&&(identical(other.visitorMemberId, visitorMemberId) || other.visitorMemberId == visitorMemberId)&&(identical(other.cameraMemberId, cameraMemberId) || other.cameraMemberId == cameraMemberId));
}


@override
int get hashCode => Object.hash(runtimeType,visitorMemberId,cameraMemberId);

@override
String toString() {
  return 'CameraPair(visitorMemberId: $visitorMemberId, cameraMemberId: $cameraMemberId)';
}


}

/// @nodoc
abstract mixin class _$CameraPairCopyWith<$Res> implements $CameraPairCopyWith<$Res> {
  factory _$CameraPairCopyWith(_CameraPair value, $Res Function(_CameraPair) _then) = __$CameraPairCopyWithImpl;
@override @useResult
$Res call({
 String visitorMemberId, String cameraMemberId
});




}
/// @nodoc
class __$CameraPairCopyWithImpl<$Res>
    implements _$CameraPairCopyWith<$Res> {
  __$CameraPairCopyWithImpl(this._self, this._then);

  final _CameraPair _self;
  final $Res Function(_CameraPair) _then;

/// Create a copy of CameraPair
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? visitorMemberId = null,Object? cameraMemberId = null,}) {
  return _then(_CameraPair(
visitorMemberId: null == visitorMemberId ? _self.visitorMemberId : visitorMemberId // ignore: cast_nullable_to_non_nullable
as String,cameraMemberId: null == cameraMemberId ? _self.cameraMemberId : cameraMemberId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$RosterValidation {

 int get boardingCount; double get loadKg; int get pilotCount; List<String> get issues;
/// Create a copy of RosterValidation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RosterValidationCopyWith<RosterValidation> get copyWith => _$RosterValidationCopyWithImpl<RosterValidation>(this as RosterValidation, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RosterValidation&&(identical(other.boardingCount, boardingCount) || other.boardingCount == boardingCount)&&(identical(other.loadKg, loadKg) || other.loadKg == loadKg)&&(identical(other.pilotCount, pilotCount) || other.pilotCount == pilotCount)&&const DeepCollectionEquality().equals(other.issues, issues));
}


@override
int get hashCode => Object.hash(runtimeType,boardingCount,loadKg,pilotCount,const DeepCollectionEquality().hash(issues));

@override
String toString() {
  return 'RosterValidation(boardingCount: $boardingCount, loadKg: $loadKg, pilotCount: $pilotCount, issues: $issues)';
}


}

/// @nodoc
abstract mixin class $RosterValidationCopyWith<$Res>  {
  factory $RosterValidationCopyWith(RosterValidation value, $Res Function(RosterValidation) _then) = _$RosterValidationCopyWithImpl;
@useResult
$Res call({
 int boardingCount, double loadKg, int pilotCount, List<String> issues
});




}
/// @nodoc
class _$RosterValidationCopyWithImpl<$Res>
    implements $RosterValidationCopyWith<$Res> {
  _$RosterValidationCopyWithImpl(this._self, this._then);

  final RosterValidation _self;
  final $Res Function(RosterValidation) _then;

/// Create a copy of RosterValidation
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


/// Adds pattern-matching-related methods to [RosterValidation].
extension RosterValidationPatterns on RosterValidation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RosterValidation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RosterValidation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RosterValidation value)  $default,){
final _that = this;
switch (_that) {
case _RosterValidation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RosterValidation value)?  $default,){
final _that = this;
switch (_that) {
case _RosterValidation() when $default != null:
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
case _RosterValidation() when $default != null:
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
case _RosterValidation():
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
case _RosterValidation() when $default != null:
return $default(_that.boardingCount,_that.loadKg,_that.pilotCount,_that.issues);case _:
  return null;

}
}

}

/// @nodoc


class _RosterValidation implements RosterValidation {
  const _RosterValidation({required this.boardingCount, required this.loadKg, required this.pilotCount, required final  List<String> issues}): _issues = issues;
  

@override final  int boardingCount;
@override final  double loadKg;
@override final  int pilotCount;
 final  List<String> _issues;
@override List<String> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}


/// Create a copy of RosterValidation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RosterValidationCopyWith<_RosterValidation> get copyWith => __$RosterValidationCopyWithImpl<_RosterValidation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RosterValidation&&(identical(other.boardingCount, boardingCount) || other.boardingCount == boardingCount)&&(identical(other.loadKg, loadKg) || other.loadKg == loadKg)&&(identical(other.pilotCount, pilotCount) || other.pilotCount == pilotCount)&&const DeepCollectionEquality().equals(other._issues, _issues));
}


@override
int get hashCode => Object.hash(runtimeType,boardingCount,loadKg,pilotCount,const DeepCollectionEquality().hash(_issues));

@override
String toString() {
  return 'RosterValidation(boardingCount: $boardingCount, loadKg: $loadKg, pilotCount: $pilotCount, issues: $issues)';
}


}

/// @nodoc
abstract mixin class _$RosterValidationCopyWith<$Res> implements $RosterValidationCopyWith<$Res> {
  factory _$RosterValidationCopyWith(_RosterValidation value, $Res Function(_RosterValidation) _then) = __$RosterValidationCopyWithImpl;
@override @useResult
$Res call({
 int boardingCount, double loadKg, int pilotCount, List<String> issues
});




}
/// @nodoc
class __$RosterValidationCopyWithImpl<$Res>
    implements _$RosterValidationCopyWith<$Res> {
  __$RosterValidationCopyWithImpl(this._self, this._then);

  final _RosterValidation _self;
  final $Res Function(_RosterValidation) _then;

/// Create a copy of RosterValidation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? boardingCount = null,Object? loadKg = null,Object? pilotCount = null,Object? issues = null,}) {
  return _then(_RosterValidation(
boardingCount: null == boardingCount ? _self.boardingCount : boardingCount // ignore: cast_nullable_to_non_nullable
as int,loadKg: null == loadKg ? _self.loadKg : loadKg // ignore: cast_nullable_to_non_nullable
as double,pilotCount: null == pilotCount ? _self.pilotCount : pilotCount // ignore: cast_nullable_to_non_nullable
as int,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$RosterTeam {

 String get id; int get number; List<String> get memberIds;
/// Create a copy of RosterTeam
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RosterTeamCopyWith<RosterTeam> get copyWith => _$RosterTeamCopyWithImpl<RosterTeam>(this as RosterTeam, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RosterTeam&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&const DeepCollectionEquality().equals(other.memberIds, memberIds));
}


@override
int get hashCode => Object.hash(runtimeType,id,number,const DeepCollectionEquality().hash(memberIds));

@override
String toString() {
  return 'RosterTeam(id: $id, number: $number, memberIds: $memberIds)';
}


}

/// @nodoc
abstract mixin class $RosterTeamCopyWith<$Res>  {
  factory $RosterTeamCopyWith(RosterTeam value, $Res Function(RosterTeam) _then) = _$RosterTeamCopyWithImpl;
@useResult
$Res call({
 String id, int number, List<String> memberIds
});




}
/// @nodoc
class _$RosterTeamCopyWithImpl<$Res>
    implements $RosterTeamCopyWith<$Res> {
  _$RosterTeamCopyWithImpl(this._self, this._then);

  final RosterTeam _self;
  final $Res Function(RosterTeam) _then;

/// Create a copy of RosterTeam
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


/// Adds pattern-matching-related methods to [RosterTeam].
extension RosterTeamPatterns on RosterTeam {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RosterTeam value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RosterTeam() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RosterTeam value)  $default,){
final _that = this;
switch (_that) {
case _RosterTeam():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RosterTeam value)?  $default,){
final _that = this;
switch (_that) {
case _RosterTeam() when $default != null:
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
case _RosterTeam() when $default != null:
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
case _RosterTeam():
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
case _RosterTeam() when $default != null:
return $default(_that.id,_that.number,_that.memberIds);case _:
  return null;

}
}

}

/// @nodoc


class _RosterTeam implements RosterTeam {
  const _RosterTeam({required this.id, required this.number, required final  List<String> memberIds}): _memberIds = memberIds;
  

@override final  String id;
@override final  int number;
 final  List<String> _memberIds;
@override List<String> get memberIds {
  if (_memberIds is EqualUnmodifiableListView) return _memberIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_memberIds);
}


/// Create a copy of RosterTeam
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RosterTeamCopyWith<_RosterTeam> get copyWith => __$RosterTeamCopyWithImpl<_RosterTeam>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RosterTeam&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&const DeepCollectionEquality().equals(other._memberIds, _memberIds));
}


@override
int get hashCode => Object.hash(runtimeType,id,number,const DeepCollectionEquality().hash(_memberIds));

@override
String toString() {
  return 'RosterTeam(id: $id, number: $number, memberIds: $memberIds)';
}


}

/// @nodoc
abstract mixin class _$RosterTeamCopyWith<$Res> implements $RosterTeamCopyWith<$Res> {
  factory _$RosterTeamCopyWith(_RosterTeam value, $Res Function(_RosterTeam) _then) = __$RosterTeamCopyWithImpl;
@override @useResult
$Res call({
 String id, int number, List<String> memberIds
});




}
/// @nodoc
class __$RosterTeamCopyWithImpl<$Res>
    implements _$RosterTeamCopyWith<$Res> {
  __$RosterTeamCopyWithImpl(this._self, this._then);

  final _RosterTeam _self;
  final $Res Function(_RosterTeam) _then;

/// Create a copy of RosterTeam
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? number = null,Object? memberIds = null,}) {
  return _then(_RosterTeam(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,memberIds: null == memberIds ? _self._memberIds : memberIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$Roster {

 String get flightId; int get revision; FlightPhase get phase; List<RosterMember> get members; List<TandemPair> get tandemPairs; List<CameraPair> get cameraPairs; RosterValidation get validation;/// 未执飞后顾客退回准备池，已缴费用需前台人工确认退还。
 bool get refundReviewRequired; List<RosterTeam> get teams;
/// Create a copy of Roster
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RosterCopyWith<Roster> get copyWith => _$RosterCopyWithImpl<Roster>(this as Roster, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Roster&&(identical(other.flightId, flightId) || other.flightId == flightId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other.members, members)&&const DeepCollectionEquality().equals(other.tandemPairs, tandemPairs)&&const DeepCollectionEquality().equals(other.cameraPairs, cameraPairs)&&(identical(other.validation, validation) || other.validation == validation)&&(identical(other.refundReviewRequired, refundReviewRequired) || other.refundReviewRequired == refundReviewRequired)&&const DeepCollectionEquality().equals(other.teams, teams));
}


@override
int get hashCode => Object.hash(runtimeType,flightId,revision,phase,const DeepCollectionEquality().hash(members),const DeepCollectionEquality().hash(tandemPairs),const DeepCollectionEquality().hash(cameraPairs),validation,refundReviewRequired,const DeepCollectionEquality().hash(teams));

@override
String toString() {
  return 'Roster(flightId: $flightId, revision: $revision, phase: $phase, members: $members, tandemPairs: $tandemPairs, cameraPairs: $cameraPairs, validation: $validation, refundReviewRequired: $refundReviewRequired, teams: $teams)';
}


}

/// @nodoc
abstract mixin class $RosterCopyWith<$Res>  {
  factory $RosterCopyWith(Roster value, $Res Function(Roster) _then) = _$RosterCopyWithImpl;
@useResult
$Res call({
 String flightId, int revision, FlightPhase phase, List<RosterMember> members, List<TandemPair> tandemPairs, List<CameraPair> cameraPairs, RosterValidation validation, bool refundReviewRequired, List<RosterTeam> teams
});


$RosterValidationCopyWith<$Res> get validation;

}
/// @nodoc
class _$RosterCopyWithImpl<$Res>
    implements $RosterCopyWith<$Res> {
  _$RosterCopyWithImpl(this._self, this._then);

  final Roster _self;
  final $Res Function(Roster) _then;

/// Create a copy of Roster
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flightId = null,Object? revision = null,Object? phase = null,Object? members = null,Object? tandemPairs = null,Object? cameraPairs = null,Object? validation = null,Object? refundReviewRequired = null,Object? teams = null,}) {
  return _then(_self.copyWith(
flightId: null == flightId ? _self.flightId : flightId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as FlightPhase,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as List<RosterMember>,tandemPairs: null == tandemPairs ? _self.tandemPairs : tandemPairs // ignore: cast_nullable_to_non_nullable
as List<TandemPair>,cameraPairs: null == cameraPairs ? _self.cameraPairs : cameraPairs // ignore: cast_nullable_to_non_nullable
as List<CameraPair>,validation: null == validation ? _self.validation : validation // ignore: cast_nullable_to_non_nullable
as RosterValidation,refundReviewRequired: null == refundReviewRequired ? _self.refundReviewRequired : refundReviewRequired // ignore: cast_nullable_to_non_nullable
as bool,teams: null == teams ? _self.teams : teams // ignore: cast_nullable_to_non_nullable
as List<RosterTeam>,
  ));
}
/// Create a copy of Roster
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RosterValidationCopyWith<$Res> get validation {
  
  return $RosterValidationCopyWith<$Res>(_self.validation, (value) {
    return _then(_self.copyWith(validation: value));
  });
}
}


/// Adds pattern-matching-related methods to [Roster].
extension RosterPatterns on Roster {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Roster value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Roster() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Roster value)  $default,){
final _that = this;
switch (_that) {
case _Roster():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Roster value)?  $default,){
final _that = this;
switch (_that) {
case _Roster() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String flightId,  int revision,  FlightPhase phase,  List<RosterMember> members,  List<TandemPair> tandemPairs,  List<CameraPair> cameraPairs,  RosterValidation validation,  bool refundReviewRequired,  List<RosterTeam> teams)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Roster() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String flightId,  int revision,  FlightPhase phase,  List<RosterMember> members,  List<TandemPair> tandemPairs,  List<CameraPair> cameraPairs,  RosterValidation validation,  bool refundReviewRequired,  List<RosterTeam> teams)  $default,) {final _that = this;
switch (_that) {
case _Roster():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String flightId,  int revision,  FlightPhase phase,  List<RosterMember> members,  List<TandemPair> tandemPairs,  List<CameraPair> cameraPairs,  RosterValidation validation,  bool refundReviewRequired,  List<RosterTeam> teams)?  $default,) {final _that = this;
switch (_that) {
case _Roster() when $default != null:
return $default(_that.flightId,_that.revision,_that.phase,_that.members,_that.tandemPairs,_that.cameraPairs,_that.validation,_that.refundReviewRequired,_that.teams);case _:
  return null;

}
}

}

/// @nodoc


class _Roster extends Roster {
  const _Roster({required this.flightId, required this.revision, required this.phase, required final  List<RosterMember> members, required final  List<TandemPair> tandemPairs, required final  List<CameraPair> cameraPairs, required this.validation, required this.refundReviewRequired, required final  List<RosterTeam> teams}): _members = members,_tandemPairs = tandemPairs,_cameraPairs = cameraPairs,_teams = teams,super._();
  

@override final  String flightId;
@override final  int revision;
@override final  FlightPhase phase;
 final  List<RosterMember> _members;
@override List<RosterMember> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}

 final  List<TandemPair> _tandemPairs;
@override List<TandemPair> get tandemPairs {
  if (_tandemPairs is EqualUnmodifiableListView) return _tandemPairs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tandemPairs);
}

 final  List<CameraPair> _cameraPairs;
@override List<CameraPair> get cameraPairs {
  if (_cameraPairs is EqualUnmodifiableListView) return _cameraPairs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cameraPairs);
}

@override final  RosterValidation validation;
/// 未执飞后顾客退回准备池，已缴费用需前台人工确认退还。
@override final  bool refundReviewRequired;
 final  List<RosterTeam> _teams;
@override List<RosterTeam> get teams {
  if (_teams is EqualUnmodifiableListView) return _teams;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_teams);
}


/// Create a copy of Roster
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RosterCopyWith<_Roster> get copyWith => __$RosterCopyWithImpl<_Roster>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Roster&&(identical(other.flightId, flightId) || other.flightId == flightId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other._members, _members)&&const DeepCollectionEquality().equals(other._tandemPairs, _tandemPairs)&&const DeepCollectionEquality().equals(other._cameraPairs, _cameraPairs)&&(identical(other.validation, validation) || other.validation == validation)&&(identical(other.refundReviewRequired, refundReviewRequired) || other.refundReviewRequired == refundReviewRequired)&&const DeepCollectionEquality().equals(other._teams, _teams));
}


@override
int get hashCode => Object.hash(runtimeType,flightId,revision,phase,const DeepCollectionEquality().hash(_members),const DeepCollectionEquality().hash(_tandemPairs),const DeepCollectionEquality().hash(_cameraPairs),validation,refundReviewRequired,const DeepCollectionEquality().hash(_teams));

@override
String toString() {
  return 'Roster(flightId: $flightId, revision: $revision, phase: $phase, members: $members, tandemPairs: $tandemPairs, cameraPairs: $cameraPairs, validation: $validation, refundReviewRequired: $refundReviewRequired, teams: $teams)';
}


}

/// @nodoc
abstract mixin class _$RosterCopyWith<$Res> implements $RosterCopyWith<$Res> {
  factory _$RosterCopyWith(_Roster value, $Res Function(_Roster) _then) = __$RosterCopyWithImpl;
@override @useResult
$Res call({
 String flightId, int revision, FlightPhase phase, List<RosterMember> members, List<TandemPair> tandemPairs, List<CameraPair> cameraPairs, RosterValidation validation, bool refundReviewRequired, List<RosterTeam> teams
});


@override $RosterValidationCopyWith<$Res> get validation;

}
/// @nodoc
class __$RosterCopyWithImpl<$Res>
    implements _$RosterCopyWith<$Res> {
  __$RosterCopyWithImpl(this._self, this._then);

  final _Roster _self;
  final $Res Function(_Roster) _then;

/// Create a copy of Roster
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flightId = null,Object? revision = null,Object? phase = null,Object? members = null,Object? tandemPairs = null,Object? cameraPairs = null,Object? validation = null,Object? refundReviewRequired = null,Object? teams = null,}) {
  return _then(_Roster(
flightId: null == flightId ? _self.flightId : flightId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as FlightPhase,members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<RosterMember>,tandemPairs: null == tandemPairs ? _self._tandemPairs : tandemPairs // ignore: cast_nullable_to_non_nullable
as List<TandemPair>,cameraPairs: null == cameraPairs ? _self._cameraPairs : cameraPairs // ignore: cast_nullable_to_non_nullable
as List<CameraPair>,validation: null == validation ? _self.validation : validation // ignore: cast_nullable_to_non_nullable
as RosterValidation,refundReviewRequired: null == refundReviewRequired ? _self.refundReviewRequired : refundReviewRequired // ignore: cast_nullable_to_non_nullable
as bool,teams: null == teams ? _self._teams : teams // ignore: cast_nullable_to_non_nullable
as List<RosterTeam>,
  ));
}

/// Create a copy of Roster
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RosterValidationCopyWith<$Res> get validation {
  
  return $RosterValidationCopyWith<$Res>(_self.validation, (value) {
    return _then(_self.copyWith(validation: value));
  });
}
}

// dart format on
