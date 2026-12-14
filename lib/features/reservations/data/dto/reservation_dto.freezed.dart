// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reservation_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SlotDto {

 int get loadId; String get planeNo; String get startAt; String get endAt; int get capacity; int get cameraCapacity; int get status; int get pricingDayType; int get revision; int get bookedPeople; int get bookedCamera; String? get baseId; String? get aircraftId; String? get baseName; String? get aircraftName;
/// Create a copy of SlotDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SlotDtoCopyWith<SlotDto> get copyWith => _$SlotDtoCopyWithImpl<SlotDto>(this as SlotDto, _$identity);

  /// Serializes this SlotDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SlotDto&&(identical(other.loadId, loadId) || other.loadId == loadId)&&(identical(other.planeNo, planeNo) || other.planeNo == planeNo)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.cameraCapacity, cameraCapacity) || other.cameraCapacity == cameraCapacity)&&(identical(other.status, status) || other.status == status)&&(identical(other.pricingDayType, pricingDayType) || other.pricingDayType == pricingDayType)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.bookedPeople, bookedPeople) || other.bookedPeople == bookedPeople)&&(identical(other.bookedCamera, bookedCamera) || other.bookedCamera == bookedCamera)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.aircraftId, aircraftId) || other.aircraftId == aircraftId)&&(identical(other.baseName, baseName) || other.baseName == baseName)&&(identical(other.aircraftName, aircraftName) || other.aircraftName == aircraftName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,loadId,planeNo,startAt,endAt,capacity,cameraCapacity,status,pricingDayType,revision,bookedPeople,bookedCamera,baseId,aircraftId,baseName,aircraftName);

@override
String toString() {
  return 'SlotDto(loadId: $loadId, planeNo: $planeNo, startAt: $startAt, endAt: $endAt, capacity: $capacity, cameraCapacity: $cameraCapacity, status: $status, pricingDayType: $pricingDayType, revision: $revision, bookedPeople: $bookedPeople, bookedCamera: $bookedCamera, baseId: $baseId, aircraftId: $aircraftId, baseName: $baseName, aircraftName: $aircraftName)';
}


}

/// @nodoc
abstract mixin class $SlotDtoCopyWith<$Res>  {
  factory $SlotDtoCopyWith(SlotDto value, $Res Function(SlotDto) _then) = _$SlotDtoCopyWithImpl;
@useResult
$Res call({
 int loadId, String planeNo, String startAt, String endAt, int capacity, int cameraCapacity, int status, int pricingDayType, int revision, int bookedPeople, int bookedCamera, String? baseId, String? aircraftId, String? baseName, String? aircraftName
});




}
/// @nodoc
class _$SlotDtoCopyWithImpl<$Res>
    implements $SlotDtoCopyWith<$Res> {
  _$SlotDtoCopyWithImpl(this._self, this._then);

  final SlotDto _self;
  final $Res Function(SlotDto) _then;

/// Create a copy of SlotDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadId = null,Object? planeNo = null,Object? startAt = null,Object? endAt = null,Object? capacity = null,Object? cameraCapacity = null,Object? status = null,Object? pricingDayType = null,Object? revision = null,Object? bookedPeople = null,Object? bookedCamera = null,Object? baseId = freezed,Object? aircraftId = freezed,Object? baseName = freezed,Object? aircraftName = freezed,}) {
  return _then(_self.copyWith(
loadId: null == loadId ? _self.loadId : loadId // ignore: cast_nullable_to_non_nullable
as int,planeNo: null == planeNo ? _self.planeNo : planeNo // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as String,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as String,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,cameraCapacity: null == cameraCapacity ? _self.cameraCapacity : cameraCapacity // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int,pricingDayType: null == pricingDayType ? _self.pricingDayType : pricingDayType // ignore: cast_nullable_to_non_nullable
as int,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,bookedPeople: null == bookedPeople ? _self.bookedPeople : bookedPeople // ignore: cast_nullable_to_non_nullable
as int,bookedCamera: null == bookedCamera ? _self.bookedCamera : bookedCamera // ignore: cast_nullable_to_non_nullable
as int,baseId: freezed == baseId ? _self.baseId : baseId // ignore: cast_nullable_to_non_nullable
as String?,aircraftId: freezed == aircraftId ? _self.aircraftId : aircraftId // ignore: cast_nullable_to_non_nullable
as String?,baseName: freezed == baseName ? _self.baseName : baseName // ignore: cast_nullable_to_non_nullable
as String?,aircraftName: freezed == aircraftName ? _self.aircraftName : aircraftName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SlotDto].
extension SlotDtoPatterns on SlotDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SlotDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SlotDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SlotDto value)  $default,){
final _that = this;
switch (_that) {
case _SlotDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SlotDto value)?  $default,){
final _that = this;
switch (_that) {
case _SlotDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int loadId,  String planeNo,  String startAt,  String endAt,  int capacity,  int cameraCapacity,  int status,  int pricingDayType,  int revision,  int bookedPeople,  int bookedCamera,  String? baseId,  String? aircraftId,  String? baseName,  String? aircraftName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SlotDto() when $default != null:
return $default(_that.loadId,_that.planeNo,_that.startAt,_that.endAt,_that.capacity,_that.cameraCapacity,_that.status,_that.pricingDayType,_that.revision,_that.bookedPeople,_that.bookedCamera,_that.baseId,_that.aircraftId,_that.baseName,_that.aircraftName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int loadId,  String planeNo,  String startAt,  String endAt,  int capacity,  int cameraCapacity,  int status,  int pricingDayType,  int revision,  int bookedPeople,  int bookedCamera,  String? baseId,  String? aircraftId,  String? baseName,  String? aircraftName)  $default,) {final _that = this;
switch (_that) {
case _SlotDto():
return $default(_that.loadId,_that.planeNo,_that.startAt,_that.endAt,_that.capacity,_that.cameraCapacity,_that.status,_that.pricingDayType,_that.revision,_that.bookedPeople,_that.bookedCamera,_that.baseId,_that.aircraftId,_that.baseName,_that.aircraftName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int loadId,  String planeNo,  String startAt,  String endAt,  int capacity,  int cameraCapacity,  int status,  int pricingDayType,  int revision,  int bookedPeople,  int bookedCamera,  String? baseId,  String? aircraftId,  String? baseName,  String? aircraftName)?  $default,) {final _that = this;
switch (_that) {
case _SlotDto() when $default != null:
return $default(_that.loadId,_that.planeNo,_that.startAt,_that.endAt,_that.capacity,_that.cameraCapacity,_that.status,_that.pricingDayType,_that.revision,_that.bookedPeople,_that.bookedCamera,_that.baseId,_that.aircraftId,_that.baseName,_that.aircraftName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SlotDto extends SlotDto {
  const _SlotDto({required this.loadId, this.planeNo = "", required this.startAt, required this.endAt, this.capacity = 0, this.cameraCapacity = 0, this.status = 1, this.pricingDayType = 1, required this.revision, this.bookedPeople = 0, this.bookedCamera = 0, this.baseId, this.aircraftId, this.baseName, this.aircraftName}): super._();
  factory _SlotDto.fromJson(Map<String, dynamic> json) => _$SlotDtoFromJson(json);

@override final  int loadId;
@override@JsonKey() final  String planeNo;
@override final  String startAt;
@override final  String endAt;
@override@JsonKey() final  int capacity;
@override@JsonKey() final  int cameraCapacity;
@override@JsonKey() final  int status;
@override@JsonKey() final  int pricingDayType;
@override final  int revision;
@override@JsonKey() final  int bookedPeople;
@override@JsonKey() final  int bookedCamera;
@override final  String? baseId;
@override final  String? aircraftId;
@override final  String? baseName;
@override final  String? aircraftName;

/// Create a copy of SlotDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SlotDtoCopyWith<_SlotDto> get copyWith => __$SlotDtoCopyWithImpl<_SlotDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SlotDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SlotDto&&(identical(other.loadId, loadId) || other.loadId == loadId)&&(identical(other.planeNo, planeNo) || other.planeNo == planeNo)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.cameraCapacity, cameraCapacity) || other.cameraCapacity == cameraCapacity)&&(identical(other.status, status) || other.status == status)&&(identical(other.pricingDayType, pricingDayType) || other.pricingDayType == pricingDayType)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.bookedPeople, bookedPeople) || other.bookedPeople == bookedPeople)&&(identical(other.bookedCamera, bookedCamera) || other.bookedCamera == bookedCamera)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.aircraftId, aircraftId) || other.aircraftId == aircraftId)&&(identical(other.baseName, baseName) || other.baseName == baseName)&&(identical(other.aircraftName, aircraftName) || other.aircraftName == aircraftName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,loadId,planeNo,startAt,endAt,capacity,cameraCapacity,status,pricingDayType,revision,bookedPeople,bookedCamera,baseId,aircraftId,baseName,aircraftName);

@override
String toString() {
  return 'SlotDto(loadId: $loadId, planeNo: $planeNo, startAt: $startAt, endAt: $endAt, capacity: $capacity, cameraCapacity: $cameraCapacity, status: $status, pricingDayType: $pricingDayType, revision: $revision, bookedPeople: $bookedPeople, bookedCamera: $bookedCamera, baseId: $baseId, aircraftId: $aircraftId, baseName: $baseName, aircraftName: $aircraftName)';
}


}

/// @nodoc
abstract mixin class _$SlotDtoCopyWith<$Res> implements $SlotDtoCopyWith<$Res> {
  factory _$SlotDtoCopyWith(_SlotDto value, $Res Function(_SlotDto) _then) = __$SlotDtoCopyWithImpl;
@override @useResult
$Res call({
 int loadId, String planeNo, String startAt, String endAt, int capacity, int cameraCapacity, int status, int pricingDayType, int revision, int bookedPeople, int bookedCamera, String? baseId, String? aircraftId, String? baseName, String? aircraftName
});




}
/// @nodoc
class __$SlotDtoCopyWithImpl<$Res>
    implements _$SlotDtoCopyWith<$Res> {
  __$SlotDtoCopyWithImpl(this._self, this._then);

  final _SlotDto _self;
  final $Res Function(_SlotDto) _then;

/// Create a copy of SlotDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadId = null,Object? planeNo = null,Object? startAt = null,Object? endAt = null,Object? capacity = null,Object? cameraCapacity = null,Object? status = null,Object? pricingDayType = null,Object? revision = null,Object? bookedPeople = null,Object? bookedCamera = null,Object? baseId = freezed,Object? aircraftId = freezed,Object? baseName = freezed,Object? aircraftName = freezed,}) {
  return _then(_SlotDto(
loadId: null == loadId ? _self.loadId : loadId // ignore: cast_nullable_to_non_nullable
as int,planeNo: null == planeNo ? _self.planeNo : planeNo // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as String,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as String,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,cameraCapacity: null == cameraCapacity ? _self.cameraCapacity : cameraCapacity // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int,pricingDayType: null == pricingDayType ? _self.pricingDayType : pricingDayType // ignore: cast_nullable_to_non_nullable
as int,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,bookedPeople: null == bookedPeople ? _self.bookedPeople : bookedPeople // ignore: cast_nullable_to_non_nullable
as int,bookedCamera: null == bookedCamera ? _self.bookedCamera : bookedCamera // ignore: cast_nullable_to_non_nullable
as int,baseId: freezed == baseId ? _self.baseId : baseId // ignore: cast_nullable_to_non_nullable
as String?,aircraftId: freezed == aircraftId ? _self.aircraftId : aircraftId // ignore: cast_nullable_to_non_nullable
as String?,baseName: freezed == baseName ? _self.baseName : baseName // ignore: cast_nullable_to_non_nullable
as String?,aircraftName: freezed == aircraftName ? _self.aircraftName : aircraftName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SlotFormDto {

 String get requestId; String get planeNo; String get startAt; String get endAt; int get capacity; int get cameraCapacity; int get status; int get pricingDayType; int get revision; String? get baseId; String? get aircraftId;
/// Create a copy of SlotFormDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SlotFormDtoCopyWith<SlotFormDto> get copyWith => _$SlotFormDtoCopyWithImpl<SlotFormDto>(this as SlotFormDto, _$identity);

  /// Serializes this SlotFormDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SlotFormDto&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.planeNo, planeNo) || other.planeNo == planeNo)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.cameraCapacity, cameraCapacity) || other.cameraCapacity == cameraCapacity)&&(identical(other.status, status) || other.status == status)&&(identical(other.pricingDayType, pricingDayType) || other.pricingDayType == pricingDayType)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.aircraftId, aircraftId) || other.aircraftId == aircraftId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,planeNo,startAt,endAt,capacity,cameraCapacity,status,pricingDayType,revision,baseId,aircraftId);

@override
String toString() {
  return 'SlotFormDto(requestId: $requestId, planeNo: $planeNo, startAt: $startAt, endAt: $endAt, capacity: $capacity, cameraCapacity: $cameraCapacity, status: $status, pricingDayType: $pricingDayType, revision: $revision, baseId: $baseId, aircraftId: $aircraftId)';
}


}

/// @nodoc
abstract mixin class $SlotFormDtoCopyWith<$Res>  {
  factory $SlotFormDtoCopyWith(SlotFormDto value, $Res Function(SlotFormDto) _then) = _$SlotFormDtoCopyWithImpl;
@useResult
$Res call({
 String requestId, String planeNo, String startAt, String endAt, int capacity, int cameraCapacity, int status, int pricingDayType, int revision, String? baseId, String? aircraftId
});




}
/// @nodoc
class _$SlotFormDtoCopyWithImpl<$Res>
    implements $SlotFormDtoCopyWith<$Res> {
  _$SlotFormDtoCopyWithImpl(this._self, this._then);

  final SlotFormDto _self;
  final $Res Function(SlotFormDto) _then;

/// Create a copy of SlotFormDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requestId = null,Object? planeNo = null,Object? startAt = null,Object? endAt = null,Object? capacity = null,Object? cameraCapacity = null,Object? status = null,Object? pricingDayType = null,Object? revision = null,Object? baseId = freezed,Object? aircraftId = freezed,}) {
  return _then(_self.copyWith(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,planeNo: null == planeNo ? _self.planeNo : planeNo // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as String,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as String,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,cameraCapacity: null == cameraCapacity ? _self.cameraCapacity : cameraCapacity // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int,pricingDayType: null == pricingDayType ? _self.pricingDayType : pricingDayType // ignore: cast_nullable_to_non_nullable
as int,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,baseId: freezed == baseId ? _self.baseId : baseId // ignore: cast_nullable_to_non_nullable
as String?,aircraftId: freezed == aircraftId ? _self.aircraftId : aircraftId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SlotFormDto].
extension SlotFormDtoPatterns on SlotFormDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SlotFormDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SlotFormDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SlotFormDto value)  $default,){
final _that = this;
switch (_that) {
case _SlotFormDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SlotFormDto value)?  $default,){
final _that = this;
switch (_that) {
case _SlotFormDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String requestId,  String planeNo,  String startAt,  String endAt,  int capacity,  int cameraCapacity,  int status,  int pricingDayType,  int revision,  String? baseId,  String? aircraftId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SlotFormDto() when $default != null:
return $default(_that.requestId,_that.planeNo,_that.startAt,_that.endAt,_that.capacity,_that.cameraCapacity,_that.status,_that.pricingDayType,_that.revision,_that.baseId,_that.aircraftId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String requestId,  String planeNo,  String startAt,  String endAt,  int capacity,  int cameraCapacity,  int status,  int pricingDayType,  int revision,  String? baseId,  String? aircraftId)  $default,) {final _that = this;
switch (_that) {
case _SlotFormDto():
return $default(_that.requestId,_that.planeNo,_that.startAt,_that.endAt,_that.capacity,_that.cameraCapacity,_that.status,_that.pricingDayType,_that.revision,_that.baseId,_that.aircraftId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String requestId,  String planeNo,  String startAt,  String endAt,  int capacity,  int cameraCapacity,  int status,  int pricingDayType,  int revision,  String? baseId,  String? aircraftId)?  $default,) {final _that = this;
switch (_that) {
case _SlotFormDto() when $default != null:
return $default(_that.requestId,_that.planeNo,_that.startAt,_that.endAt,_that.capacity,_that.cameraCapacity,_that.status,_that.pricingDayType,_that.revision,_that.baseId,_that.aircraftId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SlotFormDto implements SlotFormDto {
  const _SlotFormDto({required this.requestId, required this.planeNo, required this.startAt, required this.endAt, required this.capacity, required this.cameraCapacity, required this.status, required this.pricingDayType, required this.revision, this.baseId, this.aircraftId});
  factory _SlotFormDto.fromJson(Map<String, dynamic> json) => _$SlotFormDtoFromJson(json);

@override final  String requestId;
@override final  String planeNo;
@override final  String startAt;
@override final  String endAt;
@override final  int capacity;
@override final  int cameraCapacity;
@override final  int status;
@override final  int pricingDayType;
@override final  int revision;
@override final  String? baseId;
@override final  String? aircraftId;

/// Create a copy of SlotFormDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SlotFormDtoCopyWith<_SlotFormDto> get copyWith => __$SlotFormDtoCopyWithImpl<_SlotFormDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SlotFormDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SlotFormDto&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.planeNo, planeNo) || other.planeNo == planeNo)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.cameraCapacity, cameraCapacity) || other.cameraCapacity == cameraCapacity)&&(identical(other.status, status) || other.status == status)&&(identical(other.pricingDayType, pricingDayType) || other.pricingDayType == pricingDayType)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.aircraftId, aircraftId) || other.aircraftId == aircraftId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,planeNo,startAt,endAt,capacity,cameraCapacity,status,pricingDayType,revision,baseId,aircraftId);

@override
String toString() {
  return 'SlotFormDto(requestId: $requestId, planeNo: $planeNo, startAt: $startAt, endAt: $endAt, capacity: $capacity, cameraCapacity: $cameraCapacity, status: $status, pricingDayType: $pricingDayType, revision: $revision, baseId: $baseId, aircraftId: $aircraftId)';
}


}

/// @nodoc
abstract mixin class _$SlotFormDtoCopyWith<$Res> implements $SlotFormDtoCopyWith<$Res> {
  factory _$SlotFormDtoCopyWith(_SlotFormDto value, $Res Function(_SlotFormDto) _then) = __$SlotFormDtoCopyWithImpl;
@override @useResult
$Res call({
 String requestId, String planeNo, String startAt, String endAt, int capacity, int cameraCapacity, int status, int pricingDayType, int revision, String? baseId, String? aircraftId
});




}
/// @nodoc
class __$SlotFormDtoCopyWithImpl<$Res>
    implements _$SlotFormDtoCopyWith<$Res> {
  __$SlotFormDtoCopyWithImpl(this._self, this._then);

  final _SlotFormDto _self;
  final $Res Function(_SlotFormDto) _then;

/// Create a copy of SlotFormDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requestId = null,Object? planeNo = null,Object? startAt = null,Object? endAt = null,Object? capacity = null,Object? cameraCapacity = null,Object? status = null,Object? pricingDayType = null,Object? revision = null,Object? baseId = freezed,Object? aircraftId = freezed,}) {
  return _then(_SlotFormDto(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,planeNo: null == planeNo ? _self.planeNo : planeNo // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as String,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as String,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,cameraCapacity: null == cameraCapacity ? _self.cameraCapacity : cameraCapacity // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int,pricingDayType: null == pricingDayType ? _self.pricingDayType : pricingDayType // ignore: cast_nullable_to_non_nullable
as int,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,baseId: freezed == baseId ? _self.baseId : baseId // ignore: cast_nullable_to_non_nullable
as String?,aircraftId: freezed == aircraftId ? _self.aircraftId : aircraftId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SlotDeleteDto {

 String get requestId; int get revision; String get previewToken; bool get physical; int? get deletionFlag;
/// Create a copy of SlotDeleteDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SlotDeleteDtoCopyWith<SlotDeleteDto> get copyWith => _$SlotDeleteDtoCopyWithImpl<SlotDeleteDto>(this as SlotDeleteDto, _$identity);

  /// Serializes this SlotDeleteDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SlotDeleteDto&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.previewToken, previewToken) || other.previewToken == previewToken)&&(identical(other.physical, physical) || other.physical == physical)&&(identical(other.deletionFlag, deletionFlag) || other.deletionFlag == deletionFlag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,revision,previewToken,physical,deletionFlag);

@override
String toString() {
  return 'SlotDeleteDto(requestId: $requestId, revision: $revision, previewToken: $previewToken, physical: $physical, deletionFlag: $deletionFlag)';
}


}

/// @nodoc
abstract mixin class $SlotDeleteDtoCopyWith<$Res>  {
  factory $SlotDeleteDtoCopyWith(SlotDeleteDto value, $Res Function(SlotDeleteDto) _then) = _$SlotDeleteDtoCopyWithImpl;
@useResult
$Res call({
 String requestId, int revision, String previewToken, bool physical, int? deletionFlag
});




}
/// @nodoc
class _$SlotDeleteDtoCopyWithImpl<$Res>
    implements $SlotDeleteDtoCopyWith<$Res> {
  _$SlotDeleteDtoCopyWithImpl(this._self, this._then);

  final SlotDeleteDto _self;
  final $Res Function(SlotDeleteDto) _then;

/// Create a copy of SlotDeleteDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requestId = null,Object? revision = null,Object? previewToken = null,Object? physical = null,Object? deletionFlag = freezed,}) {
  return _then(_self.copyWith(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,previewToken: null == previewToken ? _self.previewToken : previewToken // ignore: cast_nullable_to_non_nullable
as String,physical: null == physical ? _self.physical : physical // ignore: cast_nullable_to_non_nullable
as bool,deletionFlag: freezed == deletionFlag ? _self.deletionFlag : deletionFlag // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [SlotDeleteDto].
extension SlotDeleteDtoPatterns on SlotDeleteDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SlotDeleteDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SlotDeleteDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SlotDeleteDto value)  $default,){
final _that = this;
switch (_that) {
case _SlotDeleteDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SlotDeleteDto value)?  $default,){
final _that = this;
switch (_that) {
case _SlotDeleteDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String requestId,  int revision,  String previewToken,  bool physical,  int? deletionFlag)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SlotDeleteDto() when $default != null:
return $default(_that.requestId,_that.revision,_that.previewToken,_that.physical,_that.deletionFlag);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String requestId,  int revision,  String previewToken,  bool physical,  int? deletionFlag)  $default,) {final _that = this;
switch (_that) {
case _SlotDeleteDto():
return $default(_that.requestId,_that.revision,_that.previewToken,_that.physical,_that.deletionFlag);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String requestId,  int revision,  String previewToken,  bool physical,  int? deletionFlag)?  $default,) {final _that = this;
switch (_that) {
case _SlotDeleteDto() when $default != null:
return $default(_that.requestId,_that.revision,_that.previewToken,_that.physical,_that.deletionFlag);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SlotDeleteDto implements SlotDeleteDto {
  const _SlotDeleteDto({required this.requestId, required this.revision, required this.previewToken, required this.physical, this.deletionFlag});
  factory _SlotDeleteDto.fromJson(Map<String, dynamic> json) => _$SlotDeleteDtoFromJson(json);

@override final  String requestId;
@override final  int revision;
@override final  String previewToken;
@override final  bool physical;
@override final  int? deletionFlag;

/// Create a copy of SlotDeleteDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SlotDeleteDtoCopyWith<_SlotDeleteDto> get copyWith => __$SlotDeleteDtoCopyWithImpl<_SlotDeleteDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SlotDeleteDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SlotDeleteDto&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.previewToken, previewToken) || other.previewToken == previewToken)&&(identical(other.physical, physical) || other.physical == physical)&&(identical(other.deletionFlag, deletionFlag) || other.deletionFlag == deletionFlag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,revision,previewToken,physical,deletionFlag);

@override
String toString() {
  return 'SlotDeleteDto(requestId: $requestId, revision: $revision, previewToken: $previewToken, physical: $physical, deletionFlag: $deletionFlag)';
}


}

/// @nodoc
abstract mixin class _$SlotDeleteDtoCopyWith<$Res> implements $SlotDeleteDtoCopyWith<$Res> {
  factory _$SlotDeleteDtoCopyWith(_SlotDeleteDto value, $Res Function(_SlotDeleteDto) _then) = __$SlotDeleteDtoCopyWithImpl;
@override @useResult
$Res call({
 String requestId, int revision, String previewToken, bool physical, int? deletionFlag
});




}
/// @nodoc
class __$SlotDeleteDtoCopyWithImpl<$Res>
    implements _$SlotDeleteDtoCopyWith<$Res> {
  __$SlotDeleteDtoCopyWithImpl(this._self, this._then);

  final _SlotDeleteDto _self;
  final $Res Function(_SlotDeleteDto) _then;

/// Create a copy of SlotDeleteDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requestId = null,Object? revision = null,Object? previewToken = null,Object? physical = null,Object? deletionFlag = freezed,}) {
  return _then(_SlotDeleteDto(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,previewToken: null == previewToken ? _self.previewToken : previewToken // ignore: cast_nullable_to_non_nullable
as String,physical: null == physical ? _self.physical : physical // ignore: cast_nullable_to_non_nullable
as bool,deletionFlag: freezed == deletionFlag ? _self.deletionFlag : deletionFlag // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$BookingSummaryDto {

 String get bookingId; int get loadId; String get planeNo; String get customerName; String? get birthday; String? get email; String? get phone; double? get weight; int get bookingStatus; int get changeCount; int get cameraCount; String get groupId; String? get groupName; String get section; int get revision; String get startAt; String get endAt;
/// Create a copy of BookingSummaryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingSummaryDtoCopyWith<BookingSummaryDto> get copyWith => _$BookingSummaryDtoCopyWithImpl<BookingSummaryDto>(this as BookingSummaryDto, _$identity);

  /// Serializes this BookingSummaryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingSummaryDto&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.loadId, loadId) || other.loadId == loadId)&&(identical(other.planeNo, planeNo) || other.planeNo == planeNo)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.birthday, birthday) || other.birthday == birthday)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.bookingStatus, bookingStatus) || other.bookingStatus == bookingStatus)&&(identical(other.changeCount, changeCount) || other.changeCount == changeCount)&&(identical(other.cameraCount, cameraCount) || other.cameraCount == cameraCount)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.section, section) || other.section == section)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bookingId,loadId,planeNo,customerName,birthday,email,phone,weight,bookingStatus,changeCount,cameraCount,groupId,groupName,section,revision,startAt,endAt);

@override
String toString() {
  return 'BookingSummaryDto(bookingId: $bookingId, loadId: $loadId, planeNo: $planeNo, customerName: $customerName, birthday: $birthday, email: $email, phone: $phone, weight: $weight, bookingStatus: $bookingStatus, changeCount: $changeCount, cameraCount: $cameraCount, groupId: $groupId, groupName: $groupName, section: $section, revision: $revision, startAt: $startAt, endAt: $endAt)';
}


}

/// @nodoc
abstract mixin class $BookingSummaryDtoCopyWith<$Res>  {
  factory $BookingSummaryDtoCopyWith(BookingSummaryDto value, $Res Function(BookingSummaryDto) _then) = _$BookingSummaryDtoCopyWithImpl;
@useResult
$Res call({
 String bookingId, int loadId, String planeNo, String customerName, String? birthday, String? email, String? phone, double? weight, int bookingStatus, int changeCount, int cameraCount, String groupId, String? groupName, String section, int revision, String startAt, String endAt
});




}
/// @nodoc
class _$BookingSummaryDtoCopyWithImpl<$Res>
    implements $BookingSummaryDtoCopyWith<$Res> {
  _$BookingSummaryDtoCopyWithImpl(this._self, this._then);

  final BookingSummaryDto _self;
  final $Res Function(BookingSummaryDto) _then;

/// Create a copy of BookingSummaryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookingId = null,Object? loadId = null,Object? planeNo = null,Object? customerName = null,Object? birthday = freezed,Object? email = freezed,Object? phone = freezed,Object? weight = freezed,Object? bookingStatus = null,Object? changeCount = null,Object? cameraCount = null,Object? groupId = null,Object? groupName = freezed,Object? section = null,Object? revision = null,Object? startAt = null,Object? endAt = null,}) {
  return _then(_self.copyWith(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,loadId: null == loadId ? _self.loadId : loadId // ignore: cast_nullable_to_non_nullable
as int,planeNo: null == planeNo ? _self.planeNo : planeNo // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,birthday: freezed == birthday ? _self.birthday : birthday // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,bookingStatus: null == bookingStatus ? _self.bookingStatus : bookingStatus // ignore: cast_nullable_to_non_nullable
as int,changeCount: null == changeCount ? _self.changeCount : changeCount // ignore: cast_nullable_to_non_nullable
as int,cameraCount: null == cameraCount ? _self.cameraCount : cameraCount // ignore: cast_nullable_to_non_nullable
as int,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,groupName: freezed == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String?,section: null == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as String,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingSummaryDto].
extension BookingSummaryDtoPatterns on BookingSummaryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingSummaryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingSummaryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingSummaryDto value)  $default,){
final _that = this;
switch (_that) {
case _BookingSummaryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingSummaryDto value)?  $default,){
final _that = this;
switch (_that) {
case _BookingSummaryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String bookingId,  int loadId,  String planeNo,  String customerName,  String? birthday,  String? email,  String? phone,  double? weight,  int bookingStatus,  int changeCount,  int cameraCount,  String groupId,  String? groupName,  String section,  int revision,  String startAt,  String endAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingSummaryDto() when $default != null:
return $default(_that.bookingId,_that.loadId,_that.planeNo,_that.customerName,_that.birthday,_that.email,_that.phone,_that.weight,_that.bookingStatus,_that.changeCount,_that.cameraCount,_that.groupId,_that.groupName,_that.section,_that.revision,_that.startAt,_that.endAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String bookingId,  int loadId,  String planeNo,  String customerName,  String? birthday,  String? email,  String? phone,  double? weight,  int bookingStatus,  int changeCount,  int cameraCount,  String groupId,  String? groupName,  String section,  int revision,  String startAt,  String endAt)  $default,) {final _that = this;
switch (_that) {
case _BookingSummaryDto():
return $default(_that.bookingId,_that.loadId,_that.planeNo,_that.customerName,_that.birthday,_that.email,_that.phone,_that.weight,_that.bookingStatus,_that.changeCount,_that.cameraCount,_that.groupId,_that.groupName,_that.section,_that.revision,_that.startAt,_that.endAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String bookingId,  int loadId,  String planeNo,  String customerName,  String? birthday,  String? email,  String? phone,  double? weight,  int bookingStatus,  int changeCount,  int cameraCount,  String groupId,  String? groupName,  String section,  int revision,  String startAt,  String endAt)?  $default,) {final _that = this;
switch (_that) {
case _BookingSummaryDto() when $default != null:
return $default(_that.bookingId,_that.loadId,_that.planeNo,_that.customerName,_that.birthday,_that.email,_that.phone,_that.weight,_that.bookingStatus,_that.changeCount,_that.cameraCount,_that.groupId,_that.groupName,_that.section,_that.revision,_that.startAt,_that.endAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookingSummaryDto extends BookingSummaryDto {
  const _BookingSummaryDto({required this.bookingId, this.loadId = 0, this.planeNo = "", this.customerName = "", this.birthday, this.email, this.phone, this.weight, this.bookingStatus = 0, this.changeCount = 0, this.cameraCount = 0, this.groupId = "", this.groupName, this.section = "CUSTOMERS", required this.revision, required this.startAt, required this.endAt}): super._();
  factory _BookingSummaryDto.fromJson(Map<String, dynamic> json) => _$BookingSummaryDtoFromJson(json);

@override final  String bookingId;
@override@JsonKey() final  int loadId;
@override@JsonKey() final  String planeNo;
@override@JsonKey() final  String customerName;
@override final  String? birthday;
@override final  String? email;
@override final  String? phone;
@override final  double? weight;
@override@JsonKey() final  int bookingStatus;
@override@JsonKey() final  int changeCount;
@override@JsonKey() final  int cameraCount;
@override@JsonKey() final  String groupId;
@override final  String? groupName;
@override@JsonKey() final  String section;
@override final  int revision;
@override final  String startAt;
@override final  String endAt;

/// Create a copy of BookingSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingSummaryDtoCopyWith<_BookingSummaryDto> get copyWith => __$BookingSummaryDtoCopyWithImpl<_BookingSummaryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingSummaryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingSummaryDto&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.loadId, loadId) || other.loadId == loadId)&&(identical(other.planeNo, planeNo) || other.planeNo == planeNo)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.birthday, birthday) || other.birthday == birthday)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.bookingStatus, bookingStatus) || other.bookingStatus == bookingStatus)&&(identical(other.changeCount, changeCount) || other.changeCount == changeCount)&&(identical(other.cameraCount, cameraCount) || other.cameraCount == cameraCount)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.section, section) || other.section == section)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bookingId,loadId,planeNo,customerName,birthday,email,phone,weight,bookingStatus,changeCount,cameraCount,groupId,groupName,section,revision,startAt,endAt);

@override
String toString() {
  return 'BookingSummaryDto(bookingId: $bookingId, loadId: $loadId, planeNo: $planeNo, customerName: $customerName, birthday: $birthday, email: $email, phone: $phone, weight: $weight, bookingStatus: $bookingStatus, changeCount: $changeCount, cameraCount: $cameraCount, groupId: $groupId, groupName: $groupName, section: $section, revision: $revision, startAt: $startAt, endAt: $endAt)';
}


}

/// @nodoc
abstract mixin class _$BookingSummaryDtoCopyWith<$Res> implements $BookingSummaryDtoCopyWith<$Res> {
  factory _$BookingSummaryDtoCopyWith(_BookingSummaryDto value, $Res Function(_BookingSummaryDto) _then) = __$BookingSummaryDtoCopyWithImpl;
@override @useResult
$Res call({
 String bookingId, int loadId, String planeNo, String customerName, String? birthday, String? email, String? phone, double? weight, int bookingStatus, int changeCount, int cameraCount, String groupId, String? groupName, String section, int revision, String startAt, String endAt
});




}
/// @nodoc
class __$BookingSummaryDtoCopyWithImpl<$Res>
    implements _$BookingSummaryDtoCopyWith<$Res> {
  __$BookingSummaryDtoCopyWithImpl(this._self, this._then);

  final _BookingSummaryDto _self;
  final $Res Function(_BookingSummaryDto) _then;

/// Create a copy of BookingSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? loadId = null,Object? planeNo = null,Object? customerName = null,Object? birthday = freezed,Object? email = freezed,Object? phone = freezed,Object? weight = freezed,Object? bookingStatus = null,Object? changeCount = null,Object? cameraCount = null,Object? groupId = null,Object? groupName = freezed,Object? section = null,Object? revision = null,Object? startAt = null,Object? endAt = null,}) {
  return _then(_BookingSummaryDto(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,loadId: null == loadId ? _self.loadId : loadId // ignore: cast_nullable_to_non_nullable
as int,planeNo: null == planeNo ? _self.planeNo : planeNo // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,birthday: freezed == birthday ? _self.birthday : birthday // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,bookingStatus: null == bookingStatus ? _self.bookingStatus : bookingStatus // ignore: cast_nullable_to_non_nullable
as int,changeCount: null == changeCount ? _self.changeCount : changeCount // ignore: cast_nullable_to_non_nullable
as int,cameraCount: null == cameraCount ? _self.cameraCount : cameraCount // ignore: cast_nullable_to_non_nullable
as int,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,groupName: freezed == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String?,section: null == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as String,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ReserverInfoDto {

 int get course; int get cameraNumber; String get userName; String? get userNameKana; String? get phone; String? get email; int? get gender; String? get birthDate; double? get height; double? get weight; String? get bloodType; String? get postalCode; String? get address; String? get emergencyContactName; String? get emergencyContactPhone; int? get emergencyContactRelationship; String? get emergencyContactAddress; int? get transport; String? get otherDisease;
/// Create a copy of ReserverInfoDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReserverInfoDtoCopyWith<ReserverInfoDto> get copyWith => _$ReserverInfoDtoCopyWithImpl<ReserverInfoDto>(this as ReserverInfoDto, _$identity);

  /// Serializes this ReserverInfoDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReserverInfoDto&&(identical(other.course, course) || other.course == course)&&(identical(other.cameraNumber, cameraNumber) || other.cameraNumber == cameraNumber)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userNameKana, userNameKana) || other.userNameKana == userNameKana)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.bloodType, bloodType) || other.bloodType == bloodType)&&(identical(other.postalCode, postalCode) || other.postalCode == postalCode)&&(identical(other.address, address) || other.address == address)&&(identical(other.emergencyContactName, emergencyContactName) || other.emergencyContactName == emergencyContactName)&&(identical(other.emergencyContactPhone, emergencyContactPhone) || other.emergencyContactPhone == emergencyContactPhone)&&(identical(other.emergencyContactRelationship, emergencyContactRelationship) || other.emergencyContactRelationship == emergencyContactRelationship)&&(identical(other.emergencyContactAddress, emergencyContactAddress) || other.emergencyContactAddress == emergencyContactAddress)&&(identical(other.transport, transport) || other.transport == transport)&&(identical(other.otherDisease, otherDisease) || other.otherDisease == otherDisease));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,course,cameraNumber,userName,userNameKana,phone,email,gender,birthDate,height,weight,bloodType,postalCode,address,emergencyContactName,emergencyContactPhone,emergencyContactRelationship,emergencyContactAddress,transport,otherDisease]);

@override
String toString() {
  return 'ReserverInfoDto(course: $course, cameraNumber: $cameraNumber, userName: $userName, userNameKana: $userNameKana, phone: $phone, email: $email, gender: $gender, birthDate: $birthDate, height: $height, weight: $weight, bloodType: $bloodType, postalCode: $postalCode, address: $address, emergencyContactName: $emergencyContactName, emergencyContactPhone: $emergencyContactPhone, emergencyContactRelationship: $emergencyContactRelationship, emergencyContactAddress: $emergencyContactAddress, transport: $transport, otherDisease: $otherDisease)';
}


}

/// @nodoc
abstract mixin class $ReserverInfoDtoCopyWith<$Res>  {
  factory $ReserverInfoDtoCopyWith(ReserverInfoDto value, $Res Function(ReserverInfoDto) _then) = _$ReserverInfoDtoCopyWithImpl;
@useResult
$Res call({
 int course, int cameraNumber, String userName, String? userNameKana, String? phone, String? email, int? gender, String? birthDate, double? height, double? weight, String? bloodType, String? postalCode, String? address, String? emergencyContactName, String? emergencyContactPhone, int? emergencyContactRelationship, String? emergencyContactAddress, int? transport, String? otherDisease
});




}
/// @nodoc
class _$ReserverInfoDtoCopyWithImpl<$Res>
    implements $ReserverInfoDtoCopyWith<$Res> {
  _$ReserverInfoDtoCopyWithImpl(this._self, this._then);

  final ReserverInfoDto _self;
  final $Res Function(ReserverInfoDto) _then;

/// Create a copy of ReserverInfoDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? course = null,Object? cameraNumber = null,Object? userName = null,Object? userNameKana = freezed,Object? phone = freezed,Object? email = freezed,Object? gender = freezed,Object? birthDate = freezed,Object? height = freezed,Object? weight = freezed,Object? bloodType = freezed,Object? postalCode = freezed,Object? address = freezed,Object? emergencyContactName = freezed,Object? emergencyContactPhone = freezed,Object? emergencyContactRelationship = freezed,Object? emergencyContactAddress = freezed,Object? transport = freezed,Object? otherDisease = freezed,}) {
  return _then(_self.copyWith(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,cameraNumber: null == cameraNumber ? _self.cameraNumber : cameraNumber // ignore: cast_nullable_to_non_nullable
as int,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,userNameKana: freezed == userNameKana ? _self.userNameKana : userNameKana // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,bloodType: freezed == bloodType ? _self.bloodType : bloodType // ignore: cast_nullable_to_non_nullable
as String?,postalCode: freezed == postalCode ? _self.postalCode : postalCode // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,emergencyContactName: freezed == emergencyContactName ? _self.emergencyContactName : emergencyContactName // ignore: cast_nullable_to_non_nullable
as String?,emergencyContactPhone: freezed == emergencyContactPhone ? _self.emergencyContactPhone : emergencyContactPhone // ignore: cast_nullable_to_non_nullable
as String?,emergencyContactRelationship: freezed == emergencyContactRelationship ? _self.emergencyContactRelationship : emergencyContactRelationship // ignore: cast_nullable_to_non_nullable
as int?,emergencyContactAddress: freezed == emergencyContactAddress ? _self.emergencyContactAddress : emergencyContactAddress // ignore: cast_nullable_to_non_nullable
as String?,transport: freezed == transport ? _self.transport : transport // ignore: cast_nullable_to_non_nullable
as int?,otherDisease: freezed == otherDisease ? _self.otherDisease : otherDisease // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReserverInfoDto].
extension ReserverInfoDtoPatterns on ReserverInfoDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReserverInfoDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReserverInfoDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReserverInfoDto value)  $default,){
final _that = this;
switch (_that) {
case _ReserverInfoDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReserverInfoDto value)?  $default,){
final _that = this;
switch (_that) {
case _ReserverInfoDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int course,  int cameraNumber,  String userName,  String? userNameKana,  String? phone,  String? email,  int? gender,  String? birthDate,  double? height,  double? weight,  String? bloodType,  String? postalCode,  String? address,  String? emergencyContactName,  String? emergencyContactPhone,  int? emergencyContactRelationship,  String? emergencyContactAddress,  int? transport,  String? otherDisease)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReserverInfoDto() when $default != null:
return $default(_that.course,_that.cameraNumber,_that.userName,_that.userNameKana,_that.phone,_that.email,_that.gender,_that.birthDate,_that.height,_that.weight,_that.bloodType,_that.postalCode,_that.address,_that.emergencyContactName,_that.emergencyContactPhone,_that.emergencyContactRelationship,_that.emergencyContactAddress,_that.transport,_that.otherDisease);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int course,  int cameraNumber,  String userName,  String? userNameKana,  String? phone,  String? email,  int? gender,  String? birthDate,  double? height,  double? weight,  String? bloodType,  String? postalCode,  String? address,  String? emergencyContactName,  String? emergencyContactPhone,  int? emergencyContactRelationship,  String? emergencyContactAddress,  int? transport,  String? otherDisease)  $default,) {final _that = this;
switch (_that) {
case _ReserverInfoDto():
return $default(_that.course,_that.cameraNumber,_that.userName,_that.userNameKana,_that.phone,_that.email,_that.gender,_that.birthDate,_that.height,_that.weight,_that.bloodType,_that.postalCode,_that.address,_that.emergencyContactName,_that.emergencyContactPhone,_that.emergencyContactRelationship,_that.emergencyContactAddress,_that.transport,_that.otherDisease);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int course,  int cameraNumber,  String userName,  String? userNameKana,  String? phone,  String? email,  int? gender,  String? birthDate,  double? height,  double? weight,  String? bloodType,  String? postalCode,  String? address,  String? emergencyContactName,  String? emergencyContactPhone,  int? emergencyContactRelationship,  String? emergencyContactAddress,  int? transport,  String? otherDisease)?  $default,) {final _that = this;
switch (_that) {
case _ReserverInfoDto() when $default != null:
return $default(_that.course,_that.cameraNumber,_that.userName,_that.userNameKana,_that.phone,_that.email,_that.gender,_that.birthDate,_that.height,_that.weight,_that.bloodType,_that.postalCode,_that.address,_that.emergencyContactName,_that.emergencyContactPhone,_that.emergencyContactRelationship,_that.emergencyContactAddress,_that.transport,_that.otherDisease);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReserverInfoDto extends ReserverInfoDto {
  const _ReserverInfoDto({this.course = 1, this.cameraNumber = 0, this.userName = "", this.userNameKana, this.phone, this.email, this.gender, this.birthDate, this.height, this.weight, this.bloodType, this.postalCode, this.address, this.emergencyContactName, this.emergencyContactPhone, this.emergencyContactRelationship, this.emergencyContactAddress, this.transport, this.otherDisease}): super._();
  factory _ReserverInfoDto.fromJson(Map<String, dynamic> json) => _$ReserverInfoDtoFromJson(json);

@override@JsonKey() final  int course;
@override@JsonKey() final  int cameraNumber;
@override@JsonKey() final  String userName;
@override final  String? userNameKana;
@override final  String? phone;
@override final  String? email;
@override final  int? gender;
@override final  String? birthDate;
@override final  double? height;
@override final  double? weight;
@override final  String? bloodType;
@override final  String? postalCode;
@override final  String? address;
@override final  String? emergencyContactName;
@override final  String? emergencyContactPhone;
@override final  int? emergencyContactRelationship;
@override final  String? emergencyContactAddress;
@override final  int? transport;
@override final  String? otherDisease;

/// Create a copy of ReserverInfoDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReserverInfoDtoCopyWith<_ReserverInfoDto> get copyWith => __$ReserverInfoDtoCopyWithImpl<_ReserverInfoDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReserverInfoDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReserverInfoDto&&(identical(other.course, course) || other.course == course)&&(identical(other.cameraNumber, cameraNumber) || other.cameraNumber == cameraNumber)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userNameKana, userNameKana) || other.userNameKana == userNameKana)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.bloodType, bloodType) || other.bloodType == bloodType)&&(identical(other.postalCode, postalCode) || other.postalCode == postalCode)&&(identical(other.address, address) || other.address == address)&&(identical(other.emergencyContactName, emergencyContactName) || other.emergencyContactName == emergencyContactName)&&(identical(other.emergencyContactPhone, emergencyContactPhone) || other.emergencyContactPhone == emergencyContactPhone)&&(identical(other.emergencyContactRelationship, emergencyContactRelationship) || other.emergencyContactRelationship == emergencyContactRelationship)&&(identical(other.emergencyContactAddress, emergencyContactAddress) || other.emergencyContactAddress == emergencyContactAddress)&&(identical(other.transport, transport) || other.transport == transport)&&(identical(other.otherDisease, otherDisease) || other.otherDisease == otherDisease));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,course,cameraNumber,userName,userNameKana,phone,email,gender,birthDate,height,weight,bloodType,postalCode,address,emergencyContactName,emergencyContactPhone,emergencyContactRelationship,emergencyContactAddress,transport,otherDisease]);

@override
String toString() {
  return 'ReserverInfoDto(course: $course, cameraNumber: $cameraNumber, userName: $userName, userNameKana: $userNameKana, phone: $phone, email: $email, gender: $gender, birthDate: $birthDate, height: $height, weight: $weight, bloodType: $bloodType, postalCode: $postalCode, address: $address, emergencyContactName: $emergencyContactName, emergencyContactPhone: $emergencyContactPhone, emergencyContactRelationship: $emergencyContactRelationship, emergencyContactAddress: $emergencyContactAddress, transport: $transport, otherDisease: $otherDisease)';
}


}

/// @nodoc
abstract mixin class _$ReserverInfoDtoCopyWith<$Res> implements $ReserverInfoDtoCopyWith<$Res> {
  factory _$ReserverInfoDtoCopyWith(_ReserverInfoDto value, $Res Function(_ReserverInfoDto) _then) = __$ReserverInfoDtoCopyWithImpl;
@override @useResult
$Res call({
 int course, int cameraNumber, String userName, String? userNameKana, String? phone, String? email, int? gender, String? birthDate, double? height, double? weight, String? bloodType, String? postalCode, String? address, String? emergencyContactName, String? emergencyContactPhone, int? emergencyContactRelationship, String? emergencyContactAddress, int? transport, String? otherDisease
});




}
/// @nodoc
class __$ReserverInfoDtoCopyWithImpl<$Res>
    implements _$ReserverInfoDtoCopyWith<$Res> {
  __$ReserverInfoDtoCopyWithImpl(this._self, this._then);

  final _ReserverInfoDto _self;
  final $Res Function(_ReserverInfoDto) _then;

/// Create a copy of ReserverInfoDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? course = null,Object? cameraNumber = null,Object? userName = null,Object? userNameKana = freezed,Object? phone = freezed,Object? email = freezed,Object? gender = freezed,Object? birthDate = freezed,Object? height = freezed,Object? weight = freezed,Object? bloodType = freezed,Object? postalCode = freezed,Object? address = freezed,Object? emergencyContactName = freezed,Object? emergencyContactPhone = freezed,Object? emergencyContactRelationship = freezed,Object? emergencyContactAddress = freezed,Object? transport = freezed,Object? otherDisease = freezed,}) {
  return _then(_ReserverInfoDto(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int,cameraNumber: null == cameraNumber ? _self.cameraNumber : cameraNumber // ignore: cast_nullable_to_non_nullable
as int,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,userNameKana: freezed == userNameKana ? _self.userNameKana : userNameKana // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,bloodType: freezed == bloodType ? _self.bloodType : bloodType // ignore: cast_nullable_to_non_nullable
as String?,postalCode: freezed == postalCode ? _self.postalCode : postalCode // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,emergencyContactName: freezed == emergencyContactName ? _self.emergencyContactName : emergencyContactName // ignore: cast_nullable_to_non_nullable
as String?,emergencyContactPhone: freezed == emergencyContactPhone ? _self.emergencyContactPhone : emergencyContactPhone // ignore: cast_nullable_to_non_nullable
as String?,emergencyContactRelationship: freezed == emergencyContactRelationship ? _self.emergencyContactRelationship : emergencyContactRelationship // ignore: cast_nullable_to_non_nullable
as int?,emergencyContactAddress: freezed == emergencyContactAddress ? _self.emergencyContactAddress : emergencyContactAddress // ignore: cast_nullable_to_non_nullable
as String?,transport: freezed == transport ? _self.transport : transport // ignore: cast_nullable_to_non_nullable
as int?,otherDisease: freezed == otherDisease ? _self.otherDisease : otherDisease // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BookingDetailsDto {

 BookingSummaryDto get booking; ReserverInfoDto get info; int? get billingAmount; int? get depositAmount; int? get depositStatus; bool get cancelDisabled;
/// Create a copy of BookingDetailsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingDetailsDtoCopyWith<BookingDetailsDto> get copyWith => _$BookingDetailsDtoCopyWithImpl<BookingDetailsDto>(this as BookingDetailsDto, _$identity);

  /// Serializes this BookingDetailsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingDetailsDto&&(identical(other.booking, booking) || other.booking == booking)&&(identical(other.info, info) || other.info == info)&&(identical(other.billingAmount, billingAmount) || other.billingAmount == billingAmount)&&(identical(other.depositAmount, depositAmount) || other.depositAmount == depositAmount)&&(identical(other.depositStatus, depositStatus) || other.depositStatus == depositStatus)&&(identical(other.cancelDisabled, cancelDisabled) || other.cancelDisabled == cancelDisabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,booking,info,billingAmount,depositAmount,depositStatus,cancelDisabled);

@override
String toString() {
  return 'BookingDetailsDto(booking: $booking, info: $info, billingAmount: $billingAmount, depositAmount: $depositAmount, depositStatus: $depositStatus, cancelDisabled: $cancelDisabled)';
}


}

/// @nodoc
abstract mixin class $BookingDetailsDtoCopyWith<$Res>  {
  factory $BookingDetailsDtoCopyWith(BookingDetailsDto value, $Res Function(BookingDetailsDto) _then) = _$BookingDetailsDtoCopyWithImpl;
@useResult
$Res call({
 BookingSummaryDto booking, ReserverInfoDto info, int? billingAmount, int? depositAmount, int? depositStatus, bool cancelDisabled
});


$BookingSummaryDtoCopyWith<$Res> get booking;$ReserverInfoDtoCopyWith<$Res> get info;

}
/// @nodoc
class _$BookingDetailsDtoCopyWithImpl<$Res>
    implements $BookingDetailsDtoCopyWith<$Res> {
  _$BookingDetailsDtoCopyWithImpl(this._self, this._then);

  final BookingDetailsDto _self;
  final $Res Function(BookingDetailsDto) _then;

/// Create a copy of BookingDetailsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? booking = null,Object? info = null,Object? billingAmount = freezed,Object? depositAmount = freezed,Object? depositStatus = freezed,Object? cancelDisabled = null,}) {
  return _then(_self.copyWith(
booking: null == booking ? _self.booking : booking // ignore: cast_nullable_to_non_nullable
as BookingSummaryDto,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as ReserverInfoDto,billingAmount: freezed == billingAmount ? _self.billingAmount : billingAmount // ignore: cast_nullable_to_non_nullable
as int?,depositAmount: freezed == depositAmount ? _self.depositAmount : depositAmount // ignore: cast_nullable_to_non_nullable
as int?,depositStatus: freezed == depositStatus ? _self.depositStatus : depositStatus // ignore: cast_nullable_to_non_nullable
as int?,cancelDisabled: null == cancelDisabled ? _self.cancelDisabled : cancelDisabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of BookingDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingSummaryDtoCopyWith<$Res> get booking {
  
  return $BookingSummaryDtoCopyWith<$Res>(_self.booking, (value) {
    return _then(_self.copyWith(booking: value));
  });
}/// Create a copy of BookingDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReserverInfoDtoCopyWith<$Res> get info {
  
  return $ReserverInfoDtoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingDetailsDto].
extension BookingDetailsDtoPatterns on BookingDetailsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingDetailsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingDetailsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingDetailsDto value)  $default,){
final _that = this;
switch (_that) {
case _BookingDetailsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingDetailsDto value)?  $default,){
final _that = this;
switch (_that) {
case _BookingDetailsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BookingSummaryDto booking,  ReserverInfoDto info,  int? billingAmount,  int? depositAmount,  int? depositStatus,  bool cancelDisabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingDetailsDto() when $default != null:
return $default(_that.booking,_that.info,_that.billingAmount,_that.depositAmount,_that.depositStatus,_that.cancelDisabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BookingSummaryDto booking,  ReserverInfoDto info,  int? billingAmount,  int? depositAmount,  int? depositStatus,  bool cancelDisabled)  $default,) {final _that = this;
switch (_that) {
case _BookingDetailsDto():
return $default(_that.booking,_that.info,_that.billingAmount,_that.depositAmount,_that.depositStatus,_that.cancelDisabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BookingSummaryDto booking,  ReserverInfoDto info,  int? billingAmount,  int? depositAmount,  int? depositStatus,  bool cancelDisabled)?  $default,) {final _that = this;
switch (_that) {
case _BookingDetailsDto() when $default != null:
return $default(_that.booking,_that.info,_that.billingAmount,_that.depositAmount,_that.depositStatus,_that.cancelDisabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookingDetailsDto extends BookingDetailsDto {
  const _BookingDetailsDto({required this.booking, required this.info, this.billingAmount, this.depositAmount, this.depositStatus, this.cancelDisabled = false}): super._();
  factory _BookingDetailsDto.fromJson(Map<String, dynamic> json) => _$BookingDetailsDtoFromJson(json);

@override final  BookingSummaryDto booking;
@override final  ReserverInfoDto info;
@override final  int? billingAmount;
@override final  int? depositAmount;
@override final  int? depositStatus;
@override@JsonKey() final  bool cancelDisabled;

/// Create a copy of BookingDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingDetailsDtoCopyWith<_BookingDetailsDto> get copyWith => __$BookingDetailsDtoCopyWithImpl<_BookingDetailsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingDetailsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingDetailsDto&&(identical(other.booking, booking) || other.booking == booking)&&(identical(other.info, info) || other.info == info)&&(identical(other.billingAmount, billingAmount) || other.billingAmount == billingAmount)&&(identical(other.depositAmount, depositAmount) || other.depositAmount == depositAmount)&&(identical(other.depositStatus, depositStatus) || other.depositStatus == depositStatus)&&(identical(other.cancelDisabled, cancelDisabled) || other.cancelDisabled == cancelDisabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,booking,info,billingAmount,depositAmount,depositStatus,cancelDisabled);

@override
String toString() {
  return 'BookingDetailsDto(booking: $booking, info: $info, billingAmount: $billingAmount, depositAmount: $depositAmount, depositStatus: $depositStatus, cancelDisabled: $cancelDisabled)';
}


}

/// @nodoc
abstract mixin class _$BookingDetailsDtoCopyWith<$Res> implements $BookingDetailsDtoCopyWith<$Res> {
  factory _$BookingDetailsDtoCopyWith(_BookingDetailsDto value, $Res Function(_BookingDetailsDto) _then) = __$BookingDetailsDtoCopyWithImpl;
@override @useResult
$Res call({
 BookingSummaryDto booking, ReserverInfoDto info, int? billingAmount, int? depositAmount, int? depositStatus, bool cancelDisabled
});


@override $BookingSummaryDtoCopyWith<$Res> get booking;@override $ReserverInfoDtoCopyWith<$Res> get info;

}
/// @nodoc
class __$BookingDetailsDtoCopyWithImpl<$Res>
    implements _$BookingDetailsDtoCopyWith<$Res> {
  __$BookingDetailsDtoCopyWithImpl(this._self, this._then);

  final _BookingDetailsDto _self;
  final $Res Function(_BookingDetailsDto) _then;

/// Create a copy of BookingDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? booking = null,Object? info = null,Object? billingAmount = freezed,Object? depositAmount = freezed,Object? depositStatus = freezed,Object? cancelDisabled = null,}) {
  return _then(_BookingDetailsDto(
booking: null == booking ? _self.booking : booking // ignore: cast_nullable_to_non_nullable
as BookingSummaryDto,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as ReserverInfoDto,billingAmount: freezed == billingAmount ? _self.billingAmount : billingAmount // ignore: cast_nullable_to_non_nullable
as int?,depositAmount: freezed == depositAmount ? _self.depositAmount : depositAmount // ignore: cast_nullable_to_non_nullable
as int?,depositStatus: freezed == depositStatus ? _self.depositStatus : depositStatus // ignore: cast_nullable_to_non_nullable
as int?,cancelDisabled: null == cancelDisabled ? _self.cancelDisabled : cancelDisabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of BookingDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingSummaryDtoCopyWith<$Res> get booking {
  
  return $BookingSummaryDtoCopyWith<$Res>(_self.booking, (value) {
    return _then(_self.copyWith(booking: value));
  });
}/// Create a copy of BookingDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReserverInfoDtoCopyWith<$Res> get info {
  
  return $ReserverInfoDtoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}


/// @nodoc
mixin _$BookingEditDto {

 String get requestId; int get revision; int get loadId; ReserverInfoDto get info;@JsonKey(includeIfNull: false) int? get changeCount;
/// Create a copy of BookingEditDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingEditDtoCopyWith<BookingEditDto> get copyWith => _$BookingEditDtoCopyWithImpl<BookingEditDto>(this as BookingEditDto, _$identity);

  /// Serializes this BookingEditDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingEditDto&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.loadId, loadId) || other.loadId == loadId)&&(identical(other.info, info) || other.info == info)&&(identical(other.changeCount, changeCount) || other.changeCount == changeCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,revision,loadId,info,changeCount);

@override
String toString() {
  return 'BookingEditDto(requestId: $requestId, revision: $revision, loadId: $loadId, info: $info, changeCount: $changeCount)';
}


}

/// @nodoc
abstract mixin class $BookingEditDtoCopyWith<$Res>  {
  factory $BookingEditDtoCopyWith(BookingEditDto value, $Res Function(BookingEditDto) _then) = _$BookingEditDtoCopyWithImpl;
@useResult
$Res call({
 String requestId, int revision, int loadId, ReserverInfoDto info,@JsonKey(includeIfNull: false) int? changeCount
});


$ReserverInfoDtoCopyWith<$Res> get info;

}
/// @nodoc
class _$BookingEditDtoCopyWithImpl<$Res>
    implements $BookingEditDtoCopyWith<$Res> {
  _$BookingEditDtoCopyWithImpl(this._self, this._then);

  final BookingEditDto _self;
  final $Res Function(BookingEditDto) _then;

/// Create a copy of BookingEditDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requestId = null,Object? revision = null,Object? loadId = null,Object? info = null,Object? changeCount = freezed,}) {
  return _then(_self.copyWith(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,loadId: null == loadId ? _self.loadId : loadId // ignore: cast_nullable_to_non_nullable
as int,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as ReserverInfoDto,changeCount: freezed == changeCount ? _self.changeCount : changeCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of BookingEditDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReserverInfoDtoCopyWith<$Res> get info {
  
  return $ReserverInfoDtoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingEditDto].
extension BookingEditDtoPatterns on BookingEditDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingEditDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingEditDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingEditDto value)  $default,){
final _that = this;
switch (_that) {
case _BookingEditDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingEditDto value)?  $default,){
final _that = this;
switch (_that) {
case _BookingEditDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String requestId,  int revision,  int loadId,  ReserverInfoDto info, @JsonKey(includeIfNull: false)  int? changeCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingEditDto() when $default != null:
return $default(_that.requestId,_that.revision,_that.loadId,_that.info,_that.changeCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String requestId,  int revision,  int loadId,  ReserverInfoDto info, @JsonKey(includeIfNull: false)  int? changeCount)  $default,) {final _that = this;
switch (_that) {
case _BookingEditDto():
return $default(_that.requestId,_that.revision,_that.loadId,_that.info,_that.changeCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String requestId,  int revision,  int loadId,  ReserverInfoDto info, @JsonKey(includeIfNull: false)  int? changeCount)?  $default,) {final _that = this;
switch (_that) {
case _BookingEditDto() when $default != null:
return $default(_that.requestId,_that.revision,_that.loadId,_that.info,_that.changeCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookingEditDto implements BookingEditDto {
  const _BookingEditDto({required this.requestId, required this.revision, required this.loadId, required this.info, @JsonKey(includeIfNull: false) this.changeCount});
  factory _BookingEditDto.fromJson(Map<String, dynamic> json) => _$BookingEditDtoFromJson(json);

@override final  String requestId;
@override final  int revision;
@override final  int loadId;
@override final  ReserverInfoDto info;
@override@JsonKey(includeIfNull: false) final  int? changeCount;

/// Create a copy of BookingEditDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingEditDtoCopyWith<_BookingEditDto> get copyWith => __$BookingEditDtoCopyWithImpl<_BookingEditDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingEditDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingEditDto&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.loadId, loadId) || other.loadId == loadId)&&(identical(other.info, info) || other.info == info)&&(identical(other.changeCount, changeCount) || other.changeCount == changeCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,revision,loadId,info,changeCount);

@override
String toString() {
  return 'BookingEditDto(requestId: $requestId, revision: $revision, loadId: $loadId, info: $info, changeCount: $changeCount)';
}


}

/// @nodoc
abstract mixin class _$BookingEditDtoCopyWith<$Res> implements $BookingEditDtoCopyWith<$Res> {
  factory _$BookingEditDtoCopyWith(_BookingEditDto value, $Res Function(_BookingEditDto) _then) = __$BookingEditDtoCopyWithImpl;
@override @useResult
$Res call({
 String requestId, int revision, int loadId, ReserverInfoDto info,@JsonKey(includeIfNull: false) int? changeCount
});


@override $ReserverInfoDtoCopyWith<$Res> get info;

}
/// @nodoc
class __$BookingEditDtoCopyWithImpl<$Res>
    implements _$BookingEditDtoCopyWith<$Res> {
  __$BookingEditDtoCopyWithImpl(this._self, this._then);

  final _BookingEditDto _self;
  final $Res Function(_BookingEditDto) _then;

/// Create a copy of BookingEditDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requestId = null,Object? revision = null,Object? loadId = null,Object? info = null,Object? changeCount = freezed,}) {
  return _then(_BookingEditDto(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,loadId: null == loadId ? _self.loadId : loadId // ignore: cast_nullable_to_non_nullable
as int,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as ReserverInfoDto,changeCount: freezed == changeCount ? _self.changeCount : changeCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of BookingEditDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReserverInfoDtoCopyWith<$Res> get info {
  
  return $ReserverInfoDtoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}


/// @nodoc
mixin _$OverdueBookingDto {

 String get bookingId; String get customerName; String? get phone; String get planeNo; int get revision; String get startAt;
/// Create a copy of OverdueBookingDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverdueBookingDtoCopyWith<OverdueBookingDto> get copyWith => _$OverdueBookingDtoCopyWithImpl<OverdueBookingDto>(this as OverdueBookingDto, _$identity);

  /// Serializes this OverdueBookingDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverdueBookingDto&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.planeNo, planeNo) || other.planeNo == planeNo)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.startAt, startAt) || other.startAt == startAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bookingId,customerName,phone,planeNo,revision,startAt);

@override
String toString() {
  return 'OverdueBookingDto(bookingId: $bookingId, customerName: $customerName, phone: $phone, planeNo: $planeNo, revision: $revision, startAt: $startAt)';
}


}

/// @nodoc
abstract mixin class $OverdueBookingDtoCopyWith<$Res>  {
  factory $OverdueBookingDtoCopyWith(OverdueBookingDto value, $Res Function(OverdueBookingDto) _then) = _$OverdueBookingDtoCopyWithImpl;
@useResult
$Res call({
 String bookingId, String customerName, String? phone, String planeNo, int revision, String startAt
});




}
/// @nodoc
class _$OverdueBookingDtoCopyWithImpl<$Res>
    implements $OverdueBookingDtoCopyWith<$Res> {
  _$OverdueBookingDtoCopyWithImpl(this._self, this._then);

  final OverdueBookingDto _self;
  final $Res Function(OverdueBookingDto) _then;

/// Create a copy of OverdueBookingDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookingId = null,Object? customerName = null,Object? phone = freezed,Object? planeNo = null,Object? revision = null,Object? startAt = null,}) {
  return _then(_self.copyWith(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,planeNo: null == planeNo ? _self.planeNo : planeNo // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OverdueBookingDto].
extension OverdueBookingDtoPatterns on OverdueBookingDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverdueBookingDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverdueBookingDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverdueBookingDto value)  $default,){
final _that = this;
switch (_that) {
case _OverdueBookingDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverdueBookingDto value)?  $default,){
final _that = this;
switch (_that) {
case _OverdueBookingDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String bookingId,  String customerName,  String? phone,  String planeNo,  int revision,  String startAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverdueBookingDto() when $default != null:
return $default(_that.bookingId,_that.customerName,_that.phone,_that.planeNo,_that.revision,_that.startAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String bookingId,  String customerName,  String? phone,  String planeNo,  int revision,  String startAt)  $default,) {final _that = this;
switch (_that) {
case _OverdueBookingDto():
return $default(_that.bookingId,_that.customerName,_that.phone,_that.planeNo,_that.revision,_that.startAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String bookingId,  String customerName,  String? phone,  String planeNo,  int revision,  String startAt)?  $default,) {final _that = this;
switch (_that) {
case _OverdueBookingDto() when $default != null:
return $default(_that.bookingId,_that.customerName,_that.phone,_that.planeNo,_that.revision,_that.startAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OverdueBookingDto extends OverdueBookingDto {
  const _OverdueBookingDto({required this.bookingId, this.customerName = "", this.phone, this.planeNo = "", required this.revision, required this.startAt}): super._();
  factory _OverdueBookingDto.fromJson(Map<String, dynamic> json) => _$OverdueBookingDtoFromJson(json);

@override final  String bookingId;
@override@JsonKey() final  String customerName;
@override final  String? phone;
@override@JsonKey() final  String planeNo;
@override final  int revision;
@override final  String startAt;

/// Create a copy of OverdueBookingDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverdueBookingDtoCopyWith<_OverdueBookingDto> get copyWith => __$OverdueBookingDtoCopyWithImpl<_OverdueBookingDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OverdueBookingDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverdueBookingDto&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.planeNo, planeNo) || other.planeNo == planeNo)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.startAt, startAt) || other.startAt == startAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bookingId,customerName,phone,planeNo,revision,startAt);

@override
String toString() {
  return 'OverdueBookingDto(bookingId: $bookingId, customerName: $customerName, phone: $phone, planeNo: $planeNo, revision: $revision, startAt: $startAt)';
}


}

/// @nodoc
abstract mixin class _$OverdueBookingDtoCopyWith<$Res> implements $OverdueBookingDtoCopyWith<$Res> {
  factory _$OverdueBookingDtoCopyWith(_OverdueBookingDto value, $Res Function(_OverdueBookingDto) _then) = __$OverdueBookingDtoCopyWithImpl;
@override @useResult
$Res call({
 String bookingId, String customerName, String? phone, String planeNo, int revision, String startAt
});




}
/// @nodoc
class __$OverdueBookingDtoCopyWithImpl<$Res>
    implements _$OverdueBookingDtoCopyWith<$Res> {
  __$OverdueBookingDtoCopyWithImpl(this._self, this._then);

  final _OverdueBookingDto _self;
  final $Res Function(_OverdueBookingDto) _then;

/// Create a copy of OverdueBookingDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? customerName = null,Object? phone = freezed,Object? planeNo = null,Object? revision = null,Object? startAt = null,}) {
  return _then(_OverdueBookingDto(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,planeNo: null == planeNo ? _self.planeNo : planeNo // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SlotDeletionPreviewDto {

 SlotDto get slot; List<SlotDeletionMemberDto> get members; String get token; String get mode; int get status;
/// Create a copy of SlotDeletionPreviewDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SlotDeletionPreviewDtoCopyWith<SlotDeletionPreviewDto> get copyWith => _$SlotDeletionPreviewDtoCopyWithImpl<SlotDeletionPreviewDto>(this as SlotDeletionPreviewDto, _$identity);

  /// Serializes this SlotDeletionPreviewDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SlotDeletionPreviewDto&&(identical(other.slot, slot) || other.slot == slot)&&const DeepCollectionEquality().equals(other.members, members)&&(identical(other.token, token) || other.token == token)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slot,const DeepCollectionEquality().hash(members),token,mode,status);

@override
String toString() {
  return 'SlotDeletionPreviewDto(slot: $slot, members: $members, token: $token, mode: $mode, status: $status)';
}


}

/// @nodoc
abstract mixin class $SlotDeletionPreviewDtoCopyWith<$Res>  {
  factory $SlotDeletionPreviewDtoCopyWith(SlotDeletionPreviewDto value, $Res Function(SlotDeletionPreviewDto) _then) = _$SlotDeletionPreviewDtoCopyWithImpl;
@useResult
$Res call({
 SlotDto slot, List<SlotDeletionMemberDto> members, String token, String mode, int status
});


$SlotDtoCopyWith<$Res> get slot;

}
/// @nodoc
class _$SlotDeletionPreviewDtoCopyWithImpl<$Res>
    implements $SlotDeletionPreviewDtoCopyWith<$Res> {
  _$SlotDeletionPreviewDtoCopyWithImpl(this._self, this._then);

  final SlotDeletionPreviewDto _self;
  final $Res Function(SlotDeletionPreviewDto) _then;

/// Create a copy of SlotDeletionPreviewDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slot = null,Object? members = null,Object? token = null,Object? mode = null,Object? status = null,}) {
  return _then(_self.copyWith(
slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as SlotDto,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as List<SlotDeletionMemberDto>,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of SlotDeletionPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SlotDtoCopyWith<$Res> get slot {
  
  return $SlotDtoCopyWith<$Res>(_self.slot, (value) {
    return _then(_self.copyWith(slot: value));
  });
}
}


/// Adds pattern-matching-related methods to [SlotDeletionPreviewDto].
extension SlotDeletionPreviewDtoPatterns on SlotDeletionPreviewDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SlotDeletionPreviewDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SlotDeletionPreviewDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SlotDeletionPreviewDto value)  $default,){
final _that = this;
switch (_that) {
case _SlotDeletionPreviewDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SlotDeletionPreviewDto value)?  $default,){
final _that = this;
switch (_that) {
case _SlotDeletionPreviewDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SlotDto slot,  List<SlotDeletionMemberDto> members,  String token,  String mode,  int status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SlotDeletionPreviewDto() when $default != null:
return $default(_that.slot,_that.members,_that.token,_that.mode,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SlotDto slot,  List<SlotDeletionMemberDto> members,  String token,  String mode,  int status)  $default,) {final _that = this;
switch (_that) {
case _SlotDeletionPreviewDto():
return $default(_that.slot,_that.members,_that.token,_that.mode,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SlotDto slot,  List<SlotDeletionMemberDto> members,  String token,  String mode,  int status)?  $default,) {final _that = this;
switch (_that) {
case _SlotDeletionPreviewDto() when $default != null:
return $default(_that.slot,_that.members,_that.token,_that.mode,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SlotDeletionPreviewDto extends SlotDeletionPreviewDto {
  const _SlotDeletionPreviewDto({required this.slot, final  List<SlotDeletionMemberDto> members = const <SlotDeletionMemberDto>[], required this.token, this.mode = "", this.status = 0}): _members = members,super._();
  factory _SlotDeletionPreviewDto.fromJson(Map<String, dynamic> json) => _$SlotDeletionPreviewDtoFromJson(json);

@override final  SlotDto slot;
 final  List<SlotDeletionMemberDto> _members;
@override@JsonKey() List<SlotDeletionMemberDto> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}

@override final  String token;
@override@JsonKey() final  String mode;
@override@JsonKey() final  int status;

/// Create a copy of SlotDeletionPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SlotDeletionPreviewDtoCopyWith<_SlotDeletionPreviewDto> get copyWith => __$SlotDeletionPreviewDtoCopyWithImpl<_SlotDeletionPreviewDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SlotDeletionPreviewDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SlotDeletionPreviewDto&&(identical(other.slot, slot) || other.slot == slot)&&const DeepCollectionEquality().equals(other._members, _members)&&(identical(other.token, token) || other.token == token)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slot,const DeepCollectionEquality().hash(_members),token,mode,status);

@override
String toString() {
  return 'SlotDeletionPreviewDto(slot: $slot, members: $members, token: $token, mode: $mode, status: $status)';
}


}

/// @nodoc
abstract mixin class _$SlotDeletionPreviewDtoCopyWith<$Res> implements $SlotDeletionPreviewDtoCopyWith<$Res> {
  factory _$SlotDeletionPreviewDtoCopyWith(_SlotDeletionPreviewDto value, $Res Function(_SlotDeletionPreviewDto) _then) = __$SlotDeletionPreviewDtoCopyWithImpl;
@override @useResult
$Res call({
 SlotDto slot, List<SlotDeletionMemberDto> members, String token, String mode, int status
});


@override $SlotDtoCopyWith<$Res> get slot;

}
/// @nodoc
class __$SlotDeletionPreviewDtoCopyWithImpl<$Res>
    implements _$SlotDeletionPreviewDtoCopyWith<$Res> {
  __$SlotDeletionPreviewDtoCopyWithImpl(this._self, this._then);

  final _SlotDeletionPreviewDto _self;
  final $Res Function(_SlotDeletionPreviewDto) _then;

/// Create a copy of SlotDeletionPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slot = null,Object? members = null,Object? token = null,Object? mode = null,Object? status = null,}) {
  return _then(_SlotDeletionPreviewDto(
slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as SlotDto,members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<SlotDeletionMemberDto>,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of SlotDeletionPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SlotDtoCopyWith<$Res> get slot {
  
  return $SlotDtoCopyWith<$Res>(_self.slot, (value) {
    return _then(_self.copyWith(slot: value));
  });
}
}


/// @nodoc
mixin _$SlotDeletionMemberDto {

 String get bookingId; String get customerName;
/// Create a copy of SlotDeletionMemberDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SlotDeletionMemberDtoCopyWith<SlotDeletionMemberDto> get copyWith => _$SlotDeletionMemberDtoCopyWithImpl<SlotDeletionMemberDto>(this as SlotDeletionMemberDto, _$identity);

  /// Serializes this SlotDeletionMemberDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SlotDeletionMemberDto&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.customerName, customerName) || other.customerName == customerName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bookingId,customerName);

@override
String toString() {
  return 'SlotDeletionMemberDto(bookingId: $bookingId, customerName: $customerName)';
}


}

/// @nodoc
abstract mixin class $SlotDeletionMemberDtoCopyWith<$Res>  {
  factory $SlotDeletionMemberDtoCopyWith(SlotDeletionMemberDto value, $Res Function(SlotDeletionMemberDto) _then) = _$SlotDeletionMemberDtoCopyWithImpl;
@useResult
$Res call({
 String bookingId, String customerName
});




}
/// @nodoc
class _$SlotDeletionMemberDtoCopyWithImpl<$Res>
    implements $SlotDeletionMemberDtoCopyWith<$Res> {
  _$SlotDeletionMemberDtoCopyWithImpl(this._self, this._then);

  final SlotDeletionMemberDto _self;
  final $Res Function(SlotDeletionMemberDto) _then;

/// Create a copy of SlotDeletionMemberDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookingId = null,Object? customerName = null,}) {
  return _then(_self.copyWith(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SlotDeletionMemberDto].
extension SlotDeletionMemberDtoPatterns on SlotDeletionMemberDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SlotDeletionMemberDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SlotDeletionMemberDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SlotDeletionMemberDto value)  $default,){
final _that = this;
switch (_that) {
case _SlotDeletionMemberDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SlotDeletionMemberDto value)?  $default,){
final _that = this;
switch (_that) {
case _SlotDeletionMemberDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String bookingId,  String customerName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SlotDeletionMemberDto() when $default != null:
return $default(_that.bookingId,_that.customerName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String bookingId,  String customerName)  $default,) {final _that = this;
switch (_that) {
case _SlotDeletionMemberDto():
return $default(_that.bookingId,_that.customerName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String bookingId,  String customerName)?  $default,) {final _that = this;
switch (_that) {
case _SlotDeletionMemberDto() when $default != null:
return $default(_that.bookingId,_that.customerName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SlotDeletionMemberDto implements SlotDeletionMemberDto {
  const _SlotDeletionMemberDto({required this.bookingId, this.customerName = ""});
  factory _SlotDeletionMemberDto.fromJson(Map<String, dynamic> json) => _$SlotDeletionMemberDtoFromJson(json);

@override final  String bookingId;
@override@JsonKey() final  String customerName;

/// Create a copy of SlotDeletionMemberDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SlotDeletionMemberDtoCopyWith<_SlotDeletionMemberDto> get copyWith => __$SlotDeletionMemberDtoCopyWithImpl<_SlotDeletionMemberDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SlotDeletionMemberDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SlotDeletionMemberDto&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.customerName, customerName) || other.customerName == customerName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bookingId,customerName);

@override
String toString() {
  return 'SlotDeletionMemberDto(bookingId: $bookingId, customerName: $customerName)';
}


}

/// @nodoc
abstract mixin class _$SlotDeletionMemberDtoCopyWith<$Res> implements $SlotDeletionMemberDtoCopyWith<$Res> {
  factory _$SlotDeletionMemberDtoCopyWith(_SlotDeletionMemberDto value, $Res Function(_SlotDeletionMemberDto) _then) = __$SlotDeletionMemberDtoCopyWithImpl;
@override @useResult
$Res call({
 String bookingId, String customerName
});




}
/// @nodoc
class __$SlotDeletionMemberDtoCopyWithImpl<$Res>
    implements _$SlotDeletionMemberDtoCopyWith<$Res> {
  __$SlotDeletionMemberDtoCopyWithImpl(this._self, this._then);

  final _SlotDeletionMemberDto _self;
  final $Res Function(_SlotDeletionMemberDto) _then;

/// Create a copy of SlotDeletionMemberDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? customerName = null,}) {
  return _then(_SlotDeletionMemberDto(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
