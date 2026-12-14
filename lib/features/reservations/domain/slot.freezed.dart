// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'slot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Slot {

 int get loadId; String get planeNo; DateTime get startAt; DateTime get endAt;/// 双人伞名额 / 摄影师名额。
 int get capacity; int get cameraCapacity;/// 1 开放预约，2 关闭（只停止新预约，不影响已有预约）。
 int get status;/// 价格日类型，见 [PricingDayType]。
 int get pricingDayType; int get revision; int get bookedPeople; int get bookedCamera; String? get baseId; String? get aircraftId; String? get baseName; String? get aircraftName;
/// Create a copy of Slot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SlotCopyWith<Slot> get copyWith => _$SlotCopyWithImpl<Slot>(this as Slot, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Slot&&(identical(other.loadId, loadId) || other.loadId == loadId)&&(identical(other.planeNo, planeNo) || other.planeNo == planeNo)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.cameraCapacity, cameraCapacity) || other.cameraCapacity == cameraCapacity)&&(identical(other.status, status) || other.status == status)&&(identical(other.pricingDayType, pricingDayType) || other.pricingDayType == pricingDayType)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.bookedPeople, bookedPeople) || other.bookedPeople == bookedPeople)&&(identical(other.bookedCamera, bookedCamera) || other.bookedCamera == bookedCamera)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.aircraftId, aircraftId) || other.aircraftId == aircraftId)&&(identical(other.baseName, baseName) || other.baseName == baseName)&&(identical(other.aircraftName, aircraftName) || other.aircraftName == aircraftName));
}


@override
int get hashCode => Object.hash(runtimeType,loadId,planeNo,startAt,endAt,capacity,cameraCapacity,status,pricingDayType,revision,bookedPeople,bookedCamera,baseId,aircraftId,baseName,aircraftName);

@override
String toString() {
  return 'Slot(loadId: $loadId, planeNo: $planeNo, startAt: $startAt, endAt: $endAt, capacity: $capacity, cameraCapacity: $cameraCapacity, status: $status, pricingDayType: $pricingDayType, revision: $revision, bookedPeople: $bookedPeople, bookedCamera: $bookedCamera, baseId: $baseId, aircraftId: $aircraftId, baseName: $baseName, aircraftName: $aircraftName)';
}


}

/// @nodoc
abstract mixin class $SlotCopyWith<$Res>  {
  factory $SlotCopyWith(Slot value, $Res Function(Slot) _then) = _$SlotCopyWithImpl;
@useResult
$Res call({
 int loadId, String planeNo, DateTime startAt, DateTime endAt, int capacity, int cameraCapacity, int status, int pricingDayType, int revision, int bookedPeople, int bookedCamera, String? baseId, String? aircraftId, String? baseName, String? aircraftName
});




}
/// @nodoc
class _$SlotCopyWithImpl<$Res>
    implements $SlotCopyWith<$Res> {
  _$SlotCopyWithImpl(this._self, this._then);

  final Slot _self;
  final $Res Function(Slot) _then;

/// Create a copy of Slot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadId = null,Object? planeNo = null,Object? startAt = null,Object? endAt = null,Object? capacity = null,Object? cameraCapacity = null,Object? status = null,Object? pricingDayType = null,Object? revision = null,Object? bookedPeople = null,Object? bookedCamera = null,Object? baseId = freezed,Object? aircraftId = freezed,Object? baseName = freezed,Object? aircraftName = freezed,}) {
  return _then(_self.copyWith(
loadId: null == loadId ? _self.loadId : loadId // ignore: cast_nullable_to_non_nullable
as int,planeNo: null == planeNo ? _self.planeNo : planeNo // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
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


/// Adds pattern-matching-related methods to [Slot].
extension SlotPatterns on Slot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Slot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Slot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Slot value)  $default,){
final _that = this;
switch (_that) {
case _Slot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Slot value)?  $default,){
final _that = this;
switch (_that) {
case _Slot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int loadId,  String planeNo,  DateTime startAt,  DateTime endAt,  int capacity,  int cameraCapacity,  int status,  int pricingDayType,  int revision,  int bookedPeople,  int bookedCamera,  String? baseId,  String? aircraftId,  String? baseName,  String? aircraftName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Slot() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int loadId,  String planeNo,  DateTime startAt,  DateTime endAt,  int capacity,  int cameraCapacity,  int status,  int pricingDayType,  int revision,  int bookedPeople,  int bookedCamera,  String? baseId,  String? aircraftId,  String? baseName,  String? aircraftName)  $default,) {final _that = this;
switch (_that) {
case _Slot():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int loadId,  String planeNo,  DateTime startAt,  DateTime endAt,  int capacity,  int cameraCapacity,  int status,  int pricingDayType,  int revision,  int bookedPeople,  int bookedCamera,  String? baseId,  String? aircraftId,  String? baseName,  String? aircraftName)?  $default,) {final _that = this;
switch (_that) {
case _Slot() when $default != null:
return $default(_that.loadId,_that.planeNo,_that.startAt,_that.endAt,_that.capacity,_that.cameraCapacity,_that.status,_that.pricingDayType,_that.revision,_that.bookedPeople,_that.bookedCamera,_that.baseId,_that.aircraftId,_that.baseName,_that.aircraftName);case _:
  return null;

}
}

}

/// @nodoc


class _Slot extends Slot {
  const _Slot({required this.loadId, required this.planeNo, required this.startAt, required this.endAt, required this.capacity, required this.cameraCapacity, required this.status, required this.pricingDayType, required this.revision, required this.bookedPeople, required this.bookedCamera, this.baseId, this.aircraftId, this.baseName, this.aircraftName}): super._();
  

@override final  int loadId;
@override final  String planeNo;
@override final  DateTime startAt;
@override final  DateTime endAt;
/// 双人伞名额 / 摄影师名额。
@override final  int capacity;
@override final  int cameraCapacity;
/// 1 开放预约，2 关闭（只停止新预约，不影响已有预约）。
@override final  int status;
/// 价格日类型，见 [PricingDayType]。
@override final  int pricingDayType;
@override final  int revision;
@override final  int bookedPeople;
@override final  int bookedCamera;
@override final  String? baseId;
@override final  String? aircraftId;
@override final  String? baseName;
@override final  String? aircraftName;

/// Create a copy of Slot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SlotCopyWith<_Slot> get copyWith => __$SlotCopyWithImpl<_Slot>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Slot&&(identical(other.loadId, loadId) || other.loadId == loadId)&&(identical(other.planeNo, planeNo) || other.planeNo == planeNo)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.cameraCapacity, cameraCapacity) || other.cameraCapacity == cameraCapacity)&&(identical(other.status, status) || other.status == status)&&(identical(other.pricingDayType, pricingDayType) || other.pricingDayType == pricingDayType)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.bookedPeople, bookedPeople) || other.bookedPeople == bookedPeople)&&(identical(other.bookedCamera, bookedCamera) || other.bookedCamera == bookedCamera)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.aircraftId, aircraftId) || other.aircraftId == aircraftId)&&(identical(other.baseName, baseName) || other.baseName == baseName)&&(identical(other.aircraftName, aircraftName) || other.aircraftName == aircraftName));
}


@override
int get hashCode => Object.hash(runtimeType,loadId,planeNo,startAt,endAt,capacity,cameraCapacity,status,pricingDayType,revision,bookedPeople,bookedCamera,baseId,aircraftId,baseName,aircraftName);

@override
String toString() {
  return 'Slot(loadId: $loadId, planeNo: $planeNo, startAt: $startAt, endAt: $endAt, capacity: $capacity, cameraCapacity: $cameraCapacity, status: $status, pricingDayType: $pricingDayType, revision: $revision, bookedPeople: $bookedPeople, bookedCamera: $bookedCamera, baseId: $baseId, aircraftId: $aircraftId, baseName: $baseName, aircraftName: $aircraftName)';
}


}

/// @nodoc
abstract mixin class _$SlotCopyWith<$Res> implements $SlotCopyWith<$Res> {
  factory _$SlotCopyWith(_Slot value, $Res Function(_Slot) _then) = __$SlotCopyWithImpl;
@override @useResult
$Res call({
 int loadId, String planeNo, DateTime startAt, DateTime endAt, int capacity, int cameraCapacity, int status, int pricingDayType, int revision, int bookedPeople, int bookedCamera, String? baseId, String? aircraftId, String? baseName, String? aircraftName
});




}
/// @nodoc
class __$SlotCopyWithImpl<$Res>
    implements _$SlotCopyWith<$Res> {
  __$SlotCopyWithImpl(this._self, this._then);

  final _Slot _self;
  final $Res Function(_Slot) _then;

/// Create a copy of Slot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadId = null,Object? planeNo = null,Object? startAt = null,Object? endAt = null,Object? capacity = null,Object? cameraCapacity = null,Object? status = null,Object? pricingDayType = null,Object? revision = null,Object? bookedPeople = null,Object? bookedCamera = null,Object? baseId = freezed,Object? aircraftId = freezed,Object? baseName = freezed,Object? aircraftName = freezed,}) {
  return _then(_Slot(
loadId: null == loadId ? _self.loadId : loadId // ignore: cast_nullable_to_non_nullable
as int,planeNo: null == planeNo ? _self.planeNo : planeNo // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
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
mixin _$SlotDraft {

 String get planeNo; DateTime get startAt; DateTime get endAt; int get capacity; int get cameraCapacity; bool get open; int get pricingDayType; int get revision; String? get baseId; String? get aircraftId;
/// Create a copy of SlotDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SlotDraftCopyWith<SlotDraft> get copyWith => _$SlotDraftCopyWithImpl<SlotDraft>(this as SlotDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SlotDraft&&(identical(other.planeNo, planeNo) || other.planeNo == planeNo)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.cameraCapacity, cameraCapacity) || other.cameraCapacity == cameraCapacity)&&(identical(other.open, open) || other.open == open)&&(identical(other.pricingDayType, pricingDayType) || other.pricingDayType == pricingDayType)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.aircraftId, aircraftId) || other.aircraftId == aircraftId));
}


@override
int get hashCode => Object.hash(runtimeType,planeNo,startAt,endAt,capacity,cameraCapacity,open,pricingDayType,revision,baseId,aircraftId);

@override
String toString() {
  return 'SlotDraft(planeNo: $planeNo, startAt: $startAt, endAt: $endAt, capacity: $capacity, cameraCapacity: $cameraCapacity, open: $open, pricingDayType: $pricingDayType, revision: $revision, baseId: $baseId, aircraftId: $aircraftId)';
}


}

/// @nodoc
abstract mixin class $SlotDraftCopyWith<$Res>  {
  factory $SlotDraftCopyWith(SlotDraft value, $Res Function(SlotDraft) _then) = _$SlotDraftCopyWithImpl;
@useResult
$Res call({
 String planeNo, DateTime startAt, DateTime endAt, int capacity, int cameraCapacity, bool open, int pricingDayType, int revision, String? baseId, String? aircraftId
});




}
/// @nodoc
class _$SlotDraftCopyWithImpl<$Res>
    implements $SlotDraftCopyWith<$Res> {
  _$SlotDraftCopyWithImpl(this._self, this._then);

  final SlotDraft _self;
  final $Res Function(SlotDraft) _then;

/// Create a copy of SlotDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? planeNo = null,Object? startAt = null,Object? endAt = null,Object? capacity = null,Object? cameraCapacity = null,Object? open = null,Object? pricingDayType = null,Object? revision = null,Object? baseId = freezed,Object? aircraftId = freezed,}) {
  return _then(_self.copyWith(
planeNo: null == planeNo ? _self.planeNo : planeNo // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,cameraCapacity: null == cameraCapacity ? _self.cameraCapacity : cameraCapacity // ignore: cast_nullable_to_non_nullable
as int,open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as bool,pricingDayType: null == pricingDayType ? _self.pricingDayType : pricingDayType // ignore: cast_nullable_to_non_nullable
as int,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,baseId: freezed == baseId ? _self.baseId : baseId // ignore: cast_nullable_to_non_nullable
as String?,aircraftId: freezed == aircraftId ? _self.aircraftId : aircraftId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SlotDraft].
extension SlotDraftPatterns on SlotDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SlotDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SlotDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SlotDraft value)  $default,){
final _that = this;
switch (_that) {
case _SlotDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SlotDraft value)?  $default,){
final _that = this;
switch (_that) {
case _SlotDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String planeNo,  DateTime startAt,  DateTime endAt,  int capacity,  int cameraCapacity,  bool open,  int pricingDayType,  int revision,  String? baseId,  String? aircraftId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SlotDraft() when $default != null:
return $default(_that.planeNo,_that.startAt,_that.endAt,_that.capacity,_that.cameraCapacity,_that.open,_that.pricingDayType,_that.revision,_that.baseId,_that.aircraftId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String planeNo,  DateTime startAt,  DateTime endAt,  int capacity,  int cameraCapacity,  bool open,  int pricingDayType,  int revision,  String? baseId,  String? aircraftId)  $default,) {final _that = this;
switch (_that) {
case _SlotDraft():
return $default(_that.planeNo,_that.startAt,_that.endAt,_that.capacity,_that.cameraCapacity,_that.open,_that.pricingDayType,_that.revision,_that.baseId,_that.aircraftId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String planeNo,  DateTime startAt,  DateTime endAt,  int capacity,  int cameraCapacity,  bool open,  int pricingDayType,  int revision,  String? baseId,  String? aircraftId)?  $default,) {final _that = this;
switch (_that) {
case _SlotDraft() when $default != null:
return $default(_that.planeNo,_that.startAt,_that.endAt,_that.capacity,_that.cameraCapacity,_that.open,_that.pricingDayType,_that.revision,_that.baseId,_that.aircraftId);case _:
  return null;

}
}

}

/// @nodoc


class _SlotDraft implements SlotDraft {
  const _SlotDraft({required this.planeNo, required this.startAt, required this.endAt, required this.capacity, required this.cameraCapacity, required this.open, required this.pricingDayType, required this.revision, this.baseId, this.aircraftId});
  

@override final  String planeNo;
@override final  DateTime startAt;
@override final  DateTime endAt;
@override final  int capacity;
@override final  int cameraCapacity;
@override final  bool open;
@override final  int pricingDayType;
@override final  int revision;
@override final  String? baseId;
@override final  String? aircraftId;

/// Create a copy of SlotDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SlotDraftCopyWith<_SlotDraft> get copyWith => __$SlotDraftCopyWithImpl<_SlotDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SlotDraft&&(identical(other.planeNo, planeNo) || other.planeNo == planeNo)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.cameraCapacity, cameraCapacity) || other.cameraCapacity == cameraCapacity)&&(identical(other.open, open) || other.open == open)&&(identical(other.pricingDayType, pricingDayType) || other.pricingDayType == pricingDayType)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.baseId, baseId) || other.baseId == baseId)&&(identical(other.aircraftId, aircraftId) || other.aircraftId == aircraftId));
}


@override
int get hashCode => Object.hash(runtimeType,planeNo,startAt,endAt,capacity,cameraCapacity,open,pricingDayType,revision,baseId,aircraftId);

@override
String toString() {
  return 'SlotDraft(planeNo: $planeNo, startAt: $startAt, endAt: $endAt, capacity: $capacity, cameraCapacity: $cameraCapacity, open: $open, pricingDayType: $pricingDayType, revision: $revision, baseId: $baseId, aircraftId: $aircraftId)';
}


}

/// @nodoc
abstract mixin class _$SlotDraftCopyWith<$Res> implements $SlotDraftCopyWith<$Res> {
  factory _$SlotDraftCopyWith(_SlotDraft value, $Res Function(_SlotDraft) _then) = __$SlotDraftCopyWithImpl;
@override @useResult
$Res call({
 String planeNo, DateTime startAt, DateTime endAt, int capacity, int cameraCapacity, bool open, int pricingDayType, int revision, String? baseId, String? aircraftId
});




}
/// @nodoc
class __$SlotDraftCopyWithImpl<$Res>
    implements _$SlotDraftCopyWith<$Res> {
  __$SlotDraftCopyWithImpl(this._self, this._then);

  final _SlotDraft _self;
  final $Res Function(_SlotDraft) _then;

/// Create a copy of SlotDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? planeNo = null,Object? startAt = null,Object? endAt = null,Object? capacity = null,Object? cameraCapacity = null,Object? open = null,Object? pricingDayType = null,Object? revision = null,Object? baseId = freezed,Object? aircraftId = freezed,}) {
  return _then(_SlotDraft(
planeNo: null == planeNo ? _self.planeNo : planeNo // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,cameraCapacity: null == cameraCapacity ? _self.cameraCapacity : cameraCapacity // ignore: cast_nullable_to_non_nullable
as int,open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as bool,pricingDayType: null == pricingDayType ? _self.pricingDayType : pricingDayType // ignore: cast_nullable_to_non_nullable
as int,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,baseId: freezed == baseId ? _self.baseId : baseId // ignore: cast_nullable_to_non_nullable
as String?,aircraftId: freezed == aircraftId ? _self.aircraftId : aircraftId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
