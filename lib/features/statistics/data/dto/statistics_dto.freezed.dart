// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statistics_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StatisticsSummaryDto {

 int get plannedCustomers; int get completedCustomers; int get totalFlights; int get workJumps; int get benefitJumps; num get completionPercent;
/// Create a copy of StatisticsSummaryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatisticsSummaryDtoCopyWith<StatisticsSummaryDto> get copyWith => _$StatisticsSummaryDtoCopyWithImpl<StatisticsSummaryDto>(this as StatisticsSummaryDto, _$identity);

  /// Serializes this StatisticsSummaryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatisticsSummaryDto&&(identical(other.plannedCustomers, plannedCustomers) || other.plannedCustomers == plannedCustomers)&&(identical(other.completedCustomers, completedCustomers) || other.completedCustomers == completedCustomers)&&(identical(other.totalFlights, totalFlights) || other.totalFlights == totalFlights)&&(identical(other.workJumps, workJumps) || other.workJumps == workJumps)&&(identical(other.benefitJumps, benefitJumps) || other.benefitJumps == benefitJumps)&&(identical(other.completionPercent, completionPercent) || other.completionPercent == completionPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,plannedCustomers,completedCustomers,totalFlights,workJumps,benefitJumps,completionPercent);

@override
String toString() {
  return 'StatisticsSummaryDto(plannedCustomers: $plannedCustomers, completedCustomers: $completedCustomers, totalFlights: $totalFlights, workJumps: $workJumps, benefitJumps: $benefitJumps, completionPercent: $completionPercent)';
}


}

/// @nodoc
abstract mixin class $StatisticsSummaryDtoCopyWith<$Res>  {
  factory $StatisticsSummaryDtoCopyWith(StatisticsSummaryDto value, $Res Function(StatisticsSummaryDto) _then) = _$StatisticsSummaryDtoCopyWithImpl;
@useResult
$Res call({
 int plannedCustomers, int completedCustomers, int totalFlights, int workJumps, int benefitJumps, num completionPercent
});




}
/// @nodoc
class _$StatisticsSummaryDtoCopyWithImpl<$Res>
    implements $StatisticsSummaryDtoCopyWith<$Res> {
  _$StatisticsSummaryDtoCopyWithImpl(this._self, this._then);

  final StatisticsSummaryDto _self;
  final $Res Function(StatisticsSummaryDto) _then;

/// Create a copy of StatisticsSummaryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? plannedCustomers = null,Object? completedCustomers = null,Object? totalFlights = null,Object? workJumps = null,Object? benefitJumps = null,Object? completionPercent = null,}) {
  return _then(_self.copyWith(
plannedCustomers: null == plannedCustomers ? _self.plannedCustomers : plannedCustomers // ignore: cast_nullable_to_non_nullable
as int,completedCustomers: null == completedCustomers ? _self.completedCustomers : completedCustomers // ignore: cast_nullable_to_non_nullable
as int,totalFlights: null == totalFlights ? _self.totalFlights : totalFlights // ignore: cast_nullable_to_non_nullable
as int,workJumps: null == workJumps ? _self.workJumps : workJumps // ignore: cast_nullable_to_non_nullable
as int,benefitJumps: null == benefitJumps ? _self.benefitJumps : benefitJumps // ignore: cast_nullable_to_non_nullable
as int,completionPercent: null == completionPercent ? _self.completionPercent : completionPercent // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [StatisticsSummaryDto].
extension StatisticsSummaryDtoPatterns on StatisticsSummaryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatisticsSummaryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatisticsSummaryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatisticsSummaryDto value)  $default,){
final _that = this;
switch (_that) {
case _StatisticsSummaryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatisticsSummaryDto value)?  $default,){
final _that = this;
switch (_that) {
case _StatisticsSummaryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int plannedCustomers,  int completedCustomers,  int totalFlights,  int workJumps,  int benefitJumps,  num completionPercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatisticsSummaryDto() when $default != null:
return $default(_that.plannedCustomers,_that.completedCustomers,_that.totalFlights,_that.workJumps,_that.benefitJumps,_that.completionPercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int plannedCustomers,  int completedCustomers,  int totalFlights,  int workJumps,  int benefitJumps,  num completionPercent)  $default,) {final _that = this;
switch (_that) {
case _StatisticsSummaryDto():
return $default(_that.plannedCustomers,_that.completedCustomers,_that.totalFlights,_that.workJumps,_that.benefitJumps,_that.completionPercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int plannedCustomers,  int completedCustomers,  int totalFlights,  int workJumps,  int benefitJumps,  num completionPercent)?  $default,) {final _that = this;
switch (_that) {
case _StatisticsSummaryDto() when $default != null:
return $default(_that.plannedCustomers,_that.completedCustomers,_that.totalFlights,_that.workJumps,_that.benefitJumps,_that.completionPercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatisticsSummaryDto extends StatisticsSummaryDto {
  const _StatisticsSummaryDto({required this.plannedCustomers, required this.completedCustomers, required this.totalFlights, required this.workJumps, required this.benefitJumps, required this.completionPercent}): super._();
  factory _StatisticsSummaryDto.fromJson(Map<String, dynamic> json) => _$StatisticsSummaryDtoFromJson(json);

@override final  int plannedCustomers;
@override final  int completedCustomers;
@override final  int totalFlights;
@override final  int workJumps;
@override final  int benefitJumps;
@override final  num completionPercent;

/// Create a copy of StatisticsSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatisticsSummaryDtoCopyWith<_StatisticsSummaryDto> get copyWith => __$StatisticsSummaryDtoCopyWithImpl<_StatisticsSummaryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatisticsSummaryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatisticsSummaryDto&&(identical(other.plannedCustomers, plannedCustomers) || other.plannedCustomers == plannedCustomers)&&(identical(other.completedCustomers, completedCustomers) || other.completedCustomers == completedCustomers)&&(identical(other.totalFlights, totalFlights) || other.totalFlights == totalFlights)&&(identical(other.workJumps, workJumps) || other.workJumps == workJumps)&&(identical(other.benefitJumps, benefitJumps) || other.benefitJumps == benefitJumps)&&(identical(other.completionPercent, completionPercent) || other.completionPercent == completionPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,plannedCustomers,completedCustomers,totalFlights,workJumps,benefitJumps,completionPercent);

@override
String toString() {
  return 'StatisticsSummaryDto(plannedCustomers: $plannedCustomers, completedCustomers: $completedCustomers, totalFlights: $totalFlights, workJumps: $workJumps, benefitJumps: $benefitJumps, completionPercent: $completionPercent)';
}


}

/// @nodoc
abstract mixin class _$StatisticsSummaryDtoCopyWith<$Res> implements $StatisticsSummaryDtoCopyWith<$Res> {
  factory _$StatisticsSummaryDtoCopyWith(_StatisticsSummaryDto value, $Res Function(_StatisticsSummaryDto) _then) = __$StatisticsSummaryDtoCopyWithImpl;
@override @useResult
$Res call({
 int plannedCustomers, int completedCustomers, int totalFlights, int workJumps, int benefitJumps, num completionPercent
});




}
/// @nodoc
class __$StatisticsSummaryDtoCopyWithImpl<$Res>
    implements _$StatisticsSummaryDtoCopyWith<$Res> {
  __$StatisticsSummaryDtoCopyWithImpl(this._self, this._then);

  final _StatisticsSummaryDto _self;
  final $Res Function(_StatisticsSummaryDto) _then;

/// Create a copy of StatisticsSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? plannedCustomers = null,Object? completedCustomers = null,Object? totalFlights = null,Object? workJumps = null,Object? benefitJumps = null,Object? completionPercent = null,}) {
  return _then(_StatisticsSummaryDto(
plannedCustomers: null == plannedCustomers ? _self.plannedCustomers : plannedCustomers // ignore: cast_nullable_to_non_nullable
as int,completedCustomers: null == completedCustomers ? _self.completedCustomers : completedCustomers // ignore: cast_nullable_to_non_nullable
as int,totalFlights: null == totalFlights ? _self.totalFlights : totalFlights // ignore: cast_nullable_to_non_nullable
as int,workJumps: null == workJumps ? _self.workJumps : workJumps // ignore: cast_nullable_to_non_nullable
as int,benefitJumps: null == benefitJumps ? _self.benefitJumps : benefitJumps // ignore: cast_nullable_to_non_nullable
as int,completionPercent: null == completionPercent ? _self.completionPercent : completionPercent // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$StaffStatLineDto {

 String get accountId; String get name; String? get identity; int get attendanceDays; int get workJumps; int get benefitJumps; int get drivingCount; int get flightDays; bool? get overridden; int? get adjustmentRevision;
/// Create a copy of StaffStatLineDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffStatLineDtoCopyWith<StaffStatLineDto> get copyWith => _$StaffStatLineDtoCopyWithImpl<StaffStatLineDto>(this as StaffStatLineDto, _$identity);

  /// Serializes this StaffStatLineDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffStatLineDto&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.name, name) || other.name == name)&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.attendanceDays, attendanceDays) || other.attendanceDays == attendanceDays)&&(identical(other.workJumps, workJumps) || other.workJumps == workJumps)&&(identical(other.benefitJumps, benefitJumps) || other.benefitJumps == benefitJumps)&&(identical(other.drivingCount, drivingCount) || other.drivingCount == drivingCount)&&(identical(other.flightDays, flightDays) || other.flightDays == flightDays)&&(identical(other.overridden, overridden) || other.overridden == overridden)&&(identical(other.adjustmentRevision, adjustmentRevision) || other.adjustmentRevision == adjustmentRevision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accountId,name,identity,attendanceDays,workJumps,benefitJumps,drivingCount,flightDays,overridden,adjustmentRevision);

@override
String toString() {
  return 'StaffStatLineDto(accountId: $accountId, name: $name, identity: $identity, attendanceDays: $attendanceDays, workJumps: $workJumps, benefitJumps: $benefitJumps, drivingCount: $drivingCount, flightDays: $flightDays, overridden: $overridden, adjustmentRevision: $adjustmentRevision)';
}


}

/// @nodoc
abstract mixin class $StaffStatLineDtoCopyWith<$Res>  {
  factory $StaffStatLineDtoCopyWith(StaffStatLineDto value, $Res Function(StaffStatLineDto) _then) = _$StaffStatLineDtoCopyWithImpl;
@useResult
$Res call({
 String accountId, String name, String? identity, int attendanceDays, int workJumps, int benefitJumps, int drivingCount, int flightDays, bool? overridden, int? adjustmentRevision
});




}
/// @nodoc
class _$StaffStatLineDtoCopyWithImpl<$Res>
    implements $StaffStatLineDtoCopyWith<$Res> {
  _$StaffStatLineDtoCopyWithImpl(this._self, this._then);

  final StaffStatLineDto _self;
  final $Res Function(StaffStatLineDto) _then;

/// Create a copy of StaffStatLineDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountId = null,Object? name = null,Object? identity = freezed,Object? attendanceDays = null,Object? workJumps = null,Object? benefitJumps = null,Object? drivingCount = null,Object? flightDays = null,Object? overridden = freezed,Object? adjustmentRevision = freezed,}) {
  return _then(_self.copyWith(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,identity: freezed == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as String?,attendanceDays: null == attendanceDays ? _self.attendanceDays : attendanceDays // ignore: cast_nullable_to_non_nullable
as int,workJumps: null == workJumps ? _self.workJumps : workJumps // ignore: cast_nullable_to_non_nullable
as int,benefitJumps: null == benefitJumps ? _self.benefitJumps : benefitJumps // ignore: cast_nullable_to_non_nullable
as int,drivingCount: null == drivingCount ? _self.drivingCount : drivingCount // ignore: cast_nullable_to_non_nullable
as int,flightDays: null == flightDays ? _self.flightDays : flightDays // ignore: cast_nullable_to_non_nullable
as int,overridden: freezed == overridden ? _self.overridden : overridden // ignore: cast_nullable_to_non_nullable
as bool?,adjustmentRevision: freezed == adjustmentRevision ? _self.adjustmentRevision : adjustmentRevision // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffStatLineDto].
extension StaffStatLineDtoPatterns on StaffStatLineDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffStatLineDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffStatLineDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffStatLineDto value)  $default,){
final _that = this;
switch (_that) {
case _StaffStatLineDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffStatLineDto value)?  $default,){
final _that = this;
switch (_that) {
case _StaffStatLineDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accountId,  String name,  String? identity,  int attendanceDays,  int workJumps,  int benefitJumps,  int drivingCount,  int flightDays,  bool? overridden,  int? adjustmentRevision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffStatLineDto() when $default != null:
return $default(_that.accountId,_that.name,_that.identity,_that.attendanceDays,_that.workJumps,_that.benefitJumps,_that.drivingCount,_that.flightDays,_that.overridden,_that.adjustmentRevision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accountId,  String name,  String? identity,  int attendanceDays,  int workJumps,  int benefitJumps,  int drivingCount,  int flightDays,  bool? overridden,  int? adjustmentRevision)  $default,) {final _that = this;
switch (_that) {
case _StaffStatLineDto():
return $default(_that.accountId,_that.name,_that.identity,_that.attendanceDays,_that.workJumps,_that.benefitJumps,_that.drivingCount,_that.flightDays,_that.overridden,_that.adjustmentRevision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accountId,  String name,  String? identity,  int attendanceDays,  int workJumps,  int benefitJumps,  int drivingCount,  int flightDays,  bool? overridden,  int? adjustmentRevision)?  $default,) {final _that = this;
switch (_that) {
case _StaffStatLineDto() when $default != null:
return $default(_that.accountId,_that.name,_that.identity,_that.attendanceDays,_that.workJumps,_that.benefitJumps,_that.drivingCount,_that.flightDays,_that.overridden,_that.adjustmentRevision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffStatLineDto extends StaffStatLineDto {
  const _StaffStatLineDto({required this.accountId, required this.name, this.identity, required this.attendanceDays, required this.workJumps, required this.benefitJumps, required this.drivingCount, required this.flightDays, this.overridden, this.adjustmentRevision}): super._();
  factory _StaffStatLineDto.fromJson(Map<String, dynamic> json) => _$StaffStatLineDtoFromJson(json);

@override final  String accountId;
@override final  String name;
@override final  String? identity;
@override final  int attendanceDays;
@override final  int workJumps;
@override final  int benefitJumps;
@override final  int drivingCount;
@override final  int flightDays;
@override final  bool? overridden;
@override final  int? adjustmentRevision;

/// Create a copy of StaffStatLineDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffStatLineDtoCopyWith<_StaffStatLineDto> get copyWith => __$StaffStatLineDtoCopyWithImpl<_StaffStatLineDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffStatLineDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffStatLineDto&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.name, name) || other.name == name)&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.attendanceDays, attendanceDays) || other.attendanceDays == attendanceDays)&&(identical(other.workJumps, workJumps) || other.workJumps == workJumps)&&(identical(other.benefitJumps, benefitJumps) || other.benefitJumps == benefitJumps)&&(identical(other.drivingCount, drivingCount) || other.drivingCount == drivingCount)&&(identical(other.flightDays, flightDays) || other.flightDays == flightDays)&&(identical(other.overridden, overridden) || other.overridden == overridden)&&(identical(other.adjustmentRevision, adjustmentRevision) || other.adjustmentRevision == adjustmentRevision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accountId,name,identity,attendanceDays,workJumps,benefitJumps,drivingCount,flightDays,overridden,adjustmentRevision);

@override
String toString() {
  return 'StaffStatLineDto(accountId: $accountId, name: $name, identity: $identity, attendanceDays: $attendanceDays, workJumps: $workJumps, benefitJumps: $benefitJumps, drivingCount: $drivingCount, flightDays: $flightDays, overridden: $overridden, adjustmentRevision: $adjustmentRevision)';
}


}

/// @nodoc
abstract mixin class _$StaffStatLineDtoCopyWith<$Res> implements $StaffStatLineDtoCopyWith<$Res> {
  factory _$StaffStatLineDtoCopyWith(_StaffStatLineDto value, $Res Function(_StaffStatLineDto) _then) = __$StaffStatLineDtoCopyWithImpl;
@override @useResult
$Res call({
 String accountId, String name, String? identity, int attendanceDays, int workJumps, int benefitJumps, int drivingCount, int flightDays, bool? overridden, int? adjustmentRevision
});




}
/// @nodoc
class __$StaffStatLineDtoCopyWithImpl<$Res>
    implements _$StaffStatLineDtoCopyWith<$Res> {
  __$StaffStatLineDtoCopyWithImpl(this._self, this._then);

  final _StaffStatLineDto _self;
  final $Res Function(_StaffStatLineDto) _then;

/// Create a copy of StaffStatLineDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountId = null,Object? name = null,Object? identity = freezed,Object? attendanceDays = null,Object? workJumps = null,Object? benefitJumps = null,Object? drivingCount = null,Object? flightDays = null,Object? overridden = freezed,Object? adjustmentRevision = freezed,}) {
  return _then(_StaffStatLineDto(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,identity: freezed == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as String?,attendanceDays: null == attendanceDays ? _self.attendanceDays : attendanceDays // ignore: cast_nullable_to_non_nullable
as int,workJumps: null == workJumps ? _self.workJumps : workJumps // ignore: cast_nullable_to_non_nullable
as int,benefitJumps: null == benefitJumps ? _self.benefitJumps : benefitJumps // ignore: cast_nullable_to_non_nullable
as int,drivingCount: null == drivingCount ? _self.drivingCount : drivingCount // ignore: cast_nullable_to_non_nullable
as int,flightDays: null == flightDays ? _self.flightDays : flightDays // ignore: cast_nullable_to_non_nullable
as int,overridden: freezed == overridden ? _self.overridden : overridden // ignore: cast_nullable_to_non_nullable
as bool?,adjustmentRevision: freezed == adjustmentRevision ? _self.adjustmentRevision : adjustmentRevision // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$StatisticsReportDto {

 StatisticsSummaryDto get summary; List<StaffStatLineDto> get staff;
/// Create a copy of StatisticsReportDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatisticsReportDtoCopyWith<StatisticsReportDto> get copyWith => _$StatisticsReportDtoCopyWithImpl<StatisticsReportDto>(this as StatisticsReportDto, _$identity);

  /// Serializes this StatisticsReportDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatisticsReportDto&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other.staff, staff));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,summary,const DeepCollectionEquality().hash(staff));

@override
String toString() {
  return 'StatisticsReportDto(summary: $summary, staff: $staff)';
}


}

/// @nodoc
abstract mixin class $StatisticsReportDtoCopyWith<$Res>  {
  factory $StatisticsReportDtoCopyWith(StatisticsReportDto value, $Res Function(StatisticsReportDto) _then) = _$StatisticsReportDtoCopyWithImpl;
@useResult
$Res call({
 StatisticsSummaryDto summary, List<StaffStatLineDto> staff
});


$StatisticsSummaryDtoCopyWith<$Res> get summary;

}
/// @nodoc
class _$StatisticsReportDtoCopyWithImpl<$Res>
    implements $StatisticsReportDtoCopyWith<$Res> {
  _$StatisticsReportDtoCopyWithImpl(this._self, this._then);

  final StatisticsReportDto _self;
  final $Res Function(StatisticsReportDto) _then;

/// Create a copy of StatisticsReportDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? summary = null,Object? staff = null,}) {
  return _then(_self.copyWith(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as StatisticsSummaryDto,staff: null == staff ? _self.staff : staff // ignore: cast_nullable_to_non_nullable
as List<StaffStatLineDto>,
  ));
}
/// Create a copy of StatisticsReportDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatisticsSummaryDtoCopyWith<$Res> get summary {
  
  return $StatisticsSummaryDtoCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// Adds pattern-matching-related methods to [StatisticsReportDto].
extension StatisticsReportDtoPatterns on StatisticsReportDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatisticsReportDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatisticsReportDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatisticsReportDto value)  $default,){
final _that = this;
switch (_that) {
case _StatisticsReportDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatisticsReportDto value)?  $default,){
final _that = this;
switch (_that) {
case _StatisticsReportDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StatisticsSummaryDto summary,  List<StaffStatLineDto> staff)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatisticsReportDto() when $default != null:
return $default(_that.summary,_that.staff);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StatisticsSummaryDto summary,  List<StaffStatLineDto> staff)  $default,) {final _that = this;
switch (_that) {
case _StatisticsReportDto():
return $default(_that.summary,_that.staff);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StatisticsSummaryDto summary,  List<StaffStatLineDto> staff)?  $default,) {final _that = this;
switch (_that) {
case _StatisticsReportDto() when $default != null:
return $default(_that.summary,_that.staff);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatisticsReportDto extends StatisticsReportDto {
  const _StatisticsReportDto({required this.summary, final  List<StaffStatLineDto> staff = const <StaffStatLineDto>[]}): _staff = staff,super._();
  factory _StatisticsReportDto.fromJson(Map<String, dynamic> json) => _$StatisticsReportDtoFromJson(json);

@override final  StatisticsSummaryDto summary;
 final  List<StaffStatLineDto> _staff;
@override@JsonKey() List<StaffStatLineDto> get staff {
  if (_staff is EqualUnmodifiableListView) return _staff;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_staff);
}


/// Create a copy of StatisticsReportDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatisticsReportDtoCopyWith<_StatisticsReportDto> get copyWith => __$StatisticsReportDtoCopyWithImpl<_StatisticsReportDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatisticsReportDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatisticsReportDto&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other._staff, _staff));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,summary,const DeepCollectionEquality().hash(_staff));

@override
String toString() {
  return 'StatisticsReportDto(summary: $summary, staff: $staff)';
}


}

/// @nodoc
abstract mixin class _$StatisticsReportDtoCopyWith<$Res> implements $StatisticsReportDtoCopyWith<$Res> {
  factory _$StatisticsReportDtoCopyWith(_StatisticsReportDto value, $Res Function(_StatisticsReportDto) _then) = __$StatisticsReportDtoCopyWithImpl;
@override @useResult
$Res call({
 StatisticsSummaryDto summary, List<StaffStatLineDto> staff
});


@override $StatisticsSummaryDtoCopyWith<$Res> get summary;

}
/// @nodoc
class __$StatisticsReportDtoCopyWithImpl<$Res>
    implements _$StatisticsReportDtoCopyWith<$Res> {
  __$StatisticsReportDtoCopyWithImpl(this._self, this._then);

  final _StatisticsReportDto _self;
  final $Res Function(_StatisticsReportDto) _then;

/// Create a copy of StatisticsReportDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? summary = null,Object? staff = null,}) {
  return _then(_StatisticsReportDto(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as StatisticsSummaryDto,staff: null == staff ? _self._staff : staff // ignore: cast_nullable_to_non_nullable
as List<StaffStatLineDto>,
  ));
}

/// Create a copy of StatisticsReportDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatisticsSummaryDtoCopyWith<$Res> get summary {
  
  return $StatisticsSummaryDtoCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// @nodoc
mixin _$FinanceCellDto {

 String get day; num get amount; String? get fileId; String? get fileName; String? get submittedBy; int get revision;
/// Create a copy of FinanceCellDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FinanceCellDtoCopyWith<FinanceCellDto> get copyWith => _$FinanceCellDtoCopyWithImpl<FinanceCellDto>(this as FinanceCellDto, _$identity);

  /// Serializes this FinanceCellDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FinanceCellDto&&(identical(other.day, day) || other.day == day)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.fileId, fileId) || other.fileId == fileId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.submittedBy, submittedBy) || other.submittedBy == submittedBy)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,day,amount,fileId,fileName,submittedBy,revision);

@override
String toString() {
  return 'FinanceCellDto(day: $day, amount: $amount, fileId: $fileId, fileName: $fileName, submittedBy: $submittedBy, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $FinanceCellDtoCopyWith<$Res>  {
  factory $FinanceCellDtoCopyWith(FinanceCellDto value, $Res Function(FinanceCellDto) _then) = _$FinanceCellDtoCopyWithImpl;
@useResult
$Res call({
 String day, num amount, String? fileId, String? fileName, String? submittedBy, int revision
});




}
/// @nodoc
class _$FinanceCellDtoCopyWithImpl<$Res>
    implements $FinanceCellDtoCopyWith<$Res> {
  _$FinanceCellDtoCopyWithImpl(this._self, this._then);

  final FinanceCellDto _self;
  final $Res Function(FinanceCellDto) _then;

/// Create a copy of FinanceCellDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? amount = null,Object? fileId = freezed,Object? fileName = freezed,Object? submittedBy = freezed,Object? revision = null,}) {
  return _then(_self.copyWith(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,fileId: freezed == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,submittedBy: freezed == submittedBy ? _self.submittedBy : submittedBy // ignore: cast_nullable_to_non_nullable
as String?,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FinanceCellDto].
extension FinanceCellDtoPatterns on FinanceCellDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FinanceCellDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FinanceCellDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FinanceCellDto value)  $default,){
final _that = this;
switch (_that) {
case _FinanceCellDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FinanceCellDto value)?  $default,){
final _that = this;
switch (_that) {
case _FinanceCellDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String day,  num amount,  String? fileId,  String? fileName,  String? submittedBy,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FinanceCellDto() when $default != null:
return $default(_that.day,_that.amount,_that.fileId,_that.fileName,_that.submittedBy,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String day,  num amount,  String? fileId,  String? fileName,  String? submittedBy,  int revision)  $default,) {final _that = this;
switch (_that) {
case _FinanceCellDto():
return $default(_that.day,_that.amount,_that.fileId,_that.fileName,_that.submittedBy,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String day,  num amount,  String? fileId,  String? fileName,  String? submittedBy,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _FinanceCellDto() when $default != null:
return $default(_that.day,_that.amount,_that.fileId,_that.fileName,_that.submittedBy,_that.revision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FinanceCellDto extends FinanceCellDto {
  const _FinanceCellDto({required this.day, required this.amount, this.fileId, this.fileName, this.submittedBy, this.revision = 0}): super._();
  factory _FinanceCellDto.fromJson(Map<String, dynamic> json) => _$FinanceCellDtoFromJson(json);

@override final  String day;
@override final  num amount;
@override final  String? fileId;
@override final  String? fileName;
@override final  String? submittedBy;
@override@JsonKey() final  int revision;

/// Create a copy of FinanceCellDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinanceCellDtoCopyWith<_FinanceCellDto> get copyWith => __$FinanceCellDtoCopyWithImpl<_FinanceCellDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FinanceCellDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FinanceCellDto&&(identical(other.day, day) || other.day == day)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.fileId, fileId) || other.fileId == fileId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.submittedBy, submittedBy) || other.submittedBy == submittedBy)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,day,amount,fileId,fileName,submittedBy,revision);

@override
String toString() {
  return 'FinanceCellDto(day: $day, amount: $amount, fileId: $fileId, fileName: $fileName, submittedBy: $submittedBy, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$FinanceCellDtoCopyWith<$Res> implements $FinanceCellDtoCopyWith<$Res> {
  factory _$FinanceCellDtoCopyWith(_FinanceCellDto value, $Res Function(_FinanceCellDto) _then) = __$FinanceCellDtoCopyWithImpl;
@override @useResult
$Res call({
 String day, num amount, String? fileId, String? fileName, String? submittedBy, int revision
});




}
/// @nodoc
class __$FinanceCellDtoCopyWithImpl<$Res>
    implements _$FinanceCellDtoCopyWith<$Res> {
  __$FinanceCellDtoCopyWithImpl(this._self, this._then);

  final _FinanceCellDto _self;
  final $Res Function(_FinanceCellDto) _then;

/// Create a copy of FinanceCellDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? amount = null,Object? fileId = freezed,Object? fileName = freezed,Object? submittedBy = freezed,Object? revision = null,}) {
  return _then(_FinanceCellDto(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,fileId: freezed == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,submittedBy: freezed == submittedBy ? _self.submittedBy : submittedBy // ignore: cast_nullable_to_non_nullable
as String?,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$FinanceMetricDto {

 String get key; String? get itemId; String get title; String get direction; List<FinanceCellDto> get cells;
/// Create a copy of FinanceMetricDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FinanceMetricDtoCopyWith<FinanceMetricDto> get copyWith => _$FinanceMetricDtoCopyWithImpl<FinanceMetricDto>(this as FinanceMetricDto, _$identity);

  /// Serializes this FinanceMetricDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FinanceMetricDto&&(identical(other.key, key) || other.key == key)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.title, title) || other.title == title)&&(identical(other.direction, direction) || other.direction == direction)&&const DeepCollectionEquality().equals(other.cells, cells));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,itemId,title,direction,const DeepCollectionEquality().hash(cells));

@override
String toString() {
  return 'FinanceMetricDto(key: $key, itemId: $itemId, title: $title, direction: $direction, cells: $cells)';
}


}

/// @nodoc
abstract mixin class $FinanceMetricDtoCopyWith<$Res>  {
  factory $FinanceMetricDtoCopyWith(FinanceMetricDto value, $Res Function(FinanceMetricDto) _then) = _$FinanceMetricDtoCopyWithImpl;
@useResult
$Res call({
 String key, String? itemId, String title, String direction, List<FinanceCellDto> cells
});




}
/// @nodoc
class _$FinanceMetricDtoCopyWithImpl<$Res>
    implements $FinanceMetricDtoCopyWith<$Res> {
  _$FinanceMetricDtoCopyWithImpl(this._self, this._then);

  final FinanceMetricDto _self;
  final $Res Function(FinanceMetricDto) _then;

/// Create a copy of FinanceMetricDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? itemId = freezed,Object? title = null,Object? direction = null,Object? cells = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as String,cells: null == cells ? _self.cells : cells // ignore: cast_nullable_to_non_nullable
as List<FinanceCellDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [FinanceMetricDto].
extension FinanceMetricDtoPatterns on FinanceMetricDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FinanceMetricDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FinanceMetricDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FinanceMetricDto value)  $default,){
final _that = this;
switch (_that) {
case _FinanceMetricDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FinanceMetricDto value)?  $default,){
final _that = this;
switch (_that) {
case _FinanceMetricDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String? itemId,  String title,  String direction,  List<FinanceCellDto> cells)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FinanceMetricDto() when $default != null:
return $default(_that.key,_that.itemId,_that.title,_that.direction,_that.cells);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String? itemId,  String title,  String direction,  List<FinanceCellDto> cells)  $default,) {final _that = this;
switch (_that) {
case _FinanceMetricDto():
return $default(_that.key,_that.itemId,_that.title,_that.direction,_that.cells);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String? itemId,  String title,  String direction,  List<FinanceCellDto> cells)?  $default,) {final _that = this;
switch (_that) {
case _FinanceMetricDto() when $default != null:
return $default(_that.key,_that.itemId,_that.title,_that.direction,_that.cells);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FinanceMetricDto extends FinanceMetricDto {
  const _FinanceMetricDto({required this.key, this.itemId, required this.title, required this.direction, final  List<FinanceCellDto> cells = const <FinanceCellDto>[]}): _cells = cells,super._();
  factory _FinanceMetricDto.fromJson(Map<String, dynamic> json) => _$FinanceMetricDtoFromJson(json);

@override final  String key;
@override final  String? itemId;
@override final  String title;
@override final  String direction;
 final  List<FinanceCellDto> _cells;
@override@JsonKey() List<FinanceCellDto> get cells {
  if (_cells is EqualUnmodifiableListView) return _cells;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cells);
}


/// Create a copy of FinanceMetricDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinanceMetricDtoCopyWith<_FinanceMetricDto> get copyWith => __$FinanceMetricDtoCopyWithImpl<_FinanceMetricDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FinanceMetricDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FinanceMetricDto&&(identical(other.key, key) || other.key == key)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.title, title) || other.title == title)&&(identical(other.direction, direction) || other.direction == direction)&&const DeepCollectionEquality().equals(other._cells, _cells));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,itemId,title,direction,const DeepCollectionEquality().hash(_cells));

@override
String toString() {
  return 'FinanceMetricDto(key: $key, itemId: $itemId, title: $title, direction: $direction, cells: $cells)';
}


}

/// @nodoc
abstract mixin class _$FinanceMetricDtoCopyWith<$Res> implements $FinanceMetricDtoCopyWith<$Res> {
  factory _$FinanceMetricDtoCopyWith(_FinanceMetricDto value, $Res Function(_FinanceMetricDto) _then) = __$FinanceMetricDtoCopyWithImpl;
@override @useResult
$Res call({
 String key, String? itemId, String title, String direction, List<FinanceCellDto> cells
});




}
/// @nodoc
class __$FinanceMetricDtoCopyWithImpl<$Res>
    implements _$FinanceMetricDtoCopyWith<$Res> {
  __$FinanceMetricDtoCopyWithImpl(this._self, this._then);

  final _FinanceMetricDto _self;
  final $Res Function(_FinanceMetricDto) _then;

/// Create a copy of FinanceMetricDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? itemId = freezed,Object? title = null,Object? direction = null,Object? cells = null,}) {
  return _then(_FinanceMetricDto(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as String,cells: null == cells ? _self._cells : cells // ignore: cast_nullable_to_non_nullable
as List<FinanceCellDto>,
  ));
}


}


/// @nodoc
mixin _$FinanceRateDto {

 String get code; num get amount; int get revision;
/// Create a copy of FinanceRateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FinanceRateDtoCopyWith<FinanceRateDto> get copyWith => _$FinanceRateDtoCopyWithImpl<FinanceRateDto>(this as FinanceRateDto, _$identity);

  /// Serializes this FinanceRateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FinanceRateDto&&(identical(other.code, code) || other.code == code)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,amount,revision);

@override
String toString() {
  return 'FinanceRateDto(code: $code, amount: $amount, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $FinanceRateDtoCopyWith<$Res>  {
  factory $FinanceRateDtoCopyWith(FinanceRateDto value, $Res Function(FinanceRateDto) _then) = _$FinanceRateDtoCopyWithImpl;
@useResult
$Res call({
 String code, num amount, int revision
});




}
/// @nodoc
class _$FinanceRateDtoCopyWithImpl<$Res>
    implements $FinanceRateDtoCopyWith<$Res> {
  _$FinanceRateDtoCopyWithImpl(this._self, this._then);

  final FinanceRateDto _self;
  final $Res Function(FinanceRateDto) _then;

/// Create a copy of FinanceRateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? amount = null,Object? revision = null,}) {
  return _then(_self.copyWith(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FinanceRateDto].
extension FinanceRateDtoPatterns on FinanceRateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FinanceRateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FinanceRateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FinanceRateDto value)  $default,){
final _that = this;
switch (_that) {
case _FinanceRateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FinanceRateDto value)?  $default,){
final _that = this;
switch (_that) {
case _FinanceRateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  num amount,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FinanceRateDto() when $default != null:
return $default(_that.code,_that.amount,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  num amount,  int revision)  $default,) {final _that = this;
switch (_that) {
case _FinanceRateDto():
return $default(_that.code,_that.amount,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  num amount,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _FinanceRateDto() when $default != null:
return $default(_that.code,_that.amount,_that.revision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FinanceRateDto implements FinanceRateDto {
  const _FinanceRateDto({required this.code, required this.amount, this.revision = 0});
  factory _FinanceRateDto.fromJson(Map<String, dynamic> json) => _$FinanceRateDtoFromJson(json);

@override final  String code;
@override final  num amount;
@override@JsonKey() final  int revision;

/// Create a copy of FinanceRateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinanceRateDtoCopyWith<_FinanceRateDto> get copyWith => __$FinanceRateDtoCopyWithImpl<_FinanceRateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FinanceRateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FinanceRateDto&&(identical(other.code, code) || other.code == code)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,amount,revision);

@override
String toString() {
  return 'FinanceRateDto(code: $code, amount: $amount, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$FinanceRateDtoCopyWith<$Res> implements $FinanceRateDtoCopyWith<$Res> {
  factory _$FinanceRateDtoCopyWith(_FinanceRateDto value, $Res Function(_FinanceRateDto) _then) = __$FinanceRateDtoCopyWithImpl;
@override @useResult
$Res call({
 String code, num amount, int revision
});




}
/// @nodoc
class __$FinanceRateDtoCopyWithImpl<$Res>
    implements _$FinanceRateDtoCopyWith<$Res> {
  __$FinanceRateDtoCopyWithImpl(this._self, this._then);

  final _FinanceRateDto _self;
  final $Res Function(_FinanceRateDto) _then;

/// Create a copy of FinanceRateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? amount = null,Object? revision = null,}) {
  return _then(_FinanceRateDto(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$FinanceReportDto {

 List<String> get days; List<FinanceMetricDto> get metrics; List<FinanceCellDto> get total; num get totalAmount; List<FinanceRateDto> get rates; int get missingPriceSnapshots; bool get original;
/// Create a copy of FinanceReportDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FinanceReportDtoCopyWith<FinanceReportDto> get copyWith => _$FinanceReportDtoCopyWithImpl<FinanceReportDto>(this as FinanceReportDto, _$identity);

  /// Serializes this FinanceReportDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FinanceReportDto&&const DeepCollectionEquality().equals(other.days, days)&&const DeepCollectionEquality().equals(other.metrics, metrics)&&const DeepCollectionEquality().equals(other.total, total)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&const DeepCollectionEquality().equals(other.rates, rates)&&(identical(other.missingPriceSnapshots, missingPriceSnapshots) || other.missingPriceSnapshots == missingPriceSnapshots)&&(identical(other.original, original) || other.original == original));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(days),const DeepCollectionEquality().hash(metrics),const DeepCollectionEquality().hash(total),totalAmount,const DeepCollectionEquality().hash(rates),missingPriceSnapshots,original);

@override
String toString() {
  return 'FinanceReportDto(days: $days, metrics: $metrics, total: $total, totalAmount: $totalAmount, rates: $rates, missingPriceSnapshots: $missingPriceSnapshots, original: $original)';
}


}

/// @nodoc
abstract mixin class $FinanceReportDtoCopyWith<$Res>  {
  factory $FinanceReportDtoCopyWith(FinanceReportDto value, $Res Function(FinanceReportDto) _then) = _$FinanceReportDtoCopyWithImpl;
@useResult
$Res call({
 List<String> days, List<FinanceMetricDto> metrics, List<FinanceCellDto> total, num totalAmount, List<FinanceRateDto> rates, int missingPriceSnapshots, bool original
});




}
/// @nodoc
class _$FinanceReportDtoCopyWithImpl<$Res>
    implements $FinanceReportDtoCopyWith<$Res> {
  _$FinanceReportDtoCopyWithImpl(this._self, this._then);

  final FinanceReportDto _self;
  final $Res Function(FinanceReportDto) _then;

/// Create a copy of FinanceReportDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? days = null,Object? metrics = null,Object? total = null,Object? totalAmount = null,Object? rates = null,Object? missingPriceSnapshots = null,Object? original = null,}) {
  return _then(_self.copyWith(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<String>,metrics: null == metrics ? _self.metrics : metrics // ignore: cast_nullable_to_non_nullable
as List<FinanceMetricDto>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as List<FinanceCellDto>,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as num,rates: null == rates ? _self.rates : rates // ignore: cast_nullable_to_non_nullable
as List<FinanceRateDto>,missingPriceSnapshots: null == missingPriceSnapshots ? _self.missingPriceSnapshots : missingPriceSnapshots // ignore: cast_nullable_to_non_nullable
as int,original: null == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FinanceReportDto].
extension FinanceReportDtoPatterns on FinanceReportDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FinanceReportDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FinanceReportDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FinanceReportDto value)  $default,){
final _that = this;
switch (_that) {
case _FinanceReportDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FinanceReportDto value)?  $default,){
final _that = this;
switch (_that) {
case _FinanceReportDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> days,  List<FinanceMetricDto> metrics,  List<FinanceCellDto> total,  num totalAmount,  List<FinanceRateDto> rates,  int missingPriceSnapshots,  bool original)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FinanceReportDto() when $default != null:
return $default(_that.days,_that.metrics,_that.total,_that.totalAmount,_that.rates,_that.missingPriceSnapshots,_that.original);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> days,  List<FinanceMetricDto> metrics,  List<FinanceCellDto> total,  num totalAmount,  List<FinanceRateDto> rates,  int missingPriceSnapshots,  bool original)  $default,) {final _that = this;
switch (_that) {
case _FinanceReportDto():
return $default(_that.days,_that.metrics,_that.total,_that.totalAmount,_that.rates,_that.missingPriceSnapshots,_that.original);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> days,  List<FinanceMetricDto> metrics,  List<FinanceCellDto> total,  num totalAmount,  List<FinanceRateDto> rates,  int missingPriceSnapshots,  bool original)?  $default,) {final _that = this;
switch (_that) {
case _FinanceReportDto() when $default != null:
return $default(_that.days,_that.metrics,_that.total,_that.totalAmount,_that.rates,_that.missingPriceSnapshots,_that.original);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FinanceReportDto extends FinanceReportDto {
  const _FinanceReportDto({final  List<String> days = const <String>[], final  List<FinanceMetricDto> metrics = const <FinanceMetricDto>[], final  List<FinanceCellDto> total = const <FinanceCellDto>[], required this.totalAmount, final  List<FinanceRateDto> rates = const <FinanceRateDto>[], this.missingPriceSnapshots = 0, this.original = false}): _days = days,_metrics = metrics,_total = total,_rates = rates,super._();
  factory _FinanceReportDto.fromJson(Map<String, dynamic> json) => _$FinanceReportDtoFromJson(json);

 final  List<String> _days;
@override@JsonKey() List<String> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

 final  List<FinanceMetricDto> _metrics;
@override@JsonKey() List<FinanceMetricDto> get metrics {
  if (_metrics is EqualUnmodifiableListView) return _metrics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_metrics);
}

 final  List<FinanceCellDto> _total;
@override@JsonKey() List<FinanceCellDto> get total {
  if (_total is EqualUnmodifiableListView) return _total;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_total);
}

@override final  num totalAmount;
 final  List<FinanceRateDto> _rates;
@override@JsonKey() List<FinanceRateDto> get rates {
  if (_rates is EqualUnmodifiableListView) return _rates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rates);
}

@override@JsonKey() final  int missingPriceSnapshots;
@override@JsonKey() final  bool original;

/// Create a copy of FinanceReportDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinanceReportDtoCopyWith<_FinanceReportDto> get copyWith => __$FinanceReportDtoCopyWithImpl<_FinanceReportDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FinanceReportDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FinanceReportDto&&const DeepCollectionEquality().equals(other._days, _days)&&const DeepCollectionEquality().equals(other._metrics, _metrics)&&const DeepCollectionEquality().equals(other._total, _total)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&const DeepCollectionEquality().equals(other._rates, _rates)&&(identical(other.missingPriceSnapshots, missingPriceSnapshots) || other.missingPriceSnapshots == missingPriceSnapshots)&&(identical(other.original, original) || other.original == original));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_days),const DeepCollectionEquality().hash(_metrics),const DeepCollectionEquality().hash(_total),totalAmount,const DeepCollectionEquality().hash(_rates),missingPriceSnapshots,original);

@override
String toString() {
  return 'FinanceReportDto(days: $days, metrics: $metrics, total: $total, totalAmount: $totalAmount, rates: $rates, missingPriceSnapshots: $missingPriceSnapshots, original: $original)';
}


}

/// @nodoc
abstract mixin class _$FinanceReportDtoCopyWith<$Res> implements $FinanceReportDtoCopyWith<$Res> {
  factory _$FinanceReportDtoCopyWith(_FinanceReportDto value, $Res Function(_FinanceReportDto) _then) = __$FinanceReportDtoCopyWithImpl;
@override @useResult
$Res call({
 List<String> days, List<FinanceMetricDto> metrics, List<FinanceCellDto> total, num totalAmount, List<FinanceRateDto> rates, int missingPriceSnapshots, bool original
});




}
/// @nodoc
class __$FinanceReportDtoCopyWithImpl<$Res>
    implements _$FinanceReportDtoCopyWith<$Res> {
  __$FinanceReportDtoCopyWithImpl(this._self, this._then);

  final _FinanceReportDto _self;
  final $Res Function(_FinanceReportDto) _then;

/// Create a copy of FinanceReportDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? days = null,Object? metrics = null,Object? total = null,Object? totalAmount = null,Object? rates = null,Object? missingPriceSnapshots = null,Object? original = null,}) {
  return _then(_FinanceReportDto(
days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<String>,metrics: null == metrics ? _self._metrics : metrics // ignore: cast_nullable_to_non_nullable
as List<FinanceMetricDto>,total: null == total ? _self._total : total // ignore: cast_nullable_to_non_nullable
as List<FinanceCellDto>,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as num,rates: null == rates ? _self._rates : rates // ignore: cast_nullable_to_non_nullable
as List<FinanceRateDto>,missingPriceSnapshots: null == missingPriceSnapshots ? _self.missingPriceSnapshots : missingPriceSnapshots // ignore: cast_nullable_to_non_nullable
as int,original: null == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$FinanceComparisonDto {

 FinanceReportDto get original; FinanceReportDto get corrected; num get absoluteDifference;
/// Create a copy of FinanceComparisonDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FinanceComparisonDtoCopyWith<FinanceComparisonDto> get copyWith => _$FinanceComparisonDtoCopyWithImpl<FinanceComparisonDto>(this as FinanceComparisonDto, _$identity);

  /// Serializes this FinanceComparisonDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FinanceComparisonDto&&(identical(other.original, original) || other.original == original)&&(identical(other.corrected, corrected) || other.corrected == corrected)&&(identical(other.absoluteDifference, absoluteDifference) || other.absoluteDifference == absoluteDifference));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,original,corrected,absoluteDifference);

@override
String toString() {
  return 'FinanceComparisonDto(original: $original, corrected: $corrected, absoluteDifference: $absoluteDifference)';
}


}

/// @nodoc
abstract mixin class $FinanceComparisonDtoCopyWith<$Res>  {
  factory $FinanceComparisonDtoCopyWith(FinanceComparisonDto value, $Res Function(FinanceComparisonDto) _then) = _$FinanceComparisonDtoCopyWithImpl;
@useResult
$Res call({
 FinanceReportDto original, FinanceReportDto corrected, num absoluteDifference
});


$FinanceReportDtoCopyWith<$Res> get original;$FinanceReportDtoCopyWith<$Res> get corrected;

}
/// @nodoc
class _$FinanceComparisonDtoCopyWithImpl<$Res>
    implements $FinanceComparisonDtoCopyWith<$Res> {
  _$FinanceComparisonDtoCopyWithImpl(this._self, this._then);

  final FinanceComparisonDto _self;
  final $Res Function(FinanceComparisonDto) _then;

/// Create a copy of FinanceComparisonDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? original = null,Object? corrected = null,Object? absoluteDifference = null,}) {
  return _then(_self.copyWith(
original: null == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as FinanceReportDto,corrected: null == corrected ? _self.corrected : corrected // ignore: cast_nullable_to_non_nullable
as FinanceReportDto,absoluteDifference: null == absoluteDifference ? _self.absoluteDifference : absoluteDifference // ignore: cast_nullable_to_non_nullable
as num,
  ));
}
/// Create a copy of FinanceComparisonDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FinanceReportDtoCopyWith<$Res> get original {
  
  return $FinanceReportDtoCopyWith<$Res>(_self.original, (value) {
    return _then(_self.copyWith(original: value));
  });
}/// Create a copy of FinanceComparisonDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FinanceReportDtoCopyWith<$Res> get corrected {
  
  return $FinanceReportDtoCopyWith<$Res>(_self.corrected, (value) {
    return _then(_self.copyWith(corrected: value));
  });
}
}


/// Adds pattern-matching-related methods to [FinanceComparisonDto].
extension FinanceComparisonDtoPatterns on FinanceComparisonDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FinanceComparisonDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FinanceComparisonDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FinanceComparisonDto value)  $default,){
final _that = this;
switch (_that) {
case _FinanceComparisonDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FinanceComparisonDto value)?  $default,){
final _that = this;
switch (_that) {
case _FinanceComparisonDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FinanceReportDto original,  FinanceReportDto corrected,  num absoluteDifference)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FinanceComparisonDto() when $default != null:
return $default(_that.original,_that.corrected,_that.absoluteDifference);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FinanceReportDto original,  FinanceReportDto corrected,  num absoluteDifference)  $default,) {final _that = this;
switch (_that) {
case _FinanceComparisonDto():
return $default(_that.original,_that.corrected,_that.absoluteDifference);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FinanceReportDto original,  FinanceReportDto corrected,  num absoluteDifference)?  $default,) {final _that = this;
switch (_that) {
case _FinanceComparisonDto() when $default != null:
return $default(_that.original,_that.corrected,_that.absoluteDifference);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FinanceComparisonDto extends FinanceComparisonDto {
  const _FinanceComparisonDto({required this.original, required this.corrected, required this.absoluteDifference}): super._();
  factory _FinanceComparisonDto.fromJson(Map<String, dynamic> json) => _$FinanceComparisonDtoFromJson(json);

@override final  FinanceReportDto original;
@override final  FinanceReportDto corrected;
@override final  num absoluteDifference;

/// Create a copy of FinanceComparisonDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinanceComparisonDtoCopyWith<_FinanceComparisonDto> get copyWith => __$FinanceComparisonDtoCopyWithImpl<_FinanceComparisonDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FinanceComparisonDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FinanceComparisonDto&&(identical(other.original, original) || other.original == original)&&(identical(other.corrected, corrected) || other.corrected == corrected)&&(identical(other.absoluteDifference, absoluteDifference) || other.absoluteDifference == absoluteDifference));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,original,corrected,absoluteDifference);

@override
String toString() {
  return 'FinanceComparisonDto(original: $original, corrected: $corrected, absoluteDifference: $absoluteDifference)';
}


}

/// @nodoc
abstract mixin class _$FinanceComparisonDtoCopyWith<$Res> implements $FinanceComparisonDtoCopyWith<$Res> {
  factory _$FinanceComparisonDtoCopyWith(_FinanceComparisonDto value, $Res Function(_FinanceComparisonDto) _then) = __$FinanceComparisonDtoCopyWithImpl;
@override @useResult
$Res call({
 FinanceReportDto original, FinanceReportDto corrected, num absoluteDifference
});


@override $FinanceReportDtoCopyWith<$Res> get original;@override $FinanceReportDtoCopyWith<$Res> get corrected;

}
/// @nodoc
class __$FinanceComparisonDtoCopyWithImpl<$Res>
    implements _$FinanceComparisonDtoCopyWith<$Res> {
  __$FinanceComparisonDtoCopyWithImpl(this._self, this._then);

  final _FinanceComparisonDto _self;
  final $Res Function(_FinanceComparisonDto) _then;

/// Create a copy of FinanceComparisonDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? original = null,Object? corrected = null,Object? absoluteDifference = null,}) {
  return _then(_FinanceComparisonDto(
original: null == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as FinanceReportDto,corrected: null == corrected ? _self.corrected : corrected // ignore: cast_nullable_to_non_nullable
as FinanceReportDto,absoluteDifference: null == absoluteDifference ? _self.absoluteDifference : absoluteDifference // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

/// Create a copy of FinanceComparisonDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FinanceReportDtoCopyWith<$Res> get original {
  
  return $FinanceReportDtoCopyWith<$Res>(_self.original, (value) {
    return _then(_self.copyWith(original: value));
  });
}/// Create a copy of FinanceComparisonDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FinanceReportDtoCopyWith<$Res> get corrected {
  
  return $FinanceReportDtoCopyWith<$Res>(_self.corrected, (value) {
    return _then(_self.copyWith(corrected: value));
  });
}
}


/// @nodoc
mixin _$StatsSourceRecordDto {

 String get kind; String get id; String get day; String get label; String? get identity;
/// Create a copy of StatsSourceRecordDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsSourceRecordDtoCopyWith<StatsSourceRecordDto> get copyWith => _$StatsSourceRecordDtoCopyWithImpl<StatsSourceRecordDto>(this as StatsSourceRecordDto, _$identity);

  /// Serializes this StatsSourceRecordDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsSourceRecordDto&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.id, id) || other.id == id)&&(identical(other.day, day) || other.day == day)&&(identical(other.label, label) || other.label == label)&&(identical(other.identity, identity) || other.identity == identity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kind,id,day,label,identity);

@override
String toString() {
  return 'StatsSourceRecordDto(kind: $kind, id: $id, day: $day, label: $label, identity: $identity)';
}


}

/// @nodoc
abstract mixin class $StatsSourceRecordDtoCopyWith<$Res>  {
  factory $StatsSourceRecordDtoCopyWith(StatsSourceRecordDto value, $Res Function(StatsSourceRecordDto) _then) = _$StatsSourceRecordDtoCopyWithImpl;
@useResult
$Res call({
 String kind, String id, String day, String label, String? identity
});




}
/// @nodoc
class _$StatsSourceRecordDtoCopyWithImpl<$Res>
    implements $StatsSourceRecordDtoCopyWith<$Res> {
  _$StatsSourceRecordDtoCopyWithImpl(this._self, this._then);

  final StatsSourceRecordDto _self;
  final $Res Function(StatsSourceRecordDto) _then;

/// Create a copy of StatsSourceRecordDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? id = null,Object? day = null,Object? label = null,Object? identity = freezed,}) {
  return _then(_self.copyWith(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,identity: freezed == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StatsSourceRecordDto].
extension StatsSourceRecordDtoPatterns on StatsSourceRecordDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsSourceRecordDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsSourceRecordDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsSourceRecordDto value)  $default,){
final _that = this;
switch (_that) {
case _StatsSourceRecordDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsSourceRecordDto value)?  $default,){
final _that = this;
switch (_that) {
case _StatsSourceRecordDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  String id,  String day,  String label,  String? identity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsSourceRecordDto() when $default != null:
return $default(_that.kind,_that.id,_that.day,_that.label,_that.identity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  String id,  String day,  String label,  String? identity)  $default,) {final _that = this;
switch (_that) {
case _StatsSourceRecordDto():
return $default(_that.kind,_that.id,_that.day,_that.label,_that.identity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  String id,  String day,  String label,  String? identity)?  $default,) {final _that = this;
switch (_that) {
case _StatsSourceRecordDto() when $default != null:
return $default(_that.kind,_that.id,_that.day,_that.label,_that.identity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatsSourceRecordDto implements StatsSourceRecordDto {
  const _StatsSourceRecordDto({required this.kind, required this.id, required this.day, required this.label, this.identity});
  factory _StatsSourceRecordDto.fromJson(Map<String, dynamic> json) => _$StatsSourceRecordDtoFromJson(json);

@override final  String kind;
@override final  String id;
@override final  String day;
@override final  String label;
@override final  String? identity;

/// Create a copy of StatsSourceRecordDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsSourceRecordDtoCopyWith<_StatsSourceRecordDto> get copyWith => __$StatsSourceRecordDtoCopyWithImpl<_StatsSourceRecordDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatsSourceRecordDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsSourceRecordDto&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.id, id) || other.id == id)&&(identical(other.day, day) || other.day == day)&&(identical(other.label, label) || other.label == label)&&(identical(other.identity, identity) || other.identity == identity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kind,id,day,label,identity);

@override
String toString() {
  return 'StatsSourceRecordDto(kind: $kind, id: $id, day: $day, label: $label, identity: $identity)';
}


}

/// @nodoc
abstract mixin class _$StatsSourceRecordDtoCopyWith<$Res> implements $StatsSourceRecordDtoCopyWith<$Res> {
  factory _$StatsSourceRecordDtoCopyWith(_StatsSourceRecordDto value, $Res Function(_StatsSourceRecordDto) _then) = __$StatsSourceRecordDtoCopyWithImpl;
@override @useResult
$Res call({
 String kind, String id, String day, String label, String? identity
});




}
/// @nodoc
class __$StatsSourceRecordDtoCopyWithImpl<$Res>
    implements _$StatsSourceRecordDtoCopyWith<$Res> {
  __$StatsSourceRecordDtoCopyWithImpl(this._self, this._then);

  final _StatsSourceRecordDto _self;
  final $Res Function(_StatsSourceRecordDto) _then;

/// Create a copy of StatsSourceRecordDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? id = null,Object? day = null,Object? label = null,Object? identity = freezed,}) {
  return _then(_StatsSourceRecordDto(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,identity: freezed == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$StatsSyncPreviewDto {

 String get from; String get to; List<StatsSourceRecordDto> get records; String get token; int get retainedCancelledSlots; StatisticsSummaryDto get ordinary; StatisticsSummaryDto get original; String? get auditFrom; String? get auditTo; int? get administratorRecordCount;
/// Create a copy of StatsSyncPreviewDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsSyncPreviewDtoCopyWith<StatsSyncPreviewDto> get copyWith => _$StatsSyncPreviewDtoCopyWithImpl<StatsSyncPreviewDto>(this as StatsSyncPreviewDto, _$identity);

  /// Serializes this StatsSyncPreviewDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsSyncPreviewDto&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&const DeepCollectionEquality().equals(other.records, records)&&(identical(other.token, token) || other.token == token)&&(identical(other.retainedCancelledSlots, retainedCancelledSlots) || other.retainedCancelledSlots == retainedCancelledSlots)&&(identical(other.ordinary, ordinary) || other.ordinary == ordinary)&&(identical(other.original, original) || other.original == original)&&(identical(other.auditFrom, auditFrom) || other.auditFrom == auditFrom)&&(identical(other.auditTo, auditTo) || other.auditTo == auditTo)&&(identical(other.administratorRecordCount, administratorRecordCount) || other.administratorRecordCount == administratorRecordCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,from,to,const DeepCollectionEquality().hash(records),token,retainedCancelledSlots,ordinary,original,auditFrom,auditTo,administratorRecordCount);

@override
String toString() {
  return 'StatsSyncPreviewDto(from: $from, to: $to, records: $records, token: $token, retainedCancelledSlots: $retainedCancelledSlots, ordinary: $ordinary, original: $original, auditFrom: $auditFrom, auditTo: $auditTo, administratorRecordCount: $administratorRecordCount)';
}


}

/// @nodoc
abstract mixin class $StatsSyncPreviewDtoCopyWith<$Res>  {
  factory $StatsSyncPreviewDtoCopyWith(StatsSyncPreviewDto value, $Res Function(StatsSyncPreviewDto) _then) = _$StatsSyncPreviewDtoCopyWithImpl;
@useResult
$Res call({
 String from, String to, List<StatsSourceRecordDto> records, String token, int retainedCancelledSlots, StatisticsSummaryDto ordinary, StatisticsSummaryDto original, String? auditFrom, String? auditTo, int? administratorRecordCount
});


$StatisticsSummaryDtoCopyWith<$Res> get ordinary;$StatisticsSummaryDtoCopyWith<$Res> get original;

}
/// @nodoc
class _$StatsSyncPreviewDtoCopyWithImpl<$Res>
    implements $StatsSyncPreviewDtoCopyWith<$Res> {
  _$StatsSyncPreviewDtoCopyWithImpl(this._self, this._then);

  final StatsSyncPreviewDto _self;
  final $Res Function(StatsSyncPreviewDto) _then;

/// Create a copy of StatsSyncPreviewDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? from = null,Object? to = null,Object? records = null,Object? token = null,Object? retainedCancelledSlots = null,Object? ordinary = null,Object? original = null,Object? auditFrom = freezed,Object? auditTo = freezed,Object? administratorRecordCount = freezed,}) {
  return _then(_self.copyWith(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,records: null == records ? _self.records : records // ignore: cast_nullable_to_non_nullable
as List<StatsSourceRecordDto>,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,retainedCancelledSlots: null == retainedCancelledSlots ? _self.retainedCancelledSlots : retainedCancelledSlots // ignore: cast_nullable_to_non_nullable
as int,ordinary: null == ordinary ? _self.ordinary : ordinary // ignore: cast_nullable_to_non_nullable
as StatisticsSummaryDto,original: null == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as StatisticsSummaryDto,auditFrom: freezed == auditFrom ? _self.auditFrom : auditFrom // ignore: cast_nullable_to_non_nullable
as String?,auditTo: freezed == auditTo ? _self.auditTo : auditTo // ignore: cast_nullable_to_non_nullable
as String?,administratorRecordCount: freezed == administratorRecordCount ? _self.administratorRecordCount : administratorRecordCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of StatsSyncPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatisticsSummaryDtoCopyWith<$Res> get ordinary {
  
  return $StatisticsSummaryDtoCopyWith<$Res>(_self.ordinary, (value) {
    return _then(_self.copyWith(ordinary: value));
  });
}/// Create a copy of StatsSyncPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatisticsSummaryDtoCopyWith<$Res> get original {
  
  return $StatisticsSummaryDtoCopyWith<$Res>(_self.original, (value) {
    return _then(_self.copyWith(original: value));
  });
}
}


/// Adds pattern-matching-related methods to [StatsSyncPreviewDto].
extension StatsSyncPreviewDtoPatterns on StatsSyncPreviewDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsSyncPreviewDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsSyncPreviewDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsSyncPreviewDto value)  $default,){
final _that = this;
switch (_that) {
case _StatsSyncPreviewDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsSyncPreviewDto value)?  $default,){
final _that = this;
switch (_that) {
case _StatsSyncPreviewDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String from,  String to,  List<StatsSourceRecordDto> records,  String token,  int retainedCancelledSlots,  StatisticsSummaryDto ordinary,  StatisticsSummaryDto original,  String? auditFrom,  String? auditTo,  int? administratorRecordCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsSyncPreviewDto() when $default != null:
return $default(_that.from,_that.to,_that.records,_that.token,_that.retainedCancelledSlots,_that.ordinary,_that.original,_that.auditFrom,_that.auditTo,_that.administratorRecordCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String from,  String to,  List<StatsSourceRecordDto> records,  String token,  int retainedCancelledSlots,  StatisticsSummaryDto ordinary,  StatisticsSummaryDto original,  String? auditFrom,  String? auditTo,  int? administratorRecordCount)  $default,) {final _that = this;
switch (_that) {
case _StatsSyncPreviewDto():
return $default(_that.from,_that.to,_that.records,_that.token,_that.retainedCancelledSlots,_that.ordinary,_that.original,_that.auditFrom,_that.auditTo,_that.administratorRecordCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String from,  String to,  List<StatsSourceRecordDto> records,  String token,  int retainedCancelledSlots,  StatisticsSummaryDto ordinary,  StatisticsSummaryDto original,  String? auditFrom,  String? auditTo,  int? administratorRecordCount)?  $default,) {final _that = this;
switch (_that) {
case _StatsSyncPreviewDto() when $default != null:
return $default(_that.from,_that.to,_that.records,_that.token,_that.retainedCancelledSlots,_that.ordinary,_that.original,_that.auditFrom,_that.auditTo,_that.administratorRecordCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatsSyncPreviewDto extends StatsSyncPreviewDto {
  const _StatsSyncPreviewDto({required this.from, required this.to, final  List<StatsSourceRecordDto> records = const <StatsSourceRecordDto>[], required this.token, this.retainedCancelledSlots = 0, required this.ordinary, required this.original, this.auditFrom, this.auditTo, this.administratorRecordCount}): _records = records,super._();
  factory _StatsSyncPreviewDto.fromJson(Map<String, dynamic> json) => _$StatsSyncPreviewDtoFromJson(json);

@override final  String from;
@override final  String to;
 final  List<StatsSourceRecordDto> _records;
@override@JsonKey() List<StatsSourceRecordDto> get records {
  if (_records is EqualUnmodifiableListView) return _records;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_records);
}

@override final  String token;
@override@JsonKey() final  int retainedCancelledSlots;
@override final  StatisticsSummaryDto ordinary;
@override final  StatisticsSummaryDto original;
@override final  String? auditFrom;
@override final  String? auditTo;
@override final  int? administratorRecordCount;

/// Create a copy of StatsSyncPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsSyncPreviewDtoCopyWith<_StatsSyncPreviewDto> get copyWith => __$StatsSyncPreviewDtoCopyWithImpl<_StatsSyncPreviewDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatsSyncPreviewDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsSyncPreviewDto&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&const DeepCollectionEquality().equals(other._records, _records)&&(identical(other.token, token) || other.token == token)&&(identical(other.retainedCancelledSlots, retainedCancelledSlots) || other.retainedCancelledSlots == retainedCancelledSlots)&&(identical(other.ordinary, ordinary) || other.ordinary == ordinary)&&(identical(other.original, original) || other.original == original)&&(identical(other.auditFrom, auditFrom) || other.auditFrom == auditFrom)&&(identical(other.auditTo, auditTo) || other.auditTo == auditTo)&&(identical(other.administratorRecordCount, administratorRecordCount) || other.administratorRecordCount == administratorRecordCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,from,to,const DeepCollectionEquality().hash(_records),token,retainedCancelledSlots,ordinary,original,auditFrom,auditTo,administratorRecordCount);

@override
String toString() {
  return 'StatsSyncPreviewDto(from: $from, to: $to, records: $records, token: $token, retainedCancelledSlots: $retainedCancelledSlots, ordinary: $ordinary, original: $original, auditFrom: $auditFrom, auditTo: $auditTo, administratorRecordCount: $administratorRecordCount)';
}


}

/// @nodoc
abstract mixin class _$StatsSyncPreviewDtoCopyWith<$Res> implements $StatsSyncPreviewDtoCopyWith<$Res> {
  factory _$StatsSyncPreviewDtoCopyWith(_StatsSyncPreviewDto value, $Res Function(_StatsSyncPreviewDto) _then) = __$StatsSyncPreviewDtoCopyWithImpl;
@override @useResult
$Res call({
 String from, String to, List<StatsSourceRecordDto> records, String token, int retainedCancelledSlots, StatisticsSummaryDto ordinary, StatisticsSummaryDto original, String? auditFrom, String? auditTo, int? administratorRecordCount
});


@override $StatisticsSummaryDtoCopyWith<$Res> get ordinary;@override $StatisticsSummaryDtoCopyWith<$Res> get original;

}
/// @nodoc
class __$StatsSyncPreviewDtoCopyWithImpl<$Res>
    implements _$StatsSyncPreviewDtoCopyWith<$Res> {
  __$StatsSyncPreviewDtoCopyWithImpl(this._self, this._then);

  final _StatsSyncPreviewDto _self;
  final $Res Function(_StatsSyncPreviewDto) _then;

/// Create a copy of StatsSyncPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,Object? records = null,Object? token = null,Object? retainedCancelledSlots = null,Object? ordinary = null,Object? original = null,Object? auditFrom = freezed,Object? auditTo = freezed,Object? administratorRecordCount = freezed,}) {
  return _then(_StatsSyncPreviewDto(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,records: null == records ? _self._records : records // ignore: cast_nullable_to_non_nullable
as List<StatsSourceRecordDto>,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,retainedCancelledSlots: null == retainedCancelledSlots ? _self.retainedCancelledSlots : retainedCancelledSlots // ignore: cast_nullable_to_non_nullable
as int,ordinary: null == ordinary ? _self.ordinary : ordinary // ignore: cast_nullable_to_non_nullable
as StatisticsSummaryDto,original: null == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as StatisticsSummaryDto,auditFrom: freezed == auditFrom ? _self.auditFrom : auditFrom // ignore: cast_nullable_to_non_nullable
as String?,auditTo: freezed == auditTo ? _self.auditTo : auditTo // ignore: cast_nullable_to_non_nullable
as String?,administratorRecordCount: freezed == administratorRecordCount ? _self.administratorRecordCount : administratorRecordCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of StatsSyncPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatisticsSummaryDtoCopyWith<$Res> get ordinary {
  
  return $StatisticsSummaryDtoCopyWith<$Res>(_self.ordinary, (value) {
    return _then(_self.copyWith(ordinary: value));
  });
}/// Create a copy of StatsSyncPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatisticsSummaryDtoCopyWith<$Res> get original {
  
  return $StatisticsSummaryDtoCopyWith<$Res>(_self.original, (value) {
    return _then(_self.copyWith(original: value));
  });
}
}

// dart format on
