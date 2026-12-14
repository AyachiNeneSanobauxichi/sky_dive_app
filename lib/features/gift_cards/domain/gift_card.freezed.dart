// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gift_card.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GiftCard {

 String get id; String get queryId; String? get cdk; num get faceAmount; num get saleAmount; DateTime get validFrom; DateTime get expiresAt; String get platform; String get note; bool get enabled; int get revision; int get verificationCount; int get deletionStatus; String? get creatorName; String? get updaterName; DateTime? get createdAt; DateTime? get updatedAt; String? get consumerType; String? get consumerName; String? get consumerEmail; String? get bookingId; String? get memberId; DateTime? get usedAt; DateTime? get soldAt; DateTime? get reservedUntil;
/// Create a copy of GiftCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GiftCardCopyWith<GiftCard> get copyWith => _$GiftCardCopyWithImpl<GiftCard>(this as GiftCard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GiftCard&&(identical(other.id, id) || other.id == id)&&(identical(other.queryId, queryId) || other.queryId == queryId)&&(identical(other.cdk, cdk) || other.cdk == cdk)&&(identical(other.faceAmount, faceAmount) || other.faceAmount == faceAmount)&&(identical(other.saleAmount, saleAmount) || other.saleAmount == saleAmount)&&(identical(other.validFrom, validFrom) || other.validFrom == validFrom)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.note, note) || other.note == note)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.verificationCount, verificationCount) || other.verificationCount == verificationCount)&&(identical(other.deletionStatus, deletionStatus) || other.deletionStatus == deletionStatus)&&(identical(other.creatorName, creatorName) || other.creatorName == creatorName)&&(identical(other.updaterName, updaterName) || other.updaterName == updaterName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.consumerType, consumerType) || other.consumerType == consumerType)&&(identical(other.consumerName, consumerName) || other.consumerName == consumerName)&&(identical(other.consumerEmail, consumerEmail) || other.consumerEmail == consumerEmail)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.usedAt, usedAt) || other.usedAt == usedAt)&&(identical(other.soldAt, soldAt) || other.soldAt == soldAt)&&(identical(other.reservedUntil, reservedUntil) || other.reservedUntil == reservedUntil));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,queryId,cdk,faceAmount,saleAmount,validFrom,expiresAt,platform,note,enabled,revision,verificationCount,deletionStatus,creatorName,updaterName,createdAt,updatedAt,consumerType,consumerName,consumerEmail,bookingId,memberId,usedAt,soldAt,reservedUntil]);

@override
String toString() {
  return 'GiftCard(id: $id, queryId: $queryId, cdk: $cdk, faceAmount: $faceAmount, saleAmount: $saleAmount, validFrom: $validFrom, expiresAt: $expiresAt, platform: $platform, note: $note, enabled: $enabled, revision: $revision, verificationCount: $verificationCount, deletionStatus: $deletionStatus, creatorName: $creatorName, updaterName: $updaterName, createdAt: $createdAt, updatedAt: $updatedAt, consumerType: $consumerType, consumerName: $consumerName, consumerEmail: $consumerEmail, bookingId: $bookingId, memberId: $memberId, usedAt: $usedAt, soldAt: $soldAt, reservedUntil: $reservedUntil)';
}


}

/// @nodoc
abstract mixin class $GiftCardCopyWith<$Res>  {
  factory $GiftCardCopyWith(GiftCard value, $Res Function(GiftCard) _then) = _$GiftCardCopyWithImpl;
@useResult
$Res call({
 String id, String queryId, String? cdk, num faceAmount, num saleAmount, DateTime validFrom, DateTime expiresAt, String platform, String note, bool enabled, int revision, int verificationCount, int deletionStatus, String? creatorName, String? updaterName, DateTime? createdAt, DateTime? updatedAt, String? consumerType, String? consumerName, String? consumerEmail, String? bookingId, String? memberId, DateTime? usedAt, DateTime? soldAt, DateTime? reservedUntil
});




}
/// @nodoc
class _$GiftCardCopyWithImpl<$Res>
    implements $GiftCardCopyWith<$Res> {
  _$GiftCardCopyWithImpl(this._self, this._then);

  final GiftCard _self;
  final $Res Function(GiftCard) _then;

/// Create a copy of GiftCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? queryId = null,Object? cdk = freezed,Object? faceAmount = null,Object? saleAmount = null,Object? validFrom = null,Object? expiresAt = null,Object? platform = null,Object? note = null,Object? enabled = null,Object? revision = null,Object? verificationCount = null,Object? deletionStatus = null,Object? creatorName = freezed,Object? updaterName = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? consumerType = freezed,Object? consumerName = freezed,Object? consumerEmail = freezed,Object? bookingId = freezed,Object? memberId = freezed,Object? usedAt = freezed,Object? soldAt = freezed,Object? reservedUntil = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,queryId: null == queryId ? _self.queryId : queryId // ignore: cast_nullable_to_non_nullable
as String,cdk: freezed == cdk ? _self.cdk : cdk // ignore: cast_nullable_to_non_nullable
as String?,faceAmount: null == faceAmount ? _self.faceAmount : faceAmount // ignore: cast_nullable_to_non_nullable
as num,saleAmount: null == saleAmount ? _self.saleAmount : saleAmount // ignore: cast_nullable_to_non_nullable
as num,validFrom: null == validFrom ? _self.validFrom : validFrom // ignore: cast_nullable_to_non_nullable
as DateTime,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,verificationCount: null == verificationCount ? _self.verificationCount : verificationCount // ignore: cast_nullable_to_non_nullable
as int,deletionStatus: null == deletionStatus ? _self.deletionStatus : deletionStatus // ignore: cast_nullable_to_non_nullable
as int,creatorName: freezed == creatorName ? _self.creatorName : creatorName // ignore: cast_nullable_to_non_nullable
as String?,updaterName: freezed == updaterName ? _self.updaterName : updaterName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,consumerType: freezed == consumerType ? _self.consumerType : consumerType // ignore: cast_nullable_to_non_nullable
as String?,consumerName: freezed == consumerName ? _self.consumerName : consumerName // ignore: cast_nullable_to_non_nullable
as String?,consumerEmail: freezed == consumerEmail ? _self.consumerEmail : consumerEmail // ignore: cast_nullable_to_non_nullable
as String?,bookingId: freezed == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String?,memberId: freezed == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String?,usedAt: freezed == usedAt ? _self.usedAt : usedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,soldAt: freezed == soldAt ? _self.soldAt : soldAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reservedUntil: freezed == reservedUntil ? _self.reservedUntil : reservedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [GiftCard].
extension GiftCardPatterns on GiftCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GiftCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GiftCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GiftCard value)  $default,){
final _that = this;
switch (_that) {
case _GiftCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GiftCard value)?  $default,){
final _that = this;
switch (_that) {
case _GiftCard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String queryId,  String? cdk,  num faceAmount,  num saleAmount,  DateTime validFrom,  DateTime expiresAt,  String platform,  String note,  bool enabled,  int revision,  int verificationCount,  int deletionStatus,  String? creatorName,  String? updaterName,  DateTime? createdAt,  DateTime? updatedAt,  String? consumerType,  String? consumerName,  String? consumerEmail,  String? bookingId,  String? memberId,  DateTime? usedAt,  DateTime? soldAt,  DateTime? reservedUntil)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GiftCard() when $default != null:
return $default(_that.id,_that.queryId,_that.cdk,_that.faceAmount,_that.saleAmount,_that.validFrom,_that.expiresAt,_that.platform,_that.note,_that.enabled,_that.revision,_that.verificationCount,_that.deletionStatus,_that.creatorName,_that.updaterName,_that.createdAt,_that.updatedAt,_that.consumerType,_that.consumerName,_that.consumerEmail,_that.bookingId,_that.memberId,_that.usedAt,_that.soldAt,_that.reservedUntil);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String queryId,  String? cdk,  num faceAmount,  num saleAmount,  DateTime validFrom,  DateTime expiresAt,  String platform,  String note,  bool enabled,  int revision,  int verificationCount,  int deletionStatus,  String? creatorName,  String? updaterName,  DateTime? createdAt,  DateTime? updatedAt,  String? consumerType,  String? consumerName,  String? consumerEmail,  String? bookingId,  String? memberId,  DateTime? usedAt,  DateTime? soldAt,  DateTime? reservedUntil)  $default,) {final _that = this;
switch (_that) {
case _GiftCard():
return $default(_that.id,_that.queryId,_that.cdk,_that.faceAmount,_that.saleAmount,_that.validFrom,_that.expiresAt,_that.platform,_that.note,_that.enabled,_that.revision,_that.verificationCount,_that.deletionStatus,_that.creatorName,_that.updaterName,_that.createdAt,_that.updatedAt,_that.consumerType,_that.consumerName,_that.consumerEmail,_that.bookingId,_that.memberId,_that.usedAt,_that.soldAt,_that.reservedUntil);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String queryId,  String? cdk,  num faceAmount,  num saleAmount,  DateTime validFrom,  DateTime expiresAt,  String platform,  String note,  bool enabled,  int revision,  int verificationCount,  int deletionStatus,  String? creatorName,  String? updaterName,  DateTime? createdAt,  DateTime? updatedAt,  String? consumerType,  String? consumerName,  String? consumerEmail,  String? bookingId,  String? memberId,  DateTime? usedAt,  DateTime? soldAt,  DateTime? reservedUntil)?  $default,) {final _that = this;
switch (_that) {
case _GiftCard() when $default != null:
return $default(_that.id,_that.queryId,_that.cdk,_that.faceAmount,_that.saleAmount,_that.validFrom,_that.expiresAt,_that.platform,_that.note,_that.enabled,_that.revision,_that.verificationCount,_that.deletionStatus,_that.creatorName,_that.updaterName,_that.createdAt,_that.updatedAt,_that.consumerType,_that.consumerName,_that.consumerEmail,_that.bookingId,_that.memberId,_that.usedAt,_that.soldAt,_that.reservedUntil);case _:
  return null;

}
}

}

/// @nodoc


class _GiftCard extends GiftCard {
  const _GiftCard({required this.id, required this.queryId, this.cdk, required this.faceAmount, required this.saleAmount, required this.validFrom, required this.expiresAt, required this.platform, required this.note, required this.enabled, required this.revision, required this.verificationCount, required this.deletionStatus, this.creatorName, this.updaterName, this.createdAt, this.updatedAt, this.consumerType, this.consumerName, this.consumerEmail, this.bookingId, this.memberId, this.usedAt, this.soldAt, this.reservedUntil}): super._();
  

@override final  String id;
@override final  String queryId;
@override final  String? cdk;
@override final  num faceAmount;
@override final  num saleAmount;
@override final  DateTime validFrom;
@override final  DateTime expiresAt;
@override final  String platform;
@override final  String note;
@override final  bool enabled;
@override final  int revision;
@override final  int verificationCount;
@override final  int deletionStatus;
@override final  String? creatorName;
@override final  String? updaterName;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;
@override final  String? consumerType;
@override final  String? consumerName;
@override final  String? consumerEmail;
@override final  String? bookingId;
@override final  String? memberId;
@override final  DateTime? usedAt;
@override final  DateTime? soldAt;
@override final  DateTime? reservedUntil;

/// Create a copy of GiftCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GiftCardCopyWith<_GiftCard> get copyWith => __$GiftCardCopyWithImpl<_GiftCard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GiftCard&&(identical(other.id, id) || other.id == id)&&(identical(other.queryId, queryId) || other.queryId == queryId)&&(identical(other.cdk, cdk) || other.cdk == cdk)&&(identical(other.faceAmount, faceAmount) || other.faceAmount == faceAmount)&&(identical(other.saleAmount, saleAmount) || other.saleAmount == saleAmount)&&(identical(other.validFrom, validFrom) || other.validFrom == validFrom)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.note, note) || other.note == note)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.verificationCount, verificationCount) || other.verificationCount == verificationCount)&&(identical(other.deletionStatus, deletionStatus) || other.deletionStatus == deletionStatus)&&(identical(other.creatorName, creatorName) || other.creatorName == creatorName)&&(identical(other.updaterName, updaterName) || other.updaterName == updaterName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.consumerType, consumerType) || other.consumerType == consumerType)&&(identical(other.consumerName, consumerName) || other.consumerName == consumerName)&&(identical(other.consumerEmail, consumerEmail) || other.consumerEmail == consumerEmail)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.usedAt, usedAt) || other.usedAt == usedAt)&&(identical(other.soldAt, soldAt) || other.soldAt == soldAt)&&(identical(other.reservedUntil, reservedUntil) || other.reservedUntil == reservedUntil));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,queryId,cdk,faceAmount,saleAmount,validFrom,expiresAt,platform,note,enabled,revision,verificationCount,deletionStatus,creatorName,updaterName,createdAt,updatedAt,consumerType,consumerName,consumerEmail,bookingId,memberId,usedAt,soldAt,reservedUntil]);

@override
String toString() {
  return 'GiftCard(id: $id, queryId: $queryId, cdk: $cdk, faceAmount: $faceAmount, saleAmount: $saleAmount, validFrom: $validFrom, expiresAt: $expiresAt, platform: $platform, note: $note, enabled: $enabled, revision: $revision, verificationCount: $verificationCount, deletionStatus: $deletionStatus, creatorName: $creatorName, updaterName: $updaterName, createdAt: $createdAt, updatedAt: $updatedAt, consumerType: $consumerType, consumerName: $consumerName, consumerEmail: $consumerEmail, bookingId: $bookingId, memberId: $memberId, usedAt: $usedAt, soldAt: $soldAt, reservedUntil: $reservedUntil)';
}


}

/// @nodoc
abstract mixin class _$GiftCardCopyWith<$Res> implements $GiftCardCopyWith<$Res> {
  factory _$GiftCardCopyWith(_GiftCard value, $Res Function(_GiftCard) _then) = __$GiftCardCopyWithImpl;
@override @useResult
$Res call({
 String id, String queryId, String? cdk, num faceAmount, num saleAmount, DateTime validFrom, DateTime expiresAt, String platform, String note, bool enabled, int revision, int verificationCount, int deletionStatus, String? creatorName, String? updaterName, DateTime? createdAt, DateTime? updatedAt, String? consumerType, String? consumerName, String? consumerEmail, String? bookingId, String? memberId, DateTime? usedAt, DateTime? soldAt, DateTime? reservedUntil
});




}
/// @nodoc
class __$GiftCardCopyWithImpl<$Res>
    implements _$GiftCardCopyWith<$Res> {
  __$GiftCardCopyWithImpl(this._self, this._then);

  final _GiftCard _self;
  final $Res Function(_GiftCard) _then;

/// Create a copy of GiftCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? queryId = null,Object? cdk = freezed,Object? faceAmount = null,Object? saleAmount = null,Object? validFrom = null,Object? expiresAt = null,Object? platform = null,Object? note = null,Object? enabled = null,Object? revision = null,Object? verificationCount = null,Object? deletionStatus = null,Object? creatorName = freezed,Object? updaterName = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? consumerType = freezed,Object? consumerName = freezed,Object? consumerEmail = freezed,Object? bookingId = freezed,Object? memberId = freezed,Object? usedAt = freezed,Object? soldAt = freezed,Object? reservedUntil = freezed,}) {
  return _then(_GiftCard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,queryId: null == queryId ? _self.queryId : queryId // ignore: cast_nullable_to_non_nullable
as String,cdk: freezed == cdk ? _self.cdk : cdk // ignore: cast_nullable_to_non_nullable
as String?,faceAmount: null == faceAmount ? _self.faceAmount : faceAmount // ignore: cast_nullable_to_non_nullable
as num,saleAmount: null == saleAmount ? _self.saleAmount : saleAmount // ignore: cast_nullable_to_non_nullable
as num,validFrom: null == validFrom ? _self.validFrom : validFrom // ignore: cast_nullable_to_non_nullable
as DateTime,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,verificationCount: null == verificationCount ? _self.verificationCount : verificationCount // ignore: cast_nullable_to_non_nullable
as int,deletionStatus: null == deletionStatus ? _self.deletionStatus : deletionStatus // ignore: cast_nullable_to_non_nullable
as int,creatorName: freezed == creatorName ? _self.creatorName : creatorName // ignore: cast_nullable_to_non_nullable
as String?,updaterName: freezed == updaterName ? _self.updaterName : updaterName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,consumerType: freezed == consumerType ? _self.consumerType : consumerType // ignore: cast_nullable_to_non_nullable
as String?,consumerName: freezed == consumerName ? _self.consumerName : consumerName // ignore: cast_nullable_to_non_nullable
as String?,consumerEmail: freezed == consumerEmail ? _self.consumerEmail : consumerEmail // ignore: cast_nullable_to_non_nullable
as String?,bookingId: freezed == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String?,memberId: freezed == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String?,usedAt: freezed == usedAt ? _self.usedAt : usedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,soldAt: freezed == soldAt ? _self.soldAt : soldAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reservedUntil: freezed == reservedUntil ? _self.reservedUntil : reservedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$GiftTotals {

 int get issuedCount; num get issuedAmount; int get validCount; num get validAmount; int get invalidCount; num get invalidAmount; int get soldCount; num get soldAmount; int get usedCount; num get usedAmount; int get unusedValidCount; num get unusedValidAmount; int get unusedInvalidCount; num get unusedInvalidAmount;
/// Create a copy of GiftTotals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GiftTotalsCopyWith<GiftTotals> get copyWith => _$GiftTotalsCopyWithImpl<GiftTotals>(this as GiftTotals, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GiftTotals&&(identical(other.issuedCount, issuedCount) || other.issuedCount == issuedCount)&&(identical(other.issuedAmount, issuedAmount) || other.issuedAmount == issuedAmount)&&(identical(other.validCount, validCount) || other.validCount == validCount)&&(identical(other.validAmount, validAmount) || other.validAmount == validAmount)&&(identical(other.invalidCount, invalidCount) || other.invalidCount == invalidCount)&&(identical(other.invalidAmount, invalidAmount) || other.invalidAmount == invalidAmount)&&(identical(other.soldCount, soldCount) || other.soldCount == soldCount)&&(identical(other.soldAmount, soldAmount) || other.soldAmount == soldAmount)&&(identical(other.usedCount, usedCount) || other.usedCount == usedCount)&&(identical(other.usedAmount, usedAmount) || other.usedAmount == usedAmount)&&(identical(other.unusedValidCount, unusedValidCount) || other.unusedValidCount == unusedValidCount)&&(identical(other.unusedValidAmount, unusedValidAmount) || other.unusedValidAmount == unusedValidAmount)&&(identical(other.unusedInvalidCount, unusedInvalidCount) || other.unusedInvalidCount == unusedInvalidCount)&&(identical(other.unusedInvalidAmount, unusedInvalidAmount) || other.unusedInvalidAmount == unusedInvalidAmount));
}


@override
int get hashCode => Object.hash(runtimeType,issuedCount,issuedAmount,validCount,validAmount,invalidCount,invalidAmount,soldCount,soldAmount,usedCount,usedAmount,unusedValidCount,unusedValidAmount,unusedInvalidCount,unusedInvalidAmount);

@override
String toString() {
  return 'GiftTotals(issuedCount: $issuedCount, issuedAmount: $issuedAmount, validCount: $validCount, validAmount: $validAmount, invalidCount: $invalidCount, invalidAmount: $invalidAmount, soldCount: $soldCount, soldAmount: $soldAmount, usedCount: $usedCount, usedAmount: $usedAmount, unusedValidCount: $unusedValidCount, unusedValidAmount: $unusedValidAmount, unusedInvalidCount: $unusedInvalidCount, unusedInvalidAmount: $unusedInvalidAmount)';
}


}

/// @nodoc
abstract mixin class $GiftTotalsCopyWith<$Res>  {
  factory $GiftTotalsCopyWith(GiftTotals value, $Res Function(GiftTotals) _then) = _$GiftTotalsCopyWithImpl;
@useResult
$Res call({
 int issuedCount, num issuedAmount, int validCount, num validAmount, int invalidCount, num invalidAmount, int soldCount, num soldAmount, int usedCount, num usedAmount, int unusedValidCount, num unusedValidAmount, int unusedInvalidCount, num unusedInvalidAmount
});




}
/// @nodoc
class _$GiftTotalsCopyWithImpl<$Res>
    implements $GiftTotalsCopyWith<$Res> {
  _$GiftTotalsCopyWithImpl(this._self, this._then);

  final GiftTotals _self;
  final $Res Function(GiftTotals) _then;

/// Create a copy of GiftTotals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? issuedCount = null,Object? issuedAmount = null,Object? validCount = null,Object? validAmount = null,Object? invalidCount = null,Object? invalidAmount = null,Object? soldCount = null,Object? soldAmount = null,Object? usedCount = null,Object? usedAmount = null,Object? unusedValidCount = null,Object? unusedValidAmount = null,Object? unusedInvalidCount = null,Object? unusedInvalidAmount = null,}) {
  return _then(_self.copyWith(
issuedCount: null == issuedCount ? _self.issuedCount : issuedCount // ignore: cast_nullable_to_non_nullable
as int,issuedAmount: null == issuedAmount ? _self.issuedAmount : issuedAmount // ignore: cast_nullable_to_non_nullable
as num,validCount: null == validCount ? _self.validCount : validCount // ignore: cast_nullable_to_non_nullable
as int,validAmount: null == validAmount ? _self.validAmount : validAmount // ignore: cast_nullable_to_non_nullable
as num,invalidCount: null == invalidCount ? _self.invalidCount : invalidCount // ignore: cast_nullable_to_non_nullable
as int,invalidAmount: null == invalidAmount ? _self.invalidAmount : invalidAmount // ignore: cast_nullable_to_non_nullable
as num,soldCount: null == soldCount ? _self.soldCount : soldCount // ignore: cast_nullable_to_non_nullable
as int,soldAmount: null == soldAmount ? _self.soldAmount : soldAmount // ignore: cast_nullable_to_non_nullable
as num,usedCount: null == usedCount ? _self.usedCount : usedCount // ignore: cast_nullable_to_non_nullable
as int,usedAmount: null == usedAmount ? _self.usedAmount : usedAmount // ignore: cast_nullable_to_non_nullable
as num,unusedValidCount: null == unusedValidCount ? _self.unusedValidCount : unusedValidCount // ignore: cast_nullable_to_non_nullable
as int,unusedValidAmount: null == unusedValidAmount ? _self.unusedValidAmount : unusedValidAmount // ignore: cast_nullable_to_non_nullable
as num,unusedInvalidCount: null == unusedInvalidCount ? _self.unusedInvalidCount : unusedInvalidCount // ignore: cast_nullable_to_non_nullable
as int,unusedInvalidAmount: null == unusedInvalidAmount ? _self.unusedInvalidAmount : unusedInvalidAmount // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [GiftTotals].
extension GiftTotalsPatterns on GiftTotals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GiftTotals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GiftTotals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GiftTotals value)  $default,){
final _that = this;
switch (_that) {
case _GiftTotals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GiftTotals value)?  $default,){
final _that = this;
switch (_that) {
case _GiftTotals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int issuedCount,  num issuedAmount,  int validCount,  num validAmount,  int invalidCount,  num invalidAmount,  int soldCount,  num soldAmount,  int usedCount,  num usedAmount,  int unusedValidCount,  num unusedValidAmount,  int unusedInvalidCount,  num unusedInvalidAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GiftTotals() when $default != null:
return $default(_that.issuedCount,_that.issuedAmount,_that.validCount,_that.validAmount,_that.invalidCount,_that.invalidAmount,_that.soldCount,_that.soldAmount,_that.usedCount,_that.usedAmount,_that.unusedValidCount,_that.unusedValidAmount,_that.unusedInvalidCount,_that.unusedInvalidAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int issuedCount,  num issuedAmount,  int validCount,  num validAmount,  int invalidCount,  num invalidAmount,  int soldCount,  num soldAmount,  int usedCount,  num usedAmount,  int unusedValidCount,  num unusedValidAmount,  int unusedInvalidCount,  num unusedInvalidAmount)  $default,) {final _that = this;
switch (_that) {
case _GiftTotals():
return $default(_that.issuedCount,_that.issuedAmount,_that.validCount,_that.validAmount,_that.invalidCount,_that.invalidAmount,_that.soldCount,_that.soldAmount,_that.usedCount,_that.usedAmount,_that.unusedValidCount,_that.unusedValidAmount,_that.unusedInvalidCount,_that.unusedInvalidAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int issuedCount,  num issuedAmount,  int validCount,  num validAmount,  int invalidCount,  num invalidAmount,  int soldCount,  num soldAmount,  int usedCount,  num usedAmount,  int unusedValidCount,  num unusedValidAmount,  int unusedInvalidCount,  num unusedInvalidAmount)?  $default,) {final _that = this;
switch (_that) {
case _GiftTotals() when $default != null:
return $default(_that.issuedCount,_that.issuedAmount,_that.validCount,_that.validAmount,_that.invalidCount,_that.invalidAmount,_that.soldCount,_that.soldAmount,_that.usedCount,_that.usedAmount,_that.unusedValidCount,_that.unusedValidAmount,_that.unusedInvalidCount,_that.unusedInvalidAmount);case _:
  return null;

}
}

}

/// @nodoc


class _GiftTotals implements GiftTotals {
  const _GiftTotals({required this.issuedCount, required this.issuedAmount, required this.validCount, required this.validAmount, required this.invalidCount, required this.invalidAmount, required this.soldCount, required this.soldAmount, required this.usedCount, required this.usedAmount, required this.unusedValidCount, required this.unusedValidAmount, required this.unusedInvalidCount, required this.unusedInvalidAmount});
  

@override final  int issuedCount;
@override final  num issuedAmount;
@override final  int validCount;
@override final  num validAmount;
@override final  int invalidCount;
@override final  num invalidAmount;
@override final  int soldCount;
@override final  num soldAmount;
@override final  int usedCount;
@override final  num usedAmount;
@override final  int unusedValidCount;
@override final  num unusedValidAmount;
@override final  int unusedInvalidCount;
@override final  num unusedInvalidAmount;

/// Create a copy of GiftTotals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GiftTotalsCopyWith<_GiftTotals> get copyWith => __$GiftTotalsCopyWithImpl<_GiftTotals>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GiftTotals&&(identical(other.issuedCount, issuedCount) || other.issuedCount == issuedCount)&&(identical(other.issuedAmount, issuedAmount) || other.issuedAmount == issuedAmount)&&(identical(other.validCount, validCount) || other.validCount == validCount)&&(identical(other.validAmount, validAmount) || other.validAmount == validAmount)&&(identical(other.invalidCount, invalidCount) || other.invalidCount == invalidCount)&&(identical(other.invalidAmount, invalidAmount) || other.invalidAmount == invalidAmount)&&(identical(other.soldCount, soldCount) || other.soldCount == soldCount)&&(identical(other.soldAmount, soldAmount) || other.soldAmount == soldAmount)&&(identical(other.usedCount, usedCount) || other.usedCount == usedCount)&&(identical(other.usedAmount, usedAmount) || other.usedAmount == usedAmount)&&(identical(other.unusedValidCount, unusedValidCount) || other.unusedValidCount == unusedValidCount)&&(identical(other.unusedValidAmount, unusedValidAmount) || other.unusedValidAmount == unusedValidAmount)&&(identical(other.unusedInvalidCount, unusedInvalidCount) || other.unusedInvalidCount == unusedInvalidCount)&&(identical(other.unusedInvalidAmount, unusedInvalidAmount) || other.unusedInvalidAmount == unusedInvalidAmount));
}


@override
int get hashCode => Object.hash(runtimeType,issuedCount,issuedAmount,validCount,validAmount,invalidCount,invalidAmount,soldCount,soldAmount,usedCount,usedAmount,unusedValidCount,unusedValidAmount,unusedInvalidCount,unusedInvalidAmount);

@override
String toString() {
  return 'GiftTotals(issuedCount: $issuedCount, issuedAmount: $issuedAmount, validCount: $validCount, validAmount: $validAmount, invalidCount: $invalidCount, invalidAmount: $invalidAmount, soldCount: $soldCount, soldAmount: $soldAmount, usedCount: $usedCount, usedAmount: $usedAmount, unusedValidCount: $unusedValidCount, unusedValidAmount: $unusedValidAmount, unusedInvalidCount: $unusedInvalidCount, unusedInvalidAmount: $unusedInvalidAmount)';
}


}

/// @nodoc
abstract mixin class _$GiftTotalsCopyWith<$Res> implements $GiftTotalsCopyWith<$Res> {
  factory _$GiftTotalsCopyWith(_GiftTotals value, $Res Function(_GiftTotals) _then) = __$GiftTotalsCopyWithImpl;
@override @useResult
$Res call({
 int issuedCount, num issuedAmount, int validCount, num validAmount, int invalidCount, num invalidAmount, int soldCount, num soldAmount, int usedCount, num usedAmount, int unusedValidCount, num unusedValidAmount, int unusedInvalidCount, num unusedInvalidAmount
});




}
/// @nodoc
class __$GiftTotalsCopyWithImpl<$Res>
    implements _$GiftTotalsCopyWith<$Res> {
  __$GiftTotalsCopyWithImpl(this._self, this._then);

  final _GiftTotals _self;
  final $Res Function(_GiftTotals) _then;

/// Create a copy of GiftTotals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? issuedCount = null,Object? issuedAmount = null,Object? validCount = null,Object? validAmount = null,Object? invalidCount = null,Object? invalidAmount = null,Object? soldCount = null,Object? soldAmount = null,Object? usedCount = null,Object? usedAmount = null,Object? unusedValidCount = null,Object? unusedValidAmount = null,Object? unusedInvalidCount = null,Object? unusedInvalidAmount = null,}) {
  return _then(_GiftTotals(
issuedCount: null == issuedCount ? _self.issuedCount : issuedCount // ignore: cast_nullable_to_non_nullable
as int,issuedAmount: null == issuedAmount ? _self.issuedAmount : issuedAmount // ignore: cast_nullable_to_non_nullable
as num,validCount: null == validCount ? _self.validCount : validCount // ignore: cast_nullable_to_non_nullable
as int,validAmount: null == validAmount ? _self.validAmount : validAmount // ignore: cast_nullable_to_non_nullable
as num,invalidCount: null == invalidCount ? _self.invalidCount : invalidCount // ignore: cast_nullable_to_non_nullable
as int,invalidAmount: null == invalidAmount ? _self.invalidAmount : invalidAmount // ignore: cast_nullable_to_non_nullable
as num,soldCount: null == soldCount ? _self.soldCount : soldCount // ignore: cast_nullable_to_non_nullable
as int,soldAmount: null == soldAmount ? _self.soldAmount : soldAmount // ignore: cast_nullable_to_non_nullable
as num,usedCount: null == usedCount ? _self.usedCount : usedCount // ignore: cast_nullable_to_non_nullable
as int,usedAmount: null == usedAmount ? _self.usedAmount : usedAmount // ignore: cast_nullable_to_non_nullable
as num,unusedValidCount: null == unusedValidCount ? _self.unusedValidCount : unusedValidCount // ignore: cast_nullable_to_non_nullable
as int,unusedValidAmount: null == unusedValidAmount ? _self.unusedValidAmount : unusedValidAmount // ignore: cast_nullable_to_non_nullable
as num,unusedInvalidCount: null == unusedInvalidCount ? _self.unusedInvalidCount : unusedInvalidCount // ignore: cast_nullable_to_non_nullable
as int,unusedInvalidAmount: null == unusedInvalidAmount ? _self.unusedInvalidAmount : unusedInvalidAmount // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}

/// @nodoc
mixin _$GiftHistory {

 String get consumerType; String get consumerName; String get consumerEmail; DateTime? get usedAt; DateTime? get releasedAt; num get grossAmount; num get deductedAmount; num get payableAmount;
/// Create a copy of GiftHistory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GiftHistoryCopyWith<GiftHistory> get copyWith => _$GiftHistoryCopyWithImpl<GiftHistory>(this as GiftHistory, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GiftHistory&&(identical(other.consumerType, consumerType) || other.consumerType == consumerType)&&(identical(other.consumerName, consumerName) || other.consumerName == consumerName)&&(identical(other.consumerEmail, consumerEmail) || other.consumerEmail == consumerEmail)&&(identical(other.usedAt, usedAt) || other.usedAt == usedAt)&&(identical(other.releasedAt, releasedAt) || other.releasedAt == releasedAt)&&(identical(other.grossAmount, grossAmount) || other.grossAmount == grossAmount)&&(identical(other.deductedAmount, deductedAmount) || other.deductedAmount == deductedAmount)&&(identical(other.payableAmount, payableAmount) || other.payableAmount == payableAmount));
}


@override
int get hashCode => Object.hash(runtimeType,consumerType,consumerName,consumerEmail,usedAt,releasedAt,grossAmount,deductedAmount,payableAmount);

@override
String toString() {
  return 'GiftHistory(consumerType: $consumerType, consumerName: $consumerName, consumerEmail: $consumerEmail, usedAt: $usedAt, releasedAt: $releasedAt, grossAmount: $grossAmount, deductedAmount: $deductedAmount, payableAmount: $payableAmount)';
}


}

/// @nodoc
abstract mixin class $GiftHistoryCopyWith<$Res>  {
  factory $GiftHistoryCopyWith(GiftHistory value, $Res Function(GiftHistory) _then) = _$GiftHistoryCopyWithImpl;
@useResult
$Res call({
 String consumerType, String consumerName, String consumerEmail, DateTime? usedAt, DateTime? releasedAt, num grossAmount, num deductedAmount, num payableAmount
});




}
/// @nodoc
class _$GiftHistoryCopyWithImpl<$Res>
    implements $GiftHistoryCopyWith<$Res> {
  _$GiftHistoryCopyWithImpl(this._self, this._then);

  final GiftHistory _self;
  final $Res Function(GiftHistory) _then;

/// Create a copy of GiftHistory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? consumerType = null,Object? consumerName = null,Object? consumerEmail = null,Object? usedAt = freezed,Object? releasedAt = freezed,Object? grossAmount = null,Object? deductedAmount = null,Object? payableAmount = null,}) {
  return _then(_self.copyWith(
consumerType: null == consumerType ? _self.consumerType : consumerType // ignore: cast_nullable_to_non_nullable
as String,consumerName: null == consumerName ? _self.consumerName : consumerName // ignore: cast_nullable_to_non_nullable
as String,consumerEmail: null == consumerEmail ? _self.consumerEmail : consumerEmail // ignore: cast_nullable_to_non_nullable
as String,usedAt: freezed == usedAt ? _self.usedAt : usedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,releasedAt: freezed == releasedAt ? _self.releasedAt : releasedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,grossAmount: null == grossAmount ? _self.grossAmount : grossAmount // ignore: cast_nullable_to_non_nullable
as num,deductedAmount: null == deductedAmount ? _self.deductedAmount : deductedAmount // ignore: cast_nullable_to_non_nullable
as num,payableAmount: null == payableAmount ? _self.payableAmount : payableAmount // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [GiftHistory].
extension GiftHistoryPatterns on GiftHistory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GiftHistory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GiftHistory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GiftHistory value)  $default,){
final _that = this;
switch (_that) {
case _GiftHistory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GiftHistory value)?  $default,){
final _that = this;
switch (_that) {
case _GiftHistory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String consumerType,  String consumerName,  String consumerEmail,  DateTime? usedAt,  DateTime? releasedAt,  num grossAmount,  num deductedAmount,  num payableAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GiftHistory() when $default != null:
return $default(_that.consumerType,_that.consumerName,_that.consumerEmail,_that.usedAt,_that.releasedAt,_that.grossAmount,_that.deductedAmount,_that.payableAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String consumerType,  String consumerName,  String consumerEmail,  DateTime? usedAt,  DateTime? releasedAt,  num grossAmount,  num deductedAmount,  num payableAmount)  $default,) {final _that = this;
switch (_that) {
case _GiftHistory():
return $default(_that.consumerType,_that.consumerName,_that.consumerEmail,_that.usedAt,_that.releasedAt,_that.grossAmount,_that.deductedAmount,_that.payableAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String consumerType,  String consumerName,  String consumerEmail,  DateTime? usedAt,  DateTime? releasedAt,  num grossAmount,  num deductedAmount,  num payableAmount)?  $default,) {final _that = this;
switch (_that) {
case _GiftHistory() when $default != null:
return $default(_that.consumerType,_that.consumerName,_that.consumerEmail,_that.usedAt,_that.releasedAt,_that.grossAmount,_that.deductedAmount,_that.payableAmount);case _:
  return null;

}
}

}

/// @nodoc


class _GiftHistory implements GiftHistory {
  const _GiftHistory({required this.consumerType, required this.consumerName, required this.consumerEmail, this.usedAt, this.releasedAt, required this.grossAmount, required this.deductedAmount, required this.payableAmount});
  

@override final  String consumerType;
@override final  String consumerName;
@override final  String consumerEmail;
@override final  DateTime? usedAt;
@override final  DateTime? releasedAt;
@override final  num grossAmount;
@override final  num deductedAmount;
@override final  num payableAmount;

/// Create a copy of GiftHistory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GiftHistoryCopyWith<_GiftHistory> get copyWith => __$GiftHistoryCopyWithImpl<_GiftHistory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GiftHistory&&(identical(other.consumerType, consumerType) || other.consumerType == consumerType)&&(identical(other.consumerName, consumerName) || other.consumerName == consumerName)&&(identical(other.consumerEmail, consumerEmail) || other.consumerEmail == consumerEmail)&&(identical(other.usedAt, usedAt) || other.usedAt == usedAt)&&(identical(other.releasedAt, releasedAt) || other.releasedAt == releasedAt)&&(identical(other.grossAmount, grossAmount) || other.grossAmount == grossAmount)&&(identical(other.deductedAmount, deductedAmount) || other.deductedAmount == deductedAmount)&&(identical(other.payableAmount, payableAmount) || other.payableAmount == payableAmount));
}


@override
int get hashCode => Object.hash(runtimeType,consumerType,consumerName,consumerEmail,usedAt,releasedAt,grossAmount,deductedAmount,payableAmount);

@override
String toString() {
  return 'GiftHistory(consumerType: $consumerType, consumerName: $consumerName, consumerEmail: $consumerEmail, usedAt: $usedAt, releasedAt: $releasedAt, grossAmount: $grossAmount, deductedAmount: $deductedAmount, payableAmount: $payableAmount)';
}


}

/// @nodoc
abstract mixin class _$GiftHistoryCopyWith<$Res> implements $GiftHistoryCopyWith<$Res> {
  factory _$GiftHistoryCopyWith(_GiftHistory value, $Res Function(_GiftHistory) _then) = __$GiftHistoryCopyWithImpl;
@override @useResult
$Res call({
 String consumerType, String consumerName, String consumerEmail, DateTime? usedAt, DateTime? releasedAt, num grossAmount, num deductedAmount, num payableAmount
});




}
/// @nodoc
class __$GiftHistoryCopyWithImpl<$Res>
    implements _$GiftHistoryCopyWith<$Res> {
  __$GiftHistoryCopyWithImpl(this._self, this._then);

  final _GiftHistory _self;
  final $Res Function(_GiftHistory) _then;

/// Create a copy of GiftHistory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? consumerType = null,Object? consumerName = null,Object? consumerEmail = null,Object? usedAt = freezed,Object? releasedAt = freezed,Object? grossAmount = null,Object? deductedAmount = null,Object? payableAmount = null,}) {
  return _then(_GiftHistory(
consumerType: null == consumerType ? _self.consumerType : consumerType // ignore: cast_nullable_to_non_nullable
as String,consumerName: null == consumerName ? _self.consumerName : consumerName // ignore: cast_nullable_to_non_nullable
as String,consumerEmail: null == consumerEmail ? _self.consumerEmail : consumerEmail // ignore: cast_nullable_to_non_nullable
as String,usedAt: freezed == usedAt ? _self.usedAt : usedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,releasedAt: freezed == releasedAt ? _self.releasedAt : releasedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,grossAmount: null == grossAmount ? _self.grossAmount : grossAmount // ignore: cast_nullable_to_non_nullable
as num,deductedAmount: null == deductedAmount ? _self.deductedAmount : deductedAmount // ignore: cast_nullable_to_non_nullable
as num,payableAmount: null == payableAmount ? _self.payableAmount : payableAmount // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}

/// @nodoc
mixin _$GiftFeature {

 bool get enabled; int get revision;
/// Create a copy of GiftFeature
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GiftFeatureCopyWith<GiftFeature> get copyWith => _$GiftFeatureCopyWithImpl<GiftFeature>(this as GiftFeature, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GiftFeature&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,enabled,revision);

@override
String toString() {
  return 'GiftFeature(enabled: $enabled, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $GiftFeatureCopyWith<$Res>  {
  factory $GiftFeatureCopyWith(GiftFeature value, $Res Function(GiftFeature) _then) = _$GiftFeatureCopyWithImpl;
@useResult
$Res call({
 bool enabled, int revision
});




}
/// @nodoc
class _$GiftFeatureCopyWithImpl<$Res>
    implements $GiftFeatureCopyWith<$Res> {
  _$GiftFeatureCopyWithImpl(this._self, this._then);

  final GiftFeature _self;
  final $Res Function(GiftFeature) _then;

/// Create a copy of GiftFeature
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? revision = null,}) {
  return _then(_self.copyWith(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GiftFeature].
extension GiftFeaturePatterns on GiftFeature {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GiftFeature value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GiftFeature() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GiftFeature value)  $default,){
final _that = this;
switch (_that) {
case _GiftFeature():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GiftFeature value)?  $default,){
final _that = this;
switch (_that) {
case _GiftFeature() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GiftFeature() when $default != null:
return $default(_that.enabled,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  int revision)  $default,) {final _that = this;
switch (_that) {
case _GiftFeature():
return $default(_that.enabled,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _GiftFeature() when $default != null:
return $default(_that.enabled,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _GiftFeature implements GiftFeature {
  const _GiftFeature({required this.enabled, required this.revision});
  

@override final  bool enabled;
@override final  int revision;

/// Create a copy of GiftFeature
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GiftFeatureCopyWith<_GiftFeature> get copyWith => __$GiftFeatureCopyWithImpl<_GiftFeature>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GiftFeature&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,enabled,revision);

@override
String toString() {
  return 'GiftFeature(enabled: $enabled, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$GiftFeatureCopyWith<$Res> implements $GiftFeatureCopyWith<$Res> {
  factory _$GiftFeatureCopyWith(_GiftFeature value, $Res Function(_GiftFeature) _then) = __$GiftFeatureCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, int revision
});




}
/// @nodoc
class __$GiftFeatureCopyWithImpl<$Res>
    implements _$GiftFeatureCopyWith<$Res> {
  __$GiftFeatureCopyWithImpl(this._self, this._then);

  final _GiftFeature _self;
  final $Res Function(_GiftFeature) _then;

/// Create a copy of GiftFeature
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? revision = null,}) {
  return _then(_GiftFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$GiftCardsView {

 GiftFeature get feature; List<GiftCard> get cards; GiftTotals get totals;
/// Create a copy of GiftCardsView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GiftCardsViewCopyWith<GiftCardsView> get copyWith => _$GiftCardsViewCopyWithImpl<GiftCardsView>(this as GiftCardsView, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GiftCardsView&&(identical(other.feature, feature) || other.feature == feature)&&const DeepCollectionEquality().equals(other.cards, cards)&&(identical(other.totals, totals) || other.totals == totals));
}


@override
int get hashCode => Object.hash(runtimeType,feature,const DeepCollectionEquality().hash(cards),totals);

@override
String toString() {
  return 'GiftCardsView(feature: $feature, cards: $cards, totals: $totals)';
}


}

/// @nodoc
abstract mixin class $GiftCardsViewCopyWith<$Res>  {
  factory $GiftCardsViewCopyWith(GiftCardsView value, $Res Function(GiftCardsView) _then) = _$GiftCardsViewCopyWithImpl;
@useResult
$Res call({
 GiftFeature feature, List<GiftCard> cards, GiftTotals totals
});


$GiftFeatureCopyWith<$Res> get feature;$GiftTotalsCopyWith<$Res> get totals;

}
/// @nodoc
class _$GiftCardsViewCopyWithImpl<$Res>
    implements $GiftCardsViewCopyWith<$Res> {
  _$GiftCardsViewCopyWithImpl(this._self, this._then);

  final GiftCardsView _self;
  final $Res Function(GiftCardsView) _then;

/// Create a copy of GiftCardsView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? feature = null,Object? cards = null,Object? totals = null,}) {
  return _then(_self.copyWith(
feature: null == feature ? _self.feature : feature // ignore: cast_nullable_to_non_nullable
as GiftFeature,cards: null == cards ? _self.cards : cards // ignore: cast_nullable_to_non_nullable
as List<GiftCard>,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as GiftTotals,
  ));
}
/// Create a copy of GiftCardsView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GiftFeatureCopyWith<$Res> get feature {
  
  return $GiftFeatureCopyWith<$Res>(_self.feature, (value) {
    return _then(_self.copyWith(feature: value));
  });
}/// Create a copy of GiftCardsView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GiftTotalsCopyWith<$Res> get totals {
  
  return $GiftTotalsCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// Adds pattern-matching-related methods to [GiftCardsView].
extension GiftCardsViewPatterns on GiftCardsView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GiftCardsView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GiftCardsView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GiftCardsView value)  $default,){
final _that = this;
switch (_that) {
case _GiftCardsView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GiftCardsView value)?  $default,){
final _that = this;
switch (_that) {
case _GiftCardsView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GiftFeature feature,  List<GiftCard> cards,  GiftTotals totals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GiftCardsView() when $default != null:
return $default(_that.feature,_that.cards,_that.totals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GiftFeature feature,  List<GiftCard> cards,  GiftTotals totals)  $default,) {final _that = this;
switch (_that) {
case _GiftCardsView():
return $default(_that.feature,_that.cards,_that.totals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GiftFeature feature,  List<GiftCard> cards,  GiftTotals totals)?  $default,) {final _that = this;
switch (_that) {
case _GiftCardsView() when $default != null:
return $default(_that.feature,_that.cards,_that.totals);case _:
  return null;

}
}

}

/// @nodoc


class _GiftCardsView implements GiftCardsView {
  const _GiftCardsView({required this.feature, required final  List<GiftCard> cards, required this.totals}): _cards = cards;
  

@override final  GiftFeature feature;
 final  List<GiftCard> _cards;
@override List<GiftCard> get cards {
  if (_cards is EqualUnmodifiableListView) return _cards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cards);
}

@override final  GiftTotals totals;

/// Create a copy of GiftCardsView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GiftCardsViewCopyWith<_GiftCardsView> get copyWith => __$GiftCardsViewCopyWithImpl<_GiftCardsView>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GiftCardsView&&(identical(other.feature, feature) || other.feature == feature)&&const DeepCollectionEquality().equals(other._cards, _cards)&&(identical(other.totals, totals) || other.totals == totals));
}


@override
int get hashCode => Object.hash(runtimeType,feature,const DeepCollectionEquality().hash(_cards),totals);

@override
String toString() {
  return 'GiftCardsView(feature: $feature, cards: $cards, totals: $totals)';
}


}

/// @nodoc
abstract mixin class _$GiftCardsViewCopyWith<$Res> implements $GiftCardsViewCopyWith<$Res> {
  factory _$GiftCardsViewCopyWith(_GiftCardsView value, $Res Function(_GiftCardsView) _then) = __$GiftCardsViewCopyWithImpl;
@override @useResult
$Res call({
 GiftFeature feature, List<GiftCard> cards, GiftTotals totals
});


@override $GiftFeatureCopyWith<$Res> get feature;@override $GiftTotalsCopyWith<$Res> get totals;

}
/// @nodoc
class __$GiftCardsViewCopyWithImpl<$Res>
    implements _$GiftCardsViewCopyWith<$Res> {
  __$GiftCardsViewCopyWithImpl(this._self, this._then);

  final _GiftCardsView _self;
  final $Res Function(_GiftCardsView) _then;

/// Create a copy of GiftCardsView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? feature = null,Object? cards = null,Object? totals = null,}) {
  return _then(_GiftCardsView(
feature: null == feature ? _self.feature : feature // ignore: cast_nullable_to_non_nullable
as GiftFeature,cards: null == cards ? _self._cards : cards // ignore: cast_nullable_to_non_nullable
as List<GiftCard>,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as GiftTotals,
  ));
}

/// Create a copy of GiftCardsView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GiftFeatureCopyWith<$Res> get feature {
  
  return $GiftFeatureCopyWith<$Res>(_self.feature, (value) {
    return _then(_self.copyWith(feature: value));
  });
}/// Create a copy of GiftCardsView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GiftTotalsCopyWith<$Res> get totals {
  
  return $GiftTotalsCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}

/// @nodoc
mixin _$GiftCardDraft {

 int get faceAmount; int get saleAmount; String get startKey; String get endKey; String get platform; String get note; bool get enabled;
/// Create a copy of GiftCardDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GiftCardDraftCopyWith<GiftCardDraft> get copyWith => _$GiftCardDraftCopyWithImpl<GiftCardDraft>(this as GiftCardDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GiftCardDraft&&(identical(other.faceAmount, faceAmount) || other.faceAmount == faceAmount)&&(identical(other.saleAmount, saleAmount) || other.saleAmount == saleAmount)&&(identical(other.startKey, startKey) || other.startKey == startKey)&&(identical(other.endKey, endKey) || other.endKey == endKey)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.note, note) || other.note == note)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,faceAmount,saleAmount,startKey,endKey,platform,note,enabled);

@override
String toString() {
  return 'GiftCardDraft(faceAmount: $faceAmount, saleAmount: $saleAmount, startKey: $startKey, endKey: $endKey, platform: $platform, note: $note, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $GiftCardDraftCopyWith<$Res>  {
  factory $GiftCardDraftCopyWith(GiftCardDraft value, $Res Function(GiftCardDraft) _then) = _$GiftCardDraftCopyWithImpl;
@useResult
$Res call({
 int faceAmount, int saleAmount, String startKey, String endKey, String platform, String note, bool enabled
});




}
/// @nodoc
class _$GiftCardDraftCopyWithImpl<$Res>
    implements $GiftCardDraftCopyWith<$Res> {
  _$GiftCardDraftCopyWithImpl(this._self, this._then);

  final GiftCardDraft _self;
  final $Res Function(GiftCardDraft) _then;

/// Create a copy of GiftCardDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? faceAmount = null,Object? saleAmount = null,Object? startKey = null,Object? endKey = null,Object? platform = null,Object? note = null,Object? enabled = null,}) {
  return _then(_self.copyWith(
faceAmount: null == faceAmount ? _self.faceAmount : faceAmount // ignore: cast_nullable_to_non_nullable
as int,saleAmount: null == saleAmount ? _self.saleAmount : saleAmount // ignore: cast_nullable_to_non_nullable
as int,startKey: null == startKey ? _self.startKey : startKey // ignore: cast_nullable_to_non_nullable
as String,endKey: null == endKey ? _self.endKey : endKey // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [GiftCardDraft].
extension GiftCardDraftPatterns on GiftCardDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GiftCardDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GiftCardDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GiftCardDraft value)  $default,){
final _that = this;
switch (_that) {
case _GiftCardDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GiftCardDraft value)?  $default,){
final _that = this;
switch (_that) {
case _GiftCardDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int faceAmount,  int saleAmount,  String startKey,  String endKey,  String platform,  String note,  bool enabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GiftCardDraft() when $default != null:
return $default(_that.faceAmount,_that.saleAmount,_that.startKey,_that.endKey,_that.platform,_that.note,_that.enabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int faceAmount,  int saleAmount,  String startKey,  String endKey,  String platform,  String note,  bool enabled)  $default,) {final _that = this;
switch (_that) {
case _GiftCardDraft():
return $default(_that.faceAmount,_that.saleAmount,_that.startKey,_that.endKey,_that.platform,_that.note,_that.enabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int faceAmount,  int saleAmount,  String startKey,  String endKey,  String platform,  String note,  bool enabled)?  $default,) {final _that = this;
switch (_that) {
case _GiftCardDraft() when $default != null:
return $default(_that.faceAmount,_that.saleAmount,_that.startKey,_that.endKey,_that.platform,_that.note,_that.enabled);case _:
  return null;

}
}

}

/// @nodoc


class _GiftCardDraft extends GiftCardDraft {
  const _GiftCardDraft({required this.faceAmount, required this.saleAmount, required this.startKey, required this.endKey, required this.platform, required this.note, required this.enabled}): super._();
  

@override final  int faceAmount;
@override final  int saleAmount;
@override final  String startKey;
@override final  String endKey;
@override final  String platform;
@override final  String note;
@override final  bool enabled;

/// Create a copy of GiftCardDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GiftCardDraftCopyWith<_GiftCardDraft> get copyWith => __$GiftCardDraftCopyWithImpl<_GiftCardDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GiftCardDraft&&(identical(other.faceAmount, faceAmount) || other.faceAmount == faceAmount)&&(identical(other.saleAmount, saleAmount) || other.saleAmount == saleAmount)&&(identical(other.startKey, startKey) || other.startKey == startKey)&&(identical(other.endKey, endKey) || other.endKey == endKey)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.note, note) || other.note == note)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,faceAmount,saleAmount,startKey,endKey,platform,note,enabled);

@override
String toString() {
  return 'GiftCardDraft(faceAmount: $faceAmount, saleAmount: $saleAmount, startKey: $startKey, endKey: $endKey, platform: $platform, note: $note, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$GiftCardDraftCopyWith<$Res> implements $GiftCardDraftCopyWith<$Res> {
  factory _$GiftCardDraftCopyWith(_GiftCardDraft value, $Res Function(_GiftCardDraft) _then) = __$GiftCardDraftCopyWithImpl;
@override @useResult
$Res call({
 int faceAmount, int saleAmount, String startKey, String endKey, String platform, String note, bool enabled
});




}
/// @nodoc
class __$GiftCardDraftCopyWithImpl<$Res>
    implements _$GiftCardDraftCopyWith<$Res> {
  __$GiftCardDraftCopyWithImpl(this._self, this._then);

  final _GiftCardDraft _self;
  final $Res Function(_GiftCardDraft) _then;

/// Create a copy of GiftCardDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? faceAmount = null,Object? saleAmount = null,Object? startKey = null,Object? endKey = null,Object? platform = null,Object? note = null,Object? enabled = null,}) {
  return _then(_GiftCardDraft(
faceAmount: null == faceAmount ? _self.faceAmount : faceAmount // ignore: cast_nullable_to_non_nullable
as int,saleAmount: null == saleAmount ? _self.saleAmount : saleAmount // ignore: cast_nullable_to_non_nullable
as int,startKey: null == startKey ? _self.startKey : startKey // ignore: cast_nullable_to_non_nullable
as String,endKey: null == endKey ? _self.endKey : endKey // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
