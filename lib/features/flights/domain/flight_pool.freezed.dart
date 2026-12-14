// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flight_pool.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FlightStaff {

 String get accountId; String get displayName; List<String> get identities;/// 当天是否已打卡。未打卡的员工不能上航班（超级管理员身份除外）。
 bool get checkedIn; double? get height; double? get weight; int? get gender; String? get nickname; String? get avatarUrl;
/// Create a copy of FlightStaff
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightStaffCopyWith<FlightStaff> get copyWith => _$FlightStaffCopyWithImpl<FlightStaff>(this as FlightStaff, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlightStaff&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&const DeepCollectionEquality().equals(other.identities, identities)&&(identical(other.checkedIn, checkedIn) || other.checkedIn == checkedIn)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl));
}


@override
int get hashCode => Object.hash(runtimeType,accountId,displayName,const DeepCollectionEquality().hash(identities),checkedIn,height,weight,gender,nickname,avatarUrl);

@override
String toString() {
  return 'FlightStaff(accountId: $accountId, displayName: $displayName, identities: $identities, checkedIn: $checkedIn, height: $height, weight: $weight, gender: $gender, nickname: $nickname, avatarUrl: $avatarUrl)';
}


}

/// @nodoc
abstract mixin class $FlightStaffCopyWith<$Res>  {
  factory $FlightStaffCopyWith(FlightStaff value, $Res Function(FlightStaff) _then) = _$FlightStaffCopyWithImpl;
@useResult
$Res call({
 String accountId, String displayName, List<String> identities, bool checkedIn, double? height, double? weight, int? gender, String? nickname, String? avatarUrl
});




}
/// @nodoc
class _$FlightStaffCopyWithImpl<$Res>
    implements $FlightStaffCopyWith<$Res> {
  _$FlightStaffCopyWithImpl(this._self, this._then);

  final FlightStaff _self;
  final $Res Function(FlightStaff) _then;

/// Create a copy of FlightStaff
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountId = null,Object? displayName = null,Object? identities = null,Object? checkedIn = null,Object? height = freezed,Object? weight = freezed,Object? gender = freezed,Object? nickname = freezed,Object? avatarUrl = freezed,}) {
  return _then(_self.copyWith(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,identities: null == identities ? _self.identities : identities // ignore: cast_nullable_to_non_nullable
as List<String>,checkedIn: null == checkedIn ? _self.checkedIn : checkedIn // ignore: cast_nullable_to_non_nullable
as bool,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FlightStaff].
extension FlightStaffPatterns on FlightStaff {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlightStaff value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlightStaff() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlightStaff value)  $default,){
final _that = this;
switch (_that) {
case _FlightStaff():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlightStaff value)?  $default,){
final _that = this;
switch (_that) {
case _FlightStaff() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accountId,  String displayName,  List<String> identities,  bool checkedIn,  double? height,  double? weight,  int? gender,  String? nickname,  String? avatarUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlightStaff() when $default != null:
return $default(_that.accountId,_that.displayName,_that.identities,_that.checkedIn,_that.height,_that.weight,_that.gender,_that.nickname,_that.avatarUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accountId,  String displayName,  List<String> identities,  bool checkedIn,  double? height,  double? weight,  int? gender,  String? nickname,  String? avatarUrl)  $default,) {final _that = this;
switch (_that) {
case _FlightStaff():
return $default(_that.accountId,_that.displayName,_that.identities,_that.checkedIn,_that.height,_that.weight,_that.gender,_that.nickname,_that.avatarUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accountId,  String displayName,  List<String> identities,  bool checkedIn,  double? height,  double? weight,  int? gender,  String? nickname,  String? avatarUrl)?  $default,) {final _that = this;
switch (_that) {
case _FlightStaff() when $default != null:
return $default(_that.accountId,_that.displayName,_that.identities,_that.checkedIn,_that.height,_that.weight,_that.gender,_that.nickname,_that.avatarUrl);case _:
  return null;

}
}

}

/// @nodoc


class _FlightStaff extends FlightStaff {
  const _FlightStaff({required this.accountId, required this.displayName, required final  List<String> identities, required this.checkedIn, this.height, this.weight, this.gender, this.nickname, this.avatarUrl}): _identities = identities,super._();
  

@override final  String accountId;
@override final  String displayName;
 final  List<String> _identities;
@override List<String> get identities {
  if (_identities is EqualUnmodifiableListView) return _identities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_identities);
}

/// 当天是否已打卡。未打卡的员工不能上航班（超级管理员身份除外）。
@override final  bool checkedIn;
@override final  double? height;
@override final  double? weight;
@override final  int? gender;
@override final  String? nickname;
@override final  String? avatarUrl;

/// Create a copy of FlightStaff
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightStaffCopyWith<_FlightStaff> get copyWith => __$FlightStaffCopyWithImpl<_FlightStaff>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlightStaff&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&const DeepCollectionEquality().equals(other._identities, _identities)&&(identical(other.checkedIn, checkedIn) || other.checkedIn == checkedIn)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl));
}


@override
int get hashCode => Object.hash(runtimeType,accountId,displayName,const DeepCollectionEquality().hash(_identities),checkedIn,height,weight,gender,nickname,avatarUrl);

@override
String toString() {
  return 'FlightStaff(accountId: $accountId, displayName: $displayName, identities: $identities, checkedIn: $checkedIn, height: $height, weight: $weight, gender: $gender, nickname: $nickname, avatarUrl: $avatarUrl)';
}


}

/// @nodoc
abstract mixin class _$FlightStaffCopyWith<$Res> implements $FlightStaffCopyWith<$Res> {
  factory _$FlightStaffCopyWith(_FlightStaff value, $Res Function(_FlightStaff) _then) = __$FlightStaffCopyWithImpl;
@override @useResult
$Res call({
 String accountId, String displayName, List<String> identities, bool checkedIn, double? height, double? weight, int? gender, String? nickname, String? avatarUrl
});




}
/// @nodoc
class __$FlightStaffCopyWithImpl<$Res>
    implements _$FlightStaffCopyWith<$Res> {
  __$FlightStaffCopyWithImpl(this._self, this._then);

  final _FlightStaff _self;
  final $Res Function(_FlightStaff) _then;

/// Create a copy of FlightStaff
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountId = null,Object? displayName = null,Object? identities = null,Object? checkedIn = null,Object? height = freezed,Object? weight = freezed,Object? gender = freezed,Object? nickname = freezed,Object? avatarUrl = freezed,}) {
  return _then(_FlightStaff(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,identities: null == identities ? _self._identities : identities // ignore: cast_nullable_to_non_nullable
as List<String>,checkedIn: null == checkedIn ? _self.checkedIn : checkedIn // ignore: cast_nullable_to_non_nullable
as bool,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$PoolGuest {

/// 游客为参与记录 id，会员为逐轮参与 id。
 String get id; RosterMemberKind get kind; String? get bookingId;/// 会员 id（独立跳伞员 / 学生）。
 String? get fsId; String get name; double? get weightKg; int get cameraRequired; bool? get paid;
/// Create a copy of PoolGuest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PoolGuestCopyWith<PoolGuest> get copyWith => _$PoolGuestCopyWithImpl<PoolGuest>(this as PoolGuest, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PoolGuest&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.fsId, fsId) || other.fsId == fsId)&&(identical(other.name, name) || other.name == name)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.cameraRequired, cameraRequired) || other.cameraRequired == cameraRequired)&&(identical(other.paid, paid) || other.paid == paid));
}


@override
int get hashCode => Object.hash(runtimeType,id,kind,bookingId,fsId,name,weightKg,cameraRequired,paid);

@override
String toString() {
  return 'PoolGuest(id: $id, kind: $kind, bookingId: $bookingId, fsId: $fsId, name: $name, weightKg: $weightKg, cameraRequired: $cameraRequired, paid: $paid)';
}


}

/// @nodoc
abstract mixin class $PoolGuestCopyWith<$Res>  {
  factory $PoolGuestCopyWith(PoolGuest value, $Res Function(PoolGuest) _then) = _$PoolGuestCopyWithImpl;
@useResult
$Res call({
 String id, RosterMemberKind kind, String? bookingId, String? fsId, String name, double? weightKg, int cameraRequired, bool? paid
});




}
/// @nodoc
class _$PoolGuestCopyWithImpl<$Res>
    implements $PoolGuestCopyWith<$Res> {
  _$PoolGuestCopyWithImpl(this._self, this._then);

  final PoolGuest _self;
  final $Res Function(PoolGuest) _then;

/// Create a copy of PoolGuest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? bookingId = freezed,Object? fsId = freezed,Object? name = null,Object? weightKg = freezed,Object? cameraRequired = null,Object? paid = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as RosterMemberKind,bookingId: freezed == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String?,fsId: freezed == fsId ? _self.fsId : fsId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,weightKg: freezed == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double?,cameraRequired: null == cameraRequired ? _self.cameraRequired : cameraRequired // ignore: cast_nullable_to_non_nullable
as int,paid: freezed == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [PoolGuest].
extension PoolGuestPatterns on PoolGuest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PoolGuest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PoolGuest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PoolGuest value)  $default,){
final _that = this;
switch (_that) {
case _PoolGuest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PoolGuest value)?  $default,){
final _that = this;
switch (_that) {
case _PoolGuest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  RosterMemberKind kind,  String? bookingId,  String? fsId,  String name,  double? weightKg,  int cameraRequired,  bool? paid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PoolGuest() when $default != null:
return $default(_that.id,_that.kind,_that.bookingId,_that.fsId,_that.name,_that.weightKg,_that.cameraRequired,_that.paid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  RosterMemberKind kind,  String? bookingId,  String? fsId,  String name,  double? weightKg,  int cameraRequired,  bool? paid)  $default,) {final _that = this;
switch (_that) {
case _PoolGuest():
return $default(_that.id,_that.kind,_that.bookingId,_that.fsId,_that.name,_that.weightKg,_that.cameraRequired,_that.paid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  RosterMemberKind kind,  String? bookingId,  String? fsId,  String name,  double? weightKg,  int cameraRequired,  bool? paid)?  $default,) {final _that = this;
switch (_that) {
case _PoolGuest() when $default != null:
return $default(_that.id,_that.kind,_that.bookingId,_that.fsId,_that.name,_that.weightKg,_that.cameraRequired,_that.paid);case _:
  return null;

}
}

}

/// @nodoc


class _PoolGuest extends PoolGuest {
  const _PoolGuest({required this.id, required this.kind, this.bookingId, this.fsId, required this.name, this.weightKg, required this.cameraRequired, this.paid}): super._();
  

/// 游客为参与记录 id，会员为逐轮参与 id。
@override final  String id;
@override final  RosterMemberKind kind;
@override final  String? bookingId;
/// 会员 id（独立跳伞员 / 学生）。
@override final  String? fsId;
@override final  String name;
@override final  double? weightKg;
@override final  int cameraRequired;
@override final  bool? paid;

/// Create a copy of PoolGuest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PoolGuestCopyWith<_PoolGuest> get copyWith => __$PoolGuestCopyWithImpl<_PoolGuest>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PoolGuest&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.fsId, fsId) || other.fsId == fsId)&&(identical(other.name, name) || other.name == name)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.cameraRequired, cameraRequired) || other.cameraRequired == cameraRequired)&&(identical(other.paid, paid) || other.paid == paid));
}


@override
int get hashCode => Object.hash(runtimeType,id,kind,bookingId,fsId,name,weightKg,cameraRequired,paid);

@override
String toString() {
  return 'PoolGuest(id: $id, kind: $kind, bookingId: $bookingId, fsId: $fsId, name: $name, weightKg: $weightKg, cameraRequired: $cameraRequired, paid: $paid)';
}


}

/// @nodoc
abstract mixin class _$PoolGuestCopyWith<$Res> implements $PoolGuestCopyWith<$Res> {
  factory _$PoolGuestCopyWith(_PoolGuest value, $Res Function(_PoolGuest) _then) = __$PoolGuestCopyWithImpl;
@override @useResult
$Res call({
 String id, RosterMemberKind kind, String? bookingId, String? fsId, String name, double? weightKg, int cameraRequired, bool? paid
});




}
/// @nodoc
class __$PoolGuestCopyWithImpl<$Res>
    implements _$PoolGuestCopyWith<$Res> {
  __$PoolGuestCopyWithImpl(this._self, this._then);

  final _PoolGuest _self;
  final $Res Function(_PoolGuest) _then;

/// Create a copy of PoolGuest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? bookingId = freezed,Object? fsId = freezed,Object? name = null,Object? weightKg = freezed,Object? cameraRequired = null,Object? paid = freezed,}) {
  return _then(_PoolGuest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as RosterMemberKind,bookingId: freezed == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String?,fsId: freezed == fsId ? _self.fsId : fsId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,weightKg: freezed == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double?,cameraRequired: null == cameraRequired ? _self.cameraRequired : cameraRequired // ignore: cast_nullable_to_non_nullable
as int,paid: freezed == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

/// @nodoc
mixin _$FlightPool {

 List<PoolGuest> get guests; List<FlightStaff> get staff;
/// Create a copy of FlightPool
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightPoolCopyWith<FlightPool> get copyWith => _$FlightPoolCopyWithImpl<FlightPool>(this as FlightPool, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlightPool&&const DeepCollectionEquality().equals(other.guests, guests)&&const DeepCollectionEquality().equals(other.staff, staff));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(guests),const DeepCollectionEquality().hash(staff));

@override
String toString() {
  return 'FlightPool(guests: $guests, staff: $staff)';
}


}

/// @nodoc
abstract mixin class $FlightPoolCopyWith<$Res>  {
  factory $FlightPoolCopyWith(FlightPool value, $Res Function(FlightPool) _then) = _$FlightPoolCopyWithImpl;
@useResult
$Res call({
 List<PoolGuest> guests, List<FlightStaff> staff
});




}
/// @nodoc
class _$FlightPoolCopyWithImpl<$Res>
    implements $FlightPoolCopyWith<$Res> {
  _$FlightPoolCopyWithImpl(this._self, this._then);

  final FlightPool _self;
  final $Res Function(FlightPool) _then;

/// Create a copy of FlightPool
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? guests = null,Object? staff = null,}) {
  return _then(_self.copyWith(
guests: null == guests ? _self.guests : guests // ignore: cast_nullable_to_non_nullable
as List<PoolGuest>,staff: null == staff ? _self.staff : staff // ignore: cast_nullable_to_non_nullable
as List<FlightStaff>,
  ));
}

}


/// Adds pattern-matching-related methods to [FlightPool].
extension FlightPoolPatterns on FlightPool {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlightPool value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlightPool() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlightPool value)  $default,){
final _that = this;
switch (_that) {
case _FlightPool():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlightPool value)?  $default,){
final _that = this;
switch (_that) {
case _FlightPool() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PoolGuest> guests,  List<FlightStaff> staff)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlightPool() when $default != null:
return $default(_that.guests,_that.staff);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PoolGuest> guests,  List<FlightStaff> staff)  $default,) {final _that = this;
switch (_that) {
case _FlightPool():
return $default(_that.guests,_that.staff);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PoolGuest> guests,  List<FlightStaff> staff)?  $default,) {final _that = this;
switch (_that) {
case _FlightPool() when $default != null:
return $default(_that.guests,_that.staff);case _:
  return null;

}
}

}

/// @nodoc


class _FlightPool implements FlightPool {
  const _FlightPool({required final  List<PoolGuest> guests, required final  List<FlightStaff> staff}): _guests = guests,_staff = staff;
  

 final  List<PoolGuest> _guests;
@override List<PoolGuest> get guests {
  if (_guests is EqualUnmodifiableListView) return _guests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_guests);
}

 final  List<FlightStaff> _staff;
@override List<FlightStaff> get staff {
  if (_staff is EqualUnmodifiableListView) return _staff;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_staff);
}


/// Create a copy of FlightPool
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightPoolCopyWith<_FlightPool> get copyWith => __$FlightPoolCopyWithImpl<_FlightPool>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlightPool&&const DeepCollectionEquality().equals(other._guests, _guests)&&const DeepCollectionEquality().equals(other._staff, _staff));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_guests),const DeepCollectionEquality().hash(_staff));

@override
String toString() {
  return 'FlightPool(guests: $guests, staff: $staff)';
}


}

/// @nodoc
abstract mixin class _$FlightPoolCopyWith<$Res> implements $FlightPoolCopyWith<$Res> {
  factory _$FlightPoolCopyWith(_FlightPool value, $Res Function(_FlightPool) _then) = __$FlightPoolCopyWithImpl;
@override @useResult
$Res call({
 List<PoolGuest> guests, List<FlightStaff> staff
});




}
/// @nodoc
class __$FlightPoolCopyWithImpl<$Res>
    implements _$FlightPoolCopyWith<$Res> {
  __$FlightPoolCopyWithImpl(this._self, this._then);

  final _FlightPool _self;
  final $Res Function(_FlightPool) _then;

/// Create a copy of FlightPool
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? guests = null,Object? staff = null,}) {
  return _then(_FlightPool(
guests: null == guests ? _self._guests : guests // ignore: cast_nullable_to_non_nullable
as List<PoolGuest>,staff: null == staff ? _self._staff : staff // ignore: cast_nullable_to_non_nullable
as List<FlightStaff>,
  ));
}


}

/// @nodoc
mixin _$PoolSelection {

 List<PoolGuest> get guests; List<StaffAssignment> get staff;/// 顾客 id / 员工账号 id → 新成员的名单 id。
 Map<String, String> get memberIds;/// 每张占位卡的名单 id。
 List<String> get placeholderIds;
/// Create a copy of PoolSelection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PoolSelectionCopyWith<PoolSelection> get copyWith => _$PoolSelectionCopyWithImpl<PoolSelection>(this as PoolSelection, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PoolSelection&&const DeepCollectionEquality().equals(other.guests, guests)&&const DeepCollectionEquality().equals(other.staff, staff)&&const DeepCollectionEquality().equals(other.memberIds, memberIds)&&const DeepCollectionEquality().equals(other.placeholderIds, placeholderIds));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(guests),const DeepCollectionEquality().hash(staff),const DeepCollectionEquality().hash(memberIds),const DeepCollectionEquality().hash(placeholderIds));

@override
String toString() {
  return 'PoolSelection(guests: $guests, staff: $staff, memberIds: $memberIds, placeholderIds: $placeholderIds)';
}


}

/// @nodoc
abstract mixin class $PoolSelectionCopyWith<$Res>  {
  factory $PoolSelectionCopyWith(PoolSelection value, $Res Function(PoolSelection) _then) = _$PoolSelectionCopyWithImpl;
@useResult
$Res call({
 List<PoolGuest> guests, List<StaffAssignment> staff, Map<String, String> memberIds, List<String> placeholderIds
});




}
/// @nodoc
class _$PoolSelectionCopyWithImpl<$Res>
    implements $PoolSelectionCopyWith<$Res> {
  _$PoolSelectionCopyWithImpl(this._self, this._then);

  final PoolSelection _self;
  final $Res Function(PoolSelection) _then;

/// Create a copy of PoolSelection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? guests = null,Object? staff = null,Object? memberIds = null,Object? placeholderIds = null,}) {
  return _then(_self.copyWith(
guests: null == guests ? _self.guests : guests // ignore: cast_nullable_to_non_nullable
as List<PoolGuest>,staff: null == staff ? _self.staff : staff // ignore: cast_nullable_to_non_nullable
as List<StaffAssignment>,memberIds: null == memberIds ? _self.memberIds : memberIds // ignore: cast_nullable_to_non_nullable
as Map<String, String>,placeholderIds: null == placeholderIds ? _self.placeholderIds : placeholderIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [PoolSelection].
extension PoolSelectionPatterns on PoolSelection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PoolSelection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PoolSelection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PoolSelection value)  $default,){
final _that = this;
switch (_that) {
case _PoolSelection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PoolSelection value)?  $default,){
final _that = this;
switch (_that) {
case _PoolSelection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PoolGuest> guests,  List<StaffAssignment> staff,  Map<String, String> memberIds,  List<String> placeholderIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PoolSelection() when $default != null:
return $default(_that.guests,_that.staff,_that.memberIds,_that.placeholderIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PoolGuest> guests,  List<StaffAssignment> staff,  Map<String, String> memberIds,  List<String> placeholderIds)  $default,) {final _that = this;
switch (_that) {
case _PoolSelection():
return $default(_that.guests,_that.staff,_that.memberIds,_that.placeholderIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PoolGuest> guests,  List<StaffAssignment> staff,  Map<String, String> memberIds,  List<String> placeholderIds)?  $default,) {final _that = this;
switch (_that) {
case _PoolSelection() when $default != null:
return $default(_that.guests,_that.staff,_that.memberIds,_that.placeholderIds);case _:
  return null;

}
}

}

/// @nodoc


class _PoolSelection implements PoolSelection {
  const _PoolSelection({required final  List<PoolGuest> guests, required final  List<StaffAssignment> staff, required final  Map<String, String> memberIds, required final  List<String> placeholderIds}): _guests = guests,_staff = staff,_memberIds = memberIds,_placeholderIds = placeholderIds;
  

 final  List<PoolGuest> _guests;
@override List<PoolGuest> get guests {
  if (_guests is EqualUnmodifiableListView) return _guests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_guests);
}

 final  List<StaffAssignment> _staff;
@override List<StaffAssignment> get staff {
  if (_staff is EqualUnmodifiableListView) return _staff;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_staff);
}

/// 顾客 id / 员工账号 id → 新成员的名单 id。
 final  Map<String, String> _memberIds;
/// 顾客 id / 员工账号 id → 新成员的名单 id。
@override Map<String, String> get memberIds {
  if (_memberIds is EqualUnmodifiableMapView) return _memberIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_memberIds);
}

/// 每张占位卡的名单 id。
 final  List<String> _placeholderIds;
/// 每张占位卡的名单 id。
@override List<String> get placeholderIds {
  if (_placeholderIds is EqualUnmodifiableListView) return _placeholderIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_placeholderIds);
}


/// Create a copy of PoolSelection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PoolSelectionCopyWith<_PoolSelection> get copyWith => __$PoolSelectionCopyWithImpl<_PoolSelection>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PoolSelection&&const DeepCollectionEquality().equals(other._guests, _guests)&&const DeepCollectionEquality().equals(other._staff, _staff)&&const DeepCollectionEquality().equals(other._memberIds, _memberIds)&&const DeepCollectionEquality().equals(other._placeholderIds, _placeholderIds));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_guests),const DeepCollectionEquality().hash(_staff),const DeepCollectionEquality().hash(_memberIds),const DeepCollectionEquality().hash(_placeholderIds));

@override
String toString() {
  return 'PoolSelection(guests: $guests, staff: $staff, memberIds: $memberIds, placeholderIds: $placeholderIds)';
}


}

/// @nodoc
abstract mixin class _$PoolSelectionCopyWith<$Res> implements $PoolSelectionCopyWith<$Res> {
  factory _$PoolSelectionCopyWith(_PoolSelection value, $Res Function(_PoolSelection) _then) = __$PoolSelectionCopyWithImpl;
@override @useResult
$Res call({
 List<PoolGuest> guests, List<StaffAssignment> staff, Map<String, String> memberIds, List<String> placeholderIds
});




}
/// @nodoc
class __$PoolSelectionCopyWithImpl<$Res>
    implements _$PoolSelectionCopyWith<$Res> {
  __$PoolSelectionCopyWithImpl(this._self, this._then);

  final _PoolSelection _self;
  final $Res Function(_PoolSelection) _then;

/// Create a copy of PoolSelection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? guests = null,Object? staff = null,Object? memberIds = null,Object? placeholderIds = null,}) {
  return _then(_PoolSelection(
guests: null == guests ? _self._guests : guests // ignore: cast_nullable_to_non_nullable
as List<PoolGuest>,staff: null == staff ? _self._staff : staff // ignore: cast_nullable_to_non_nullable
as List<StaffAssignment>,memberIds: null == memberIds ? _self._memberIds : memberIds // ignore: cast_nullable_to_non_nullable
as Map<String, String>,placeholderIds: null == placeholderIds ? _self._placeholderIds : placeholderIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$StaffAssignment {

 FlightStaff get staff; String get identity; bool get boarding; double get weightKg;
/// Create a copy of StaffAssignment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffAssignmentCopyWith<StaffAssignment> get copyWith => _$StaffAssignmentCopyWithImpl<StaffAssignment>(this as StaffAssignment, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffAssignment&&(identical(other.staff, staff) || other.staff == staff)&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.boarding, boarding) || other.boarding == boarding)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg));
}


@override
int get hashCode => Object.hash(runtimeType,staff,identity,boarding,weightKg);

@override
String toString() {
  return 'StaffAssignment(staff: $staff, identity: $identity, boarding: $boarding, weightKg: $weightKg)';
}


}

/// @nodoc
abstract mixin class $StaffAssignmentCopyWith<$Res>  {
  factory $StaffAssignmentCopyWith(StaffAssignment value, $Res Function(StaffAssignment) _then) = _$StaffAssignmentCopyWithImpl;
@useResult
$Res call({
 FlightStaff staff, String identity, bool boarding, double weightKg
});


$FlightStaffCopyWith<$Res> get staff;

}
/// @nodoc
class _$StaffAssignmentCopyWithImpl<$Res>
    implements $StaffAssignmentCopyWith<$Res> {
  _$StaffAssignmentCopyWithImpl(this._self, this._then);

  final StaffAssignment _self;
  final $Res Function(StaffAssignment) _then;

/// Create a copy of StaffAssignment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? staff = null,Object? identity = null,Object? boarding = null,Object? weightKg = null,}) {
  return _then(_self.copyWith(
staff: null == staff ? _self.staff : staff // ignore: cast_nullable_to_non_nullable
as FlightStaff,identity: null == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as String,boarding: null == boarding ? _self.boarding : boarding // ignore: cast_nullable_to_non_nullable
as bool,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of StaffAssignment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FlightStaffCopyWith<$Res> get staff {
  
  return $FlightStaffCopyWith<$Res>(_self.staff, (value) {
    return _then(_self.copyWith(staff: value));
  });
}
}


/// Adds pattern-matching-related methods to [StaffAssignment].
extension StaffAssignmentPatterns on StaffAssignment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffAssignment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffAssignment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffAssignment value)  $default,){
final _that = this;
switch (_that) {
case _StaffAssignment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffAssignment value)?  $default,){
final _that = this;
switch (_that) {
case _StaffAssignment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FlightStaff staff,  String identity,  bool boarding,  double weightKg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffAssignment() when $default != null:
return $default(_that.staff,_that.identity,_that.boarding,_that.weightKg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FlightStaff staff,  String identity,  bool boarding,  double weightKg)  $default,) {final _that = this;
switch (_that) {
case _StaffAssignment():
return $default(_that.staff,_that.identity,_that.boarding,_that.weightKg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FlightStaff staff,  String identity,  bool boarding,  double weightKg)?  $default,) {final _that = this;
switch (_that) {
case _StaffAssignment() when $default != null:
return $default(_that.staff,_that.identity,_that.boarding,_that.weightKg);case _:
  return null;

}
}

}

/// @nodoc


class _StaffAssignment implements StaffAssignment {
  const _StaffAssignment({required this.staff, required this.identity, required this.boarding, required this.weightKg});
  

@override final  FlightStaff staff;
@override final  String identity;
@override final  bool boarding;
@override final  double weightKg;

/// Create a copy of StaffAssignment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffAssignmentCopyWith<_StaffAssignment> get copyWith => __$StaffAssignmentCopyWithImpl<_StaffAssignment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffAssignment&&(identical(other.staff, staff) || other.staff == staff)&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.boarding, boarding) || other.boarding == boarding)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg));
}


@override
int get hashCode => Object.hash(runtimeType,staff,identity,boarding,weightKg);

@override
String toString() {
  return 'StaffAssignment(staff: $staff, identity: $identity, boarding: $boarding, weightKg: $weightKg)';
}


}

/// @nodoc
abstract mixin class _$StaffAssignmentCopyWith<$Res> implements $StaffAssignmentCopyWith<$Res> {
  factory _$StaffAssignmentCopyWith(_StaffAssignment value, $Res Function(_StaffAssignment) _then) = __$StaffAssignmentCopyWithImpl;
@override @useResult
$Res call({
 FlightStaff staff, String identity, bool boarding, double weightKg
});


@override $FlightStaffCopyWith<$Res> get staff;

}
/// @nodoc
class __$StaffAssignmentCopyWithImpl<$Res>
    implements _$StaffAssignmentCopyWith<$Res> {
  __$StaffAssignmentCopyWithImpl(this._self, this._then);

  final _StaffAssignment _self;
  final $Res Function(_StaffAssignment) _then;

/// Create a copy of StaffAssignment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? staff = null,Object? identity = null,Object? boarding = null,Object? weightKg = null,}) {
  return _then(_StaffAssignment(
staff: null == staff ? _self.staff : staff // ignore: cast_nullable_to_non_nullable
as FlightStaff,identity: null == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as String,boarding: null == boarding ? _self.boarding : boarding // ignore: cast_nullable_to_non_nullable
as bool,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of StaffAssignment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FlightStaffCopyWith<$Res> get staff {
  
  return $FlightStaffCopyWith<$Res>(_self.staff, (value) {
    return _then(_self.copyWith(staff: value));
  });
}
}

// dart format on
