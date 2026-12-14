// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flight_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FlightDto {

 String get flightId; int get flightNumber; String get businessDate; String get baseName; String get aircraftName; String get baseId; String get aircraftId; String? get movementAt; String? get departureAt; String? get expectedReturnAt; int get flightHeight; int get maximumPeople; double get maximumLoadKg; int get requiredPilots; bool get includesPilotWeight; bool get includesEquipmentWeight; double get equipmentWeightKg; String get phase; int get cancellationStatus; int get revision;
/// Create a copy of FlightDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightDtoCopyWith<FlightDto> get copyWith => _$FlightDtoCopyWithImpl<FlightDto>(this as FlightDto, _$identity);

  /// Serializes this FlightDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlightDto&&(identical(other.flightId, flightId) || other.flightId == flightId)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.baseName, baseName) || other.baseName == baseName)&&(identical(other.aircraftName, aircraftName) || other.aircraftName == aircraftName)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.aircraftId, aircraftId) || other.aircraftId == aircraftId)&&(identical(other.movementAt, movementAt) || other.movementAt == movementAt)&&(identical(other.departureAt, departureAt) || other.departureAt == departureAt)&&(identical(other.expectedReturnAt, expectedReturnAt) || other.expectedReturnAt == expectedReturnAt)&&(identical(other.flightHeight, flightHeight) || other.flightHeight == flightHeight)&&(identical(other.maximumPeople, maximumPeople) || other.maximumPeople == maximumPeople)&&(identical(other.maximumLoadKg, maximumLoadKg) || other.maximumLoadKg == maximumLoadKg)&&(identical(other.requiredPilots, requiredPilots) || other.requiredPilots == requiredPilots)&&(identical(other.includesPilotWeight, includesPilotWeight) || other.includesPilotWeight == includesPilotWeight)&&(identical(other.includesEquipmentWeight, includesEquipmentWeight) || other.includesEquipmentWeight == includesEquipmentWeight)&&(identical(other.equipmentWeightKg, equipmentWeightKg) || other.equipmentWeightKg == equipmentWeightKg)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.cancellationStatus, cancellationStatus) || other.cancellationStatus == cancellationStatus)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,flightId,flightNumber,businessDate,baseName,aircraftName,baseId,aircraftId,movementAt,departureAt,expectedReturnAt,flightHeight,maximumPeople,maximumLoadKg,requiredPilots,includesPilotWeight,includesEquipmentWeight,equipmentWeightKg,phase,cancellationStatus,revision]);

@override
String toString() {
  return 'FlightDto(flightId: $flightId, flightNumber: $flightNumber, businessDate: $businessDate, baseName: $baseName, aircraftName: $aircraftName, baseId: $baseId, aircraftId: $aircraftId, movementAt: $movementAt, departureAt: $departureAt, expectedReturnAt: $expectedReturnAt, flightHeight: $flightHeight, maximumPeople: $maximumPeople, maximumLoadKg: $maximumLoadKg, requiredPilots: $requiredPilots, includesPilotWeight: $includesPilotWeight, includesEquipmentWeight: $includesEquipmentWeight, equipmentWeightKg: $equipmentWeightKg, phase: $phase, cancellationStatus: $cancellationStatus, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $FlightDtoCopyWith<$Res>  {
  factory $FlightDtoCopyWith(FlightDto value, $Res Function(FlightDto) _then) = _$FlightDtoCopyWithImpl;
@useResult
$Res call({
 String flightId, int flightNumber, String businessDate, String baseName, String aircraftName, String baseId, String aircraftId, String? movementAt, String? departureAt, String? expectedReturnAt, int flightHeight, int maximumPeople, double maximumLoadKg, int requiredPilots, bool includesPilotWeight, bool includesEquipmentWeight, double equipmentWeightKg, String phase, int cancellationStatus, int revision
});




}
/// @nodoc
class _$FlightDtoCopyWithImpl<$Res>
    implements $FlightDtoCopyWith<$Res> {
  _$FlightDtoCopyWithImpl(this._self, this._then);

  final FlightDto _self;
  final $Res Function(FlightDto) _then;

/// Create a copy of FlightDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flightId = null,Object? flightNumber = null,Object? businessDate = null,Object? baseName = null,Object? aircraftName = null,Object? baseId = null,Object? aircraftId = null,Object? movementAt = freezed,Object? departureAt = freezed,Object? expectedReturnAt = freezed,Object? flightHeight = null,Object? maximumPeople = null,Object? maximumLoadKg = null,Object? requiredPilots = null,Object? includesPilotWeight = null,Object? includesEquipmentWeight = null,Object? equipmentWeightKg = null,Object? phase = null,Object? cancellationStatus = null,Object? revision = null,}) {
  return _then(_self.copyWith(
flightId: null == flightId ? _self.flightId : flightId // ignore: cast_nullable_to_non_nullable
as String,flightNumber: null == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as int,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,baseName: null == baseName ? _self.baseName : baseName // ignore: cast_nullable_to_non_nullable
as String,aircraftName: null == aircraftName ? _self.aircraftName : aircraftName // ignore: cast_nullable_to_non_nullable
as String,baseId: null == baseId ? _self.baseId : baseId // ignore: cast_nullable_to_non_nullable
as String,aircraftId: null == aircraftId ? _self.aircraftId : aircraftId // ignore: cast_nullable_to_non_nullable
as String,movementAt: freezed == movementAt ? _self.movementAt : movementAt // ignore: cast_nullable_to_non_nullable
as String?,departureAt: freezed == departureAt ? _self.departureAt : departureAt // ignore: cast_nullable_to_non_nullable
as String?,expectedReturnAt: freezed == expectedReturnAt ? _self.expectedReturnAt : expectedReturnAt // ignore: cast_nullable_to_non_nullable
as String?,flightHeight: null == flightHeight ? _self.flightHeight : flightHeight // ignore: cast_nullable_to_non_nullable
as int,maximumPeople: null == maximumPeople ? _self.maximumPeople : maximumPeople // ignore: cast_nullable_to_non_nullable
as int,maximumLoadKg: null == maximumLoadKg ? _self.maximumLoadKg : maximumLoadKg // ignore: cast_nullable_to_non_nullable
as double,requiredPilots: null == requiredPilots ? _self.requiredPilots : requiredPilots // ignore: cast_nullable_to_non_nullable
as int,includesPilotWeight: null == includesPilotWeight ? _self.includesPilotWeight : includesPilotWeight // ignore: cast_nullable_to_non_nullable
as bool,includesEquipmentWeight: null == includesEquipmentWeight ? _self.includesEquipmentWeight : includesEquipmentWeight // ignore: cast_nullable_to_non_nullable
as bool,equipmentWeightKg: null == equipmentWeightKg ? _self.equipmentWeightKg : equipmentWeightKg // ignore: cast_nullable_to_non_nullable
as double,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String,cancellationStatus: null == cancellationStatus ? _self.cancellationStatus : cancellationStatus // ignore: cast_nullable_to_non_nullable
as int,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FlightDto].
extension FlightDtoPatterns on FlightDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlightDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlightDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlightDto value)  $default,){
final _that = this;
switch (_that) {
case _FlightDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlightDto value)?  $default,){
final _that = this;
switch (_that) {
case _FlightDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String flightId,  int flightNumber,  String businessDate,  String baseName,  String aircraftName,  String baseId,  String aircraftId,  String? movementAt,  String? departureAt,  String? expectedReturnAt,  int flightHeight,  int maximumPeople,  double maximumLoadKg,  int requiredPilots,  bool includesPilotWeight,  bool includesEquipmentWeight,  double equipmentWeightKg,  String phase,  int cancellationStatus,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlightDto() when $default != null:
return $default(_that.flightId,_that.flightNumber,_that.businessDate,_that.baseName,_that.aircraftName,_that.baseId,_that.aircraftId,_that.movementAt,_that.departureAt,_that.expectedReturnAt,_that.flightHeight,_that.maximumPeople,_that.maximumLoadKg,_that.requiredPilots,_that.includesPilotWeight,_that.includesEquipmentWeight,_that.equipmentWeightKg,_that.phase,_that.cancellationStatus,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String flightId,  int flightNumber,  String businessDate,  String baseName,  String aircraftName,  String baseId,  String aircraftId,  String? movementAt,  String? departureAt,  String? expectedReturnAt,  int flightHeight,  int maximumPeople,  double maximumLoadKg,  int requiredPilots,  bool includesPilotWeight,  bool includesEquipmentWeight,  double equipmentWeightKg,  String phase,  int cancellationStatus,  int revision)  $default,) {final _that = this;
switch (_that) {
case _FlightDto():
return $default(_that.flightId,_that.flightNumber,_that.businessDate,_that.baseName,_that.aircraftName,_that.baseId,_that.aircraftId,_that.movementAt,_that.departureAt,_that.expectedReturnAt,_that.flightHeight,_that.maximumPeople,_that.maximumLoadKg,_that.requiredPilots,_that.includesPilotWeight,_that.includesEquipmentWeight,_that.equipmentWeightKg,_that.phase,_that.cancellationStatus,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String flightId,  int flightNumber,  String businessDate,  String baseName,  String aircraftName,  String baseId,  String aircraftId,  String? movementAt,  String? departureAt,  String? expectedReturnAt,  int flightHeight,  int maximumPeople,  double maximumLoadKg,  int requiredPilots,  bool includesPilotWeight,  bool includesEquipmentWeight,  double equipmentWeightKg,  String phase,  int cancellationStatus,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _FlightDto() when $default != null:
return $default(_that.flightId,_that.flightNumber,_that.businessDate,_that.baseName,_that.aircraftName,_that.baseId,_that.aircraftId,_that.movementAt,_that.departureAt,_that.expectedReturnAt,_that.flightHeight,_that.maximumPeople,_that.maximumLoadKg,_that.requiredPilots,_that.includesPilotWeight,_that.includesEquipmentWeight,_that.equipmentWeightKg,_that.phase,_that.cancellationStatus,_that.revision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FlightDto extends FlightDto {
  const _FlightDto({required this.flightId, required this.flightNumber, required this.businessDate, this.baseName = "", this.aircraftName = "", required this.baseId, required this.aircraftId, this.movementAt, this.departureAt, this.expectedReturnAt, this.flightHeight = 0, this.maximumPeople = 0, this.maximumLoadKg = 0, this.requiredPilots = 1, this.includesPilotWeight = true, this.includesEquipmentWeight = true, this.equipmentWeightKg = 0, required this.phase, this.cancellationStatus = 0, required this.revision}): super._();
  factory _FlightDto.fromJson(Map<String, dynamic> json) => _$FlightDtoFromJson(json);

@override final  String flightId;
@override final  int flightNumber;
@override final  String businessDate;
@override@JsonKey() final  String baseName;
@override@JsonKey() final  String aircraftName;
@override final  String baseId;
@override final  String aircraftId;
@override final  String? movementAt;
@override final  String? departureAt;
@override final  String? expectedReturnAt;
@override@JsonKey() final  int flightHeight;
@override@JsonKey() final  int maximumPeople;
@override@JsonKey() final  double maximumLoadKg;
@override@JsonKey() final  int requiredPilots;
@override@JsonKey() final  bool includesPilotWeight;
@override@JsonKey() final  bool includesEquipmentWeight;
@override@JsonKey() final  double equipmentWeightKg;
@override final  String phase;
@override@JsonKey() final  int cancellationStatus;
@override final  int revision;

/// Create a copy of FlightDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightDtoCopyWith<_FlightDto> get copyWith => __$FlightDtoCopyWithImpl<_FlightDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlightDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlightDto&&(identical(other.flightId, flightId) || other.flightId == flightId)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.baseName, baseName) || other.baseName == baseName)&&(identical(other.aircraftName, aircraftName) || other.aircraftName == aircraftName)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.aircraftId, aircraftId) || other.aircraftId == aircraftId)&&(identical(other.movementAt, movementAt) || other.movementAt == movementAt)&&(identical(other.departureAt, departureAt) || other.departureAt == departureAt)&&(identical(other.expectedReturnAt, expectedReturnAt) || other.expectedReturnAt == expectedReturnAt)&&(identical(other.flightHeight, flightHeight) || other.flightHeight == flightHeight)&&(identical(other.maximumPeople, maximumPeople) || other.maximumPeople == maximumPeople)&&(identical(other.maximumLoadKg, maximumLoadKg) || other.maximumLoadKg == maximumLoadKg)&&(identical(other.requiredPilots, requiredPilots) || other.requiredPilots == requiredPilots)&&(identical(other.includesPilotWeight, includesPilotWeight) || other.includesPilotWeight == includesPilotWeight)&&(identical(other.includesEquipmentWeight, includesEquipmentWeight) || other.includesEquipmentWeight == includesEquipmentWeight)&&(identical(other.equipmentWeightKg, equipmentWeightKg) || other.equipmentWeightKg == equipmentWeightKg)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.cancellationStatus, cancellationStatus) || other.cancellationStatus == cancellationStatus)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,flightId,flightNumber,businessDate,baseName,aircraftName,baseId,aircraftId,movementAt,departureAt,expectedReturnAt,flightHeight,maximumPeople,maximumLoadKg,requiredPilots,includesPilotWeight,includesEquipmentWeight,equipmentWeightKg,phase,cancellationStatus,revision]);

@override
String toString() {
  return 'FlightDto(flightId: $flightId, flightNumber: $flightNumber, businessDate: $businessDate, baseName: $baseName, aircraftName: $aircraftName, baseId: $baseId, aircraftId: $aircraftId, movementAt: $movementAt, departureAt: $departureAt, expectedReturnAt: $expectedReturnAt, flightHeight: $flightHeight, maximumPeople: $maximumPeople, maximumLoadKg: $maximumLoadKg, requiredPilots: $requiredPilots, includesPilotWeight: $includesPilotWeight, includesEquipmentWeight: $includesEquipmentWeight, equipmentWeightKg: $equipmentWeightKg, phase: $phase, cancellationStatus: $cancellationStatus, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$FlightDtoCopyWith<$Res> implements $FlightDtoCopyWith<$Res> {
  factory _$FlightDtoCopyWith(_FlightDto value, $Res Function(_FlightDto) _then) = __$FlightDtoCopyWithImpl;
@override @useResult
$Res call({
 String flightId, int flightNumber, String businessDate, String baseName, String aircraftName, String baseId, String aircraftId, String? movementAt, String? departureAt, String? expectedReturnAt, int flightHeight, int maximumPeople, double maximumLoadKg, int requiredPilots, bool includesPilotWeight, bool includesEquipmentWeight, double equipmentWeightKg, String phase, int cancellationStatus, int revision
});




}
/// @nodoc
class __$FlightDtoCopyWithImpl<$Res>
    implements _$FlightDtoCopyWith<$Res> {
  __$FlightDtoCopyWithImpl(this._self, this._then);

  final _FlightDto _self;
  final $Res Function(_FlightDto) _then;

/// Create a copy of FlightDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flightId = null,Object? flightNumber = null,Object? businessDate = null,Object? baseName = null,Object? aircraftName = null,Object? baseId = null,Object? aircraftId = null,Object? movementAt = freezed,Object? departureAt = freezed,Object? expectedReturnAt = freezed,Object? flightHeight = null,Object? maximumPeople = null,Object? maximumLoadKg = null,Object? requiredPilots = null,Object? includesPilotWeight = null,Object? includesEquipmentWeight = null,Object? equipmentWeightKg = null,Object? phase = null,Object? cancellationStatus = null,Object? revision = null,}) {
  return _then(_FlightDto(
flightId: null == flightId ? _self.flightId : flightId // ignore: cast_nullable_to_non_nullable
as String,flightNumber: null == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as int,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,baseName: null == baseName ? _self.baseName : baseName // ignore: cast_nullable_to_non_nullable
as String,aircraftName: null == aircraftName ? _self.aircraftName : aircraftName // ignore: cast_nullable_to_non_nullable
as String,baseId: null == baseId ? _self.baseId : baseId // ignore: cast_nullable_to_non_nullable
as String,aircraftId: null == aircraftId ? _self.aircraftId : aircraftId // ignore: cast_nullable_to_non_nullable
as String,movementAt: freezed == movementAt ? _self.movementAt : movementAt // ignore: cast_nullable_to_non_nullable
as String?,departureAt: freezed == departureAt ? _self.departureAt : departureAt // ignore: cast_nullable_to_non_nullable
as String?,expectedReturnAt: freezed == expectedReturnAt ? _self.expectedReturnAt : expectedReturnAt // ignore: cast_nullable_to_non_nullable
as String?,flightHeight: null == flightHeight ? _self.flightHeight : flightHeight // ignore: cast_nullable_to_non_nullable
as int,maximumPeople: null == maximumPeople ? _self.maximumPeople : maximumPeople // ignore: cast_nullable_to_non_nullable
as int,maximumLoadKg: null == maximumLoadKg ? _self.maximumLoadKg : maximumLoadKg // ignore: cast_nullable_to_non_nullable
as double,requiredPilots: null == requiredPilots ? _self.requiredPilots : requiredPilots // ignore: cast_nullable_to_non_nullable
as int,includesPilotWeight: null == includesPilotWeight ? _self.includesPilotWeight : includesPilotWeight // ignore: cast_nullable_to_non_nullable
as bool,includesEquipmentWeight: null == includesEquipmentWeight ? _self.includesEquipmentWeight : includesEquipmentWeight // ignore: cast_nullable_to_non_nullable
as bool,equipmentWeightKg: null == equipmentWeightKg ? _self.equipmentWeightKg : equipmentWeightKg // ignore: cast_nullable_to_non_nullable
as double,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String,cancellationStatus: null == cancellationStatus ? _self.cancellationStatus : cancellationStatus // ignore: cast_nullable_to_non_nullable
as int,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$FlightFormDto {

 String get requestId; String get businessDate; String get baseId; String get aircraftId; String get movementAt; String get departureAt; String get expectedReturnAt; int get flightHeight; int get maximumPeople; double get maximumLoadKg; int get requiredPilots; bool get includesPilotWeight; bool get includesEquipmentWeight; double get equipmentWeightKg; int get revision;
/// Create a copy of FlightFormDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightFormDtoCopyWith<FlightFormDto> get copyWith => _$FlightFormDtoCopyWithImpl<FlightFormDto>(this as FlightFormDto, _$identity);

  /// Serializes this FlightFormDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlightFormDto&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.aircraftId, aircraftId) || other.aircraftId == aircraftId)&&(identical(other.movementAt, movementAt) || other.movementAt == movementAt)&&(identical(other.departureAt, departureAt) || other.departureAt == departureAt)&&(identical(other.expectedReturnAt, expectedReturnAt) || other.expectedReturnAt == expectedReturnAt)&&(identical(other.flightHeight, flightHeight) || other.flightHeight == flightHeight)&&(identical(other.maximumPeople, maximumPeople) || other.maximumPeople == maximumPeople)&&(identical(other.maximumLoadKg, maximumLoadKg) || other.maximumLoadKg == maximumLoadKg)&&(identical(other.requiredPilots, requiredPilots) || other.requiredPilots == requiredPilots)&&(identical(other.includesPilotWeight, includesPilotWeight) || other.includesPilotWeight == includesPilotWeight)&&(identical(other.includesEquipmentWeight, includesEquipmentWeight) || other.includesEquipmentWeight == includesEquipmentWeight)&&(identical(other.equipmentWeightKg, equipmentWeightKg) || other.equipmentWeightKg == equipmentWeightKg)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,businessDate,baseId,aircraftId,movementAt,departureAt,expectedReturnAt,flightHeight,maximumPeople,maximumLoadKg,requiredPilots,includesPilotWeight,includesEquipmentWeight,equipmentWeightKg,revision);

@override
String toString() {
  return 'FlightFormDto(requestId: $requestId, businessDate: $businessDate, baseId: $baseId, aircraftId: $aircraftId, movementAt: $movementAt, departureAt: $departureAt, expectedReturnAt: $expectedReturnAt, flightHeight: $flightHeight, maximumPeople: $maximumPeople, maximumLoadKg: $maximumLoadKg, requiredPilots: $requiredPilots, includesPilotWeight: $includesPilotWeight, includesEquipmentWeight: $includesEquipmentWeight, equipmentWeightKg: $equipmentWeightKg, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $FlightFormDtoCopyWith<$Res>  {
  factory $FlightFormDtoCopyWith(FlightFormDto value, $Res Function(FlightFormDto) _then) = _$FlightFormDtoCopyWithImpl;
@useResult
$Res call({
 String requestId, String businessDate, String baseId, String aircraftId, String movementAt, String departureAt, String expectedReturnAt, int flightHeight, int maximumPeople, double maximumLoadKg, int requiredPilots, bool includesPilotWeight, bool includesEquipmentWeight, double equipmentWeightKg, int revision
});




}
/// @nodoc
class _$FlightFormDtoCopyWithImpl<$Res>
    implements $FlightFormDtoCopyWith<$Res> {
  _$FlightFormDtoCopyWithImpl(this._self, this._then);

  final FlightFormDto _self;
  final $Res Function(FlightFormDto) _then;

/// Create a copy of FlightFormDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requestId = null,Object? businessDate = null,Object? baseId = null,Object? aircraftId = null,Object? movementAt = null,Object? departureAt = null,Object? expectedReturnAt = null,Object? flightHeight = null,Object? maximumPeople = null,Object? maximumLoadKg = null,Object? requiredPilots = null,Object? includesPilotWeight = null,Object? includesEquipmentWeight = null,Object? equipmentWeightKg = null,Object? revision = null,}) {
  return _then(_self.copyWith(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,baseId: null == baseId ? _self.baseId : baseId // ignore: cast_nullable_to_non_nullable
as String,aircraftId: null == aircraftId ? _self.aircraftId : aircraftId // ignore: cast_nullable_to_non_nullable
as String,movementAt: null == movementAt ? _self.movementAt : movementAt // ignore: cast_nullable_to_non_nullable
as String,departureAt: null == departureAt ? _self.departureAt : departureAt // ignore: cast_nullable_to_non_nullable
as String,expectedReturnAt: null == expectedReturnAt ? _self.expectedReturnAt : expectedReturnAt // ignore: cast_nullable_to_non_nullable
as String,flightHeight: null == flightHeight ? _self.flightHeight : flightHeight // ignore: cast_nullable_to_non_nullable
as int,maximumPeople: null == maximumPeople ? _self.maximumPeople : maximumPeople // ignore: cast_nullable_to_non_nullable
as int,maximumLoadKg: null == maximumLoadKg ? _self.maximumLoadKg : maximumLoadKg // ignore: cast_nullable_to_non_nullable
as double,requiredPilots: null == requiredPilots ? _self.requiredPilots : requiredPilots // ignore: cast_nullable_to_non_nullable
as int,includesPilotWeight: null == includesPilotWeight ? _self.includesPilotWeight : includesPilotWeight // ignore: cast_nullable_to_non_nullable
as bool,includesEquipmentWeight: null == includesEquipmentWeight ? _self.includesEquipmentWeight : includesEquipmentWeight // ignore: cast_nullable_to_non_nullable
as bool,equipmentWeightKg: null == equipmentWeightKg ? _self.equipmentWeightKg : equipmentWeightKg // ignore: cast_nullable_to_non_nullable
as double,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FlightFormDto].
extension FlightFormDtoPatterns on FlightFormDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlightFormDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlightFormDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlightFormDto value)  $default,){
final _that = this;
switch (_that) {
case _FlightFormDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlightFormDto value)?  $default,){
final _that = this;
switch (_that) {
case _FlightFormDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String requestId,  String businessDate,  String baseId,  String aircraftId,  String movementAt,  String departureAt,  String expectedReturnAt,  int flightHeight,  int maximumPeople,  double maximumLoadKg,  int requiredPilots,  bool includesPilotWeight,  bool includesEquipmentWeight,  double equipmentWeightKg,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlightFormDto() when $default != null:
return $default(_that.requestId,_that.businessDate,_that.baseId,_that.aircraftId,_that.movementAt,_that.departureAt,_that.expectedReturnAt,_that.flightHeight,_that.maximumPeople,_that.maximumLoadKg,_that.requiredPilots,_that.includesPilotWeight,_that.includesEquipmentWeight,_that.equipmentWeightKg,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String requestId,  String businessDate,  String baseId,  String aircraftId,  String movementAt,  String departureAt,  String expectedReturnAt,  int flightHeight,  int maximumPeople,  double maximumLoadKg,  int requiredPilots,  bool includesPilotWeight,  bool includesEquipmentWeight,  double equipmentWeightKg,  int revision)  $default,) {final _that = this;
switch (_that) {
case _FlightFormDto():
return $default(_that.requestId,_that.businessDate,_that.baseId,_that.aircraftId,_that.movementAt,_that.departureAt,_that.expectedReturnAt,_that.flightHeight,_that.maximumPeople,_that.maximumLoadKg,_that.requiredPilots,_that.includesPilotWeight,_that.includesEquipmentWeight,_that.equipmentWeightKg,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String requestId,  String businessDate,  String baseId,  String aircraftId,  String movementAt,  String departureAt,  String expectedReturnAt,  int flightHeight,  int maximumPeople,  double maximumLoadKg,  int requiredPilots,  bool includesPilotWeight,  bool includesEquipmentWeight,  double equipmentWeightKg,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _FlightFormDto() when $default != null:
return $default(_that.requestId,_that.businessDate,_that.baseId,_that.aircraftId,_that.movementAt,_that.departureAt,_that.expectedReturnAt,_that.flightHeight,_that.maximumPeople,_that.maximumLoadKg,_that.requiredPilots,_that.includesPilotWeight,_that.includesEquipmentWeight,_that.equipmentWeightKg,_that.revision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FlightFormDto extends FlightFormDto {
  const _FlightFormDto({required this.requestId, required this.businessDate, required this.baseId, required this.aircraftId, required this.movementAt, required this.departureAt, required this.expectedReturnAt, required this.flightHeight, required this.maximumPeople, required this.maximumLoadKg, required this.requiredPilots, required this.includesPilotWeight, required this.includesEquipmentWeight, required this.equipmentWeightKg, required this.revision}): super._();
  factory _FlightFormDto.fromJson(Map<String, dynamic> json) => _$FlightFormDtoFromJson(json);

@override final  String requestId;
@override final  String businessDate;
@override final  String baseId;
@override final  String aircraftId;
@override final  String movementAt;
@override final  String departureAt;
@override final  String expectedReturnAt;
@override final  int flightHeight;
@override final  int maximumPeople;
@override final  double maximumLoadKg;
@override final  int requiredPilots;
@override final  bool includesPilotWeight;
@override final  bool includesEquipmentWeight;
@override final  double equipmentWeightKg;
@override final  int revision;

/// Create a copy of FlightFormDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightFormDtoCopyWith<_FlightFormDto> get copyWith => __$FlightFormDtoCopyWithImpl<_FlightFormDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlightFormDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlightFormDto&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.aircraftId, aircraftId) || other.aircraftId == aircraftId)&&(identical(other.movementAt, movementAt) || other.movementAt == movementAt)&&(identical(other.departureAt, departureAt) || other.departureAt == departureAt)&&(identical(other.expectedReturnAt, expectedReturnAt) || other.expectedReturnAt == expectedReturnAt)&&(identical(other.flightHeight, flightHeight) || other.flightHeight == flightHeight)&&(identical(other.maximumPeople, maximumPeople) || other.maximumPeople == maximumPeople)&&(identical(other.maximumLoadKg, maximumLoadKg) || other.maximumLoadKg == maximumLoadKg)&&(identical(other.requiredPilots, requiredPilots) || other.requiredPilots == requiredPilots)&&(identical(other.includesPilotWeight, includesPilotWeight) || other.includesPilotWeight == includesPilotWeight)&&(identical(other.includesEquipmentWeight, includesEquipmentWeight) || other.includesEquipmentWeight == includesEquipmentWeight)&&(identical(other.equipmentWeightKg, equipmentWeightKg) || other.equipmentWeightKg == equipmentWeightKg)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,businessDate,baseId,aircraftId,movementAt,departureAt,expectedReturnAt,flightHeight,maximumPeople,maximumLoadKg,requiredPilots,includesPilotWeight,includesEquipmentWeight,equipmentWeightKg,revision);

@override
String toString() {
  return 'FlightFormDto(requestId: $requestId, businessDate: $businessDate, baseId: $baseId, aircraftId: $aircraftId, movementAt: $movementAt, departureAt: $departureAt, expectedReturnAt: $expectedReturnAt, flightHeight: $flightHeight, maximumPeople: $maximumPeople, maximumLoadKg: $maximumLoadKg, requiredPilots: $requiredPilots, includesPilotWeight: $includesPilotWeight, includesEquipmentWeight: $includesEquipmentWeight, equipmentWeightKg: $equipmentWeightKg, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$FlightFormDtoCopyWith<$Res> implements $FlightFormDtoCopyWith<$Res> {
  factory _$FlightFormDtoCopyWith(_FlightFormDto value, $Res Function(_FlightFormDto) _then) = __$FlightFormDtoCopyWithImpl;
@override @useResult
$Res call({
 String requestId, String businessDate, String baseId, String aircraftId, String movementAt, String departureAt, String expectedReturnAt, int flightHeight, int maximumPeople, double maximumLoadKg, int requiredPilots, bool includesPilotWeight, bool includesEquipmentWeight, double equipmentWeightKg, int revision
});




}
/// @nodoc
class __$FlightFormDtoCopyWithImpl<$Res>
    implements _$FlightFormDtoCopyWith<$Res> {
  __$FlightFormDtoCopyWithImpl(this._self, this._then);

  final _FlightFormDto _self;
  final $Res Function(_FlightFormDto) _then;

/// Create a copy of FlightFormDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requestId = null,Object? businessDate = null,Object? baseId = null,Object? aircraftId = null,Object? movementAt = null,Object? departureAt = null,Object? expectedReturnAt = null,Object? flightHeight = null,Object? maximumPeople = null,Object? maximumLoadKg = null,Object? requiredPilots = null,Object? includesPilotWeight = null,Object? includesEquipmentWeight = null,Object? equipmentWeightKg = null,Object? revision = null,}) {
  return _then(_FlightFormDto(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,baseId: null == baseId ? _self.baseId : baseId // ignore: cast_nullable_to_non_nullable
as String,aircraftId: null == aircraftId ? _self.aircraftId : aircraftId // ignore: cast_nullable_to_non_nullable
as String,movementAt: null == movementAt ? _self.movementAt : movementAt // ignore: cast_nullable_to_non_nullable
as String,departureAt: null == departureAt ? _self.departureAt : departureAt // ignore: cast_nullable_to_non_nullable
as String,expectedReturnAt: null == expectedReturnAt ? _self.expectedReturnAt : expectedReturnAt // ignore: cast_nullable_to_non_nullable
as String,flightHeight: null == flightHeight ? _self.flightHeight : flightHeight // ignore: cast_nullable_to_non_nullable
as int,maximumPeople: null == maximumPeople ? _self.maximumPeople : maximumPeople // ignore: cast_nullable_to_non_nullable
as int,maximumLoadKg: null == maximumLoadKg ? _self.maximumLoadKg : maximumLoadKg // ignore: cast_nullable_to_non_nullable
as double,requiredPilots: null == requiredPilots ? _self.requiredPilots : requiredPilots // ignore: cast_nullable_to_non_nullable
as int,includesPilotWeight: null == includesPilotWeight ? _self.includesPilotWeight : includesPilotWeight // ignore: cast_nullable_to_non_nullable
as bool,includesEquipmentWeight: null == includesEquipmentWeight ? _self.includesEquipmentWeight : includesEquipmentWeight // ignore: cast_nullable_to_non_nullable
as bool,equipmentWeightKg: null == equipmentWeightKg ? _self.equipmentWeightKg : equipmentWeightKg // ignore: cast_nullable_to_non_nullable
as double,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MutationDto {

 String get requestId; int get revision; bool get physical; int? get deletionFlag;
/// Create a copy of MutationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MutationDtoCopyWith<MutationDto> get copyWith => _$MutationDtoCopyWithImpl<MutationDto>(this as MutationDto, _$identity);

  /// Serializes this MutationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MutationDto&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.physical, physical) || other.physical == physical)&&(identical(other.deletionFlag, deletionFlag) || other.deletionFlag == deletionFlag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,revision,physical,deletionFlag);

@override
String toString() {
  return 'MutationDto(requestId: $requestId, revision: $revision, physical: $physical, deletionFlag: $deletionFlag)';
}


}

/// @nodoc
abstract mixin class $MutationDtoCopyWith<$Res>  {
  factory $MutationDtoCopyWith(MutationDto value, $Res Function(MutationDto) _then) = _$MutationDtoCopyWithImpl;
@useResult
$Res call({
 String requestId, int revision, bool physical, int? deletionFlag
});




}
/// @nodoc
class _$MutationDtoCopyWithImpl<$Res>
    implements $MutationDtoCopyWith<$Res> {
  _$MutationDtoCopyWithImpl(this._self, this._then);

  final MutationDto _self;
  final $Res Function(MutationDto) _then;

/// Create a copy of MutationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requestId = null,Object? revision = null,Object? physical = null,Object? deletionFlag = freezed,}) {
  return _then(_self.copyWith(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,physical: null == physical ? _self.physical : physical // ignore: cast_nullable_to_non_nullable
as bool,deletionFlag: freezed == deletionFlag ? _self.deletionFlag : deletionFlag // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [MutationDto].
extension MutationDtoPatterns on MutationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MutationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MutationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MutationDto value)  $default,){
final _that = this;
switch (_that) {
case _MutationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MutationDto value)?  $default,){
final _that = this;
switch (_that) {
case _MutationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String requestId,  int revision,  bool physical,  int? deletionFlag)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MutationDto() when $default != null:
return $default(_that.requestId,_that.revision,_that.physical,_that.deletionFlag);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String requestId,  int revision,  bool physical,  int? deletionFlag)  $default,) {final _that = this;
switch (_that) {
case _MutationDto():
return $default(_that.requestId,_that.revision,_that.physical,_that.deletionFlag);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String requestId,  int revision,  bool physical,  int? deletionFlag)?  $default,) {final _that = this;
switch (_that) {
case _MutationDto() when $default != null:
return $default(_that.requestId,_that.revision,_that.physical,_that.deletionFlag);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MutationDto implements MutationDto {
  const _MutationDto({required this.requestId, required this.revision, this.physical = false, this.deletionFlag});
  factory _MutationDto.fromJson(Map<String, dynamic> json) => _$MutationDtoFromJson(json);

@override final  String requestId;
@override final  int revision;
@override@JsonKey() final  bool physical;
@override final  int? deletionFlag;

/// Create a copy of MutationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MutationDtoCopyWith<_MutationDto> get copyWith => __$MutationDtoCopyWithImpl<_MutationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MutationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MutationDto&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.physical, physical) || other.physical == physical)&&(identical(other.deletionFlag, deletionFlag) || other.deletionFlag == deletionFlag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,revision,physical,deletionFlag);

@override
String toString() {
  return 'MutationDto(requestId: $requestId, revision: $revision, physical: $physical, deletionFlag: $deletionFlag)';
}


}

/// @nodoc
abstract mixin class _$MutationDtoCopyWith<$Res> implements $MutationDtoCopyWith<$Res> {
  factory _$MutationDtoCopyWith(_MutationDto value, $Res Function(_MutationDto) _then) = __$MutationDtoCopyWithImpl;
@override @useResult
$Res call({
 String requestId, int revision, bool physical, int? deletionFlag
});




}
/// @nodoc
class __$MutationDtoCopyWithImpl<$Res>
    implements _$MutationDtoCopyWith<$Res> {
  __$MutationDtoCopyWithImpl(this._self, this._then);

  final _MutationDto _self;
  final $Res Function(_MutationDto) _then;

/// Create a copy of MutationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requestId = null,Object? revision = null,Object? physical = null,Object? deletionFlag = freezed,}) {
  return _then(_MutationDto(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,physical: null == physical ? _self.physical : physical // ignore: cast_nullable_to_non_nullable
as bool,deletionFlag: freezed == deletionFlag ? _self.deletionFlag : deletionFlag // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$OperationalOptionDto {

 String get optionId; String get name; String? get shortCode; bool get enabled; int get revision;
/// Create a copy of OperationalOptionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OperationalOptionDtoCopyWith<OperationalOptionDto> get copyWith => _$OperationalOptionDtoCopyWithImpl<OperationalOptionDto>(this as OperationalOptionDto, _$identity);

  /// Serializes this OperationalOptionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OperationalOptionDto&&(identical(other.optionId, optionId) || other.optionId == optionId)&&(identical(other.name, name) || other.name == name)&&(identical(other.shortCode, shortCode) || other.shortCode == shortCode)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,optionId,name,shortCode,enabled,revision);

@override
String toString() {
  return 'OperationalOptionDto(optionId: $optionId, name: $name, shortCode: $shortCode, enabled: $enabled, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $OperationalOptionDtoCopyWith<$Res>  {
  factory $OperationalOptionDtoCopyWith(OperationalOptionDto value, $Res Function(OperationalOptionDto) _then) = _$OperationalOptionDtoCopyWithImpl;
@useResult
$Res call({
 String optionId, String name, String? shortCode, bool enabled, int revision
});




}
/// @nodoc
class _$OperationalOptionDtoCopyWithImpl<$Res>
    implements $OperationalOptionDtoCopyWith<$Res> {
  _$OperationalOptionDtoCopyWithImpl(this._self, this._then);

  final OperationalOptionDto _self;
  final $Res Function(OperationalOptionDto) _then;

/// Create a copy of OperationalOptionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? optionId = null,Object? name = null,Object? shortCode = freezed,Object? enabled = null,Object? revision = null,}) {
  return _then(_self.copyWith(
optionId: null == optionId ? _self.optionId : optionId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,shortCode: freezed == shortCode ? _self.shortCode : shortCode // ignore: cast_nullable_to_non_nullable
as String?,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OperationalOptionDto].
extension OperationalOptionDtoPatterns on OperationalOptionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OperationalOptionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OperationalOptionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OperationalOptionDto value)  $default,){
final _that = this;
switch (_that) {
case _OperationalOptionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OperationalOptionDto value)?  $default,){
final _that = this;
switch (_that) {
case _OperationalOptionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String optionId,  String name,  String? shortCode,  bool enabled,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OperationalOptionDto() when $default != null:
return $default(_that.optionId,_that.name,_that.shortCode,_that.enabled,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String optionId,  String name,  String? shortCode,  bool enabled,  int revision)  $default,) {final _that = this;
switch (_that) {
case _OperationalOptionDto():
return $default(_that.optionId,_that.name,_that.shortCode,_that.enabled,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String optionId,  String name,  String? shortCode,  bool enabled,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _OperationalOptionDto() when $default != null:
return $default(_that.optionId,_that.name,_that.shortCode,_that.enabled,_that.revision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OperationalOptionDto extends OperationalOptionDto {
  const _OperationalOptionDto({required this.optionId, required this.name, this.shortCode, this.enabled = true, this.revision = 0}): super._();
  factory _OperationalOptionDto.fromJson(Map<String, dynamic> json) => _$OperationalOptionDtoFromJson(json);

@override final  String optionId;
@override final  String name;
@override final  String? shortCode;
@override@JsonKey() final  bool enabled;
@override@JsonKey() final  int revision;

/// Create a copy of OperationalOptionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OperationalOptionDtoCopyWith<_OperationalOptionDto> get copyWith => __$OperationalOptionDtoCopyWithImpl<_OperationalOptionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OperationalOptionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OperationalOptionDto&&(identical(other.optionId, optionId) || other.optionId == optionId)&&(identical(other.name, name) || other.name == name)&&(identical(other.shortCode, shortCode) || other.shortCode == shortCode)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,optionId,name,shortCode,enabled,revision);

@override
String toString() {
  return 'OperationalOptionDto(optionId: $optionId, name: $name, shortCode: $shortCode, enabled: $enabled, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$OperationalOptionDtoCopyWith<$Res> implements $OperationalOptionDtoCopyWith<$Res> {
  factory _$OperationalOptionDtoCopyWith(_OperationalOptionDto value, $Res Function(_OperationalOptionDto) _then) = __$OperationalOptionDtoCopyWithImpl;
@override @useResult
$Res call({
 String optionId, String name, String? shortCode, bool enabled, int revision
});




}
/// @nodoc
class __$OperationalOptionDtoCopyWithImpl<$Res>
    implements _$OperationalOptionDtoCopyWith<$Res> {
  __$OperationalOptionDtoCopyWithImpl(this._self, this._then);

  final _OperationalOptionDto _self;
  final $Res Function(_OperationalOptionDto) _then;

/// Create a copy of OperationalOptionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? optionId = null,Object? name = null,Object? shortCode = freezed,Object? enabled = null,Object? revision = null,}) {
  return _then(_OperationalOptionDto(
optionId: null == optionId ? _self.optionId : optionId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,shortCode: freezed == shortCode ? _self.shortCode : shortCode // ignore: cast_nullable_to_non_nullable
as String?,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MainParachuteDto {

 String get id; String get brand; bool get available; bool get included; String get status;
/// Create a copy of MainParachuteDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MainParachuteDtoCopyWith<MainParachuteDto> get copyWith => _$MainParachuteDtoCopyWithImpl<MainParachuteDto>(this as MainParachuteDto, _$identity);

  /// Serializes this MainParachuteDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MainParachuteDto&&(identical(other.id, id) || other.id == id)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.available, available) || other.available == available)&&(identical(other.included, included) || other.included == included)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,brand,available,included,status);

@override
String toString() {
  return 'MainParachuteDto(id: $id, brand: $brand, available: $available, included: $included, status: $status)';
}


}

/// @nodoc
abstract mixin class $MainParachuteDtoCopyWith<$Res>  {
  factory $MainParachuteDtoCopyWith(MainParachuteDto value, $Res Function(MainParachuteDto) _then) = _$MainParachuteDtoCopyWithImpl;
@useResult
$Res call({
 String id, String brand, bool available, bool included, String status
});




}
/// @nodoc
class _$MainParachuteDtoCopyWithImpl<$Res>
    implements $MainParachuteDtoCopyWith<$Res> {
  _$MainParachuteDtoCopyWithImpl(this._self, this._then);

  final MainParachuteDto _self;
  final $Res Function(MainParachuteDto) _then;

/// Create a copy of MainParachuteDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? brand = null,Object? available = null,Object? included = null,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,included: null == included ? _self.included : included // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MainParachuteDto].
extension MainParachuteDtoPatterns on MainParachuteDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MainParachuteDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MainParachuteDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MainParachuteDto value)  $default,){
final _that = this;
switch (_that) {
case _MainParachuteDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MainParachuteDto value)?  $default,){
final _that = this;
switch (_that) {
case _MainParachuteDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String brand,  bool available,  bool included,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MainParachuteDto() when $default != null:
return $default(_that.id,_that.brand,_that.available,_that.included,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String brand,  bool available,  bool included,  String status)  $default,) {final _that = this;
switch (_that) {
case _MainParachuteDto():
return $default(_that.id,_that.brand,_that.available,_that.included,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String brand,  bool available,  bool included,  String status)?  $default,) {final _that = this;
switch (_that) {
case _MainParachuteDto() when $default != null:
return $default(_that.id,_that.brand,_that.available,_that.included,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MainParachuteDto extends MainParachuteDto {
  const _MainParachuteDto({required this.id, this.brand = "", this.available = false, this.included = false, this.status = ""}): super._();
  factory _MainParachuteDto.fromJson(Map<String, dynamic> json) => _$MainParachuteDtoFromJson(json);

@override final  String id;
@override@JsonKey() final  String brand;
@override@JsonKey() final  bool available;
@override@JsonKey() final  bool included;
@override@JsonKey() final  String status;

/// Create a copy of MainParachuteDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MainParachuteDtoCopyWith<_MainParachuteDto> get copyWith => __$MainParachuteDtoCopyWithImpl<_MainParachuteDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MainParachuteDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MainParachuteDto&&(identical(other.id, id) || other.id == id)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.available, available) || other.available == available)&&(identical(other.included, included) || other.included == included)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,brand,available,included,status);

@override
String toString() {
  return 'MainParachuteDto(id: $id, brand: $brand, available: $available, included: $included, status: $status)';
}


}

/// @nodoc
abstract mixin class _$MainParachuteDtoCopyWith<$Res> implements $MainParachuteDtoCopyWith<$Res> {
  factory _$MainParachuteDtoCopyWith(_MainParachuteDto value, $Res Function(_MainParachuteDto) _then) = __$MainParachuteDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String brand, bool available, bool included, String status
});




}
/// @nodoc
class __$MainParachuteDtoCopyWithImpl<$Res>
    implements _$MainParachuteDtoCopyWith<$Res> {
  __$MainParachuteDtoCopyWithImpl(this._self, this._then);

  final _MainParachuteDto _self;
  final $Res Function(_MainParachuteDto) _then;

/// Create a copy of MainParachuteDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? brand = null,Object? available = null,Object? included = null,Object? status = null,}) {
  return _then(_MainParachuteDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,included: null == included ? _self.included : included // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
