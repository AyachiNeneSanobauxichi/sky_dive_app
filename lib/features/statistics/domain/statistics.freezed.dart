// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statistics.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StatisticsSummary {

 int get plannedCustomers; int get completedCustomers; int get totalFlights; int get workJumps; int get benefitJumps; double get completionPercent;
/// Create a copy of StatisticsSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatisticsSummaryCopyWith<StatisticsSummary> get copyWith => _$StatisticsSummaryCopyWithImpl<StatisticsSummary>(this as StatisticsSummary, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatisticsSummary&&(identical(other.plannedCustomers, plannedCustomers) || other.plannedCustomers == plannedCustomers)&&(identical(other.completedCustomers, completedCustomers) || other.completedCustomers == completedCustomers)&&(identical(other.totalFlights, totalFlights) || other.totalFlights == totalFlights)&&(identical(other.workJumps, workJumps) || other.workJumps == workJumps)&&(identical(other.benefitJumps, benefitJumps) || other.benefitJumps == benefitJumps)&&(identical(other.completionPercent, completionPercent) || other.completionPercent == completionPercent));
}


@override
int get hashCode => Object.hash(runtimeType,plannedCustomers,completedCustomers,totalFlights,workJumps,benefitJumps,completionPercent);

@override
String toString() {
  return 'StatisticsSummary(plannedCustomers: $plannedCustomers, completedCustomers: $completedCustomers, totalFlights: $totalFlights, workJumps: $workJumps, benefitJumps: $benefitJumps, completionPercent: $completionPercent)';
}


}

/// @nodoc
abstract mixin class $StatisticsSummaryCopyWith<$Res>  {
  factory $StatisticsSummaryCopyWith(StatisticsSummary value, $Res Function(StatisticsSummary) _then) = _$StatisticsSummaryCopyWithImpl;
@useResult
$Res call({
 int plannedCustomers, int completedCustomers, int totalFlights, int workJumps, int benefitJumps, double completionPercent
});




}
/// @nodoc
class _$StatisticsSummaryCopyWithImpl<$Res>
    implements $StatisticsSummaryCopyWith<$Res> {
  _$StatisticsSummaryCopyWithImpl(this._self, this._then);

  final StatisticsSummary _self;
  final $Res Function(StatisticsSummary) _then;

/// Create a copy of StatisticsSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? plannedCustomers = null,Object? completedCustomers = null,Object? totalFlights = null,Object? workJumps = null,Object? benefitJumps = null,Object? completionPercent = null,}) {
  return _then(_self.copyWith(
plannedCustomers: null == plannedCustomers ? _self.plannedCustomers : plannedCustomers // ignore: cast_nullable_to_non_nullable
as int,completedCustomers: null == completedCustomers ? _self.completedCustomers : completedCustomers // ignore: cast_nullable_to_non_nullable
as int,totalFlights: null == totalFlights ? _self.totalFlights : totalFlights // ignore: cast_nullable_to_non_nullable
as int,workJumps: null == workJumps ? _self.workJumps : workJumps // ignore: cast_nullable_to_non_nullable
as int,benefitJumps: null == benefitJumps ? _self.benefitJumps : benefitJumps // ignore: cast_nullable_to_non_nullable
as int,completionPercent: null == completionPercent ? _self.completionPercent : completionPercent // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [StatisticsSummary].
extension StatisticsSummaryPatterns on StatisticsSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatisticsSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatisticsSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatisticsSummary value)  $default,){
final _that = this;
switch (_that) {
case _StatisticsSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatisticsSummary value)?  $default,){
final _that = this;
switch (_that) {
case _StatisticsSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int plannedCustomers,  int completedCustomers,  int totalFlights,  int workJumps,  int benefitJumps,  double completionPercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatisticsSummary() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int plannedCustomers,  int completedCustomers,  int totalFlights,  int workJumps,  int benefitJumps,  double completionPercent)  $default,) {final _that = this;
switch (_that) {
case _StatisticsSummary():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int plannedCustomers,  int completedCustomers,  int totalFlights,  int workJumps,  int benefitJumps,  double completionPercent)?  $default,) {final _that = this;
switch (_that) {
case _StatisticsSummary() when $default != null:
return $default(_that.plannedCustomers,_that.completedCustomers,_that.totalFlights,_that.workJumps,_that.benefitJumps,_that.completionPercent);case _:
  return null;

}
}

}

/// @nodoc


class _StatisticsSummary implements StatisticsSummary {
  const _StatisticsSummary({required this.plannedCustomers, required this.completedCustomers, required this.totalFlights, required this.workJumps, required this.benefitJumps, required this.completionPercent});
  

@override final  int plannedCustomers;
@override final  int completedCustomers;
@override final  int totalFlights;
@override final  int workJumps;
@override final  int benefitJumps;
@override final  double completionPercent;

/// Create a copy of StatisticsSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatisticsSummaryCopyWith<_StatisticsSummary> get copyWith => __$StatisticsSummaryCopyWithImpl<_StatisticsSummary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatisticsSummary&&(identical(other.plannedCustomers, plannedCustomers) || other.plannedCustomers == plannedCustomers)&&(identical(other.completedCustomers, completedCustomers) || other.completedCustomers == completedCustomers)&&(identical(other.totalFlights, totalFlights) || other.totalFlights == totalFlights)&&(identical(other.workJumps, workJumps) || other.workJumps == workJumps)&&(identical(other.benefitJumps, benefitJumps) || other.benefitJumps == benefitJumps)&&(identical(other.completionPercent, completionPercent) || other.completionPercent == completionPercent));
}


@override
int get hashCode => Object.hash(runtimeType,plannedCustomers,completedCustomers,totalFlights,workJumps,benefitJumps,completionPercent);

@override
String toString() {
  return 'StatisticsSummary(plannedCustomers: $plannedCustomers, completedCustomers: $completedCustomers, totalFlights: $totalFlights, workJumps: $workJumps, benefitJumps: $benefitJumps, completionPercent: $completionPercent)';
}


}

/// @nodoc
abstract mixin class _$StatisticsSummaryCopyWith<$Res> implements $StatisticsSummaryCopyWith<$Res> {
  factory _$StatisticsSummaryCopyWith(_StatisticsSummary value, $Res Function(_StatisticsSummary) _then) = __$StatisticsSummaryCopyWithImpl;
@override @useResult
$Res call({
 int plannedCustomers, int completedCustomers, int totalFlights, int workJumps, int benefitJumps, double completionPercent
});




}
/// @nodoc
class __$StatisticsSummaryCopyWithImpl<$Res>
    implements _$StatisticsSummaryCopyWith<$Res> {
  __$StatisticsSummaryCopyWithImpl(this._self, this._then);

  final _StatisticsSummary _self;
  final $Res Function(_StatisticsSummary) _then;

/// Create a copy of StatisticsSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? plannedCustomers = null,Object? completedCustomers = null,Object? totalFlights = null,Object? workJumps = null,Object? benefitJumps = null,Object? completionPercent = null,}) {
  return _then(_StatisticsSummary(
plannedCustomers: null == plannedCustomers ? _self.plannedCustomers : plannedCustomers // ignore: cast_nullable_to_non_nullable
as int,completedCustomers: null == completedCustomers ? _self.completedCustomers : completedCustomers // ignore: cast_nullable_to_non_nullable
as int,totalFlights: null == totalFlights ? _self.totalFlights : totalFlights // ignore: cast_nullable_to_non_nullable
as int,workJumps: null == workJumps ? _self.workJumps : workJumps // ignore: cast_nullable_to_non_nullable
as int,benefitJumps: null == benefitJumps ? _self.benefitJumps : benefitJumps // ignore: cast_nullable_to_non_nullable
as int,completionPercent: null == completionPercent ? _self.completionPercent : completionPercent // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$StaffStatLine {

 String get accountId; String get name; String? get identity; int get attendanceDays; int get workJumps; int get benefitJumps; int get drivingCount; int get flightDays; bool get overridden; int get adjustmentRevision;
/// Create a copy of StaffStatLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffStatLineCopyWith<StaffStatLine> get copyWith => _$StaffStatLineCopyWithImpl<StaffStatLine>(this as StaffStatLine, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffStatLine&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.name, name) || other.name == name)&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.attendanceDays, attendanceDays) || other.attendanceDays == attendanceDays)&&(identical(other.workJumps, workJumps) || other.workJumps == workJumps)&&(identical(other.benefitJumps, benefitJumps) || other.benefitJumps == benefitJumps)&&(identical(other.drivingCount, drivingCount) || other.drivingCount == drivingCount)&&(identical(other.flightDays, flightDays) || other.flightDays == flightDays)&&(identical(other.overridden, overridden) || other.overridden == overridden)&&(identical(other.adjustmentRevision, adjustmentRevision) || other.adjustmentRevision == adjustmentRevision));
}


@override
int get hashCode => Object.hash(runtimeType,accountId,name,identity,attendanceDays,workJumps,benefitJumps,drivingCount,flightDays,overridden,adjustmentRevision);

@override
String toString() {
  return 'StaffStatLine(accountId: $accountId, name: $name, identity: $identity, attendanceDays: $attendanceDays, workJumps: $workJumps, benefitJumps: $benefitJumps, drivingCount: $drivingCount, flightDays: $flightDays, overridden: $overridden, adjustmentRevision: $adjustmentRevision)';
}


}

/// @nodoc
abstract mixin class $StaffStatLineCopyWith<$Res>  {
  factory $StaffStatLineCopyWith(StaffStatLine value, $Res Function(StaffStatLine) _then) = _$StaffStatLineCopyWithImpl;
@useResult
$Res call({
 String accountId, String name, String? identity, int attendanceDays, int workJumps, int benefitJumps, int drivingCount, int flightDays, bool overridden, int adjustmentRevision
});




}
/// @nodoc
class _$StaffStatLineCopyWithImpl<$Res>
    implements $StaffStatLineCopyWith<$Res> {
  _$StaffStatLineCopyWithImpl(this._self, this._then);

  final StaffStatLine _self;
  final $Res Function(StaffStatLine) _then;

/// Create a copy of StaffStatLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountId = null,Object? name = null,Object? identity = freezed,Object? attendanceDays = null,Object? workJumps = null,Object? benefitJumps = null,Object? drivingCount = null,Object? flightDays = null,Object? overridden = null,Object? adjustmentRevision = null,}) {
  return _then(_self.copyWith(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,identity: freezed == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as String?,attendanceDays: null == attendanceDays ? _self.attendanceDays : attendanceDays // ignore: cast_nullable_to_non_nullable
as int,workJumps: null == workJumps ? _self.workJumps : workJumps // ignore: cast_nullable_to_non_nullable
as int,benefitJumps: null == benefitJumps ? _self.benefitJumps : benefitJumps // ignore: cast_nullable_to_non_nullable
as int,drivingCount: null == drivingCount ? _self.drivingCount : drivingCount // ignore: cast_nullable_to_non_nullable
as int,flightDays: null == flightDays ? _self.flightDays : flightDays // ignore: cast_nullable_to_non_nullable
as int,overridden: null == overridden ? _self.overridden : overridden // ignore: cast_nullable_to_non_nullable
as bool,adjustmentRevision: null == adjustmentRevision ? _self.adjustmentRevision : adjustmentRevision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffStatLine].
extension StaffStatLinePatterns on StaffStatLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffStatLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffStatLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffStatLine value)  $default,){
final _that = this;
switch (_that) {
case _StaffStatLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffStatLine value)?  $default,){
final _that = this;
switch (_that) {
case _StaffStatLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accountId,  String name,  String? identity,  int attendanceDays,  int workJumps,  int benefitJumps,  int drivingCount,  int flightDays,  bool overridden,  int adjustmentRevision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffStatLine() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accountId,  String name,  String? identity,  int attendanceDays,  int workJumps,  int benefitJumps,  int drivingCount,  int flightDays,  bool overridden,  int adjustmentRevision)  $default,) {final _that = this;
switch (_that) {
case _StaffStatLine():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accountId,  String name,  String? identity,  int attendanceDays,  int workJumps,  int benefitJumps,  int drivingCount,  int flightDays,  bool overridden,  int adjustmentRevision)?  $default,) {final _that = this;
switch (_that) {
case _StaffStatLine() when $default != null:
return $default(_that.accountId,_that.name,_that.identity,_that.attendanceDays,_that.workJumps,_that.benefitJumps,_that.drivingCount,_that.flightDays,_that.overridden,_that.adjustmentRevision);case _:
  return null;

}
}

}

/// @nodoc


class _StaffStatLine extends StaffStatLine {
  const _StaffStatLine({required this.accountId, required this.name, this.identity, required this.attendanceDays, required this.workJumps, required this.benefitJumps, required this.drivingCount, required this.flightDays, required this.overridden, required this.adjustmentRevision}): super._();
  

@override final  String accountId;
@override final  String name;
@override final  String? identity;
@override final  int attendanceDays;
@override final  int workJumps;
@override final  int benefitJumps;
@override final  int drivingCount;
@override final  int flightDays;
@override final  bool overridden;
@override final  int adjustmentRevision;

/// Create a copy of StaffStatLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffStatLineCopyWith<_StaffStatLine> get copyWith => __$StaffStatLineCopyWithImpl<_StaffStatLine>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffStatLine&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.name, name) || other.name == name)&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.attendanceDays, attendanceDays) || other.attendanceDays == attendanceDays)&&(identical(other.workJumps, workJumps) || other.workJumps == workJumps)&&(identical(other.benefitJumps, benefitJumps) || other.benefitJumps == benefitJumps)&&(identical(other.drivingCount, drivingCount) || other.drivingCount == drivingCount)&&(identical(other.flightDays, flightDays) || other.flightDays == flightDays)&&(identical(other.overridden, overridden) || other.overridden == overridden)&&(identical(other.adjustmentRevision, adjustmentRevision) || other.adjustmentRevision == adjustmentRevision));
}


@override
int get hashCode => Object.hash(runtimeType,accountId,name,identity,attendanceDays,workJumps,benefitJumps,drivingCount,flightDays,overridden,adjustmentRevision);

@override
String toString() {
  return 'StaffStatLine(accountId: $accountId, name: $name, identity: $identity, attendanceDays: $attendanceDays, workJumps: $workJumps, benefitJumps: $benefitJumps, drivingCount: $drivingCount, flightDays: $flightDays, overridden: $overridden, adjustmentRevision: $adjustmentRevision)';
}


}

/// @nodoc
abstract mixin class _$StaffStatLineCopyWith<$Res> implements $StaffStatLineCopyWith<$Res> {
  factory _$StaffStatLineCopyWith(_StaffStatLine value, $Res Function(_StaffStatLine) _then) = __$StaffStatLineCopyWithImpl;
@override @useResult
$Res call({
 String accountId, String name, String? identity, int attendanceDays, int workJumps, int benefitJumps, int drivingCount, int flightDays, bool overridden, int adjustmentRevision
});




}
/// @nodoc
class __$StaffStatLineCopyWithImpl<$Res>
    implements _$StaffStatLineCopyWith<$Res> {
  __$StaffStatLineCopyWithImpl(this._self, this._then);

  final _StaffStatLine _self;
  final $Res Function(_StaffStatLine) _then;

/// Create a copy of StaffStatLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountId = null,Object? name = null,Object? identity = freezed,Object? attendanceDays = null,Object? workJumps = null,Object? benefitJumps = null,Object? drivingCount = null,Object? flightDays = null,Object? overridden = null,Object? adjustmentRevision = null,}) {
  return _then(_StaffStatLine(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,identity: freezed == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as String?,attendanceDays: null == attendanceDays ? _self.attendanceDays : attendanceDays // ignore: cast_nullable_to_non_nullable
as int,workJumps: null == workJumps ? _self.workJumps : workJumps // ignore: cast_nullable_to_non_nullable
as int,benefitJumps: null == benefitJumps ? _self.benefitJumps : benefitJumps // ignore: cast_nullable_to_non_nullable
as int,drivingCount: null == drivingCount ? _self.drivingCount : drivingCount // ignore: cast_nullable_to_non_nullable
as int,flightDays: null == flightDays ? _self.flightDays : flightDays // ignore: cast_nullable_to_non_nullable
as int,overridden: null == overridden ? _self.overridden : overridden // ignore: cast_nullable_to_non_nullable
as bool,adjustmentRevision: null == adjustmentRevision ? _self.adjustmentRevision : adjustmentRevision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$StatisticsReport {

 StatisticsSummary get summary; List<StaffStatLine> get staff;
/// Create a copy of StatisticsReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatisticsReportCopyWith<StatisticsReport> get copyWith => _$StatisticsReportCopyWithImpl<StatisticsReport>(this as StatisticsReport, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatisticsReport&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other.staff, staff));
}


@override
int get hashCode => Object.hash(runtimeType,summary,const DeepCollectionEquality().hash(staff));

@override
String toString() {
  return 'StatisticsReport(summary: $summary, staff: $staff)';
}


}

/// @nodoc
abstract mixin class $StatisticsReportCopyWith<$Res>  {
  factory $StatisticsReportCopyWith(StatisticsReport value, $Res Function(StatisticsReport) _then) = _$StatisticsReportCopyWithImpl;
@useResult
$Res call({
 StatisticsSummary summary, List<StaffStatLine> staff
});


$StatisticsSummaryCopyWith<$Res> get summary;

}
/// @nodoc
class _$StatisticsReportCopyWithImpl<$Res>
    implements $StatisticsReportCopyWith<$Res> {
  _$StatisticsReportCopyWithImpl(this._self, this._then);

  final StatisticsReport _self;
  final $Res Function(StatisticsReport) _then;

/// Create a copy of StatisticsReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? summary = null,Object? staff = null,}) {
  return _then(_self.copyWith(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as StatisticsSummary,staff: null == staff ? _self.staff : staff // ignore: cast_nullable_to_non_nullable
as List<StaffStatLine>,
  ));
}
/// Create a copy of StatisticsReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatisticsSummaryCopyWith<$Res> get summary {
  
  return $StatisticsSummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// Adds pattern-matching-related methods to [StatisticsReport].
extension StatisticsReportPatterns on StatisticsReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatisticsReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatisticsReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatisticsReport value)  $default,){
final _that = this;
switch (_that) {
case _StatisticsReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatisticsReport value)?  $default,){
final _that = this;
switch (_that) {
case _StatisticsReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StatisticsSummary summary,  List<StaffStatLine> staff)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatisticsReport() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StatisticsSummary summary,  List<StaffStatLine> staff)  $default,) {final _that = this;
switch (_that) {
case _StatisticsReport():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StatisticsSummary summary,  List<StaffStatLine> staff)?  $default,) {final _that = this;
switch (_that) {
case _StatisticsReport() when $default != null:
return $default(_that.summary,_that.staff);case _:
  return null;

}
}

}

/// @nodoc


class _StatisticsReport implements StatisticsReport {
  const _StatisticsReport({required this.summary, required final  List<StaffStatLine> staff}): _staff = staff;
  

@override final  StatisticsSummary summary;
 final  List<StaffStatLine> _staff;
@override List<StaffStatLine> get staff {
  if (_staff is EqualUnmodifiableListView) return _staff;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_staff);
}


/// Create a copy of StatisticsReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatisticsReportCopyWith<_StatisticsReport> get copyWith => __$StatisticsReportCopyWithImpl<_StatisticsReport>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatisticsReport&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other._staff, _staff));
}


@override
int get hashCode => Object.hash(runtimeType,summary,const DeepCollectionEquality().hash(_staff));

@override
String toString() {
  return 'StatisticsReport(summary: $summary, staff: $staff)';
}


}

/// @nodoc
abstract mixin class _$StatisticsReportCopyWith<$Res> implements $StatisticsReportCopyWith<$Res> {
  factory _$StatisticsReportCopyWith(_StatisticsReport value, $Res Function(_StatisticsReport) _then) = __$StatisticsReportCopyWithImpl;
@override @useResult
$Res call({
 StatisticsSummary summary, List<StaffStatLine> staff
});


@override $StatisticsSummaryCopyWith<$Res> get summary;

}
/// @nodoc
class __$StatisticsReportCopyWithImpl<$Res>
    implements _$StatisticsReportCopyWith<$Res> {
  __$StatisticsReportCopyWithImpl(this._self, this._then);

  final _StatisticsReport _self;
  final $Res Function(_StatisticsReport) _then;

/// Create a copy of StatisticsReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? summary = null,Object? staff = null,}) {
  return _then(_StatisticsReport(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as StatisticsSummary,staff: null == staff ? _self._staff : staff // ignore: cast_nullable_to_non_nullable
as List<StaffStatLine>,
  ));
}

/// Create a copy of StatisticsReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatisticsSummaryCopyWith<$Res> get summary {
  
  return $StatisticsSummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}

/// @nodoc
mixin _$FinanceCell {

 String get day; double get amount; String? get fileId; String? get fileName; String? get submittedBy; int get revision;
/// Create a copy of FinanceCell
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FinanceCellCopyWith<FinanceCell> get copyWith => _$FinanceCellCopyWithImpl<FinanceCell>(this as FinanceCell, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FinanceCell&&(identical(other.day, day) || other.day == day)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.fileId, fileId) || other.fileId == fileId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.submittedBy, submittedBy) || other.submittedBy == submittedBy)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,day,amount,fileId,fileName,submittedBy,revision);

@override
String toString() {
  return 'FinanceCell(day: $day, amount: $amount, fileId: $fileId, fileName: $fileName, submittedBy: $submittedBy, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $FinanceCellCopyWith<$Res>  {
  factory $FinanceCellCopyWith(FinanceCell value, $Res Function(FinanceCell) _then) = _$FinanceCellCopyWithImpl;
@useResult
$Res call({
 String day, double amount, String? fileId, String? fileName, String? submittedBy, int revision
});




}
/// @nodoc
class _$FinanceCellCopyWithImpl<$Res>
    implements $FinanceCellCopyWith<$Res> {
  _$FinanceCellCopyWithImpl(this._self, this._then);

  final FinanceCell _self;
  final $Res Function(FinanceCell) _then;

/// Create a copy of FinanceCell
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? amount = null,Object? fileId = freezed,Object? fileName = freezed,Object? submittedBy = freezed,Object? revision = null,}) {
  return _then(_self.copyWith(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,fileId: freezed == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,submittedBy: freezed == submittedBy ? _self.submittedBy : submittedBy // ignore: cast_nullable_to_non_nullable
as String?,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FinanceCell].
extension FinanceCellPatterns on FinanceCell {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FinanceCell value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FinanceCell() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FinanceCell value)  $default,){
final _that = this;
switch (_that) {
case _FinanceCell():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FinanceCell value)?  $default,){
final _that = this;
switch (_that) {
case _FinanceCell() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String day,  double amount,  String? fileId,  String? fileName,  String? submittedBy,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FinanceCell() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String day,  double amount,  String? fileId,  String? fileName,  String? submittedBy,  int revision)  $default,) {final _that = this;
switch (_that) {
case _FinanceCell():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String day,  double amount,  String? fileId,  String? fileName,  String? submittedBy,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _FinanceCell() when $default != null:
return $default(_that.day,_that.amount,_that.fileId,_that.fileName,_that.submittedBy,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _FinanceCell implements FinanceCell {
  const _FinanceCell({required this.day, required this.amount, this.fileId, this.fileName, this.submittedBy, required this.revision});
  

@override final  String day;
@override final  double amount;
@override final  String? fileId;
@override final  String? fileName;
@override final  String? submittedBy;
@override final  int revision;

/// Create a copy of FinanceCell
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinanceCellCopyWith<_FinanceCell> get copyWith => __$FinanceCellCopyWithImpl<_FinanceCell>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FinanceCell&&(identical(other.day, day) || other.day == day)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.fileId, fileId) || other.fileId == fileId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.submittedBy, submittedBy) || other.submittedBy == submittedBy)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,day,amount,fileId,fileName,submittedBy,revision);

@override
String toString() {
  return 'FinanceCell(day: $day, amount: $amount, fileId: $fileId, fileName: $fileName, submittedBy: $submittedBy, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$FinanceCellCopyWith<$Res> implements $FinanceCellCopyWith<$Res> {
  factory _$FinanceCellCopyWith(_FinanceCell value, $Res Function(_FinanceCell) _then) = __$FinanceCellCopyWithImpl;
@override @useResult
$Res call({
 String day, double amount, String? fileId, String? fileName, String? submittedBy, int revision
});




}
/// @nodoc
class __$FinanceCellCopyWithImpl<$Res>
    implements _$FinanceCellCopyWith<$Res> {
  __$FinanceCellCopyWithImpl(this._self, this._then);

  final _FinanceCell _self;
  final $Res Function(_FinanceCell) _then;

/// Create a copy of FinanceCell
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? amount = null,Object? fileId = freezed,Object? fileName = freezed,Object? submittedBy = freezed,Object? revision = null,}) {
  return _then(_FinanceCell(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,fileId: freezed == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,submittedBy: freezed == submittedBy ? _self.submittedBy : submittedBy // ignore: cast_nullable_to_non_nullable
as String?,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$FinanceMetric {

 String get key; String? get itemId; String get title; String get direction; List<FinanceCell> get cells;
/// Create a copy of FinanceMetric
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FinanceMetricCopyWith<FinanceMetric> get copyWith => _$FinanceMetricCopyWithImpl<FinanceMetric>(this as FinanceMetric, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FinanceMetric&&(identical(other.key, key) || other.key == key)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.title, title) || other.title == title)&&(identical(other.direction, direction) || other.direction == direction)&&const DeepCollectionEquality().equals(other.cells, cells));
}


@override
int get hashCode => Object.hash(runtimeType,key,itemId,title,direction,const DeepCollectionEquality().hash(cells));

@override
String toString() {
  return 'FinanceMetric(key: $key, itemId: $itemId, title: $title, direction: $direction, cells: $cells)';
}


}

/// @nodoc
abstract mixin class $FinanceMetricCopyWith<$Res>  {
  factory $FinanceMetricCopyWith(FinanceMetric value, $Res Function(FinanceMetric) _then) = _$FinanceMetricCopyWithImpl;
@useResult
$Res call({
 String key, String? itemId, String title, String direction, List<FinanceCell> cells
});




}
/// @nodoc
class _$FinanceMetricCopyWithImpl<$Res>
    implements $FinanceMetricCopyWith<$Res> {
  _$FinanceMetricCopyWithImpl(this._self, this._then);

  final FinanceMetric _self;
  final $Res Function(FinanceMetric) _then;

/// Create a copy of FinanceMetric
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? itemId = freezed,Object? title = null,Object? direction = null,Object? cells = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as String,cells: null == cells ? _self.cells : cells // ignore: cast_nullable_to_non_nullable
as List<FinanceCell>,
  ));
}

}


/// Adds pattern-matching-related methods to [FinanceMetric].
extension FinanceMetricPatterns on FinanceMetric {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FinanceMetric value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FinanceMetric() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FinanceMetric value)  $default,){
final _that = this;
switch (_that) {
case _FinanceMetric():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FinanceMetric value)?  $default,){
final _that = this;
switch (_that) {
case _FinanceMetric() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String? itemId,  String title,  String direction,  List<FinanceCell> cells)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FinanceMetric() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String? itemId,  String title,  String direction,  List<FinanceCell> cells)  $default,) {final _that = this;
switch (_that) {
case _FinanceMetric():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String? itemId,  String title,  String direction,  List<FinanceCell> cells)?  $default,) {final _that = this;
switch (_that) {
case _FinanceMetric() when $default != null:
return $default(_that.key,_that.itemId,_that.title,_that.direction,_that.cells);case _:
  return null;

}
}

}

/// @nodoc


class _FinanceMetric extends FinanceMetric {
  const _FinanceMetric({required this.key, this.itemId, required this.title, required this.direction, required final  List<FinanceCell> cells}): _cells = cells,super._();
  

@override final  String key;
@override final  String? itemId;
@override final  String title;
@override final  String direction;
 final  List<FinanceCell> _cells;
@override List<FinanceCell> get cells {
  if (_cells is EqualUnmodifiableListView) return _cells;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cells);
}


/// Create a copy of FinanceMetric
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinanceMetricCopyWith<_FinanceMetric> get copyWith => __$FinanceMetricCopyWithImpl<_FinanceMetric>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FinanceMetric&&(identical(other.key, key) || other.key == key)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.title, title) || other.title == title)&&(identical(other.direction, direction) || other.direction == direction)&&const DeepCollectionEquality().equals(other._cells, _cells));
}


@override
int get hashCode => Object.hash(runtimeType,key,itemId,title,direction,const DeepCollectionEquality().hash(_cells));

@override
String toString() {
  return 'FinanceMetric(key: $key, itemId: $itemId, title: $title, direction: $direction, cells: $cells)';
}


}

/// @nodoc
abstract mixin class _$FinanceMetricCopyWith<$Res> implements $FinanceMetricCopyWith<$Res> {
  factory _$FinanceMetricCopyWith(_FinanceMetric value, $Res Function(_FinanceMetric) _then) = __$FinanceMetricCopyWithImpl;
@override @useResult
$Res call({
 String key, String? itemId, String title, String direction, List<FinanceCell> cells
});




}
/// @nodoc
class __$FinanceMetricCopyWithImpl<$Res>
    implements _$FinanceMetricCopyWith<$Res> {
  __$FinanceMetricCopyWithImpl(this._self, this._then);

  final _FinanceMetric _self;
  final $Res Function(_FinanceMetric) _then;

/// Create a copy of FinanceMetric
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? itemId = freezed,Object? title = null,Object? direction = null,Object? cells = null,}) {
  return _then(_FinanceMetric(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as String,cells: null == cells ? _self._cells : cells // ignore: cast_nullable_to_non_nullable
as List<FinanceCell>,
  ));
}


}

/// @nodoc
mixin _$FinanceRate {

 String get code; double get amount; int get revision;
/// Create a copy of FinanceRate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FinanceRateCopyWith<FinanceRate> get copyWith => _$FinanceRateCopyWithImpl<FinanceRate>(this as FinanceRate, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FinanceRate&&(identical(other.code, code) || other.code == code)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,code,amount,revision);

@override
String toString() {
  return 'FinanceRate(code: $code, amount: $amount, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $FinanceRateCopyWith<$Res>  {
  factory $FinanceRateCopyWith(FinanceRate value, $Res Function(FinanceRate) _then) = _$FinanceRateCopyWithImpl;
@useResult
$Res call({
 String code, double amount, int revision
});




}
/// @nodoc
class _$FinanceRateCopyWithImpl<$Res>
    implements $FinanceRateCopyWith<$Res> {
  _$FinanceRateCopyWithImpl(this._self, this._then);

  final FinanceRate _self;
  final $Res Function(FinanceRate) _then;

/// Create a copy of FinanceRate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? amount = null,Object? revision = null,}) {
  return _then(_self.copyWith(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FinanceRate].
extension FinanceRatePatterns on FinanceRate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FinanceRate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FinanceRate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FinanceRate value)  $default,){
final _that = this;
switch (_that) {
case _FinanceRate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FinanceRate value)?  $default,){
final _that = this;
switch (_that) {
case _FinanceRate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  double amount,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FinanceRate() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  double amount,  int revision)  $default,) {final _that = this;
switch (_that) {
case _FinanceRate():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  double amount,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _FinanceRate() when $default != null:
return $default(_that.code,_that.amount,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _FinanceRate implements FinanceRate {
  const _FinanceRate({required this.code, required this.amount, required this.revision});
  

@override final  String code;
@override final  double amount;
@override final  int revision;

/// Create a copy of FinanceRate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinanceRateCopyWith<_FinanceRate> get copyWith => __$FinanceRateCopyWithImpl<_FinanceRate>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FinanceRate&&(identical(other.code, code) || other.code == code)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,code,amount,revision);

@override
String toString() {
  return 'FinanceRate(code: $code, amount: $amount, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$FinanceRateCopyWith<$Res> implements $FinanceRateCopyWith<$Res> {
  factory _$FinanceRateCopyWith(_FinanceRate value, $Res Function(_FinanceRate) _then) = __$FinanceRateCopyWithImpl;
@override @useResult
$Res call({
 String code, double amount, int revision
});




}
/// @nodoc
class __$FinanceRateCopyWithImpl<$Res>
    implements _$FinanceRateCopyWith<$Res> {
  __$FinanceRateCopyWithImpl(this._self, this._then);

  final _FinanceRate _self;
  final $Res Function(_FinanceRate) _then;

/// Create a copy of FinanceRate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? amount = null,Object? revision = null,}) {
  return _then(_FinanceRate(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$FinanceReport {

 List<String> get days; List<FinanceMetric> get metrics; List<FinanceCell> get total; double get totalAmount; List<FinanceRate> get rates; int get missingPriceSnapshots; bool get original;
/// Create a copy of FinanceReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FinanceReportCopyWith<FinanceReport> get copyWith => _$FinanceReportCopyWithImpl<FinanceReport>(this as FinanceReport, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FinanceReport&&const DeepCollectionEquality().equals(other.days, days)&&const DeepCollectionEquality().equals(other.metrics, metrics)&&const DeepCollectionEquality().equals(other.total, total)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&const DeepCollectionEquality().equals(other.rates, rates)&&(identical(other.missingPriceSnapshots, missingPriceSnapshots) || other.missingPriceSnapshots == missingPriceSnapshots)&&(identical(other.original, original) || other.original == original));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(days),const DeepCollectionEquality().hash(metrics),const DeepCollectionEquality().hash(total),totalAmount,const DeepCollectionEquality().hash(rates),missingPriceSnapshots,original);

@override
String toString() {
  return 'FinanceReport(days: $days, metrics: $metrics, total: $total, totalAmount: $totalAmount, rates: $rates, missingPriceSnapshots: $missingPriceSnapshots, original: $original)';
}


}

/// @nodoc
abstract mixin class $FinanceReportCopyWith<$Res>  {
  factory $FinanceReportCopyWith(FinanceReport value, $Res Function(FinanceReport) _then) = _$FinanceReportCopyWithImpl;
@useResult
$Res call({
 List<String> days, List<FinanceMetric> metrics, List<FinanceCell> total, double totalAmount, List<FinanceRate> rates, int missingPriceSnapshots, bool original
});




}
/// @nodoc
class _$FinanceReportCopyWithImpl<$Res>
    implements $FinanceReportCopyWith<$Res> {
  _$FinanceReportCopyWithImpl(this._self, this._then);

  final FinanceReport _self;
  final $Res Function(FinanceReport) _then;

/// Create a copy of FinanceReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? days = null,Object? metrics = null,Object? total = null,Object? totalAmount = null,Object? rates = null,Object? missingPriceSnapshots = null,Object? original = null,}) {
  return _then(_self.copyWith(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<String>,metrics: null == metrics ? _self.metrics : metrics // ignore: cast_nullable_to_non_nullable
as List<FinanceMetric>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as List<FinanceCell>,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,rates: null == rates ? _self.rates : rates // ignore: cast_nullable_to_non_nullable
as List<FinanceRate>,missingPriceSnapshots: null == missingPriceSnapshots ? _self.missingPriceSnapshots : missingPriceSnapshots // ignore: cast_nullable_to_non_nullable
as int,original: null == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FinanceReport].
extension FinanceReportPatterns on FinanceReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FinanceReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FinanceReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FinanceReport value)  $default,){
final _that = this;
switch (_that) {
case _FinanceReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FinanceReport value)?  $default,){
final _that = this;
switch (_that) {
case _FinanceReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> days,  List<FinanceMetric> metrics,  List<FinanceCell> total,  double totalAmount,  List<FinanceRate> rates,  int missingPriceSnapshots,  bool original)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FinanceReport() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> days,  List<FinanceMetric> metrics,  List<FinanceCell> total,  double totalAmount,  List<FinanceRate> rates,  int missingPriceSnapshots,  bool original)  $default,) {final _that = this;
switch (_that) {
case _FinanceReport():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> days,  List<FinanceMetric> metrics,  List<FinanceCell> total,  double totalAmount,  List<FinanceRate> rates,  int missingPriceSnapshots,  bool original)?  $default,) {final _that = this;
switch (_that) {
case _FinanceReport() when $default != null:
return $default(_that.days,_that.metrics,_that.total,_that.totalAmount,_that.rates,_that.missingPriceSnapshots,_that.original);case _:
  return null;

}
}

}

/// @nodoc


class _FinanceReport implements FinanceReport {
  const _FinanceReport({required final  List<String> days, required final  List<FinanceMetric> metrics, required final  List<FinanceCell> total, required this.totalAmount, required final  List<FinanceRate> rates, required this.missingPriceSnapshots, required this.original}): _days = days,_metrics = metrics,_total = total,_rates = rates;
  

 final  List<String> _days;
@override List<String> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

 final  List<FinanceMetric> _metrics;
@override List<FinanceMetric> get metrics {
  if (_metrics is EqualUnmodifiableListView) return _metrics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_metrics);
}

 final  List<FinanceCell> _total;
@override List<FinanceCell> get total {
  if (_total is EqualUnmodifiableListView) return _total;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_total);
}

@override final  double totalAmount;
 final  List<FinanceRate> _rates;
@override List<FinanceRate> get rates {
  if (_rates is EqualUnmodifiableListView) return _rates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rates);
}

@override final  int missingPriceSnapshots;
@override final  bool original;

/// Create a copy of FinanceReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinanceReportCopyWith<_FinanceReport> get copyWith => __$FinanceReportCopyWithImpl<_FinanceReport>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FinanceReport&&const DeepCollectionEquality().equals(other._days, _days)&&const DeepCollectionEquality().equals(other._metrics, _metrics)&&const DeepCollectionEquality().equals(other._total, _total)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&const DeepCollectionEquality().equals(other._rates, _rates)&&(identical(other.missingPriceSnapshots, missingPriceSnapshots) || other.missingPriceSnapshots == missingPriceSnapshots)&&(identical(other.original, original) || other.original == original));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_days),const DeepCollectionEquality().hash(_metrics),const DeepCollectionEquality().hash(_total),totalAmount,const DeepCollectionEquality().hash(_rates),missingPriceSnapshots,original);

@override
String toString() {
  return 'FinanceReport(days: $days, metrics: $metrics, total: $total, totalAmount: $totalAmount, rates: $rates, missingPriceSnapshots: $missingPriceSnapshots, original: $original)';
}


}

/// @nodoc
abstract mixin class _$FinanceReportCopyWith<$Res> implements $FinanceReportCopyWith<$Res> {
  factory _$FinanceReportCopyWith(_FinanceReport value, $Res Function(_FinanceReport) _then) = __$FinanceReportCopyWithImpl;
@override @useResult
$Res call({
 List<String> days, List<FinanceMetric> metrics, List<FinanceCell> total, double totalAmount, List<FinanceRate> rates, int missingPriceSnapshots, bool original
});




}
/// @nodoc
class __$FinanceReportCopyWithImpl<$Res>
    implements _$FinanceReportCopyWith<$Res> {
  __$FinanceReportCopyWithImpl(this._self, this._then);

  final _FinanceReport _self;
  final $Res Function(_FinanceReport) _then;

/// Create a copy of FinanceReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? days = null,Object? metrics = null,Object? total = null,Object? totalAmount = null,Object? rates = null,Object? missingPriceSnapshots = null,Object? original = null,}) {
  return _then(_FinanceReport(
days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<String>,metrics: null == metrics ? _self._metrics : metrics // ignore: cast_nullable_to_non_nullable
as List<FinanceMetric>,total: null == total ? _self._total : total // ignore: cast_nullable_to_non_nullable
as List<FinanceCell>,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,rates: null == rates ? _self._rates : rates // ignore: cast_nullable_to_non_nullable
as List<FinanceRate>,missingPriceSnapshots: null == missingPriceSnapshots ? _self.missingPriceSnapshots : missingPriceSnapshots // ignore: cast_nullable_to_non_nullable
as int,original: null == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$FinanceComparison {

 FinanceReport get original; FinanceReport get corrected; double get absoluteDifference;
/// Create a copy of FinanceComparison
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FinanceComparisonCopyWith<FinanceComparison> get copyWith => _$FinanceComparisonCopyWithImpl<FinanceComparison>(this as FinanceComparison, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FinanceComparison&&(identical(other.original, original) || other.original == original)&&(identical(other.corrected, corrected) || other.corrected == corrected)&&(identical(other.absoluteDifference, absoluteDifference) || other.absoluteDifference == absoluteDifference));
}


@override
int get hashCode => Object.hash(runtimeType,original,corrected,absoluteDifference);

@override
String toString() {
  return 'FinanceComparison(original: $original, corrected: $corrected, absoluteDifference: $absoluteDifference)';
}


}

/// @nodoc
abstract mixin class $FinanceComparisonCopyWith<$Res>  {
  factory $FinanceComparisonCopyWith(FinanceComparison value, $Res Function(FinanceComparison) _then) = _$FinanceComparisonCopyWithImpl;
@useResult
$Res call({
 FinanceReport original, FinanceReport corrected, double absoluteDifference
});


$FinanceReportCopyWith<$Res> get original;$FinanceReportCopyWith<$Res> get corrected;

}
/// @nodoc
class _$FinanceComparisonCopyWithImpl<$Res>
    implements $FinanceComparisonCopyWith<$Res> {
  _$FinanceComparisonCopyWithImpl(this._self, this._then);

  final FinanceComparison _self;
  final $Res Function(FinanceComparison) _then;

/// Create a copy of FinanceComparison
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? original = null,Object? corrected = null,Object? absoluteDifference = null,}) {
  return _then(_self.copyWith(
original: null == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as FinanceReport,corrected: null == corrected ? _self.corrected : corrected // ignore: cast_nullable_to_non_nullable
as FinanceReport,absoluteDifference: null == absoluteDifference ? _self.absoluteDifference : absoluteDifference // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of FinanceComparison
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FinanceReportCopyWith<$Res> get original {
  
  return $FinanceReportCopyWith<$Res>(_self.original, (value) {
    return _then(_self.copyWith(original: value));
  });
}/// Create a copy of FinanceComparison
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FinanceReportCopyWith<$Res> get corrected {
  
  return $FinanceReportCopyWith<$Res>(_self.corrected, (value) {
    return _then(_self.copyWith(corrected: value));
  });
}
}


/// Adds pattern-matching-related methods to [FinanceComparison].
extension FinanceComparisonPatterns on FinanceComparison {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FinanceComparison value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FinanceComparison() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FinanceComparison value)  $default,){
final _that = this;
switch (_that) {
case _FinanceComparison():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FinanceComparison value)?  $default,){
final _that = this;
switch (_that) {
case _FinanceComparison() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FinanceReport original,  FinanceReport corrected,  double absoluteDifference)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FinanceComparison() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FinanceReport original,  FinanceReport corrected,  double absoluteDifference)  $default,) {final _that = this;
switch (_that) {
case _FinanceComparison():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FinanceReport original,  FinanceReport corrected,  double absoluteDifference)?  $default,) {final _that = this;
switch (_that) {
case _FinanceComparison() when $default != null:
return $default(_that.original,_that.corrected,_that.absoluteDifference);case _:
  return null;

}
}

}

/// @nodoc


class _FinanceComparison implements FinanceComparison {
  const _FinanceComparison({required this.original, required this.corrected, required this.absoluteDifference});
  

@override final  FinanceReport original;
@override final  FinanceReport corrected;
@override final  double absoluteDifference;

/// Create a copy of FinanceComparison
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinanceComparisonCopyWith<_FinanceComparison> get copyWith => __$FinanceComparisonCopyWithImpl<_FinanceComparison>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FinanceComparison&&(identical(other.original, original) || other.original == original)&&(identical(other.corrected, corrected) || other.corrected == corrected)&&(identical(other.absoluteDifference, absoluteDifference) || other.absoluteDifference == absoluteDifference));
}


@override
int get hashCode => Object.hash(runtimeType,original,corrected,absoluteDifference);

@override
String toString() {
  return 'FinanceComparison(original: $original, corrected: $corrected, absoluteDifference: $absoluteDifference)';
}


}

/// @nodoc
abstract mixin class _$FinanceComparisonCopyWith<$Res> implements $FinanceComparisonCopyWith<$Res> {
  factory _$FinanceComparisonCopyWith(_FinanceComparison value, $Res Function(_FinanceComparison) _then) = __$FinanceComparisonCopyWithImpl;
@override @useResult
$Res call({
 FinanceReport original, FinanceReport corrected, double absoluteDifference
});


@override $FinanceReportCopyWith<$Res> get original;@override $FinanceReportCopyWith<$Res> get corrected;

}
/// @nodoc
class __$FinanceComparisonCopyWithImpl<$Res>
    implements _$FinanceComparisonCopyWith<$Res> {
  __$FinanceComparisonCopyWithImpl(this._self, this._then);

  final _FinanceComparison _self;
  final $Res Function(_FinanceComparison) _then;

/// Create a copy of FinanceComparison
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? original = null,Object? corrected = null,Object? absoluteDifference = null,}) {
  return _then(_FinanceComparison(
original: null == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as FinanceReport,corrected: null == corrected ? _self.corrected : corrected // ignore: cast_nullable_to_non_nullable
as FinanceReport,absoluteDifference: null == absoluteDifference ? _self.absoluteDifference : absoluteDifference // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of FinanceComparison
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FinanceReportCopyWith<$Res> get original {
  
  return $FinanceReportCopyWith<$Res>(_self.original, (value) {
    return _then(_self.copyWith(original: value));
  });
}/// Create a copy of FinanceComparison
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FinanceReportCopyWith<$Res> get corrected {
  
  return $FinanceReportCopyWith<$Res>(_self.corrected, (value) {
    return _then(_self.copyWith(corrected: value));
  });
}
}

/// @nodoc
mixin _$StatsSourceRecord {

 String get kind; String get id; String get day; String get label; String? get identity;
/// Create a copy of StatsSourceRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsSourceRecordCopyWith<StatsSourceRecord> get copyWith => _$StatsSourceRecordCopyWithImpl<StatsSourceRecord>(this as StatsSourceRecord, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsSourceRecord&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.id, id) || other.id == id)&&(identical(other.day, day) || other.day == day)&&(identical(other.label, label) || other.label == label)&&(identical(other.identity, identity) || other.identity == identity));
}


@override
int get hashCode => Object.hash(runtimeType,kind,id,day,label,identity);

@override
String toString() {
  return 'StatsSourceRecord(kind: $kind, id: $id, day: $day, label: $label, identity: $identity)';
}


}

/// @nodoc
abstract mixin class $StatsSourceRecordCopyWith<$Res>  {
  factory $StatsSourceRecordCopyWith(StatsSourceRecord value, $Res Function(StatsSourceRecord) _then) = _$StatsSourceRecordCopyWithImpl;
@useResult
$Res call({
 String kind, String id, String day, String label, String? identity
});




}
/// @nodoc
class _$StatsSourceRecordCopyWithImpl<$Res>
    implements $StatsSourceRecordCopyWith<$Res> {
  _$StatsSourceRecordCopyWithImpl(this._self, this._then);

  final StatsSourceRecord _self;
  final $Res Function(StatsSourceRecord) _then;

/// Create a copy of StatsSourceRecord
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


/// Adds pattern-matching-related methods to [StatsSourceRecord].
extension StatsSourceRecordPatterns on StatsSourceRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsSourceRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsSourceRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsSourceRecord value)  $default,){
final _that = this;
switch (_that) {
case _StatsSourceRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsSourceRecord value)?  $default,){
final _that = this;
switch (_that) {
case _StatsSourceRecord() when $default != null:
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
case _StatsSourceRecord() when $default != null:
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
case _StatsSourceRecord():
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
case _StatsSourceRecord() when $default != null:
return $default(_that.kind,_that.id,_that.day,_that.label,_that.identity);case _:
  return null;

}
}

}

/// @nodoc


class _StatsSourceRecord implements StatsSourceRecord {
  const _StatsSourceRecord({required this.kind, required this.id, required this.day, required this.label, this.identity});
  

@override final  String kind;
@override final  String id;
@override final  String day;
@override final  String label;
@override final  String? identity;

/// Create a copy of StatsSourceRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsSourceRecordCopyWith<_StatsSourceRecord> get copyWith => __$StatsSourceRecordCopyWithImpl<_StatsSourceRecord>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsSourceRecord&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.id, id) || other.id == id)&&(identical(other.day, day) || other.day == day)&&(identical(other.label, label) || other.label == label)&&(identical(other.identity, identity) || other.identity == identity));
}


@override
int get hashCode => Object.hash(runtimeType,kind,id,day,label,identity);

@override
String toString() {
  return 'StatsSourceRecord(kind: $kind, id: $id, day: $day, label: $label, identity: $identity)';
}


}

/// @nodoc
abstract mixin class _$StatsSourceRecordCopyWith<$Res> implements $StatsSourceRecordCopyWith<$Res> {
  factory _$StatsSourceRecordCopyWith(_StatsSourceRecord value, $Res Function(_StatsSourceRecord) _then) = __$StatsSourceRecordCopyWithImpl;
@override @useResult
$Res call({
 String kind, String id, String day, String label, String? identity
});




}
/// @nodoc
class __$StatsSourceRecordCopyWithImpl<$Res>
    implements _$StatsSourceRecordCopyWith<$Res> {
  __$StatsSourceRecordCopyWithImpl(this._self, this._then);

  final _StatsSourceRecord _self;
  final $Res Function(_StatsSourceRecord) _then;

/// Create a copy of StatsSourceRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? id = null,Object? day = null,Object? label = null,Object? identity = freezed,}) {
  return _then(_StatsSourceRecord(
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
mixin _$StatsSyncPreview {

 String get from; String get to; List<StatsSourceRecord> get records; String get token; int get retainedCancelledSlots; StatisticsSummary get ordinary; StatisticsSummary get original; String? get auditFrom; String? get auditTo; int? get administratorRecordCount;
/// Create a copy of StatsSyncPreview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsSyncPreviewCopyWith<StatsSyncPreview> get copyWith => _$StatsSyncPreviewCopyWithImpl<StatsSyncPreview>(this as StatsSyncPreview, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsSyncPreview&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&const DeepCollectionEquality().equals(other.records, records)&&(identical(other.token, token) || other.token == token)&&(identical(other.retainedCancelledSlots, retainedCancelledSlots) || other.retainedCancelledSlots == retainedCancelledSlots)&&(identical(other.ordinary, ordinary) || other.ordinary == ordinary)&&(identical(other.original, original) || other.original == original)&&(identical(other.auditFrom, auditFrom) || other.auditFrom == auditFrom)&&(identical(other.auditTo, auditTo) || other.auditTo == auditTo)&&(identical(other.administratorRecordCount, administratorRecordCount) || other.administratorRecordCount == administratorRecordCount));
}


@override
int get hashCode => Object.hash(runtimeType,from,to,const DeepCollectionEquality().hash(records),token,retainedCancelledSlots,ordinary,original,auditFrom,auditTo,administratorRecordCount);

@override
String toString() {
  return 'StatsSyncPreview(from: $from, to: $to, records: $records, token: $token, retainedCancelledSlots: $retainedCancelledSlots, ordinary: $ordinary, original: $original, auditFrom: $auditFrom, auditTo: $auditTo, administratorRecordCount: $administratorRecordCount)';
}


}

/// @nodoc
abstract mixin class $StatsSyncPreviewCopyWith<$Res>  {
  factory $StatsSyncPreviewCopyWith(StatsSyncPreview value, $Res Function(StatsSyncPreview) _then) = _$StatsSyncPreviewCopyWithImpl;
@useResult
$Res call({
 String from, String to, List<StatsSourceRecord> records, String token, int retainedCancelledSlots, StatisticsSummary ordinary, StatisticsSummary original, String? auditFrom, String? auditTo, int? administratorRecordCount
});


$StatisticsSummaryCopyWith<$Res> get ordinary;$StatisticsSummaryCopyWith<$Res> get original;

}
/// @nodoc
class _$StatsSyncPreviewCopyWithImpl<$Res>
    implements $StatsSyncPreviewCopyWith<$Res> {
  _$StatsSyncPreviewCopyWithImpl(this._self, this._then);

  final StatsSyncPreview _self;
  final $Res Function(StatsSyncPreview) _then;

/// Create a copy of StatsSyncPreview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? from = null,Object? to = null,Object? records = null,Object? token = null,Object? retainedCancelledSlots = null,Object? ordinary = null,Object? original = null,Object? auditFrom = freezed,Object? auditTo = freezed,Object? administratorRecordCount = freezed,}) {
  return _then(_self.copyWith(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,records: null == records ? _self.records : records // ignore: cast_nullable_to_non_nullable
as List<StatsSourceRecord>,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,retainedCancelledSlots: null == retainedCancelledSlots ? _self.retainedCancelledSlots : retainedCancelledSlots // ignore: cast_nullable_to_non_nullable
as int,ordinary: null == ordinary ? _self.ordinary : ordinary // ignore: cast_nullable_to_non_nullable
as StatisticsSummary,original: null == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as StatisticsSummary,auditFrom: freezed == auditFrom ? _self.auditFrom : auditFrom // ignore: cast_nullable_to_non_nullable
as String?,auditTo: freezed == auditTo ? _self.auditTo : auditTo // ignore: cast_nullable_to_non_nullable
as String?,administratorRecordCount: freezed == administratorRecordCount ? _self.administratorRecordCount : administratorRecordCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of StatsSyncPreview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatisticsSummaryCopyWith<$Res> get ordinary {
  
  return $StatisticsSummaryCopyWith<$Res>(_self.ordinary, (value) {
    return _then(_self.copyWith(ordinary: value));
  });
}/// Create a copy of StatsSyncPreview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatisticsSummaryCopyWith<$Res> get original {
  
  return $StatisticsSummaryCopyWith<$Res>(_self.original, (value) {
    return _then(_self.copyWith(original: value));
  });
}
}


/// Adds pattern-matching-related methods to [StatsSyncPreview].
extension StatsSyncPreviewPatterns on StatsSyncPreview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsSyncPreview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsSyncPreview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsSyncPreview value)  $default,){
final _that = this;
switch (_that) {
case _StatsSyncPreview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsSyncPreview value)?  $default,){
final _that = this;
switch (_that) {
case _StatsSyncPreview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String from,  String to,  List<StatsSourceRecord> records,  String token,  int retainedCancelledSlots,  StatisticsSummary ordinary,  StatisticsSummary original,  String? auditFrom,  String? auditTo,  int? administratorRecordCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsSyncPreview() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String from,  String to,  List<StatsSourceRecord> records,  String token,  int retainedCancelledSlots,  StatisticsSummary ordinary,  StatisticsSummary original,  String? auditFrom,  String? auditTo,  int? administratorRecordCount)  $default,) {final _that = this;
switch (_that) {
case _StatsSyncPreview():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String from,  String to,  List<StatsSourceRecord> records,  String token,  int retainedCancelledSlots,  StatisticsSummary ordinary,  StatisticsSummary original,  String? auditFrom,  String? auditTo,  int? administratorRecordCount)?  $default,) {final _that = this;
switch (_that) {
case _StatsSyncPreview() when $default != null:
return $default(_that.from,_that.to,_that.records,_that.token,_that.retainedCancelledSlots,_that.ordinary,_that.original,_that.auditFrom,_that.auditTo,_that.administratorRecordCount);case _:
  return null;

}
}

}

/// @nodoc


class _StatsSyncPreview implements StatsSyncPreview {
  const _StatsSyncPreview({required this.from, required this.to, required final  List<StatsSourceRecord> records, required this.token, required this.retainedCancelledSlots, required this.ordinary, required this.original, this.auditFrom, this.auditTo, this.administratorRecordCount}): _records = records;
  

@override final  String from;
@override final  String to;
 final  List<StatsSourceRecord> _records;
@override List<StatsSourceRecord> get records {
  if (_records is EqualUnmodifiableListView) return _records;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_records);
}

@override final  String token;
@override final  int retainedCancelledSlots;
@override final  StatisticsSummary ordinary;
@override final  StatisticsSummary original;
@override final  String? auditFrom;
@override final  String? auditTo;
@override final  int? administratorRecordCount;

/// Create a copy of StatsSyncPreview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsSyncPreviewCopyWith<_StatsSyncPreview> get copyWith => __$StatsSyncPreviewCopyWithImpl<_StatsSyncPreview>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsSyncPreview&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&const DeepCollectionEquality().equals(other._records, _records)&&(identical(other.token, token) || other.token == token)&&(identical(other.retainedCancelledSlots, retainedCancelledSlots) || other.retainedCancelledSlots == retainedCancelledSlots)&&(identical(other.ordinary, ordinary) || other.ordinary == ordinary)&&(identical(other.original, original) || other.original == original)&&(identical(other.auditFrom, auditFrom) || other.auditFrom == auditFrom)&&(identical(other.auditTo, auditTo) || other.auditTo == auditTo)&&(identical(other.administratorRecordCount, administratorRecordCount) || other.administratorRecordCount == administratorRecordCount));
}


@override
int get hashCode => Object.hash(runtimeType,from,to,const DeepCollectionEquality().hash(_records),token,retainedCancelledSlots,ordinary,original,auditFrom,auditTo,administratorRecordCount);

@override
String toString() {
  return 'StatsSyncPreview(from: $from, to: $to, records: $records, token: $token, retainedCancelledSlots: $retainedCancelledSlots, ordinary: $ordinary, original: $original, auditFrom: $auditFrom, auditTo: $auditTo, administratorRecordCount: $administratorRecordCount)';
}


}

/// @nodoc
abstract mixin class _$StatsSyncPreviewCopyWith<$Res> implements $StatsSyncPreviewCopyWith<$Res> {
  factory _$StatsSyncPreviewCopyWith(_StatsSyncPreview value, $Res Function(_StatsSyncPreview) _then) = __$StatsSyncPreviewCopyWithImpl;
@override @useResult
$Res call({
 String from, String to, List<StatsSourceRecord> records, String token, int retainedCancelledSlots, StatisticsSummary ordinary, StatisticsSummary original, String? auditFrom, String? auditTo, int? administratorRecordCount
});


@override $StatisticsSummaryCopyWith<$Res> get ordinary;@override $StatisticsSummaryCopyWith<$Res> get original;

}
/// @nodoc
class __$StatsSyncPreviewCopyWithImpl<$Res>
    implements _$StatsSyncPreviewCopyWith<$Res> {
  __$StatsSyncPreviewCopyWithImpl(this._self, this._then);

  final _StatsSyncPreview _self;
  final $Res Function(_StatsSyncPreview) _then;

/// Create a copy of StatsSyncPreview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,Object? records = null,Object? token = null,Object? retainedCancelledSlots = null,Object? ordinary = null,Object? original = null,Object? auditFrom = freezed,Object? auditTo = freezed,Object? administratorRecordCount = freezed,}) {
  return _then(_StatsSyncPreview(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,records: null == records ? _self._records : records // ignore: cast_nullable_to_non_nullable
as List<StatsSourceRecord>,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,retainedCancelledSlots: null == retainedCancelledSlots ? _self.retainedCancelledSlots : retainedCancelledSlots // ignore: cast_nullable_to_non_nullable
as int,ordinary: null == ordinary ? _self.ordinary : ordinary // ignore: cast_nullable_to_non_nullable
as StatisticsSummary,original: null == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as StatisticsSummary,auditFrom: freezed == auditFrom ? _self.auditFrom : auditFrom // ignore: cast_nullable_to_non_nullable
as String?,auditTo: freezed == auditTo ? _self.auditTo : auditTo // ignore: cast_nullable_to_non_nullable
as String?,administratorRecordCount: freezed == administratorRecordCount ? _self.administratorRecordCount : administratorRecordCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of StatsSyncPreview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatisticsSummaryCopyWith<$Res> get ordinary {
  
  return $StatisticsSummaryCopyWith<$Res>(_self.ordinary, (value) {
    return _then(_self.copyWith(ordinary: value));
  });
}/// Create a copy of StatsSyncPreview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatisticsSummaryCopyWith<$Res> get original {
  
  return $StatisticsSummaryCopyWith<$Res>(_self.original, (value) {
    return _then(_self.copyWith(original: value));
  });
}
}

/// @nodoc
mixin _$StatisticsExport {

 String get filename; String get content;
/// Create a copy of StatisticsExport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatisticsExportCopyWith<StatisticsExport> get copyWith => _$StatisticsExportCopyWithImpl<StatisticsExport>(this as StatisticsExport, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatisticsExport&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode => Object.hash(runtimeType,filename,content);

@override
String toString() {
  return 'StatisticsExport(filename: $filename, content: $content)';
}


}

/// @nodoc
abstract mixin class $StatisticsExportCopyWith<$Res>  {
  factory $StatisticsExportCopyWith(StatisticsExport value, $Res Function(StatisticsExport) _then) = _$StatisticsExportCopyWithImpl;
@useResult
$Res call({
 String filename, String content
});




}
/// @nodoc
class _$StatisticsExportCopyWithImpl<$Res>
    implements $StatisticsExportCopyWith<$Res> {
  _$StatisticsExportCopyWithImpl(this._self, this._then);

  final StatisticsExport _self;
  final $Res Function(StatisticsExport) _then;

/// Create a copy of StatisticsExport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filename = null,Object? content = null,}) {
  return _then(_self.copyWith(
filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StatisticsExport].
extension StatisticsExportPatterns on StatisticsExport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatisticsExport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatisticsExport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatisticsExport value)  $default,){
final _that = this;
switch (_that) {
case _StatisticsExport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatisticsExport value)?  $default,){
final _that = this;
switch (_that) {
case _StatisticsExport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String filename,  String content)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatisticsExport() when $default != null:
return $default(_that.filename,_that.content);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String filename,  String content)  $default,) {final _that = this;
switch (_that) {
case _StatisticsExport():
return $default(_that.filename,_that.content);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String filename,  String content)?  $default,) {final _that = this;
switch (_that) {
case _StatisticsExport() when $default != null:
return $default(_that.filename,_that.content);case _:
  return null;

}
}

}

/// @nodoc


class _StatisticsExport implements StatisticsExport {
  const _StatisticsExport({required this.filename, required this.content});
  

@override final  String filename;
@override final  String content;

/// Create a copy of StatisticsExport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatisticsExportCopyWith<_StatisticsExport> get copyWith => __$StatisticsExportCopyWithImpl<_StatisticsExport>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatisticsExport&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode => Object.hash(runtimeType,filename,content);

@override
String toString() {
  return 'StatisticsExport(filename: $filename, content: $content)';
}


}

/// @nodoc
abstract mixin class _$StatisticsExportCopyWith<$Res> implements $StatisticsExportCopyWith<$Res> {
  factory _$StatisticsExportCopyWith(_StatisticsExport value, $Res Function(_StatisticsExport) _then) = __$StatisticsExportCopyWithImpl;
@override @useResult
$Res call({
 String filename, String content
});




}
/// @nodoc
class __$StatisticsExportCopyWithImpl<$Res>
    implements _$StatisticsExportCopyWith<$Res> {
  __$StatisticsExportCopyWithImpl(this._self, this._then);

  final _StatisticsExport _self;
  final $Res Function(_StatisticsExport) _then;

/// Create a copy of StatisticsExport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filename = null,Object? content = null,}) {
  return _then(_StatisticsExport(
filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$StatisticsRange {

 String get from; String get to;
/// Create a copy of StatisticsRange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatisticsRangeCopyWith<StatisticsRange> get copyWith => _$StatisticsRangeCopyWithImpl<StatisticsRange>(this as StatisticsRange, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatisticsRange&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to));
}


@override
int get hashCode => Object.hash(runtimeType,from,to);

@override
String toString() {
  return 'StatisticsRange(from: $from, to: $to)';
}


}

/// @nodoc
abstract mixin class $StatisticsRangeCopyWith<$Res>  {
  factory $StatisticsRangeCopyWith(StatisticsRange value, $Res Function(StatisticsRange) _then) = _$StatisticsRangeCopyWithImpl;
@useResult
$Res call({
 String from, String to
});




}
/// @nodoc
class _$StatisticsRangeCopyWithImpl<$Res>
    implements $StatisticsRangeCopyWith<$Res> {
  _$StatisticsRangeCopyWithImpl(this._self, this._then);

  final StatisticsRange _self;
  final $Res Function(StatisticsRange) _then;

/// Create a copy of StatisticsRange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? from = null,Object? to = null,}) {
  return _then(_self.copyWith(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StatisticsRange].
extension StatisticsRangePatterns on StatisticsRange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatisticsRange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatisticsRange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatisticsRange value)  $default,){
final _that = this;
switch (_that) {
case _StatisticsRange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatisticsRange value)?  $default,){
final _that = this;
switch (_that) {
case _StatisticsRange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String from,  String to)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatisticsRange() when $default != null:
return $default(_that.from,_that.to);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String from,  String to)  $default,) {final _that = this;
switch (_that) {
case _StatisticsRange():
return $default(_that.from,_that.to);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String from,  String to)?  $default,) {final _that = this;
switch (_that) {
case _StatisticsRange() when $default != null:
return $default(_that.from,_that.to);case _:
  return null;

}
}

}

/// @nodoc


class _StatisticsRange extends StatisticsRange {
  const _StatisticsRange({required this.from, required this.to}): super._();
  

@override final  String from;
@override final  String to;

/// Create a copy of StatisticsRange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatisticsRangeCopyWith<_StatisticsRange> get copyWith => __$StatisticsRangeCopyWithImpl<_StatisticsRange>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatisticsRange&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to));
}


@override
int get hashCode => Object.hash(runtimeType,from,to);

@override
String toString() {
  return 'StatisticsRange(from: $from, to: $to)';
}


}

/// @nodoc
abstract mixin class _$StatisticsRangeCopyWith<$Res> implements $StatisticsRangeCopyWith<$Res> {
  factory _$StatisticsRangeCopyWith(_StatisticsRange value, $Res Function(_StatisticsRange) _then) = __$StatisticsRangeCopyWithImpl;
@override @useResult
$Res call({
 String from, String to
});




}
/// @nodoc
class __$StatisticsRangeCopyWithImpl<$Res>
    implements _$StatisticsRangeCopyWith<$Res> {
  __$StatisticsRangeCopyWithImpl(this._self, this._then);

  final _StatisticsRange _self;
  final $Res Function(_StatisticsRange) _then;

/// Create a copy of StatisticsRange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,}) {
  return _then(_StatisticsRange(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
