// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pool_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FlightStaffDto {

 String get accountId; String get displayName; List<String> get identities; bool get checkedIn; double? get height; double? get weight; int? get gender; String? get nickname;@JsonKey(name: "avatarURL") String? get avatarUrl;
/// Create a copy of FlightStaffDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightStaffDtoCopyWith<FlightStaffDto> get copyWith => _$FlightStaffDtoCopyWithImpl<FlightStaffDto>(this as FlightStaffDto, _$identity);

  /// Serializes this FlightStaffDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlightStaffDto&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&const DeepCollectionEquality().equals(other.identities, identities)&&(identical(other.checkedIn, checkedIn) || other.checkedIn == checkedIn)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accountId,displayName,const DeepCollectionEquality().hash(identities),checkedIn,height,weight,gender,nickname,avatarUrl);

@override
String toString() {
  return 'FlightStaffDto(accountId: $accountId, displayName: $displayName, identities: $identities, checkedIn: $checkedIn, height: $height, weight: $weight, gender: $gender, nickname: $nickname, avatarUrl: $avatarUrl)';
}


}

/// @nodoc
abstract mixin class $FlightStaffDtoCopyWith<$Res>  {
  factory $FlightStaffDtoCopyWith(FlightStaffDto value, $Res Function(FlightStaffDto) _then) = _$FlightStaffDtoCopyWithImpl;
@useResult
$Res call({
 String accountId, String displayName, List<String> identities, bool checkedIn, double? height, double? weight, int? gender, String? nickname,@JsonKey(name: "avatarURL") String? avatarUrl
});




}
/// @nodoc
class _$FlightStaffDtoCopyWithImpl<$Res>
    implements $FlightStaffDtoCopyWith<$Res> {
  _$FlightStaffDtoCopyWithImpl(this._self, this._then);

  final FlightStaffDto _self;
  final $Res Function(FlightStaffDto) _then;

/// Create a copy of FlightStaffDto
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


/// Adds pattern-matching-related methods to [FlightStaffDto].
extension FlightStaffDtoPatterns on FlightStaffDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlightStaffDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlightStaffDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlightStaffDto value)  $default,){
final _that = this;
switch (_that) {
case _FlightStaffDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlightStaffDto value)?  $default,){
final _that = this;
switch (_that) {
case _FlightStaffDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accountId,  String displayName,  List<String> identities,  bool checkedIn,  double? height,  double? weight,  int? gender,  String? nickname, @JsonKey(name: "avatarURL")  String? avatarUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlightStaffDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accountId,  String displayName,  List<String> identities,  bool checkedIn,  double? height,  double? weight,  int? gender,  String? nickname, @JsonKey(name: "avatarURL")  String? avatarUrl)  $default,) {final _that = this;
switch (_that) {
case _FlightStaffDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accountId,  String displayName,  List<String> identities,  bool checkedIn,  double? height,  double? weight,  int? gender,  String? nickname, @JsonKey(name: "avatarURL")  String? avatarUrl)?  $default,) {final _that = this;
switch (_that) {
case _FlightStaffDto() when $default != null:
return $default(_that.accountId,_that.displayName,_that.identities,_that.checkedIn,_that.height,_that.weight,_that.gender,_that.nickname,_that.avatarUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FlightStaffDto extends FlightStaffDto {
  const _FlightStaffDto({required this.accountId, this.displayName = "", final  List<String> identities = const <String>[], this.checkedIn = false, this.height, this.weight, this.gender, this.nickname, @JsonKey(name: "avatarURL") this.avatarUrl}): _identities = identities,super._();
  factory _FlightStaffDto.fromJson(Map<String, dynamic> json) => _$FlightStaffDtoFromJson(json);

@override final  String accountId;
@override@JsonKey() final  String displayName;
 final  List<String> _identities;
@override@JsonKey() List<String> get identities {
  if (_identities is EqualUnmodifiableListView) return _identities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_identities);
}

@override@JsonKey() final  bool checkedIn;
@override final  double? height;
@override final  double? weight;
@override final  int? gender;
@override final  String? nickname;
@override@JsonKey(name: "avatarURL") final  String? avatarUrl;

/// Create a copy of FlightStaffDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightStaffDtoCopyWith<_FlightStaffDto> get copyWith => __$FlightStaffDtoCopyWithImpl<_FlightStaffDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlightStaffDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlightStaffDto&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&const DeepCollectionEquality().equals(other._identities, _identities)&&(identical(other.checkedIn, checkedIn) || other.checkedIn == checkedIn)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accountId,displayName,const DeepCollectionEquality().hash(_identities),checkedIn,height,weight,gender,nickname,avatarUrl);

@override
String toString() {
  return 'FlightStaffDto(accountId: $accountId, displayName: $displayName, identities: $identities, checkedIn: $checkedIn, height: $height, weight: $weight, gender: $gender, nickname: $nickname, avatarUrl: $avatarUrl)';
}


}

/// @nodoc
abstract mixin class _$FlightStaffDtoCopyWith<$Res> implements $FlightStaffDtoCopyWith<$Res> {
  factory _$FlightStaffDtoCopyWith(_FlightStaffDto value, $Res Function(_FlightStaffDto) _then) = __$FlightStaffDtoCopyWithImpl;
@override @useResult
$Res call({
 String accountId, String displayName, List<String> identities, bool checkedIn, double? height, double? weight, int? gender, String? nickname,@JsonKey(name: "avatarURL") String? avatarUrl
});




}
/// @nodoc
class __$FlightStaffDtoCopyWithImpl<$Res>
    implements _$FlightStaffDtoCopyWith<$Res> {
  __$FlightStaffDtoCopyWithImpl(this._self, this._then);

  final _FlightStaffDto _self;
  final $Res Function(_FlightStaffDto) _then;

/// Create a copy of FlightStaffDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountId = null,Object? displayName = null,Object? identities = null,Object? checkedIn = null,Object? height = freezed,Object? weight = freezed,Object? gender = freezed,Object? nickname = freezed,Object? avatarUrl = freezed,}) {
  return _then(_FlightStaffDto(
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
mixin _$VisitorParticipationDto {

 String get participationId; String get bookingId; String get customerName; double? get weight; bool get paid; String? get paymentConfirmedAt; String get state; String? get admittedAt; bool get documentsConfirmed; int get cameraRequired;
/// Create a copy of VisitorParticipationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitorParticipationDtoCopyWith<VisitorParticipationDto> get copyWith => _$VisitorParticipationDtoCopyWithImpl<VisitorParticipationDto>(this as VisitorParticipationDto, _$identity);

  /// Serializes this VisitorParticipationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitorParticipationDto&&(identical(other.participationId, participationId) || other.participationId == participationId)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.paymentConfirmedAt, paymentConfirmedAt) || other.paymentConfirmedAt == paymentConfirmedAt)&&(identical(other.state, state) || other.state == state)&&(identical(other.admittedAt, admittedAt) || other.admittedAt == admittedAt)&&(identical(other.documentsConfirmed, documentsConfirmed) || other.documentsConfirmed == documentsConfirmed)&&(identical(other.cameraRequired, cameraRequired) || other.cameraRequired == cameraRequired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,participationId,bookingId,customerName,weight,paid,paymentConfirmedAt,state,admittedAt,documentsConfirmed,cameraRequired);

@override
String toString() {
  return 'VisitorParticipationDto(participationId: $participationId, bookingId: $bookingId, customerName: $customerName, weight: $weight, paid: $paid, paymentConfirmedAt: $paymentConfirmedAt, state: $state, admittedAt: $admittedAt, documentsConfirmed: $documentsConfirmed, cameraRequired: $cameraRequired)';
}


}

/// @nodoc
abstract mixin class $VisitorParticipationDtoCopyWith<$Res>  {
  factory $VisitorParticipationDtoCopyWith(VisitorParticipationDto value, $Res Function(VisitorParticipationDto) _then) = _$VisitorParticipationDtoCopyWithImpl;
@useResult
$Res call({
 String participationId, String bookingId, String customerName, double? weight, bool paid, String? paymentConfirmedAt, String state, String? admittedAt, bool documentsConfirmed, int cameraRequired
});




}
/// @nodoc
class _$VisitorParticipationDtoCopyWithImpl<$Res>
    implements $VisitorParticipationDtoCopyWith<$Res> {
  _$VisitorParticipationDtoCopyWithImpl(this._self, this._then);

  final VisitorParticipationDto _self;
  final $Res Function(VisitorParticipationDto) _then;

/// Create a copy of VisitorParticipationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? participationId = null,Object? bookingId = null,Object? customerName = null,Object? weight = freezed,Object? paid = null,Object? paymentConfirmedAt = freezed,Object? state = null,Object? admittedAt = freezed,Object? documentsConfirmed = null,Object? cameraRequired = null,}) {
  return _then(_self.copyWith(
participationId: null == participationId ? _self.participationId : participationId // ignore: cast_nullable_to_non_nullable
as String,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as bool,paymentConfirmedAt: freezed == paymentConfirmedAt ? _self.paymentConfirmedAt : paymentConfirmedAt // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,admittedAt: freezed == admittedAt ? _self.admittedAt : admittedAt // ignore: cast_nullable_to_non_nullable
as String?,documentsConfirmed: null == documentsConfirmed ? _self.documentsConfirmed : documentsConfirmed // ignore: cast_nullable_to_non_nullable
as bool,cameraRequired: null == cameraRequired ? _self.cameraRequired : cameraRequired // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [VisitorParticipationDto].
extension VisitorParticipationDtoPatterns on VisitorParticipationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VisitorParticipationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VisitorParticipationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VisitorParticipationDto value)  $default,){
final _that = this;
switch (_that) {
case _VisitorParticipationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VisitorParticipationDto value)?  $default,){
final _that = this;
switch (_that) {
case _VisitorParticipationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String participationId,  String bookingId,  String customerName,  double? weight,  bool paid,  String? paymentConfirmedAt,  String state,  String? admittedAt,  bool documentsConfirmed,  int cameraRequired)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VisitorParticipationDto() when $default != null:
return $default(_that.participationId,_that.bookingId,_that.customerName,_that.weight,_that.paid,_that.paymentConfirmedAt,_that.state,_that.admittedAt,_that.documentsConfirmed,_that.cameraRequired);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String participationId,  String bookingId,  String customerName,  double? weight,  bool paid,  String? paymentConfirmedAt,  String state,  String? admittedAt,  bool documentsConfirmed,  int cameraRequired)  $default,) {final _that = this;
switch (_that) {
case _VisitorParticipationDto():
return $default(_that.participationId,_that.bookingId,_that.customerName,_that.weight,_that.paid,_that.paymentConfirmedAt,_that.state,_that.admittedAt,_that.documentsConfirmed,_that.cameraRequired);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String participationId,  String bookingId,  String customerName,  double? weight,  bool paid,  String? paymentConfirmedAt,  String state,  String? admittedAt,  bool documentsConfirmed,  int cameraRequired)?  $default,) {final _that = this;
switch (_that) {
case _VisitorParticipationDto() when $default != null:
return $default(_that.participationId,_that.bookingId,_that.customerName,_that.weight,_that.paid,_that.paymentConfirmedAt,_that.state,_that.admittedAt,_that.documentsConfirmed,_that.cameraRequired);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VisitorParticipationDto extends VisitorParticipationDto {
  const _VisitorParticipationDto({required this.participationId, required this.bookingId, this.customerName = "", this.weight, this.paid = false, this.paymentConfirmedAt, this.state = "", this.admittedAt, this.documentsConfirmed = false, this.cameraRequired = 0}): super._();
  factory _VisitorParticipationDto.fromJson(Map<String, dynamic> json) => _$VisitorParticipationDtoFromJson(json);

@override final  String participationId;
@override final  String bookingId;
@override@JsonKey() final  String customerName;
@override final  double? weight;
@override@JsonKey() final  bool paid;
@override final  String? paymentConfirmedAt;
@override@JsonKey() final  String state;
@override final  String? admittedAt;
@override@JsonKey() final  bool documentsConfirmed;
@override@JsonKey() final  int cameraRequired;

/// Create a copy of VisitorParticipationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VisitorParticipationDtoCopyWith<_VisitorParticipationDto> get copyWith => __$VisitorParticipationDtoCopyWithImpl<_VisitorParticipationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VisitorParticipationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VisitorParticipationDto&&(identical(other.participationId, participationId) || other.participationId == participationId)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.paymentConfirmedAt, paymentConfirmedAt) || other.paymentConfirmedAt == paymentConfirmedAt)&&(identical(other.state, state) || other.state == state)&&(identical(other.admittedAt, admittedAt) || other.admittedAt == admittedAt)&&(identical(other.documentsConfirmed, documentsConfirmed) || other.documentsConfirmed == documentsConfirmed)&&(identical(other.cameraRequired, cameraRequired) || other.cameraRequired == cameraRequired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,participationId,bookingId,customerName,weight,paid,paymentConfirmedAt,state,admittedAt,documentsConfirmed,cameraRequired);

@override
String toString() {
  return 'VisitorParticipationDto(participationId: $participationId, bookingId: $bookingId, customerName: $customerName, weight: $weight, paid: $paid, paymentConfirmedAt: $paymentConfirmedAt, state: $state, admittedAt: $admittedAt, documentsConfirmed: $documentsConfirmed, cameraRequired: $cameraRequired)';
}


}

/// @nodoc
abstract mixin class _$VisitorParticipationDtoCopyWith<$Res> implements $VisitorParticipationDtoCopyWith<$Res> {
  factory _$VisitorParticipationDtoCopyWith(_VisitorParticipationDto value, $Res Function(_VisitorParticipationDto) _then) = __$VisitorParticipationDtoCopyWithImpl;
@override @useResult
$Res call({
 String participationId, String bookingId, String customerName, double? weight, bool paid, String? paymentConfirmedAt, String state, String? admittedAt, bool documentsConfirmed, int cameraRequired
});




}
/// @nodoc
class __$VisitorParticipationDtoCopyWithImpl<$Res>
    implements _$VisitorParticipationDtoCopyWith<$Res> {
  __$VisitorParticipationDtoCopyWithImpl(this._self, this._then);

  final _VisitorParticipationDto _self;
  final $Res Function(_VisitorParticipationDto) _then;

/// Create a copy of VisitorParticipationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? participationId = null,Object? bookingId = null,Object? customerName = null,Object? weight = freezed,Object? paid = null,Object? paymentConfirmedAt = freezed,Object? state = null,Object? admittedAt = freezed,Object? documentsConfirmed = null,Object? cameraRequired = null,}) {
  return _then(_VisitorParticipationDto(
participationId: null == participationId ? _self.participationId : participationId // ignore: cast_nullable_to_non_nullable
as String,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as bool,paymentConfirmedAt: freezed == paymentConfirmedAt ? _self.paymentConfirmedAt : paymentConfirmedAt // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,admittedAt: freezed == admittedAt ? _self.admittedAt : admittedAt // ignore: cast_nullable_to_non_nullable
as String?,documentsConfirmed: null == documentsConfirmed ? _self.documentsConfirmed : documentsConfirmed // ignore: cast_nullable_to_non_nullable
as bool,cameraRequired: null == cameraRequired ? _self.cameraRequired : cameraRequired // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MemberParticipationDto {

 String get id; String get memberId; String get registrationType; String get name; double? get weightKg; String? get nickname;
/// Create a copy of MemberParticipationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberParticipationDtoCopyWith<MemberParticipationDto> get copyWith => _$MemberParticipationDtoCopyWithImpl<MemberParticipationDto>(this as MemberParticipationDto, _$identity);

  /// Serializes this MemberParticipationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberParticipationDto&&(identical(other.id, id) || other.id == id)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.registrationType, registrationType) || other.registrationType == registrationType)&&(identical(other.name, name) || other.name == name)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.nickname, nickname) || other.nickname == nickname));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,memberId,registrationType,name,weightKg,nickname);

@override
String toString() {
  return 'MemberParticipationDto(id: $id, memberId: $memberId, registrationType: $registrationType, name: $name, weightKg: $weightKg, nickname: $nickname)';
}


}

/// @nodoc
abstract mixin class $MemberParticipationDtoCopyWith<$Res>  {
  factory $MemberParticipationDtoCopyWith(MemberParticipationDto value, $Res Function(MemberParticipationDto) _then) = _$MemberParticipationDtoCopyWithImpl;
@useResult
$Res call({
 String id, String memberId, String registrationType, String name, double? weightKg, String? nickname
});




}
/// @nodoc
class _$MemberParticipationDtoCopyWithImpl<$Res>
    implements $MemberParticipationDtoCopyWith<$Res> {
  _$MemberParticipationDtoCopyWithImpl(this._self, this._then);

  final MemberParticipationDto _self;
  final $Res Function(MemberParticipationDto) _then;

/// Create a copy of MemberParticipationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? memberId = null,Object? registrationType = null,Object? name = null,Object? weightKg = freezed,Object? nickname = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,registrationType: null == registrationType ? _self.registrationType : registrationType // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,weightKg: freezed == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double?,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberParticipationDto].
extension MemberParticipationDtoPatterns on MemberParticipationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberParticipationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberParticipationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberParticipationDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberParticipationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberParticipationDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberParticipationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String memberId,  String registrationType,  String name,  double? weightKg,  String? nickname)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberParticipationDto() when $default != null:
return $default(_that.id,_that.memberId,_that.registrationType,_that.name,_that.weightKg,_that.nickname);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String memberId,  String registrationType,  String name,  double? weightKg,  String? nickname)  $default,) {final _that = this;
switch (_that) {
case _MemberParticipationDto():
return $default(_that.id,_that.memberId,_that.registrationType,_that.name,_that.weightKg,_that.nickname);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String memberId,  String registrationType,  String name,  double? weightKg,  String? nickname)?  $default,) {final _that = this;
switch (_that) {
case _MemberParticipationDto() when $default != null:
return $default(_that.id,_that.memberId,_that.registrationType,_that.name,_that.weightKg,_that.nickname);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberParticipationDto extends MemberParticipationDto {
  const _MemberParticipationDto({required this.id, required this.memberId, this.registrationType = "", this.name = "", this.weightKg, this.nickname}): super._();
  factory _MemberParticipationDto.fromJson(Map<String, dynamic> json) => _$MemberParticipationDtoFromJson(json);

@override final  String id;
@override final  String memberId;
@override@JsonKey() final  String registrationType;
@override@JsonKey() final  String name;
@override final  double? weightKg;
@override final  String? nickname;

/// Create a copy of MemberParticipationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberParticipationDtoCopyWith<_MemberParticipationDto> get copyWith => __$MemberParticipationDtoCopyWithImpl<_MemberParticipationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberParticipationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberParticipationDto&&(identical(other.id, id) || other.id == id)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.registrationType, registrationType) || other.registrationType == registrationType)&&(identical(other.name, name) || other.name == name)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.nickname, nickname) || other.nickname == nickname));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,memberId,registrationType,name,weightKg,nickname);

@override
String toString() {
  return 'MemberParticipationDto(id: $id, memberId: $memberId, registrationType: $registrationType, name: $name, weightKg: $weightKg, nickname: $nickname)';
}


}

/// @nodoc
abstract mixin class _$MemberParticipationDtoCopyWith<$Res> implements $MemberParticipationDtoCopyWith<$Res> {
  factory _$MemberParticipationDtoCopyWith(_MemberParticipationDto value, $Res Function(_MemberParticipationDto) _then) = __$MemberParticipationDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String memberId, String registrationType, String name, double? weightKg, String? nickname
});




}
/// @nodoc
class __$MemberParticipationDtoCopyWithImpl<$Res>
    implements _$MemberParticipationDtoCopyWith<$Res> {
  __$MemberParticipationDtoCopyWithImpl(this._self, this._then);

  final _MemberParticipationDto _self;
  final $Res Function(_MemberParticipationDto) _then;

/// Create a copy of MemberParticipationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? memberId = null,Object? registrationType = null,Object? name = null,Object? weightKg = freezed,Object? nickname = freezed,}) {
  return _then(_MemberParticipationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,registrationType: null == registrationType ? _self.registrationType : registrationType // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,weightKg: freezed == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double?,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
