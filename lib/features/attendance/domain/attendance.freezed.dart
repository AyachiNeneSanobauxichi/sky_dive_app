// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StaffAttendance {

 String get id; String get accountId; String get displayName; String get businessDate; bool get planned; DateTime? get checkedInAt; int get revision;
/// Create a copy of StaffAttendance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffAttendanceCopyWith<StaffAttendance> get copyWith => _$StaffAttendanceCopyWithImpl<StaffAttendance>(this as StaffAttendance, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffAttendance&&(identical(other.id, id) || other.id == id)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.planned, planned) || other.planned == planned)&&(identical(other.checkedInAt, checkedInAt) || other.checkedInAt == checkedInAt)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,id,accountId,displayName,businessDate,planned,checkedInAt,revision);

@override
String toString() {
  return 'StaffAttendance(id: $id, accountId: $accountId, displayName: $displayName, businessDate: $businessDate, planned: $planned, checkedInAt: $checkedInAt, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $StaffAttendanceCopyWith<$Res>  {
  factory $StaffAttendanceCopyWith(StaffAttendance value, $Res Function(StaffAttendance) _then) = _$StaffAttendanceCopyWithImpl;
@useResult
$Res call({
 String id, String accountId, String displayName, String businessDate, bool planned, DateTime? checkedInAt, int revision
});




}
/// @nodoc
class _$StaffAttendanceCopyWithImpl<$Res>
    implements $StaffAttendanceCopyWith<$Res> {
  _$StaffAttendanceCopyWithImpl(this._self, this._then);

  final StaffAttendance _self;
  final $Res Function(StaffAttendance) _then;

/// Create a copy of StaffAttendance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? accountId = null,Object? displayName = null,Object? businessDate = null,Object? planned = null,Object? checkedInAt = freezed,Object? revision = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,planned: null == planned ? _self.planned : planned // ignore: cast_nullable_to_non_nullable
as bool,checkedInAt: freezed == checkedInAt ? _self.checkedInAt : checkedInAt // ignore: cast_nullable_to_non_nullable
as DateTime?,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffAttendance].
extension StaffAttendancePatterns on StaffAttendance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffAttendance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffAttendance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffAttendance value)  $default,){
final _that = this;
switch (_that) {
case _StaffAttendance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffAttendance value)?  $default,){
final _that = this;
switch (_that) {
case _StaffAttendance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String accountId,  String displayName,  String businessDate,  bool planned,  DateTime? checkedInAt,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffAttendance() when $default != null:
return $default(_that.id,_that.accountId,_that.displayName,_that.businessDate,_that.planned,_that.checkedInAt,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String accountId,  String displayName,  String businessDate,  bool planned,  DateTime? checkedInAt,  int revision)  $default,) {final _that = this;
switch (_that) {
case _StaffAttendance():
return $default(_that.id,_that.accountId,_that.displayName,_that.businessDate,_that.planned,_that.checkedInAt,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String accountId,  String displayName,  String businessDate,  bool planned,  DateTime? checkedInAt,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _StaffAttendance() when $default != null:
return $default(_that.id,_that.accountId,_that.displayName,_that.businessDate,_that.planned,_that.checkedInAt,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _StaffAttendance extends StaffAttendance {
  const _StaffAttendance({required this.id, required this.accountId, required this.displayName, required this.businessDate, required this.planned, this.checkedInAt, required this.revision}): super._();
  

@override final  String id;
@override final  String accountId;
@override final  String displayName;
@override final  String businessDate;
@override final  bool planned;
@override final  DateTime? checkedInAt;
@override final  int revision;

/// Create a copy of StaffAttendance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffAttendanceCopyWith<_StaffAttendance> get copyWith => __$StaffAttendanceCopyWithImpl<_StaffAttendance>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffAttendance&&(identical(other.id, id) || other.id == id)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.planned, planned) || other.planned == planned)&&(identical(other.checkedInAt, checkedInAt) || other.checkedInAt == checkedInAt)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,id,accountId,displayName,businessDate,planned,checkedInAt,revision);

@override
String toString() {
  return 'StaffAttendance(id: $id, accountId: $accountId, displayName: $displayName, businessDate: $businessDate, planned: $planned, checkedInAt: $checkedInAt, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$StaffAttendanceCopyWith<$Res> implements $StaffAttendanceCopyWith<$Res> {
  factory _$StaffAttendanceCopyWith(_StaffAttendance value, $Res Function(_StaffAttendance) _then) = __$StaffAttendanceCopyWithImpl;
@override @useResult
$Res call({
 String id, String accountId, String displayName, String businessDate, bool planned, DateTime? checkedInAt, int revision
});




}
/// @nodoc
class __$StaffAttendanceCopyWithImpl<$Res>
    implements _$StaffAttendanceCopyWith<$Res> {
  __$StaffAttendanceCopyWithImpl(this._self, this._then);

  final _StaffAttendance _self;
  final $Res Function(_StaffAttendance) _then;

/// Create a copy of StaffAttendance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? accountId = null,Object? displayName = null,Object? businessDate = null,Object? planned = null,Object? checkedInAt = freezed,Object? revision = null,}) {
  return _then(_StaffAttendance(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,planned: null == planned ? _self.planned : planned // ignore: cast_nullable_to_non_nullable
as bool,checkedInAt: freezed == checkedInAt ? _self.checkedInAt : checkedInAt // ignore: cast_nullable_to_non_nullable
as DateTime?,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$AttendancePerson {

 String get accountId; String get displayName;
/// Create a copy of AttendancePerson
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendancePersonCopyWith<AttendancePerson> get copyWith => _$AttendancePersonCopyWithImpl<AttendancePerson>(this as AttendancePerson, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendancePerson&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.displayName, displayName) || other.displayName == displayName));
}


@override
int get hashCode => Object.hash(runtimeType,accountId,displayName);

@override
String toString() {
  return 'AttendancePerson(accountId: $accountId, displayName: $displayName)';
}


}

/// @nodoc
abstract mixin class $AttendancePersonCopyWith<$Res>  {
  factory $AttendancePersonCopyWith(AttendancePerson value, $Res Function(AttendancePerson) _then) = _$AttendancePersonCopyWithImpl;
@useResult
$Res call({
 String accountId, String displayName
});




}
/// @nodoc
class _$AttendancePersonCopyWithImpl<$Res>
    implements $AttendancePersonCopyWith<$Res> {
  _$AttendancePersonCopyWithImpl(this._self, this._then);

  final AttendancePerson _self;
  final $Res Function(AttendancePerson) _then;

/// Create a copy of AttendancePerson
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountId = null,Object? displayName = null,}) {
  return _then(_self.copyWith(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AttendancePerson].
extension AttendancePersonPatterns on AttendancePerson {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendancePerson value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendancePerson() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendancePerson value)  $default,){
final _that = this;
switch (_that) {
case _AttendancePerson():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendancePerson value)?  $default,){
final _that = this;
switch (_that) {
case _AttendancePerson() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accountId,  String displayName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendancePerson() when $default != null:
return $default(_that.accountId,_that.displayName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accountId,  String displayName)  $default,) {final _that = this;
switch (_that) {
case _AttendancePerson():
return $default(_that.accountId,_that.displayName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accountId,  String displayName)?  $default,) {final _that = this;
switch (_that) {
case _AttendancePerson() when $default != null:
return $default(_that.accountId,_that.displayName);case _:
  return null;

}
}

}

/// @nodoc


class _AttendancePerson implements AttendancePerson {
  const _AttendancePerson({required this.accountId, required this.displayName});
  

@override final  String accountId;
@override final  String displayName;

/// Create a copy of AttendancePerson
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendancePersonCopyWith<_AttendancePerson> get copyWith => __$AttendancePersonCopyWithImpl<_AttendancePerson>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendancePerson&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.displayName, displayName) || other.displayName == displayName));
}


@override
int get hashCode => Object.hash(runtimeType,accountId,displayName);

@override
String toString() {
  return 'AttendancePerson(accountId: $accountId, displayName: $displayName)';
}


}

/// @nodoc
abstract mixin class _$AttendancePersonCopyWith<$Res> implements $AttendancePersonCopyWith<$Res> {
  factory _$AttendancePersonCopyWith(_AttendancePerson value, $Res Function(_AttendancePerson) _then) = __$AttendancePersonCopyWithImpl;
@override @useResult
$Res call({
 String accountId, String displayName
});




}
/// @nodoc
class __$AttendancePersonCopyWithImpl<$Res>
    implements _$AttendancePersonCopyWith<$Res> {
  __$AttendancePersonCopyWithImpl(this._self, this._then);

  final _AttendancePerson _self;
  final $Res Function(_AttendancePerson) _then;

/// Create a copy of AttendancePerson
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountId = null,Object? displayName = null,}) {
  return _then(_AttendancePerson(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$AttendanceQuantity {

 String get identity; int get count;
/// Create a copy of AttendanceQuantity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceQuantityCopyWith<AttendanceQuantity> get copyWith => _$AttendanceQuantityCopyWithImpl<AttendanceQuantity>(this as AttendanceQuantity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceQuantity&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode => Object.hash(runtimeType,identity,count);

@override
String toString() {
  return 'AttendanceQuantity(identity: $identity, count: $count)';
}


}

/// @nodoc
abstract mixin class $AttendanceQuantityCopyWith<$Res>  {
  factory $AttendanceQuantityCopyWith(AttendanceQuantity value, $Res Function(AttendanceQuantity) _then) = _$AttendanceQuantityCopyWithImpl;
@useResult
$Res call({
 String identity, int count
});




}
/// @nodoc
class _$AttendanceQuantityCopyWithImpl<$Res>
    implements $AttendanceQuantityCopyWith<$Res> {
  _$AttendanceQuantityCopyWithImpl(this._self, this._then);

  final AttendanceQuantity _self;
  final $Res Function(AttendanceQuantity) _then;

/// Create a copy of AttendanceQuantity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? identity = null,Object? count = null,}) {
  return _then(_self.copyWith(
identity: null == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AttendanceQuantity].
extension AttendanceQuantityPatterns on AttendanceQuantity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendanceQuantity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendanceQuantity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendanceQuantity value)  $default,){
final _that = this;
switch (_that) {
case _AttendanceQuantity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendanceQuantity value)?  $default,){
final _that = this;
switch (_that) {
case _AttendanceQuantity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String identity,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendanceQuantity() when $default != null:
return $default(_that.identity,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String identity,  int count)  $default,) {final _that = this;
switch (_that) {
case _AttendanceQuantity():
return $default(_that.identity,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String identity,  int count)?  $default,) {final _that = this;
switch (_that) {
case _AttendanceQuantity() when $default != null:
return $default(_that.identity,_that.count);case _:
  return null;

}
}

}

/// @nodoc


class _AttendanceQuantity implements AttendanceQuantity {
  const _AttendanceQuantity({required this.identity, required this.count});
  

@override final  String identity;
@override final  int count;

/// Create a copy of AttendanceQuantity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceQuantityCopyWith<_AttendanceQuantity> get copyWith => __$AttendanceQuantityCopyWithImpl<_AttendanceQuantity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendanceQuantity&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode => Object.hash(runtimeType,identity,count);

@override
String toString() {
  return 'AttendanceQuantity(identity: $identity, count: $count)';
}


}

/// @nodoc
abstract mixin class _$AttendanceQuantityCopyWith<$Res> implements $AttendanceQuantityCopyWith<$Res> {
  factory _$AttendanceQuantityCopyWith(_AttendanceQuantity value, $Res Function(_AttendanceQuantity) _then) = __$AttendanceQuantityCopyWithImpl;
@override @useResult
$Res call({
 String identity, int count
});




}
/// @nodoc
class __$AttendanceQuantityCopyWithImpl<$Res>
    implements _$AttendanceQuantityCopyWith<$Res> {
  __$AttendanceQuantityCopyWithImpl(this._self, this._then);

  final _AttendanceQuantity _self;
  final $Res Function(_AttendanceQuantity) _then;

/// Create a copy of AttendanceQuantity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? identity = null,Object? count = null,}) {
  return _then(_AttendanceQuantity(
identity: null == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$AttendanceDailyRecords {

 String get accountId; String get businessDate; List<AttendanceQuantity> get quantities;
/// Create a copy of AttendanceDailyRecords
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceDailyRecordsCopyWith<AttendanceDailyRecords> get copyWith => _$AttendanceDailyRecordsCopyWithImpl<AttendanceDailyRecords>(this as AttendanceDailyRecords, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceDailyRecords&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&const DeepCollectionEquality().equals(other.quantities, quantities));
}


@override
int get hashCode => Object.hash(runtimeType,accountId,businessDate,const DeepCollectionEquality().hash(quantities));

@override
String toString() {
  return 'AttendanceDailyRecords(accountId: $accountId, businessDate: $businessDate, quantities: $quantities)';
}


}

/// @nodoc
abstract mixin class $AttendanceDailyRecordsCopyWith<$Res>  {
  factory $AttendanceDailyRecordsCopyWith(AttendanceDailyRecords value, $Res Function(AttendanceDailyRecords) _then) = _$AttendanceDailyRecordsCopyWithImpl;
@useResult
$Res call({
 String accountId, String businessDate, List<AttendanceQuantity> quantities
});




}
/// @nodoc
class _$AttendanceDailyRecordsCopyWithImpl<$Res>
    implements $AttendanceDailyRecordsCopyWith<$Res> {
  _$AttendanceDailyRecordsCopyWithImpl(this._self, this._then);

  final AttendanceDailyRecords _self;
  final $Res Function(AttendanceDailyRecords) _then;

/// Create a copy of AttendanceDailyRecords
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountId = null,Object? businessDate = null,Object? quantities = null,}) {
  return _then(_self.copyWith(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,quantities: null == quantities ? _self.quantities : quantities // ignore: cast_nullable_to_non_nullable
as List<AttendanceQuantity>,
  ));
}

}


/// Adds pattern-matching-related methods to [AttendanceDailyRecords].
extension AttendanceDailyRecordsPatterns on AttendanceDailyRecords {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendanceDailyRecords value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendanceDailyRecords() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendanceDailyRecords value)  $default,){
final _that = this;
switch (_that) {
case _AttendanceDailyRecords():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendanceDailyRecords value)?  $default,){
final _that = this;
switch (_that) {
case _AttendanceDailyRecords() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accountId,  String businessDate,  List<AttendanceQuantity> quantities)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendanceDailyRecords() when $default != null:
return $default(_that.accountId,_that.businessDate,_that.quantities);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accountId,  String businessDate,  List<AttendanceQuantity> quantities)  $default,) {final _that = this;
switch (_that) {
case _AttendanceDailyRecords():
return $default(_that.accountId,_that.businessDate,_that.quantities);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accountId,  String businessDate,  List<AttendanceQuantity> quantities)?  $default,) {final _that = this;
switch (_that) {
case _AttendanceDailyRecords() when $default != null:
return $default(_that.accountId,_that.businessDate,_that.quantities);case _:
  return null;

}
}

}

/// @nodoc


class _AttendanceDailyRecords implements AttendanceDailyRecords {
  const _AttendanceDailyRecords({required this.accountId, required this.businessDate, required final  List<AttendanceQuantity> quantities}): _quantities = quantities;
  

@override final  String accountId;
@override final  String businessDate;
 final  List<AttendanceQuantity> _quantities;
@override List<AttendanceQuantity> get quantities {
  if (_quantities is EqualUnmodifiableListView) return _quantities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_quantities);
}


/// Create a copy of AttendanceDailyRecords
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceDailyRecordsCopyWith<_AttendanceDailyRecords> get copyWith => __$AttendanceDailyRecordsCopyWithImpl<_AttendanceDailyRecords>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendanceDailyRecords&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&const DeepCollectionEquality().equals(other._quantities, _quantities));
}


@override
int get hashCode => Object.hash(runtimeType,accountId,businessDate,const DeepCollectionEquality().hash(_quantities));

@override
String toString() {
  return 'AttendanceDailyRecords(accountId: $accountId, businessDate: $businessDate, quantities: $quantities)';
}


}

/// @nodoc
abstract mixin class _$AttendanceDailyRecordsCopyWith<$Res> implements $AttendanceDailyRecordsCopyWith<$Res> {
  factory _$AttendanceDailyRecordsCopyWith(_AttendanceDailyRecords value, $Res Function(_AttendanceDailyRecords) _then) = __$AttendanceDailyRecordsCopyWithImpl;
@override @useResult
$Res call({
 String accountId, String businessDate, List<AttendanceQuantity> quantities
});




}
/// @nodoc
class __$AttendanceDailyRecordsCopyWithImpl<$Res>
    implements _$AttendanceDailyRecordsCopyWith<$Res> {
  __$AttendanceDailyRecordsCopyWithImpl(this._self, this._then);

  final _AttendanceDailyRecords _self;
  final $Res Function(_AttendanceDailyRecords) _then;

/// Create a copy of AttendanceDailyRecords
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountId = null,Object? businessDate = null,Object? quantities = null,}) {
  return _then(_AttendanceDailyRecords(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,quantities: null == quantities ? _self._quantities : quantities // ignore: cast_nullable_to_non_nullable
as List<AttendanceQuantity>,
  ));
}


}

/// @nodoc
mixin _$AttendanceMonth {

 int get year; int get month;
/// Create a copy of AttendanceMonth
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceMonthCopyWith<AttendanceMonth> get copyWith => _$AttendanceMonthCopyWithImpl<AttendanceMonth>(this as AttendanceMonth, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceMonth&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month));
}


@override
int get hashCode => Object.hash(runtimeType,year,month);

@override
String toString() {
  return 'AttendanceMonth(year: $year, month: $month)';
}


}

/// @nodoc
abstract mixin class $AttendanceMonthCopyWith<$Res>  {
  factory $AttendanceMonthCopyWith(AttendanceMonth value, $Res Function(AttendanceMonth) _then) = _$AttendanceMonthCopyWithImpl;
@useResult
$Res call({
 int year, int month
});




}
/// @nodoc
class _$AttendanceMonthCopyWithImpl<$Res>
    implements $AttendanceMonthCopyWith<$Res> {
  _$AttendanceMonthCopyWithImpl(this._self, this._then);

  final AttendanceMonth _self;
  final $Res Function(AttendanceMonth) _then;

/// Create a copy of AttendanceMonth
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? month = null,}) {
  return _then(_self.copyWith(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AttendanceMonth].
extension AttendanceMonthPatterns on AttendanceMonth {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendanceMonth value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendanceMonth() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendanceMonth value)  $default,){
final _that = this;
switch (_that) {
case _AttendanceMonth():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendanceMonth value)?  $default,){
final _that = this;
switch (_that) {
case _AttendanceMonth() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  int month)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendanceMonth() when $default != null:
return $default(_that.year,_that.month);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  int month)  $default,) {final _that = this;
switch (_that) {
case _AttendanceMonth():
return $default(_that.year,_that.month);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  int month)?  $default,) {final _that = this;
switch (_that) {
case _AttendanceMonth() when $default != null:
return $default(_that.year,_that.month);case _:
  return null;

}
}

}

/// @nodoc


class _AttendanceMonth extends AttendanceMonth {
  const _AttendanceMonth({required this.year, required this.month}): super._();
  

@override final  int year;
@override final  int month;

/// Create a copy of AttendanceMonth
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceMonthCopyWith<_AttendanceMonth> get copyWith => __$AttendanceMonthCopyWithImpl<_AttendanceMonth>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendanceMonth&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month));
}


@override
int get hashCode => Object.hash(runtimeType,year,month);

@override
String toString() {
  return 'AttendanceMonth(year: $year, month: $month)';
}


}

/// @nodoc
abstract mixin class _$AttendanceMonthCopyWith<$Res> implements $AttendanceMonthCopyWith<$Res> {
  factory _$AttendanceMonthCopyWith(_AttendanceMonth value, $Res Function(_AttendanceMonth) _then) = __$AttendanceMonthCopyWithImpl;
@override @useResult
$Res call({
 int year, int month
});




}
/// @nodoc
class __$AttendanceMonthCopyWithImpl<$Res>
    implements _$AttendanceMonthCopyWith<$Res> {
  __$AttendanceMonthCopyWithImpl(this._self, this._then);

  final _AttendanceMonth _self;
  final $Res Function(_AttendanceMonth) _then;

/// Create a copy of AttendanceMonth
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? month = null,}) {
  return _then(_AttendanceMonth(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
