// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flight.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Flight {

 String get flightId; int get flightNumber;/// 营业日 `yyyy-MM-dd`（东京）。
 String get businessDate; String get baseId; String get baseName; String get aircraftId; String get aircraftName;/// 预计移动（去登机）时刻——倒计时的基准。
 DateTime? get movementAt; DateTime? get departureAt; DateTime? get expectedReturnAt; int get flightHeight; int get maximumPeople; double get maximumLoadKg; int get requiredPilots; bool get includesPilotWeight; bool get includesEquipmentWeight; double get equipmentWeightKg; FlightPhase get phase;/// 非 0 表示已被取消（flag4 / flag5）。
 int get cancellationStatus; int get revision;
/// Create a copy of Flight
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightCopyWith<Flight> get copyWith => _$FlightCopyWithImpl<Flight>(this as Flight, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Flight&&(identical(other.flightId, flightId) || other.flightId == flightId)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.baseName, baseName) || other.baseName == baseName)&&(identical(other.aircraftId, aircraftId) || other.aircraftId == aircraftId)&&(identical(other.aircraftName, aircraftName) || other.aircraftName == aircraftName)&&(identical(other.movementAt, movementAt) || other.movementAt == movementAt)&&(identical(other.departureAt, departureAt) || other.departureAt == departureAt)&&(identical(other.expectedReturnAt, expectedReturnAt) || other.expectedReturnAt == expectedReturnAt)&&(identical(other.flightHeight, flightHeight) || other.flightHeight == flightHeight)&&(identical(other.maximumPeople, maximumPeople) || other.maximumPeople == maximumPeople)&&(identical(other.maximumLoadKg, maximumLoadKg) || other.maximumLoadKg == maximumLoadKg)&&(identical(other.requiredPilots, requiredPilots) || other.requiredPilots == requiredPilots)&&(identical(other.includesPilotWeight, includesPilotWeight) || other.includesPilotWeight == includesPilotWeight)&&(identical(other.includesEquipmentWeight, includesEquipmentWeight) || other.includesEquipmentWeight == includesEquipmentWeight)&&(identical(other.equipmentWeightKg, equipmentWeightKg) || other.equipmentWeightKg == equipmentWeightKg)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.cancellationStatus, cancellationStatus) || other.cancellationStatus == cancellationStatus)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hashAll([runtimeType,flightId,flightNumber,businessDate,baseId,baseName,aircraftId,aircraftName,movementAt,departureAt,expectedReturnAt,flightHeight,maximumPeople,maximumLoadKg,requiredPilots,includesPilotWeight,includesEquipmentWeight,equipmentWeightKg,phase,cancellationStatus,revision]);

@override
String toString() {
  return 'Flight(flightId: $flightId, flightNumber: $flightNumber, businessDate: $businessDate, baseId: $baseId, baseName: $baseName, aircraftId: $aircraftId, aircraftName: $aircraftName, movementAt: $movementAt, departureAt: $departureAt, expectedReturnAt: $expectedReturnAt, flightHeight: $flightHeight, maximumPeople: $maximumPeople, maximumLoadKg: $maximumLoadKg, requiredPilots: $requiredPilots, includesPilotWeight: $includesPilotWeight, includesEquipmentWeight: $includesEquipmentWeight, equipmentWeightKg: $equipmentWeightKg, phase: $phase, cancellationStatus: $cancellationStatus, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $FlightCopyWith<$Res>  {
  factory $FlightCopyWith(Flight value, $Res Function(Flight) _then) = _$FlightCopyWithImpl;
@useResult
$Res call({
 String flightId, int flightNumber, String businessDate, String baseId, String baseName, String aircraftId, String aircraftName, DateTime? movementAt, DateTime? departureAt, DateTime? expectedReturnAt, int flightHeight, int maximumPeople, double maximumLoadKg, int requiredPilots, bool includesPilotWeight, bool includesEquipmentWeight, double equipmentWeightKg, FlightPhase phase, int cancellationStatus, int revision
});




}
/// @nodoc
class _$FlightCopyWithImpl<$Res>
    implements $FlightCopyWith<$Res> {
  _$FlightCopyWithImpl(this._self, this._then);

  final Flight _self;
  final $Res Function(Flight) _then;

/// Create a copy of Flight
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flightId = null,Object? flightNumber = null,Object? businessDate = null,Object? baseId = null,Object? baseName = null,Object? aircraftId = null,Object? aircraftName = null,Object? movementAt = freezed,Object? departureAt = freezed,Object? expectedReturnAt = freezed,Object? flightHeight = null,Object? maximumPeople = null,Object? maximumLoadKg = null,Object? requiredPilots = null,Object? includesPilotWeight = null,Object? includesEquipmentWeight = null,Object? equipmentWeightKg = null,Object? phase = null,Object? cancellationStatus = null,Object? revision = null,}) {
  return _then(_self.copyWith(
flightId: null == flightId ? _self.flightId : flightId // ignore: cast_nullable_to_non_nullable
as String,flightNumber: null == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as int,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,baseId: null == baseId ? _self.baseId : baseId // ignore: cast_nullable_to_non_nullable
as String,baseName: null == baseName ? _self.baseName : baseName // ignore: cast_nullable_to_non_nullable
as String,aircraftId: null == aircraftId ? _self.aircraftId : aircraftId // ignore: cast_nullable_to_non_nullable
as String,aircraftName: null == aircraftName ? _self.aircraftName : aircraftName // ignore: cast_nullable_to_non_nullable
as String,movementAt: freezed == movementAt ? _self.movementAt : movementAt // ignore: cast_nullable_to_non_nullable
as DateTime?,departureAt: freezed == departureAt ? _self.departureAt : departureAt // ignore: cast_nullable_to_non_nullable
as DateTime?,expectedReturnAt: freezed == expectedReturnAt ? _self.expectedReturnAt : expectedReturnAt // ignore: cast_nullable_to_non_nullable
as DateTime?,flightHeight: null == flightHeight ? _self.flightHeight : flightHeight // ignore: cast_nullable_to_non_nullable
as int,maximumPeople: null == maximumPeople ? _self.maximumPeople : maximumPeople // ignore: cast_nullable_to_non_nullable
as int,maximumLoadKg: null == maximumLoadKg ? _self.maximumLoadKg : maximumLoadKg // ignore: cast_nullable_to_non_nullable
as double,requiredPilots: null == requiredPilots ? _self.requiredPilots : requiredPilots // ignore: cast_nullable_to_non_nullable
as int,includesPilotWeight: null == includesPilotWeight ? _self.includesPilotWeight : includesPilotWeight // ignore: cast_nullable_to_non_nullable
as bool,includesEquipmentWeight: null == includesEquipmentWeight ? _self.includesEquipmentWeight : includesEquipmentWeight // ignore: cast_nullable_to_non_nullable
as bool,equipmentWeightKg: null == equipmentWeightKg ? _self.equipmentWeightKg : equipmentWeightKg // ignore: cast_nullable_to_non_nullable
as double,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as FlightPhase,cancellationStatus: null == cancellationStatus ? _self.cancellationStatus : cancellationStatus // ignore: cast_nullable_to_non_nullable
as int,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Flight].
extension FlightPatterns on Flight {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Flight value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Flight() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Flight value)  $default,){
final _that = this;
switch (_that) {
case _Flight():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Flight value)?  $default,){
final _that = this;
switch (_that) {
case _Flight() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String flightId,  int flightNumber,  String businessDate,  String baseId,  String baseName,  String aircraftId,  String aircraftName,  DateTime? movementAt,  DateTime? departureAt,  DateTime? expectedReturnAt,  int flightHeight,  int maximumPeople,  double maximumLoadKg,  int requiredPilots,  bool includesPilotWeight,  bool includesEquipmentWeight,  double equipmentWeightKg,  FlightPhase phase,  int cancellationStatus,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Flight() when $default != null:
return $default(_that.flightId,_that.flightNumber,_that.businessDate,_that.baseId,_that.baseName,_that.aircraftId,_that.aircraftName,_that.movementAt,_that.departureAt,_that.expectedReturnAt,_that.flightHeight,_that.maximumPeople,_that.maximumLoadKg,_that.requiredPilots,_that.includesPilotWeight,_that.includesEquipmentWeight,_that.equipmentWeightKg,_that.phase,_that.cancellationStatus,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String flightId,  int flightNumber,  String businessDate,  String baseId,  String baseName,  String aircraftId,  String aircraftName,  DateTime? movementAt,  DateTime? departureAt,  DateTime? expectedReturnAt,  int flightHeight,  int maximumPeople,  double maximumLoadKg,  int requiredPilots,  bool includesPilotWeight,  bool includesEquipmentWeight,  double equipmentWeightKg,  FlightPhase phase,  int cancellationStatus,  int revision)  $default,) {final _that = this;
switch (_that) {
case _Flight():
return $default(_that.flightId,_that.flightNumber,_that.businessDate,_that.baseId,_that.baseName,_that.aircraftId,_that.aircraftName,_that.movementAt,_that.departureAt,_that.expectedReturnAt,_that.flightHeight,_that.maximumPeople,_that.maximumLoadKg,_that.requiredPilots,_that.includesPilotWeight,_that.includesEquipmentWeight,_that.equipmentWeightKg,_that.phase,_that.cancellationStatus,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String flightId,  int flightNumber,  String businessDate,  String baseId,  String baseName,  String aircraftId,  String aircraftName,  DateTime? movementAt,  DateTime? departureAt,  DateTime? expectedReturnAt,  int flightHeight,  int maximumPeople,  double maximumLoadKg,  int requiredPilots,  bool includesPilotWeight,  bool includesEquipmentWeight,  double equipmentWeightKg,  FlightPhase phase,  int cancellationStatus,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _Flight() when $default != null:
return $default(_that.flightId,_that.flightNumber,_that.businessDate,_that.baseId,_that.baseName,_that.aircraftId,_that.aircraftName,_that.movementAt,_that.departureAt,_that.expectedReturnAt,_that.flightHeight,_that.maximumPeople,_that.maximumLoadKg,_that.requiredPilots,_that.includesPilotWeight,_that.includesEquipmentWeight,_that.equipmentWeightKg,_that.phase,_that.cancellationStatus,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _Flight extends Flight {
  const _Flight({required this.flightId, required this.flightNumber, required this.businessDate, required this.baseId, required this.baseName, required this.aircraftId, required this.aircraftName, this.movementAt, this.departureAt, this.expectedReturnAt, required this.flightHeight, required this.maximumPeople, required this.maximumLoadKg, required this.requiredPilots, required this.includesPilotWeight, required this.includesEquipmentWeight, required this.equipmentWeightKg, required this.phase, required this.cancellationStatus, required this.revision}): super._();
  

@override final  String flightId;
@override final  int flightNumber;
/// 营业日 `yyyy-MM-dd`（东京）。
@override final  String businessDate;
@override final  String baseId;
@override final  String baseName;
@override final  String aircraftId;
@override final  String aircraftName;
/// 预计移动（去登机）时刻——倒计时的基准。
@override final  DateTime? movementAt;
@override final  DateTime? departureAt;
@override final  DateTime? expectedReturnAt;
@override final  int flightHeight;
@override final  int maximumPeople;
@override final  double maximumLoadKg;
@override final  int requiredPilots;
@override final  bool includesPilotWeight;
@override final  bool includesEquipmentWeight;
@override final  double equipmentWeightKg;
@override final  FlightPhase phase;
/// 非 0 表示已被取消（flag4 / flag5）。
@override final  int cancellationStatus;
@override final  int revision;

/// Create a copy of Flight
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightCopyWith<_Flight> get copyWith => __$FlightCopyWithImpl<_Flight>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Flight&&(identical(other.flightId, flightId) || other.flightId == flightId)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.baseName, baseName) || other.baseName == baseName)&&(identical(other.aircraftId, aircraftId) || other.aircraftId == aircraftId)&&(identical(other.aircraftName, aircraftName) || other.aircraftName == aircraftName)&&(identical(other.movementAt, movementAt) || other.movementAt == movementAt)&&(identical(other.departureAt, departureAt) || other.departureAt == departureAt)&&(identical(other.expectedReturnAt, expectedReturnAt) || other.expectedReturnAt == expectedReturnAt)&&(identical(other.flightHeight, flightHeight) || other.flightHeight == flightHeight)&&(identical(other.maximumPeople, maximumPeople) || other.maximumPeople == maximumPeople)&&(identical(other.maximumLoadKg, maximumLoadKg) || other.maximumLoadKg == maximumLoadKg)&&(identical(other.requiredPilots, requiredPilots) || other.requiredPilots == requiredPilots)&&(identical(other.includesPilotWeight, includesPilotWeight) || other.includesPilotWeight == includesPilotWeight)&&(identical(other.includesEquipmentWeight, includesEquipmentWeight) || other.includesEquipmentWeight == includesEquipmentWeight)&&(identical(other.equipmentWeightKg, equipmentWeightKg) || other.equipmentWeightKg == equipmentWeightKg)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.cancellationStatus, cancellationStatus) || other.cancellationStatus == cancellationStatus)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hashAll([runtimeType,flightId,flightNumber,businessDate,baseId,baseName,aircraftId,aircraftName,movementAt,departureAt,expectedReturnAt,flightHeight,maximumPeople,maximumLoadKg,requiredPilots,includesPilotWeight,includesEquipmentWeight,equipmentWeightKg,phase,cancellationStatus,revision]);

@override
String toString() {
  return 'Flight(flightId: $flightId, flightNumber: $flightNumber, businessDate: $businessDate, baseId: $baseId, baseName: $baseName, aircraftId: $aircraftId, aircraftName: $aircraftName, movementAt: $movementAt, departureAt: $departureAt, expectedReturnAt: $expectedReturnAt, flightHeight: $flightHeight, maximumPeople: $maximumPeople, maximumLoadKg: $maximumLoadKg, requiredPilots: $requiredPilots, includesPilotWeight: $includesPilotWeight, includesEquipmentWeight: $includesEquipmentWeight, equipmentWeightKg: $equipmentWeightKg, phase: $phase, cancellationStatus: $cancellationStatus, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$FlightCopyWith<$Res> implements $FlightCopyWith<$Res> {
  factory _$FlightCopyWith(_Flight value, $Res Function(_Flight) _then) = __$FlightCopyWithImpl;
@override @useResult
$Res call({
 String flightId, int flightNumber, String businessDate, String baseId, String baseName, String aircraftId, String aircraftName, DateTime? movementAt, DateTime? departureAt, DateTime? expectedReturnAt, int flightHeight, int maximumPeople, double maximumLoadKg, int requiredPilots, bool includesPilotWeight, bool includesEquipmentWeight, double equipmentWeightKg, FlightPhase phase, int cancellationStatus, int revision
});




}
/// @nodoc
class __$FlightCopyWithImpl<$Res>
    implements _$FlightCopyWith<$Res> {
  __$FlightCopyWithImpl(this._self, this._then);

  final _Flight _self;
  final $Res Function(_Flight) _then;

/// Create a copy of Flight
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flightId = null,Object? flightNumber = null,Object? businessDate = null,Object? baseId = null,Object? baseName = null,Object? aircraftId = null,Object? aircraftName = null,Object? movementAt = freezed,Object? departureAt = freezed,Object? expectedReturnAt = freezed,Object? flightHeight = null,Object? maximumPeople = null,Object? maximumLoadKg = null,Object? requiredPilots = null,Object? includesPilotWeight = null,Object? includesEquipmentWeight = null,Object? equipmentWeightKg = null,Object? phase = null,Object? cancellationStatus = null,Object? revision = null,}) {
  return _then(_Flight(
flightId: null == flightId ? _self.flightId : flightId // ignore: cast_nullable_to_non_nullable
as String,flightNumber: null == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as int,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,baseId: null == baseId ? _self.baseId : baseId // ignore: cast_nullable_to_non_nullable
as String,baseName: null == baseName ? _self.baseName : baseName // ignore: cast_nullable_to_non_nullable
as String,aircraftId: null == aircraftId ? _self.aircraftId : aircraftId // ignore: cast_nullable_to_non_nullable
as String,aircraftName: null == aircraftName ? _self.aircraftName : aircraftName // ignore: cast_nullable_to_non_nullable
as String,movementAt: freezed == movementAt ? _self.movementAt : movementAt // ignore: cast_nullable_to_non_nullable
as DateTime?,departureAt: freezed == departureAt ? _self.departureAt : departureAt // ignore: cast_nullable_to_non_nullable
as DateTime?,expectedReturnAt: freezed == expectedReturnAt ? _self.expectedReturnAt : expectedReturnAt // ignore: cast_nullable_to_non_nullable
as DateTime?,flightHeight: null == flightHeight ? _self.flightHeight : flightHeight // ignore: cast_nullable_to_non_nullable
as int,maximumPeople: null == maximumPeople ? _self.maximumPeople : maximumPeople // ignore: cast_nullable_to_non_nullable
as int,maximumLoadKg: null == maximumLoadKg ? _self.maximumLoadKg : maximumLoadKg // ignore: cast_nullable_to_non_nullable
as double,requiredPilots: null == requiredPilots ? _self.requiredPilots : requiredPilots // ignore: cast_nullable_to_non_nullable
as int,includesPilotWeight: null == includesPilotWeight ? _self.includesPilotWeight : includesPilotWeight // ignore: cast_nullable_to_non_nullable
as bool,includesEquipmentWeight: null == includesEquipmentWeight ? _self.includesEquipmentWeight : includesEquipmentWeight // ignore: cast_nullable_to_non_nullable
as bool,equipmentWeightKg: null == equipmentWeightKg ? _self.equipmentWeightKg : equipmentWeightKg // ignore: cast_nullable_to_non_nullable
as double,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as FlightPhase,cancellationStatus: null == cancellationStatus ? _self.cancellationStatus : cancellationStatus // ignore: cast_nullable_to_non_nullable
as int,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$FlightDraft {

 String get businessDate; String get baseId; String get aircraftId; DateTime get movementAt; DateTime get departureAt; DateTime get expectedReturnAt; int get flightHeight; int get maximumPeople; double get maximumLoadKg; int get requiredPilots; bool get includesPilotWeight; bool get includesEquipmentWeight; double get equipmentWeightKg;/// 新建为 0；修改时为航班当前版本（乐观锁）。
 int get revision;
/// Create a copy of FlightDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightDraftCopyWith<FlightDraft> get copyWith => _$FlightDraftCopyWithImpl<FlightDraft>(this as FlightDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlightDraft&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.aircraftId, aircraftId) || other.aircraftId == aircraftId)&&(identical(other.movementAt, movementAt) || other.movementAt == movementAt)&&(identical(other.departureAt, departureAt) || other.departureAt == departureAt)&&(identical(other.expectedReturnAt, expectedReturnAt) || other.expectedReturnAt == expectedReturnAt)&&(identical(other.flightHeight, flightHeight) || other.flightHeight == flightHeight)&&(identical(other.maximumPeople, maximumPeople) || other.maximumPeople == maximumPeople)&&(identical(other.maximumLoadKg, maximumLoadKg) || other.maximumLoadKg == maximumLoadKg)&&(identical(other.requiredPilots, requiredPilots) || other.requiredPilots == requiredPilots)&&(identical(other.includesPilotWeight, includesPilotWeight) || other.includesPilotWeight == includesPilotWeight)&&(identical(other.includesEquipmentWeight, includesEquipmentWeight) || other.includesEquipmentWeight == includesEquipmentWeight)&&(identical(other.equipmentWeightKg, equipmentWeightKg) || other.equipmentWeightKg == equipmentWeightKg)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,businessDate,baseId,aircraftId,movementAt,departureAt,expectedReturnAt,flightHeight,maximumPeople,maximumLoadKg,requiredPilots,includesPilotWeight,includesEquipmentWeight,equipmentWeightKg,revision);

@override
String toString() {
  return 'FlightDraft(businessDate: $businessDate, baseId: $baseId, aircraftId: $aircraftId, movementAt: $movementAt, departureAt: $departureAt, expectedReturnAt: $expectedReturnAt, flightHeight: $flightHeight, maximumPeople: $maximumPeople, maximumLoadKg: $maximumLoadKg, requiredPilots: $requiredPilots, includesPilotWeight: $includesPilotWeight, includesEquipmentWeight: $includesEquipmentWeight, equipmentWeightKg: $equipmentWeightKg, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $FlightDraftCopyWith<$Res>  {
  factory $FlightDraftCopyWith(FlightDraft value, $Res Function(FlightDraft) _then) = _$FlightDraftCopyWithImpl;
@useResult
$Res call({
 String businessDate, String baseId, String aircraftId, DateTime movementAt, DateTime departureAt, DateTime expectedReturnAt, int flightHeight, int maximumPeople, double maximumLoadKg, int requiredPilots, bool includesPilotWeight, bool includesEquipmentWeight, double equipmentWeightKg, int revision
});




}
/// @nodoc
class _$FlightDraftCopyWithImpl<$Res>
    implements $FlightDraftCopyWith<$Res> {
  _$FlightDraftCopyWithImpl(this._self, this._then);

  final FlightDraft _self;
  final $Res Function(FlightDraft) _then;

/// Create a copy of FlightDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? businessDate = null,Object? baseId = null,Object? aircraftId = null,Object? movementAt = null,Object? departureAt = null,Object? expectedReturnAt = null,Object? flightHeight = null,Object? maximumPeople = null,Object? maximumLoadKg = null,Object? requiredPilots = null,Object? includesPilotWeight = null,Object? includesEquipmentWeight = null,Object? equipmentWeightKg = null,Object? revision = null,}) {
  return _then(_self.copyWith(
businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,baseId: null == baseId ? _self.baseId : baseId // ignore: cast_nullable_to_non_nullable
as String,aircraftId: null == aircraftId ? _self.aircraftId : aircraftId // ignore: cast_nullable_to_non_nullable
as String,movementAt: null == movementAt ? _self.movementAt : movementAt // ignore: cast_nullable_to_non_nullable
as DateTime,departureAt: null == departureAt ? _self.departureAt : departureAt // ignore: cast_nullable_to_non_nullable
as DateTime,expectedReturnAt: null == expectedReturnAt ? _self.expectedReturnAt : expectedReturnAt // ignore: cast_nullable_to_non_nullable
as DateTime,flightHeight: null == flightHeight ? _self.flightHeight : flightHeight // ignore: cast_nullable_to_non_nullable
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


/// Adds pattern-matching-related methods to [FlightDraft].
extension FlightDraftPatterns on FlightDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlightDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlightDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlightDraft value)  $default,){
final _that = this;
switch (_that) {
case _FlightDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlightDraft value)?  $default,){
final _that = this;
switch (_that) {
case _FlightDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String businessDate,  String baseId,  String aircraftId,  DateTime movementAt,  DateTime departureAt,  DateTime expectedReturnAt,  int flightHeight,  int maximumPeople,  double maximumLoadKg,  int requiredPilots,  bool includesPilotWeight,  bool includesEquipmentWeight,  double equipmentWeightKg,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlightDraft() when $default != null:
return $default(_that.businessDate,_that.baseId,_that.aircraftId,_that.movementAt,_that.departureAt,_that.expectedReturnAt,_that.flightHeight,_that.maximumPeople,_that.maximumLoadKg,_that.requiredPilots,_that.includesPilotWeight,_that.includesEquipmentWeight,_that.equipmentWeightKg,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String businessDate,  String baseId,  String aircraftId,  DateTime movementAt,  DateTime departureAt,  DateTime expectedReturnAt,  int flightHeight,  int maximumPeople,  double maximumLoadKg,  int requiredPilots,  bool includesPilotWeight,  bool includesEquipmentWeight,  double equipmentWeightKg,  int revision)  $default,) {final _that = this;
switch (_that) {
case _FlightDraft():
return $default(_that.businessDate,_that.baseId,_that.aircraftId,_that.movementAt,_that.departureAt,_that.expectedReturnAt,_that.flightHeight,_that.maximumPeople,_that.maximumLoadKg,_that.requiredPilots,_that.includesPilotWeight,_that.includesEquipmentWeight,_that.equipmentWeightKg,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String businessDate,  String baseId,  String aircraftId,  DateTime movementAt,  DateTime departureAt,  DateTime expectedReturnAt,  int flightHeight,  int maximumPeople,  double maximumLoadKg,  int requiredPilots,  bool includesPilotWeight,  bool includesEquipmentWeight,  double equipmentWeightKg,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _FlightDraft() when $default != null:
return $default(_that.businessDate,_that.baseId,_that.aircraftId,_that.movementAt,_that.departureAt,_that.expectedReturnAt,_that.flightHeight,_that.maximumPeople,_that.maximumLoadKg,_that.requiredPilots,_that.includesPilotWeight,_that.includesEquipmentWeight,_that.equipmentWeightKg,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _FlightDraft implements FlightDraft {
  const _FlightDraft({required this.businessDate, required this.baseId, required this.aircraftId, required this.movementAt, required this.departureAt, required this.expectedReturnAt, required this.flightHeight, required this.maximumPeople, required this.maximumLoadKg, required this.requiredPilots, required this.includesPilotWeight, required this.includesEquipmentWeight, required this.equipmentWeightKg, required this.revision});
  

@override final  String businessDate;
@override final  String baseId;
@override final  String aircraftId;
@override final  DateTime movementAt;
@override final  DateTime departureAt;
@override final  DateTime expectedReturnAt;
@override final  int flightHeight;
@override final  int maximumPeople;
@override final  double maximumLoadKg;
@override final  int requiredPilots;
@override final  bool includesPilotWeight;
@override final  bool includesEquipmentWeight;
@override final  double equipmentWeightKg;
/// 新建为 0；修改时为航班当前版本（乐观锁）。
@override final  int revision;

/// Create a copy of FlightDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightDraftCopyWith<_FlightDraft> get copyWith => __$FlightDraftCopyWithImpl<_FlightDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlightDraft&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.aircraftId, aircraftId) || other.aircraftId == aircraftId)&&(identical(other.movementAt, movementAt) || other.movementAt == movementAt)&&(identical(other.departureAt, departureAt) || other.departureAt == departureAt)&&(identical(other.expectedReturnAt, expectedReturnAt) || other.expectedReturnAt == expectedReturnAt)&&(identical(other.flightHeight, flightHeight) || other.flightHeight == flightHeight)&&(identical(other.maximumPeople, maximumPeople) || other.maximumPeople == maximumPeople)&&(identical(other.maximumLoadKg, maximumLoadKg) || other.maximumLoadKg == maximumLoadKg)&&(identical(other.requiredPilots, requiredPilots) || other.requiredPilots == requiredPilots)&&(identical(other.includesPilotWeight, includesPilotWeight) || other.includesPilotWeight == includesPilotWeight)&&(identical(other.includesEquipmentWeight, includesEquipmentWeight) || other.includesEquipmentWeight == includesEquipmentWeight)&&(identical(other.equipmentWeightKg, equipmentWeightKg) || other.equipmentWeightKg == equipmentWeightKg)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,businessDate,baseId,aircraftId,movementAt,departureAt,expectedReturnAt,flightHeight,maximumPeople,maximumLoadKg,requiredPilots,includesPilotWeight,includesEquipmentWeight,equipmentWeightKg,revision);

@override
String toString() {
  return 'FlightDraft(businessDate: $businessDate, baseId: $baseId, aircraftId: $aircraftId, movementAt: $movementAt, departureAt: $departureAt, expectedReturnAt: $expectedReturnAt, flightHeight: $flightHeight, maximumPeople: $maximumPeople, maximumLoadKg: $maximumLoadKg, requiredPilots: $requiredPilots, includesPilotWeight: $includesPilotWeight, includesEquipmentWeight: $includesEquipmentWeight, equipmentWeightKg: $equipmentWeightKg, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$FlightDraftCopyWith<$Res> implements $FlightDraftCopyWith<$Res> {
  factory _$FlightDraftCopyWith(_FlightDraft value, $Res Function(_FlightDraft) _then) = __$FlightDraftCopyWithImpl;
@override @useResult
$Res call({
 String businessDate, String baseId, String aircraftId, DateTime movementAt, DateTime departureAt, DateTime expectedReturnAt, int flightHeight, int maximumPeople, double maximumLoadKg, int requiredPilots, bool includesPilotWeight, bool includesEquipmentWeight, double equipmentWeightKg, int revision
});




}
/// @nodoc
class __$FlightDraftCopyWithImpl<$Res>
    implements _$FlightDraftCopyWith<$Res> {
  __$FlightDraftCopyWithImpl(this._self, this._then);

  final _FlightDraft _self;
  final $Res Function(_FlightDraft) _then;

/// Create a copy of FlightDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? businessDate = null,Object? baseId = null,Object? aircraftId = null,Object? movementAt = null,Object? departureAt = null,Object? expectedReturnAt = null,Object? flightHeight = null,Object? maximumPeople = null,Object? maximumLoadKg = null,Object? requiredPilots = null,Object? includesPilotWeight = null,Object? includesEquipmentWeight = null,Object? equipmentWeightKg = null,Object? revision = null,}) {
  return _then(_FlightDraft(
businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,baseId: null == baseId ? _self.baseId : baseId // ignore: cast_nullable_to_non_nullable
as String,aircraftId: null == aircraftId ? _self.aircraftId : aircraftId // ignore: cast_nullable_to_non_nullable
as String,movementAt: null == movementAt ? _self.movementAt : movementAt // ignore: cast_nullable_to_non_nullable
as DateTime,departureAt: null == departureAt ? _self.departureAt : departureAt // ignore: cast_nullable_to_non_nullable
as DateTime,expectedReturnAt: null == expectedReturnAt ? _self.expectedReturnAt : expectedReturnAt // ignore: cast_nullable_to_non_nullable
as DateTime,flightHeight: null == flightHeight ? _self.flightHeight : flightHeight // ignore: cast_nullable_to_non_nullable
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

// dart format on
