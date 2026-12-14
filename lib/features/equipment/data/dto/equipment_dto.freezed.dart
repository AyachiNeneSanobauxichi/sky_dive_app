// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'equipment_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GearDocumentDto {

 String get id; String get name; String get type; int? get byteSize; String? get sha256;
/// Create a copy of GearDocumentDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearDocumentDtoCopyWith<GearDocumentDto> get copyWith => _$GearDocumentDtoCopyWithImpl<GearDocumentDto>(this as GearDocumentDto, _$identity);

  /// Serializes this GearDocumentDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearDocumentDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize)&&(identical(other.sha256, sha256) || other.sha256 == sha256));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,type,byteSize,sha256);

@override
String toString() {
  return 'GearDocumentDto(id: $id, name: $name, type: $type, byteSize: $byteSize, sha256: $sha256)';
}


}

/// @nodoc
abstract mixin class $GearDocumentDtoCopyWith<$Res>  {
  factory $GearDocumentDtoCopyWith(GearDocumentDto value, $Res Function(GearDocumentDto) _then) = _$GearDocumentDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String type, int? byteSize, String? sha256
});




}
/// @nodoc
class _$GearDocumentDtoCopyWithImpl<$Res>
    implements $GearDocumentDtoCopyWith<$Res> {
  _$GearDocumentDtoCopyWithImpl(this._self, this._then);

  final GearDocumentDto _self;
  final $Res Function(GearDocumentDto) _then;

/// Create a copy of GearDocumentDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? type = null,Object? byteSize = freezed,Object? sha256 = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,byteSize: freezed == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int?,sha256: freezed == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GearDocumentDto].
extension GearDocumentDtoPatterns on GearDocumentDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GearDocumentDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GearDocumentDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GearDocumentDto value)  $default,){
final _that = this;
switch (_that) {
case _GearDocumentDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GearDocumentDto value)?  $default,){
final _that = this;
switch (_that) {
case _GearDocumentDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String type,  int? byteSize,  String? sha256)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GearDocumentDto() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.byteSize,_that.sha256);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String type,  int? byteSize,  String? sha256)  $default,) {final _that = this;
switch (_that) {
case _GearDocumentDto():
return $default(_that.id,_that.name,_that.type,_that.byteSize,_that.sha256);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String type,  int? byteSize,  String? sha256)?  $default,) {final _that = this;
switch (_that) {
case _GearDocumentDto() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.byteSize,_that.sha256);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GearDocumentDto extends GearDocumentDto {
  const _GearDocumentDto({required this.id, required this.name, required this.type, this.byteSize, this.sha256}): super._();
  factory _GearDocumentDto.fromJson(Map<String, dynamic> json) => _$GearDocumentDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String type;
@override final  int? byteSize;
@override final  String? sha256;

/// Create a copy of GearDocumentDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearDocumentDtoCopyWith<_GearDocumentDto> get copyWith => __$GearDocumentDtoCopyWithImpl<_GearDocumentDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GearDocumentDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GearDocumentDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize)&&(identical(other.sha256, sha256) || other.sha256 == sha256));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,type,byteSize,sha256);

@override
String toString() {
  return 'GearDocumentDto(id: $id, name: $name, type: $type, byteSize: $byteSize, sha256: $sha256)';
}


}

/// @nodoc
abstract mixin class _$GearDocumentDtoCopyWith<$Res> implements $GearDocumentDtoCopyWith<$Res> {
  factory _$GearDocumentDtoCopyWith(_GearDocumentDto value, $Res Function(_GearDocumentDto) _then) = __$GearDocumentDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String type, int? byteSize, String? sha256
});




}
/// @nodoc
class __$GearDocumentDtoCopyWithImpl<$Res>
    implements _$GearDocumentDtoCopyWith<$Res> {
  __$GearDocumentDtoCopyWithImpl(this._self, this._then);

  final _GearDocumentDto _self;
  final $Res Function(_GearDocumentDto) _then;

/// Create a copy of GearDocumentDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,Object? byteSize = freezed,Object? sha256 = freezed,}) {
  return _then(_GearDocumentDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,byteSize: freezed == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int?,sha256: freezed == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MainPoolItemDto {

 String get id; String get brand; num get size; String? get remarks; bool get available; bool get included; String get status; int get revision; int get packingToday; String? get lastPackedAt; String? get lastPackedBy; String? get rigName; GearDocumentDto? get containerPhoto;
/// Create a copy of MainPoolItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MainPoolItemDtoCopyWith<MainPoolItemDto> get copyWith => _$MainPoolItemDtoCopyWithImpl<MainPoolItemDto>(this as MainPoolItemDto, _$identity);

  /// Serializes this MainPoolItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MainPoolItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.size, size) || other.size == size)&&(identical(other.remarks, remarks) || other.remarks == remarks)&&(identical(other.available, available) || other.available == available)&&(identical(other.included, included) || other.included == included)&&(identical(other.status, status) || other.status == status)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.packingToday, packingToday) || other.packingToday == packingToday)&&(identical(other.lastPackedAt, lastPackedAt) || other.lastPackedAt == lastPackedAt)&&(identical(other.lastPackedBy, lastPackedBy) || other.lastPackedBy == lastPackedBy)&&(identical(other.rigName, rigName) || other.rigName == rigName)&&(identical(other.containerPhoto, containerPhoto) || other.containerPhoto == containerPhoto));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,brand,size,remarks,available,included,status,revision,packingToday,lastPackedAt,lastPackedBy,rigName,containerPhoto);

@override
String toString() {
  return 'MainPoolItemDto(id: $id, brand: $brand, size: $size, remarks: $remarks, available: $available, included: $included, status: $status, revision: $revision, packingToday: $packingToday, lastPackedAt: $lastPackedAt, lastPackedBy: $lastPackedBy, rigName: $rigName, containerPhoto: $containerPhoto)';
}


}

/// @nodoc
abstract mixin class $MainPoolItemDtoCopyWith<$Res>  {
  factory $MainPoolItemDtoCopyWith(MainPoolItemDto value, $Res Function(MainPoolItemDto) _then) = _$MainPoolItemDtoCopyWithImpl;
@useResult
$Res call({
 String id, String brand, num size, String? remarks, bool available, bool included, String status, int revision, int packingToday, String? lastPackedAt, String? lastPackedBy, String? rigName, GearDocumentDto? containerPhoto
});


$GearDocumentDtoCopyWith<$Res>? get containerPhoto;

}
/// @nodoc
class _$MainPoolItemDtoCopyWithImpl<$Res>
    implements $MainPoolItemDtoCopyWith<$Res> {
  _$MainPoolItemDtoCopyWithImpl(this._self, this._then);

  final MainPoolItemDto _self;
  final $Res Function(MainPoolItemDto) _then;

/// Create a copy of MainPoolItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? brand = null,Object? size = null,Object? remarks = freezed,Object? available = null,Object? included = null,Object? status = null,Object? revision = null,Object? packingToday = null,Object? lastPackedAt = freezed,Object? lastPackedBy = freezed,Object? rigName = freezed,Object? containerPhoto = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as num,remarks: freezed == remarks ? _self.remarks : remarks // ignore: cast_nullable_to_non_nullable
as String?,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,included: null == included ? _self.included : included // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,packingToday: null == packingToday ? _self.packingToday : packingToday // ignore: cast_nullable_to_non_nullable
as int,lastPackedAt: freezed == lastPackedAt ? _self.lastPackedAt : lastPackedAt // ignore: cast_nullable_to_non_nullable
as String?,lastPackedBy: freezed == lastPackedBy ? _self.lastPackedBy : lastPackedBy // ignore: cast_nullable_to_non_nullable
as String?,rigName: freezed == rigName ? _self.rigName : rigName // ignore: cast_nullable_to_non_nullable
as String?,containerPhoto: freezed == containerPhoto ? _self.containerPhoto : containerPhoto // ignore: cast_nullable_to_non_nullable
as GearDocumentDto?,
  ));
}
/// Create a copy of MainPoolItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearDocumentDtoCopyWith<$Res>? get containerPhoto {
    if (_self.containerPhoto == null) {
    return null;
  }

  return $GearDocumentDtoCopyWith<$Res>(_self.containerPhoto!, (value) {
    return _then(_self.copyWith(containerPhoto: value));
  });
}
}


/// Adds pattern-matching-related methods to [MainPoolItemDto].
extension MainPoolItemDtoPatterns on MainPoolItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MainPoolItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MainPoolItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MainPoolItemDto value)  $default,){
final _that = this;
switch (_that) {
case _MainPoolItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MainPoolItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _MainPoolItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String brand,  num size,  String? remarks,  bool available,  bool included,  String status,  int revision,  int packingToday,  String? lastPackedAt,  String? lastPackedBy,  String? rigName,  GearDocumentDto? containerPhoto)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MainPoolItemDto() when $default != null:
return $default(_that.id,_that.brand,_that.size,_that.remarks,_that.available,_that.included,_that.status,_that.revision,_that.packingToday,_that.lastPackedAt,_that.lastPackedBy,_that.rigName,_that.containerPhoto);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String brand,  num size,  String? remarks,  bool available,  bool included,  String status,  int revision,  int packingToday,  String? lastPackedAt,  String? lastPackedBy,  String? rigName,  GearDocumentDto? containerPhoto)  $default,) {final _that = this;
switch (_that) {
case _MainPoolItemDto():
return $default(_that.id,_that.brand,_that.size,_that.remarks,_that.available,_that.included,_that.status,_that.revision,_that.packingToday,_that.lastPackedAt,_that.lastPackedBy,_that.rigName,_that.containerPhoto);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String brand,  num size,  String? remarks,  bool available,  bool included,  String status,  int revision,  int packingToday,  String? lastPackedAt,  String? lastPackedBy,  String? rigName,  GearDocumentDto? containerPhoto)?  $default,) {final _that = this;
switch (_that) {
case _MainPoolItemDto() when $default != null:
return $default(_that.id,_that.brand,_that.size,_that.remarks,_that.available,_that.included,_that.status,_that.revision,_that.packingToday,_that.lastPackedAt,_that.lastPackedBy,_that.rigName,_that.containerPhoto);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MainPoolItemDto extends MainPoolItemDto {
  const _MainPoolItemDto({required this.id, this.brand = "", this.size = 0, this.remarks, required this.available, required this.included, required this.status, required this.revision, this.packingToday = 0, this.lastPackedAt, this.lastPackedBy, this.rigName, this.containerPhoto}): super._();
  factory _MainPoolItemDto.fromJson(Map<String, dynamic> json) => _$MainPoolItemDtoFromJson(json);

@override final  String id;
@override@JsonKey() final  String brand;
@override@JsonKey() final  num size;
@override final  String? remarks;
@override final  bool available;
@override final  bool included;
@override final  String status;
@override final  int revision;
@override@JsonKey() final  int packingToday;
@override final  String? lastPackedAt;
@override final  String? lastPackedBy;
@override final  String? rigName;
@override final  GearDocumentDto? containerPhoto;

/// Create a copy of MainPoolItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MainPoolItemDtoCopyWith<_MainPoolItemDto> get copyWith => __$MainPoolItemDtoCopyWithImpl<_MainPoolItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MainPoolItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MainPoolItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.size, size) || other.size == size)&&(identical(other.remarks, remarks) || other.remarks == remarks)&&(identical(other.available, available) || other.available == available)&&(identical(other.included, included) || other.included == included)&&(identical(other.status, status) || other.status == status)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.packingToday, packingToday) || other.packingToday == packingToday)&&(identical(other.lastPackedAt, lastPackedAt) || other.lastPackedAt == lastPackedAt)&&(identical(other.lastPackedBy, lastPackedBy) || other.lastPackedBy == lastPackedBy)&&(identical(other.rigName, rigName) || other.rigName == rigName)&&(identical(other.containerPhoto, containerPhoto) || other.containerPhoto == containerPhoto));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,brand,size,remarks,available,included,status,revision,packingToday,lastPackedAt,lastPackedBy,rigName,containerPhoto);

@override
String toString() {
  return 'MainPoolItemDto(id: $id, brand: $brand, size: $size, remarks: $remarks, available: $available, included: $included, status: $status, revision: $revision, packingToday: $packingToday, lastPackedAt: $lastPackedAt, lastPackedBy: $lastPackedBy, rigName: $rigName, containerPhoto: $containerPhoto)';
}


}

/// @nodoc
abstract mixin class _$MainPoolItemDtoCopyWith<$Res> implements $MainPoolItemDtoCopyWith<$Res> {
  factory _$MainPoolItemDtoCopyWith(_MainPoolItemDto value, $Res Function(_MainPoolItemDto) _then) = __$MainPoolItemDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String brand, num size, String? remarks, bool available, bool included, String status, int revision, int packingToday, String? lastPackedAt, String? lastPackedBy, String? rigName, GearDocumentDto? containerPhoto
});


@override $GearDocumentDtoCopyWith<$Res>? get containerPhoto;

}
/// @nodoc
class __$MainPoolItemDtoCopyWithImpl<$Res>
    implements _$MainPoolItemDtoCopyWith<$Res> {
  __$MainPoolItemDtoCopyWithImpl(this._self, this._then);

  final _MainPoolItemDto _self;
  final $Res Function(_MainPoolItemDto) _then;

/// Create a copy of MainPoolItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? brand = null,Object? size = null,Object? remarks = freezed,Object? available = null,Object? included = null,Object? status = null,Object? revision = null,Object? packingToday = null,Object? lastPackedAt = freezed,Object? lastPackedBy = freezed,Object? rigName = freezed,Object? containerPhoto = freezed,}) {
  return _then(_MainPoolItemDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as num,remarks: freezed == remarks ? _self.remarks : remarks // ignore: cast_nullable_to_non_nullable
as String?,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,included: null == included ? _self.included : included // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,packingToday: null == packingToday ? _self.packingToday : packingToday // ignore: cast_nullable_to_non_nullable
as int,lastPackedAt: freezed == lastPackedAt ? _self.lastPackedAt : lastPackedAt // ignore: cast_nullable_to_non_nullable
as String?,lastPackedBy: freezed == lastPackedBy ? _self.lastPackedBy : lastPackedBy // ignore: cast_nullable_to_non_nullable
as String?,rigName: freezed == rigName ? _self.rigName : rigName // ignore: cast_nullable_to_non_nullable
as String?,containerPhoto: freezed == containerPhoto ? _self.containerPhoto : containerPhoto // ignore: cast_nullable_to_non_nullable
as GearDocumentDto?,
  ));
}

/// Create a copy of MainPoolItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearDocumentDtoCopyWith<$Res>? get containerPhoto {
    if (_self.containerPhoto == null) {
    return null;
  }

  return $GearDocumentDtoCopyWith<$Res>(_self.containerPhoto!, (value) {
    return _then(_self.copyWith(containerPhoto: value));
  });
}
}


/// @nodoc
mixin _$PackingCountDto {

 String get accountId; String get name; int get count;
/// Create a copy of PackingCountDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PackingCountDtoCopyWith<PackingCountDto> get copyWith => _$PackingCountDtoCopyWithImpl<PackingCountDto>(this as PackingCountDto, _$identity);

  /// Serializes this PackingCountDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PackingCountDto&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accountId,name,count);

@override
String toString() {
  return 'PackingCountDto(accountId: $accountId, name: $name, count: $count)';
}


}

/// @nodoc
abstract mixin class $PackingCountDtoCopyWith<$Res>  {
  factory $PackingCountDtoCopyWith(PackingCountDto value, $Res Function(PackingCountDto) _then) = _$PackingCountDtoCopyWithImpl;
@useResult
$Res call({
 String accountId, String name, int count
});




}
/// @nodoc
class _$PackingCountDtoCopyWithImpl<$Res>
    implements $PackingCountDtoCopyWith<$Res> {
  _$PackingCountDtoCopyWithImpl(this._self, this._then);

  final PackingCountDto _self;
  final $Res Function(PackingCountDto) _then;

/// Create a copy of PackingCountDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountId = null,Object? name = null,Object? count = null,}) {
  return _then(_self.copyWith(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PackingCountDto].
extension PackingCountDtoPatterns on PackingCountDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PackingCountDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PackingCountDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PackingCountDto value)  $default,){
final _that = this;
switch (_that) {
case _PackingCountDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PackingCountDto value)?  $default,){
final _that = this;
switch (_that) {
case _PackingCountDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accountId,  String name,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PackingCountDto() when $default != null:
return $default(_that.accountId,_that.name,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accountId,  String name,  int count)  $default,) {final _that = this;
switch (_that) {
case _PackingCountDto():
return $default(_that.accountId,_that.name,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accountId,  String name,  int count)?  $default,) {final _that = this;
switch (_that) {
case _PackingCountDto() when $default != null:
return $default(_that.accountId,_that.name,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PackingCountDto extends PackingCountDto {
  const _PackingCountDto({required this.accountId, required this.name, required this.count}): super._();
  factory _PackingCountDto.fromJson(Map<String, dynamic> json) => _$PackingCountDtoFromJson(json);

@override final  String accountId;
@override final  String name;
@override final  int count;

/// Create a copy of PackingCountDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PackingCountDtoCopyWith<_PackingCountDto> get copyWith => __$PackingCountDtoCopyWithImpl<_PackingCountDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PackingCountDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PackingCountDto&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accountId,name,count);

@override
String toString() {
  return 'PackingCountDto(accountId: $accountId, name: $name, count: $count)';
}


}

/// @nodoc
abstract mixin class _$PackingCountDtoCopyWith<$Res> implements $PackingCountDtoCopyWith<$Res> {
  factory _$PackingCountDtoCopyWith(_PackingCountDto value, $Res Function(_PackingCountDto) _then) = __$PackingCountDtoCopyWithImpl;
@override @useResult
$Res call({
 String accountId, String name, int count
});




}
/// @nodoc
class __$PackingCountDtoCopyWithImpl<$Res>
    implements _$PackingCountDtoCopyWith<$Res> {
  __$PackingCountDtoCopyWithImpl(this._self, this._then);

  final _PackingCountDto _self;
  final $Res Function(_PackingCountDto) _then;

/// Create a copy of PackingCountDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountId = null,Object? name = null,Object? count = null,}) {
  return _then(_PackingCountDto(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$GearSubmissionDto {

@JsonKey(name: "rig_name") String? get rigName;@JsonKey(name: "main_canopy_brand") String get mainCanopyBrand;@JsonKey(name: "main_canopy_size") num get mainCanopySize;@JsonKey(name: "main_canopy_dom") String? get mainCanopyDom;@JsonKey(name: "reserve_parachute_brand") String? get reserveParachuteBrand;@JsonKey(name: "reserve_parachute_size") num? get reserveParachuteSize;@JsonKey(name: "reserve_parachute_dom") String? get reserveParachuteDom;@JsonKey(name: "aad_brand") String? get aadBrand;@JsonKey(name: "aad_dom") String? get aadDom;@JsonKey(name: "last_repack_date") String? get lastRepackDate;@JsonKey(name: "main_canopy_use_count") int? get mainCanopyUseCount;@JsonKey(name: "reserve_use_count") int? get reserveUseCount;@JsonKey(name: "reserve_repack_count") int? get reserveRepackCount;@JsonKey(name: "aad_use_count") int? get aadUseCount;@JsonKey(name: "aad_maintenance_date") String? get aadMaintenanceDate;@JsonKey(name: "owner_name") String? get ownerName; Map<String, GearDocumentDto>? get documents;
/// Create a copy of GearSubmissionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearSubmissionDtoCopyWith<GearSubmissionDto> get copyWith => _$GearSubmissionDtoCopyWithImpl<GearSubmissionDto>(this as GearSubmissionDto, _$identity);

  /// Serializes this GearSubmissionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearSubmissionDto&&(identical(other.rigName, rigName) || other.rigName == rigName)&&(identical(other.mainCanopyBrand, mainCanopyBrand) || other.mainCanopyBrand == mainCanopyBrand)&&(identical(other.mainCanopySize, mainCanopySize) || other.mainCanopySize == mainCanopySize)&&(identical(other.mainCanopyDom, mainCanopyDom) || other.mainCanopyDom == mainCanopyDom)&&(identical(other.reserveParachuteBrand, reserveParachuteBrand) || other.reserveParachuteBrand == reserveParachuteBrand)&&(identical(other.reserveParachuteSize, reserveParachuteSize) || other.reserveParachuteSize == reserveParachuteSize)&&(identical(other.reserveParachuteDom, reserveParachuteDom) || other.reserveParachuteDom == reserveParachuteDom)&&(identical(other.aadBrand, aadBrand) || other.aadBrand == aadBrand)&&(identical(other.aadDom, aadDom) || other.aadDom == aadDom)&&(identical(other.lastRepackDate, lastRepackDate) || other.lastRepackDate == lastRepackDate)&&(identical(other.mainCanopyUseCount, mainCanopyUseCount) || other.mainCanopyUseCount == mainCanopyUseCount)&&(identical(other.reserveUseCount, reserveUseCount) || other.reserveUseCount == reserveUseCount)&&(identical(other.reserveRepackCount, reserveRepackCount) || other.reserveRepackCount == reserveRepackCount)&&(identical(other.aadUseCount, aadUseCount) || other.aadUseCount == aadUseCount)&&(identical(other.aadMaintenanceDate, aadMaintenanceDate) || other.aadMaintenanceDate == aadMaintenanceDate)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&const DeepCollectionEquality().equals(other.documents, documents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rigName,mainCanopyBrand,mainCanopySize,mainCanopyDom,reserveParachuteBrand,reserveParachuteSize,reserveParachuteDom,aadBrand,aadDom,lastRepackDate,mainCanopyUseCount,reserveUseCount,reserveRepackCount,aadUseCount,aadMaintenanceDate,ownerName,const DeepCollectionEquality().hash(documents));

@override
String toString() {
  return 'GearSubmissionDto(rigName: $rigName, mainCanopyBrand: $mainCanopyBrand, mainCanopySize: $mainCanopySize, mainCanopyDom: $mainCanopyDom, reserveParachuteBrand: $reserveParachuteBrand, reserveParachuteSize: $reserveParachuteSize, reserveParachuteDom: $reserveParachuteDom, aadBrand: $aadBrand, aadDom: $aadDom, lastRepackDate: $lastRepackDate, mainCanopyUseCount: $mainCanopyUseCount, reserveUseCount: $reserveUseCount, reserveRepackCount: $reserveRepackCount, aadUseCount: $aadUseCount, aadMaintenanceDate: $aadMaintenanceDate, ownerName: $ownerName, documents: $documents)';
}


}

/// @nodoc
abstract mixin class $GearSubmissionDtoCopyWith<$Res>  {
  factory $GearSubmissionDtoCopyWith(GearSubmissionDto value, $Res Function(GearSubmissionDto) _then) = _$GearSubmissionDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "rig_name") String? rigName,@JsonKey(name: "main_canopy_brand") String mainCanopyBrand,@JsonKey(name: "main_canopy_size") num mainCanopySize,@JsonKey(name: "main_canopy_dom") String? mainCanopyDom,@JsonKey(name: "reserve_parachute_brand") String? reserveParachuteBrand,@JsonKey(name: "reserve_parachute_size") num? reserveParachuteSize,@JsonKey(name: "reserve_parachute_dom") String? reserveParachuteDom,@JsonKey(name: "aad_brand") String? aadBrand,@JsonKey(name: "aad_dom") String? aadDom,@JsonKey(name: "last_repack_date") String? lastRepackDate,@JsonKey(name: "main_canopy_use_count") int? mainCanopyUseCount,@JsonKey(name: "reserve_use_count") int? reserveUseCount,@JsonKey(name: "reserve_repack_count") int? reserveRepackCount,@JsonKey(name: "aad_use_count") int? aadUseCount,@JsonKey(name: "aad_maintenance_date") String? aadMaintenanceDate,@JsonKey(name: "owner_name") String? ownerName, Map<String, GearDocumentDto>? documents
});




}
/// @nodoc
class _$GearSubmissionDtoCopyWithImpl<$Res>
    implements $GearSubmissionDtoCopyWith<$Res> {
  _$GearSubmissionDtoCopyWithImpl(this._self, this._then);

  final GearSubmissionDto _self;
  final $Res Function(GearSubmissionDto) _then;

/// Create a copy of GearSubmissionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rigName = freezed,Object? mainCanopyBrand = null,Object? mainCanopySize = null,Object? mainCanopyDom = freezed,Object? reserveParachuteBrand = freezed,Object? reserveParachuteSize = freezed,Object? reserveParachuteDom = freezed,Object? aadBrand = freezed,Object? aadDom = freezed,Object? lastRepackDate = freezed,Object? mainCanopyUseCount = freezed,Object? reserveUseCount = freezed,Object? reserveRepackCount = freezed,Object? aadUseCount = freezed,Object? aadMaintenanceDate = freezed,Object? ownerName = freezed,Object? documents = freezed,}) {
  return _then(_self.copyWith(
rigName: freezed == rigName ? _self.rigName : rigName // ignore: cast_nullable_to_non_nullable
as String?,mainCanopyBrand: null == mainCanopyBrand ? _self.mainCanopyBrand : mainCanopyBrand // ignore: cast_nullable_to_non_nullable
as String,mainCanopySize: null == mainCanopySize ? _self.mainCanopySize : mainCanopySize // ignore: cast_nullable_to_non_nullable
as num,mainCanopyDom: freezed == mainCanopyDom ? _self.mainCanopyDom : mainCanopyDom // ignore: cast_nullable_to_non_nullable
as String?,reserveParachuteBrand: freezed == reserveParachuteBrand ? _self.reserveParachuteBrand : reserveParachuteBrand // ignore: cast_nullable_to_non_nullable
as String?,reserveParachuteSize: freezed == reserveParachuteSize ? _self.reserveParachuteSize : reserveParachuteSize // ignore: cast_nullable_to_non_nullable
as num?,reserveParachuteDom: freezed == reserveParachuteDom ? _self.reserveParachuteDom : reserveParachuteDom // ignore: cast_nullable_to_non_nullable
as String?,aadBrand: freezed == aadBrand ? _self.aadBrand : aadBrand // ignore: cast_nullable_to_non_nullable
as String?,aadDom: freezed == aadDom ? _self.aadDom : aadDom // ignore: cast_nullable_to_non_nullable
as String?,lastRepackDate: freezed == lastRepackDate ? _self.lastRepackDate : lastRepackDate // ignore: cast_nullable_to_non_nullable
as String?,mainCanopyUseCount: freezed == mainCanopyUseCount ? _self.mainCanopyUseCount : mainCanopyUseCount // ignore: cast_nullable_to_non_nullable
as int?,reserveUseCount: freezed == reserveUseCount ? _self.reserveUseCount : reserveUseCount // ignore: cast_nullable_to_non_nullable
as int?,reserveRepackCount: freezed == reserveRepackCount ? _self.reserveRepackCount : reserveRepackCount // ignore: cast_nullable_to_non_nullable
as int?,aadUseCount: freezed == aadUseCount ? _self.aadUseCount : aadUseCount // ignore: cast_nullable_to_non_nullable
as int?,aadMaintenanceDate: freezed == aadMaintenanceDate ? _self.aadMaintenanceDate : aadMaintenanceDate // ignore: cast_nullable_to_non_nullable
as String?,ownerName: freezed == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String?,documents: freezed == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as Map<String, GearDocumentDto>?,
  ));
}

}


/// Adds pattern-matching-related methods to [GearSubmissionDto].
extension GearSubmissionDtoPatterns on GearSubmissionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GearSubmissionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GearSubmissionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GearSubmissionDto value)  $default,){
final _that = this;
switch (_that) {
case _GearSubmissionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GearSubmissionDto value)?  $default,){
final _that = this;
switch (_that) {
case _GearSubmissionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "rig_name")  String? rigName, @JsonKey(name: "main_canopy_brand")  String mainCanopyBrand, @JsonKey(name: "main_canopy_size")  num mainCanopySize, @JsonKey(name: "main_canopy_dom")  String? mainCanopyDom, @JsonKey(name: "reserve_parachute_brand")  String? reserveParachuteBrand, @JsonKey(name: "reserve_parachute_size")  num? reserveParachuteSize, @JsonKey(name: "reserve_parachute_dom")  String? reserveParachuteDom, @JsonKey(name: "aad_brand")  String? aadBrand, @JsonKey(name: "aad_dom")  String? aadDom, @JsonKey(name: "last_repack_date")  String? lastRepackDate, @JsonKey(name: "main_canopy_use_count")  int? mainCanopyUseCount, @JsonKey(name: "reserve_use_count")  int? reserveUseCount, @JsonKey(name: "reserve_repack_count")  int? reserveRepackCount, @JsonKey(name: "aad_use_count")  int? aadUseCount, @JsonKey(name: "aad_maintenance_date")  String? aadMaintenanceDate, @JsonKey(name: "owner_name")  String? ownerName,  Map<String, GearDocumentDto>? documents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GearSubmissionDto() when $default != null:
return $default(_that.rigName,_that.mainCanopyBrand,_that.mainCanopySize,_that.mainCanopyDom,_that.reserveParachuteBrand,_that.reserveParachuteSize,_that.reserveParachuteDom,_that.aadBrand,_that.aadDom,_that.lastRepackDate,_that.mainCanopyUseCount,_that.reserveUseCount,_that.reserveRepackCount,_that.aadUseCount,_that.aadMaintenanceDate,_that.ownerName,_that.documents);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "rig_name")  String? rigName, @JsonKey(name: "main_canopy_brand")  String mainCanopyBrand, @JsonKey(name: "main_canopy_size")  num mainCanopySize, @JsonKey(name: "main_canopy_dom")  String? mainCanopyDom, @JsonKey(name: "reserve_parachute_brand")  String? reserveParachuteBrand, @JsonKey(name: "reserve_parachute_size")  num? reserveParachuteSize, @JsonKey(name: "reserve_parachute_dom")  String? reserveParachuteDom, @JsonKey(name: "aad_brand")  String? aadBrand, @JsonKey(name: "aad_dom")  String? aadDom, @JsonKey(name: "last_repack_date")  String? lastRepackDate, @JsonKey(name: "main_canopy_use_count")  int? mainCanopyUseCount, @JsonKey(name: "reserve_use_count")  int? reserveUseCount, @JsonKey(name: "reserve_repack_count")  int? reserveRepackCount, @JsonKey(name: "aad_use_count")  int? aadUseCount, @JsonKey(name: "aad_maintenance_date")  String? aadMaintenanceDate, @JsonKey(name: "owner_name")  String? ownerName,  Map<String, GearDocumentDto>? documents)  $default,) {final _that = this;
switch (_that) {
case _GearSubmissionDto():
return $default(_that.rigName,_that.mainCanopyBrand,_that.mainCanopySize,_that.mainCanopyDom,_that.reserveParachuteBrand,_that.reserveParachuteSize,_that.reserveParachuteDom,_that.aadBrand,_that.aadDom,_that.lastRepackDate,_that.mainCanopyUseCount,_that.reserveUseCount,_that.reserveRepackCount,_that.aadUseCount,_that.aadMaintenanceDate,_that.ownerName,_that.documents);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "rig_name")  String? rigName, @JsonKey(name: "main_canopy_brand")  String mainCanopyBrand, @JsonKey(name: "main_canopy_size")  num mainCanopySize, @JsonKey(name: "main_canopy_dom")  String? mainCanopyDom, @JsonKey(name: "reserve_parachute_brand")  String? reserveParachuteBrand, @JsonKey(name: "reserve_parachute_size")  num? reserveParachuteSize, @JsonKey(name: "reserve_parachute_dom")  String? reserveParachuteDom, @JsonKey(name: "aad_brand")  String? aadBrand, @JsonKey(name: "aad_dom")  String? aadDom, @JsonKey(name: "last_repack_date")  String? lastRepackDate, @JsonKey(name: "main_canopy_use_count")  int? mainCanopyUseCount, @JsonKey(name: "reserve_use_count")  int? reserveUseCount, @JsonKey(name: "reserve_repack_count")  int? reserveRepackCount, @JsonKey(name: "aad_use_count")  int? aadUseCount, @JsonKey(name: "aad_maintenance_date")  String? aadMaintenanceDate, @JsonKey(name: "owner_name")  String? ownerName,  Map<String, GearDocumentDto>? documents)?  $default,) {final _that = this;
switch (_that) {
case _GearSubmissionDto() when $default != null:
return $default(_that.rigName,_that.mainCanopyBrand,_that.mainCanopySize,_that.mainCanopyDom,_that.reserveParachuteBrand,_that.reserveParachuteSize,_that.reserveParachuteDom,_that.aadBrand,_that.aadDom,_that.lastRepackDate,_that.mainCanopyUseCount,_that.reserveUseCount,_that.reserveRepackCount,_that.aadUseCount,_that.aadMaintenanceDate,_that.ownerName,_that.documents);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GearSubmissionDto extends GearSubmissionDto {
  const _GearSubmissionDto({@JsonKey(name: "rig_name") this.rigName, @JsonKey(name: "main_canopy_brand") this.mainCanopyBrand = "", @JsonKey(name: "main_canopy_size") this.mainCanopySize = 0, @JsonKey(name: "main_canopy_dom") this.mainCanopyDom, @JsonKey(name: "reserve_parachute_brand") this.reserveParachuteBrand, @JsonKey(name: "reserve_parachute_size") this.reserveParachuteSize, @JsonKey(name: "reserve_parachute_dom") this.reserveParachuteDom, @JsonKey(name: "aad_brand") this.aadBrand, @JsonKey(name: "aad_dom") this.aadDom, @JsonKey(name: "last_repack_date") this.lastRepackDate, @JsonKey(name: "main_canopy_use_count") this.mainCanopyUseCount, @JsonKey(name: "reserve_use_count") this.reserveUseCount, @JsonKey(name: "reserve_repack_count") this.reserveRepackCount, @JsonKey(name: "aad_use_count") this.aadUseCount, @JsonKey(name: "aad_maintenance_date") this.aadMaintenanceDate, @JsonKey(name: "owner_name") this.ownerName, final  Map<String, GearDocumentDto>? documents}): _documents = documents,super._();
  factory _GearSubmissionDto.fromJson(Map<String, dynamic> json) => _$GearSubmissionDtoFromJson(json);

@override@JsonKey(name: "rig_name") final  String? rigName;
@override@JsonKey(name: "main_canopy_brand") final  String mainCanopyBrand;
@override@JsonKey(name: "main_canopy_size") final  num mainCanopySize;
@override@JsonKey(name: "main_canopy_dom") final  String? mainCanopyDom;
@override@JsonKey(name: "reserve_parachute_brand") final  String? reserveParachuteBrand;
@override@JsonKey(name: "reserve_parachute_size") final  num? reserveParachuteSize;
@override@JsonKey(name: "reserve_parachute_dom") final  String? reserveParachuteDom;
@override@JsonKey(name: "aad_brand") final  String? aadBrand;
@override@JsonKey(name: "aad_dom") final  String? aadDom;
@override@JsonKey(name: "last_repack_date") final  String? lastRepackDate;
@override@JsonKey(name: "main_canopy_use_count") final  int? mainCanopyUseCount;
@override@JsonKey(name: "reserve_use_count") final  int? reserveUseCount;
@override@JsonKey(name: "reserve_repack_count") final  int? reserveRepackCount;
@override@JsonKey(name: "aad_use_count") final  int? aadUseCount;
@override@JsonKey(name: "aad_maintenance_date") final  String? aadMaintenanceDate;
@override@JsonKey(name: "owner_name") final  String? ownerName;
 final  Map<String, GearDocumentDto>? _documents;
@override Map<String, GearDocumentDto>? get documents {
  final value = _documents;
  if (value == null) return null;
  if (_documents is EqualUnmodifiableMapView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of GearSubmissionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearSubmissionDtoCopyWith<_GearSubmissionDto> get copyWith => __$GearSubmissionDtoCopyWithImpl<_GearSubmissionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GearSubmissionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GearSubmissionDto&&(identical(other.rigName, rigName) || other.rigName == rigName)&&(identical(other.mainCanopyBrand, mainCanopyBrand) || other.mainCanopyBrand == mainCanopyBrand)&&(identical(other.mainCanopySize, mainCanopySize) || other.mainCanopySize == mainCanopySize)&&(identical(other.mainCanopyDom, mainCanopyDom) || other.mainCanopyDom == mainCanopyDom)&&(identical(other.reserveParachuteBrand, reserveParachuteBrand) || other.reserveParachuteBrand == reserveParachuteBrand)&&(identical(other.reserveParachuteSize, reserveParachuteSize) || other.reserveParachuteSize == reserveParachuteSize)&&(identical(other.reserveParachuteDom, reserveParachuteDom) || other.reserveParachuteDom == reserveParachuteDom)&&(identical(other.aadBrand, aadBrand) || other.aadBrand == aadBrand)&&(identical(other.aadDom, aadDom) || other.aadDom == aadDom)&&(identical(other.lastRepackDate, lastRepackDate) || other.lastRepackDate == lastRepackDate)&&(identical(other.mainCanopyUseCount, mainCanopyUseCount) || other.mainCanopyUseCount == mainCanopyUseCount)&&(identical(other.reserveUseCount, reserveUseCount) || other.reserveUseCount == reserveUseCount)&&(identical(other.reserveRepackCount, reserveRepackCount) || other.reserveRepackCount == reserveRepackCount)&&(identical(other.aadUseCount, aadUseCount) || other.aadUseCount == aadUseCount)&&(identical(other.aadMaintenanceDate, aadMaintenanceDate) || other.aadMaintenanceDate == aadMaintenanceDate)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&const DeepCollectionEquality().equals(other._documents, _documents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rigName,mainCanopyBrand,mainCanopySize,mainCanopyDom,reserveParachuteBrand,reserveParachuteSize,reserveParachuteDom,aadBrand,aadDom,lastRepackDate,mainCanopyUseCount,reserveUseCount,reserveRepackCount,aadUseCount,aadMaintenanceDate,ownerName,const DeepCollectionEquality().hash(_documents));

@override
String toString() {
  return 'GearSubmissionDto(rigName: $rigName, mainCanopyBrand: $mainCanopyBrand, mainCanopySize: $mainCanopySize, mainCanopyDom: $mainCanopyDom, reserveParachuteBrand: $reserveParachuteBrand, reserveParachuteSize: $reserveParachuteSize, reserveParachuteDom: $reserveParachuteDom, aadBrand: $aadBrand, aadDom: $aadDom, lastRepackDate: $lastRepackDate, mainCanopyUseCount: $mainCanopyUseCount, reserveUseCount: $reserveUseCount, reserveRepackCount: $reserveRepackCount, aadUseCount: $aadUseCount, aadMaintenanceDate: $aadMaintenanceDate, ownerName: $ownerName, documents: $documents)';
}


}

/// @nodoc
abstract mixin class _$GearSubmissionDtoCopyWith<$Res> implements $GearSubmissionDtoCopyWith<$Res> {
  factory _$GearSubmissionDtoCopyWith(_GearSubmissionDto value, $Res Function(_GearSubmissionDto) _then) = __$GearSubmissionDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "rig_name") String? rigName,@JsonKey(name: "main_canopy_brand") String mainCanopyBrand,@JsonKey(name: "main_canopy_size") num mainCanopySize,@JsonKey(name: "main_canopy_dom") String? mainCanopyDom,@JsonKey(name: "reserve_parachute_brand") String? reserveParachuteBrand,@JsonKey(name: "reserve_parachute_size") num? reserveParachuteSize,@JsonKey(name: "reserve_parachute_dom") String? reserveParachuteDom,@JsonKey(name: "aad_brand") String? aadBrand,@JsonKey(name: "aad_dom") String? aadDom,@JsonKey(name: "last_repack_date") String? lastRepackDate,@JsonKey(name: "main_canopy_use_count") int? mainCanopyUseCount,@JsonKey(name: "reserve_use_count") int? reserveUseCount,@JsonKey(name: "reserve_repack_count") int? reserveRepackCount,@JsonKey(name: "aad_use_count") int? aadUseCount,@JsonKey(name: "aad_maintenance_date") String? aadMaintenanceDate,@JsonKey(name: "owner_name") String? ownerName, Map<String, GearDocumentDto>? documents
});




}
/// @nodoc
class __$GearSubmissionDtoCopyWithImpl<$Res>
    implements _$GearSubmissionDtoCopyWith<$Res> {
  __$GearSubmissionDtoCopyWithImpl(this._self, this._then);

  final _GearSubmissionDto _self;
  final $Res Function(_GearSubmissionDto) _then;

/// Create a copy of GearSubmissionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rigName = freezed,Object? mainCanopyBrand = null,Object? mainCanopySize = null,Object? mainCanopyDom = freezed,Object? reserveParachuteBrand = freezed,Object? reserveParachuteSize = freezed,Object? reserveParachuteDom = freezed,Object? aadBrand = freezed,Object? aadDom = freezed,Object? lastRepackDate = freezed,Object? mainCanopyUseCount = freezed,Object? reserveUseCount = freezed,Object? reserveRepackCount = freezed,Object? aadUseCount = freezed,Object? aadMaintenanceDate = freezed,Object? ownerName = freezed,Object? documents = freezed,}) {
  return _then(_GearSubmissionDto(
rigName: freezed == rigName ? _self.rigName : rigName // ignore: cast_nullable_to_non_nullable
as String?,mainCanopyBrand: null == mainCanopyBrand ? _self.mainCanopyBrand : mainCanopyBrand // ignore: cast_nullable_to_non_nullable
as String,mainCanopySize: null == mainCanopySize ? _self.mainCanopySize : mainCanopySize // ignore: cast_nullable_to_non_nullable
as num,mainCanopyDom: freezed == mainCanopyDom ? _self.mainCanopyDom : mainCanopyDom // ignore: cast_nullable_to_non_nullable
as String?,reserveParachuteBrand: freezed == reserveParachuteBrand ? _self.reserveParachuteBrand : reserveParachuteBrand // ignore: cast_nullable_to_non_nullable
as String?,reserveParachuteSize: freezed == reserveParachuteSize ? _self.reserveParachuteSize : reserveParachuteSize // ignore: cast_nullable_to_non_nullable
as num?,reserveParachuteDom: freezed == reserveParachuteDom ? _self.reserveParachuteDom : reserveParachuteDom // ignore: cast_nullable_to_non_nullable
as String?,aadBrand: freezed == aadBrand ? _self.aadBrand : aadBrand // ignore: cast_nullable_to_non_nullable
as String?,aadDom: freezed == aadDom ? _self.aadDom : aadDom // ignore: cast_nullable_to_non_nullable
as String?,lastRepackDate: freezed == lastRepackDate ? _self.lastRepackDate : lastRepackDate // ignore: cast_nullable_to_non_nullable
as String?,mainCanopyUseCount: freezed == mainCanopyUseCount ? _self.mainCanopyUseCount : mainCanopyUseCount // ignore: cast_nullable_to_non_nullable
as int?,reserveUseCount: freezed == reserveUseCount ? _self.reserveUseCount : reserveUseCount // ignore: cast_nullable_to_non_nullable
as int?,reserveRepackCount: freezed == reserveRepackCount ? _self.reserveRepackCount : reserveRepackCount // ignore: cast_nullable_to_non_nullable
as int?,aadUseCount: freezed == aadUseCount ? _self.aadUseCount : aadUseCount // ignore: cast_nullable_to_non_nullable
as int?,aadMaintenanceDate: freezed == aadMaintenanceDate ? _self.aadMaintenanceDate : aadMaintenanceDate // ignore: cast_nullable_to_non_nullable
as String?,ownerName: freezed == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String?,documents: freezed == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as Map<String, GearDocumentDto>?,
  ));
}


}


/// @nodoc
mixin _$GearAuthorityDto {

 String get eventId; String get action; bool get approved; String? get confirmedRepackDate; int get repackDurationDays; String? get repackValidUntil; String get note; int get revision; String get engineerName; String get confirmedAt;
/// Create a copy of GearAuthorityDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearAuthorityDtoCopyWith<GearAuthorityDto> get copyWith => _$GearAuthorityDtoCopyWithImpl<GearAuthorityDto>(this as GearAuthorityDto, _$identity);

  /// Serializes this GearAuthorityDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearAuthorityDto&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.action, action) || other.action == action)&&(identical(other.approved, approved) || other.approved == approved)&&(identical(other.confirmedRepackDate, confirmedRepackDate) || other.confirmedRepackDate == confirmedRepackDate)&&(identical(other.repackDurationDays, repackDurationDays) || other.repackDurationDays == repackDurationDays)&&(identical(other.repackValidUntil, repackValidUntil) || other.repackValidUntil == repackValidUntil)&&(identical(other.note, note) || other.note == note)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.engineerName, engineerName) || other.engineerName == engineerName)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,eventId,action,approved,confirmedRepackDate,repackDurationDays,repackValidUntil,note,revision,engineerName,confirmedAt);

@override
String toString() {
  return 'GearAuthorityDto(eventId: $eventId, action: $action, approved: $approved, confirmedRepackDate: $confirmedRepackDate, repackDurationDays: $repackDurationDays, repackValidUntil: $repackValidUntil, note: $note, revision: $revision, engineerName: $engineerName, confirmedAt: $confirmedAt)';
}


}

/// @nodoc
abstract mixin class $GearAuthorityDtoCopyWith<$Res>  {
  factory $GearAuthorityDtoCopyWith(GearAuthorityDto value, $Res Function(GearAuthorityDto) _then) = _$GearAuthorityDtoCopyWithImpl;
@useResult
$Res call({
 String eventId, String action, bool approved, String? confirmedRepackDate, int repackDurationDays, String? repackValidUntil, String note, int revision, String engineerName, String confirmedAt
});




}
/// @nodoc
class _$GearAuthorityDtoCopyWithImpl<$Res>
    implements $GearAuthorityDtoCopyWith<$Res> {
  _$GearAuthorityDtoCopyWithImpl(this._self, this._then);

  final GearAuthorityDto _self;
  final $Res Function(GearAuthorityDto) _then;

/// Create a copy of GearAuthorityDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? action = null,Object? approved = null,Object? confirmedRepackDate = freezed,Object? repackDurationDays = null,Object? repackValidUntil = freezed,Object? note = null,Object? revision = null,Object? engineerName = null,Object? confirmedAt = null,}) {
  return _then(_self.copyWith(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,approved: null == approved ? _self.approved : approved // ignore: cast_nullable_to_non_nullable
as bool,confirmedRepackDate: freezed == confirmedRepackDate ? _self.confirmedRepackDate : confirmedRepackDate // ignore: cast_nullable_to_non_nullable
as String?,repackDurationDays: null == repackDurationDays ? _self.repackDurationDays : repackDurationDays // ignore: cast_nullable_to_non_nullable
as int,repackValidUntil: freezed == repackValidUntil ? _self.repackValidUntil : repackValidUntil // ignore: cast_nullable_to_non_nullable
as String?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,engineerName: null == engineerName ? _self.engineerName : engineerName // ignore: cast_nullable_to_non_nullable
as String,confirmedAt: null == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GearAuthorityDto].
extension GearAuthorityDtoPatterns on GearAuthorityDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GearAuthorityDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GearAuthorityDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GearAuthorityDto value)  $default,){
final _that = this;
switch (_that) {
case _GearAuthorityDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GearAuthorityDto value)?  $default,){
final _that = this;
switch (_that) {
case _GearAuthorityDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eventId,  String action,  bool approved,  String? confirmedRepackDate,  int repackDurationDays,  String? repackValidUntil,  String note,  int revision,  String engineerName,  String confirmedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GearAuthorityDto() when $default != null:
return $default(_that.eventId,_that.action,_that.approved,_that.confirmedRepackDate,_that.repackDurationDays,_that.repackValidUntil,_that.note,_that.revision,_that.engineerName,_that.confirmedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eventId,  String action,  bool approved,  String? confirmedRepackDate,  int repackDurationDays,  String? repackValidUntil,  String note,  int revision,  String engineerName,  String confirmedAt)  $default,) {final _that = this;
switch (_that) {
case _GearAuthorityDto():
return $default(_that.eventId,_that.action,_that.approved,_that.confirmedRepackDate,_that.repackDurationDays,_that.repackValidUntil,_that.note,_that.revision,_that.engineerName,_that.confirmedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eventId,  String action,  bool approved,  String? confirmedRepackDate,  int repackDurationDays,  String? repackValidUntil,  String note,  int revision,  String engineerName,  String confirmedAt)?  $default,) {final _that = this;
switch (_that) {
case _GearAuthorityDto() when $default != null:
return $default(_that.eventId,_that.action,_that.approved,_that.confirmedRepackDate,_that.repackDurationDays,_that.repackValidUntil,_that.note,_that.revision,_that.engineerName,_that.confirmedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GearAuthorityDto extends GearAuthorityDto {
  const _GearAuthorityDto({required this.eventId, required this.action, required this.approved, this.confirmedRepackDate, this.repackDurationDays = 0, this.repackValidUntil, this.note = "", required this.revision, this.engineerName = "", required this.confirmedAt}): super._();
  factory _GearAuthorityDto.fromJson(Map<String, dynamic> json) => _$GearAuthorityDtoFromJson(json);

@override final  String eventId;
@override final  String action;
@override final  bool approved;
@override final  String? confirmedRepackDate;
@override@JsonKey() final  int repackDurationDays;
@override final  String? repackValidUntil;
@override@JsonKey() final  String note;
@override final  int revision;
@override@JsonKey() final  String engineerName;
@override final  String confirmedAt;

/// Create a copy of GearAuthorityDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearAuthorityDtoCopyWith<_GearAuthorityDto> get copyWith => __$GearAuthorityDtoCopyWithImpl<_GearAuthorityDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GearAuthorityDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GearAuthorityDto&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.action, action) || other.action == action)&&(identical(other.approved, approved) || other.approved == approved)&&(identical(other.confirmedRepackDate, confirmedRepackDate) || other.confirmedRepackDate == confirmedRepackDate)&&(identical(other.repackDurationDays, repackDurationDays) || other.repackDurationDays == repackDurationDays)&&(identical(other.repackValidUntil, repackValidUntil) || other.repackValidUntil == repackValidUntil)&&(identical(other.note, note) || other.note == note)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.engineerName, engineerName) || other.engineerName == engineerName)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,eventId,action,approved,confirmedRepackDate,repackDurationDays,repackValidUntil,note,revision,engineerName,confirmedAt);

@override
String toString() {
  return 'GearAuthorityDto(eventId: $eventId, action: $action, approved: $approved, confirmedRepackDate: $confirmedRepackDate, repackDurationDays: $repackDurationDays, repackValidUntil: $repackValidUntil, note: $note, revision: $revision, engineerName: $engineerName, confirmedAt: $confirmedAt)';
}


}

/// @nodoc
abstract mixin class _$GearAuthorityDtoCopyWith<$Res> implements $GearAuthorityDtoCopyWith<$Res> {
  factory _$GearAuthorityDtoCopyWith(_GearAuthorityDto value, $Res Function(_GearAuthorityDto) _then) = __$GearAuthorityDtoCopyWithImpl;
@override @useResult
$Res call({
 String eventId, String action, bool approved, String? confirmedRepackDate, int repackDurationDays, String? repackValidUntil, String note, int revision, String engineerName, String confirmedAt
});




}
/// @nodoc
class __$GearAuthorityDtoCopyWithImpl<$Res>
    implements _$GearAuthorityDtoCopyWith<$Res> {
  __$GearAuthorityDtoCopyWithImpl(this._self, this._then);

  final _GearAuthorityDto _self;
  final $Res Function(_GearAuthorityDto) _then;

/// Create a copy of GearAuthorityDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? action = null,Object? approved = null,Object? confirmedRepackDate = freezed,Object? repackDurationDays = null,Object? repackValidUntil = freezed,Object? note = null,Object? revision = null,Object? engineerName = null,Object? confirmedAt = null,}) {
  return _then(_GearAuthorityDto(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,approved: null == approved ? _self.approved : approved // ignore: cast_nullable_to_non_nullable
as bool,confirmedRepackDate: freezed == confirmedRepackDate ? _self.confirmedRepackDate : confirmedRepackDate // ignore: cast_nullable_to_non_nullable
as String?,repackDurationDays: null == repackDurationDays ? _self.repackDurationDays : repackDurationDays // ignore: cast_nullable_to_non_nullable
as int,repackValidUntil: freezed == repackValidUntil ? _self.repackValidUntil : repackValidUntil // ignore: cast_nullable_to_non_nullable
as String?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,engineerName: null == engineerName ? _self.engineerName : engineerName // ignore: cast_nullable_to_non_nullable
as String,confirmedAt: null == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$GearDto {

 String get equipmentId; String? get memberId; String get memberName; String? get loginNo; String get sourceHash; GearSubmissionDto get submitted; GearAuthorityDto? get authority; bool get pendingReview; String? get category; bool get expiryBlocksFlight;
/// Create a copy of GearDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearDtoCopyWith<GearDto> get copyWith => _$GearDtoCopyWithImpl<GearDto>(this as GearDto, _$identity);

  /// Serializes this GearDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearDto&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.memberName, memberName) || other.memberName == memberName)&&(identical(other.loginNo, loginNo) || other.loginNo == loginNo)&&(identical(other.sourceHash, sourceHash) || other.sourceHash == sourceHash)&&(identical(other.submitted, submitted) || other.submitted == submitted)&&(identical(other.authority, authority) || other.authority == authority)&&(identical(other.pendingReview, pendingReview) || other.pendingReview == pendingReview)&&(identical(other.category, category) || other.category == category)&&(identical(other.expiryBlocksFlight, expiryBlocksFlight) || other.expiryBlocksFlight == expiryBlocksFlight));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,equipmentId,memberId,memberName,loginNo,sourceHash,submitted,authority,pendingReview,category,expiryBlocksFlight);

@override
String toString() {
  return 'GearDto(equipmentId: $equipmentId, memberId: $memberId, memberName: $memberName, loginNo: $loginNo, sourceHash: $sourceHash, submitted: $submitted, authority: $authority, pendingReview: $pendingReview, category: $category, expiryBlocksFlight: $expiryBlocksFlight)';
}


}

/// @nodoc
abstract mixin class $GearDtoCopyWith<$Res>  {
  factory $GearDtoCopyWith(GearDto value, $Res Function(GearDto) _then) = _$GearDtoCopyWithImpl;
@useResult
$Res call({
 String equipmentId, String? memberId, String memberName, String? loginNo, String sourceHash, GearSubmissionDto submitted, GearAuthorityDto? authority, bool pendingReview, String? category, bool expiryBlocksFlight
});


$GearSubmissionDtoCopyWith<$Res> get submitted;$GearAuthorityDtoCopyWith<$Res>? get authority;

}
/// @nodoc
class _$GearDtoCopyWithImpl<$Res>
    implements $GearDtoCopyWith<$Res> {
  _$GearDtoCopyWithImpl(this._self, this._then);

  final GearDto _self;
  final $Res Function(GearDto) _then;

/// Create a copy of GearDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? equipmentId = null,Object? memberId = freezed,Object? memberName = null,Object? loginNo = freezed,Object? sourceHash = null,Object? submitted = null,Object? authority = freezed,Object? pendingReview = null,Object? category = freezed,Object? expiryBlocksFlight = null,}) {
  return _then(_self.copyWith(
equipmentId: null == equipmentId ? _self.equipmentId : equipmentId // ignore: cast_nullable_to_non_nullable
as String,memberId: freezed == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String?,memberName: null == memberName ? _self.memberName : memberName // ignore: cast_nullable_to_non_nullable
as String,loginNo: freezed == loginNo ? _self.loginNo : loginNo // ignore: cast_nullable_to_non_nullable
as String?,sourceHash: null == sourceHash ? _self.sourceHash : sourceHash // ignore: cast_nullable_to_non_nullable
as String,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as GearSubmissionDto,authority: freezed == authority ? _self.authority : authority // ignore: cast_nullable_to_non_nullable
as GearAuthorityDto?,pendingReview: null == pendingReview ? _self.pendingReview : pendingReview // ignore: cast_nullable_to_non_nullable
as bool,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,expiryBlocksFlight: null == expiryBlocksFlight ? _self.expiryBlocksFlight : expiryBlocksFlight // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of GearDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearSubmissionDtoCopyWith<$Res> get submitted {
  
  return $GearSubmissionDtoCopyWith<$Res>(_self.submitted, (value) {
    return _then(_self.copyWith(submitted: value));
  });
}/// Create a copy of GearDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearAuthorityDtoCopyWith<$Res>? get authority {
    if (_self.authority == null) {
    return null;
  }

  return $GearAuthorityDtoCopyWith<$Res>(_self.authority!, (value) {
    return _then(_self.copyWith(authority: value));
  });
}
}


/// Adds pattern-matching-related methods to [GearDto].
extension GearDtoPatterns on GearDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GearDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GearDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GearDto value)  $default,){
final _that = this;
switch (_that) {
case _GearDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GearDto value)?  $default,){
final _that = this;
switch (_that) {
case _GearDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String equipmentId,  String? memberId,  String memberName,  String? loginNo,  String sourceHash,  GearSubmissionDto submitted,  GearAuthorityDto? authority,  bool pendingReview,  String? category,  bool expiryBlocksFlight)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GearDto() when $default != null:
return $default(_that.equipmentId,_that.memberId,_that.memberName,_that.loginNo,_that.sourceHash,_that.submitted,_that.authority,_that.pendingReview,_that.category,_that.expiryBlocksFlight);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String equipmentId,  String? memberId,  String memberName,  String? loginNo,  String sourceHash,  GearSubmissionDto submitted,  GearAuthorityDto? authority,  bool pendingReview,  String? category,  bool expiryBlocksFlight)  $default,) {final _that = this;
switch (_that) {
case _GearDto():
return $default(_that.equipmentId,_that.memberId,_that.memberName,_that.loginNo,_that.sourceHash,_that.submitted,_that.authority,_that.pendingReview,_that.category,_that.expiryBlocksFlight);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String equipmentId,  String? memberId,  String memberName,  String? loginNo,  String sourceHash,  GearSubmissionDto submitted,  GearAuthorityDto? authority,  bool pendingReview,  String? category,  bool expiryBlocksFlight)?  $default,) {final _that = this;
switch (_that) {
case _GearDto() when $default != null:
return $default(_that.equipmentId,_that.memberId,_that.memberName,_that.loginNo,_that.sourceHash,_that.submitted,_that.authority,_that.pendingReview,_that.category,_that.expiryBlocksFlight);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GearDto extends GearDto {
  const _GearDto({required this.equipmentId, this.memberId, this.memberName = "", this.loginNo, required this.sourceHash, required this.submitted, this.authority, this.pendingReview = false, this.category, this.expiryBlocksFlight = false}): super._();
  factory _GearDto.fromJson(Map<String, dynamic> json) => _$GearDtoFromJson(json);

@override final  String equipmentId;
@override final  String? memberId;
@override@JsonKey() final  String memberName;
@override final  String? loginNo;
@override final  String sourceHash;
@override final  GearSubmissionDto submitted;
@override final  GearAuthorityDto? authority;
@override@JsonKey() final  bool pendingReview;
@override final  String? category;
@override@JsonKey() final  bool expiryBlocksFlight;

/// Create a copy of GearDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearDtoCopyWith<_GearDto> get copyWith => __$GearDtoCopyWithImpl<_GearDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GearDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GearDto&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.memberName, memberName) || other.memberName == memberName)&&(identical(other.loginNo, loginNo) || other.loginNo == loginNo)&&(identical(other.sourceHash, sourceHash) || other.sourceHash == sourceHash)&&(identical(other.submitted, submitted) || other.submitted == submitted)&&(identical(other.authority, authority) || other.authority == authority)&&(identical(other.pendingReview, pendingReview) || other.pendingReview == pendingReview)&&(identical(other.category, category) || other.category == category)&&(identical(other.expiryBlocksFlight, expiryBlocksFlight) || other.expiryBlocksFlight == expiryBlocksFlight));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,equipmentId,memberId,memberName,loginNo,sourceHash,submitted,authority,pendingReview,category,expiryBlocksFlight);

@override
String toString() {
  return 'GearDto(equipmentId: $equipmentId, memberId: $memberId, memberName: $memberName, loginNo: $loginNo, sourceHash: $sourceHash, submitted: $submitted, authority: $authority, pendingReview: $pendingReview, category: $category, expiryBlocksFlight: $expiryBlocksFlight)';
}


}

/// @nodoc
abstract mixin class _$GearDtoCopyWith<$Res> implements $GearDtoCopyWith<$Res> {
  factory _$GearDtoCopyWith(_GearDto value, $Res Function(_GearDto) _then) = __$GearDtoCopyWithImpl;
@override @useResult
$Res call({
 String equipmentId, String? memberId, String memberName, String? loginNo, String sourceHash, GearSubmissionDto submitted, GearAuthorityDto? authority, bool pendingReview, String? category, bool expiryBlocksFlight
});


@override $GearSubmissionDtoCopyWith<$Res> get submitted;@override $GearAuthorityDtoCopyWith<$Res>? get authority;

}
/// @nodoc
class __$GearDtoCopyWithImpl<$Res>
    implements _$GearDtoCopyWith<$Res> {
  __$GearDtoCopyWithImpl(this._self, this._then);

  final _GearDto _self;
  final $Res Function(_GearDto) _then;

/// Create a copy of GearDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? equipmentId = null,Object? memberId = freezed,Object? memberName = null,Object? loginNo = freezed,Object? sourceHash = null,Object? submitted = null,Object? authority = freezed,Object? pendingReview = null,Object? category = freezed,Object? expiryBlocksFlight = null,}) {
  return _then(_GearDto(
equipmentId: null == equipmentId ? _self.equipmentId : equipmentId // ignore: cast_nullable_to_non_nullable
as String,memberId: freezed == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String?,memberName: null == memberName ? _self.memberName : memberName // ignore: cast_nullable_to_non_nullable
as String,loginNo: freezed == loginNo ? _self.loginNo : loginNo // ignore: cast_nullable_to_non_nullable
as String?,sourceHash: null == sourceHash ? _self.sourceHash : sourceHash // ignore: cast_nullable_to_non_nullable
as String,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as GearSubmissionDto,authority: freezed == authority ? _self.authority : authority // ignore: cast_nullable_to_non_nullable
as GearAuthorityDto?,pendingReview: null == pendingReview ? _self.pendingReview : pendingReview // ignore: cast_nullable_to_non_nullable
as bool,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,expiryBlocksFlight: null == expiryBlocksFlight ? _self.expiryBlocksFlight : expiryBlocksFlight // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of GearDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearSubmissionDtoCopyWith<$Res> get submitted {
  
  return $GearSubmissionDtoCopyWith<$Res>(_self.submitted, (value) {
    return _then(_self.copyWith(submitted: value));
  });
}/// Create a copy of GearDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearAuthorityDtoCopyWith<$Res>? get authority {
    if (_self.authority == null) {
    return null;
  }

  return $GearAuthorityDtoCopyWith<$Res>(_self.authority!, (value) {
    return _then(_self.copyWith(authority: value));
  });
}
}


/// @nodoc
mixin _$GearHistoryDto {

 GearAuthorityDto get authority; String get sourceHash; GearSubmissionDto get submitted;
/// Create a copy of GearHistoryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearHistoryDtoCopyWith<GearHistoryDto> get copyWith => _$GearHistoryDtoCopyWithImpl<GearHistoryDto>(this as GearHistoryDto, _$identity);

  /// Serializes this GearHistoryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearHistoryDto&&(identical(other.authority, authority) || other.authority == authority)&&(identical(other.sourceHash, sourceHash) || other.sourceHash == sourceHash)&&(identical(other.submitted, submitted) || other.submitted == submitted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,authority,sourceHash,submitted);

@override
String toString() {
  return 'GearHistoryDto(authority: $authority, sourceHash: $sourceHash, submitted: $submitted)';
}


}

/// @nodoc
abstract mixin class $GearHistoryDtoCopyWith<$Res>  {
  factory $GearHistoryDtoCopyWith(GearHistoryDto value, $Res Function(GearHistoryDto) _then) = _$GearHistoryDtoCopyWithImpl;
@useResult
$Res call({
 GearAuthorityDto authority, String sourceHash, GearSubmissionDto submitted
});


$GearAuthorityDtoCopyWith<$Res> get authority;$GearSubmissionDtoCopyWith<$Res> get submitted;

}
/// @nodoc
class _$GearHistoryDtoCopyWithImpl<$Res>
    implements $GearHistoryDtoCopyWith<$Res> {
  _$GearHistoryDtoCopyWithImpl(this._self, this._then);

  final GearHistoryDto _self;
  final $Res Function(GearHistoryDto) _then;

/// Create a copy of GearHistoryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? authority = null,Object? sourceHash = null,Object? submitted = null,}) {
  return _then(_self.copyWith(
authority: null == authority ? _self.authority : authority // ignore: cast_nullable_to_non_nullable
as GearAuthorityDto,sourceHash: null == sourceHash ? _self.sourceHash : sourceHash // ignore: cast_nullable_to_non_nullable
as String,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as GearSubmissionDto,
  ));
}
/// Create a copy of GearHistoryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearAuthorityDtoCopyWith<$Res> get authority {
  
  return $GearAuthorityDtoCopyWith<$Res>(_self.authority, (value) {
    return _then(_self.copyWith(authority: value));
  });
}/// Create a copy of GearHistoryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearSubmissionDtoCopyWith<$Res> get submitted {
  
  return $GearSubmissionDtoCopyWith<$Res>(_self.submitted, (value) {
    return _then(_self.copyWith(submitted: value));
  });
}
}


/// Adds pattern-matching-related methods to [GearHistoryDto].
extension GearHistoryDtoPatterns on GearHistoryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GearHistoryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GearHistoryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GearHistoryDto value)  $default,){
final _that = this;
switch (_that) {
case _GearHistoryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GearHistoryDto value)?  $default,){
final _that = this;
switch (_that) {
case _GearHistoryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GearAuthorityDto authority,  String sourceHash,  GearSubmissionDto submitted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GearHistoryDto() when $default != null:
return $default(_that.authority,_that.sourceHash,_that.submitted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GearAuthorityDto authority,  String sourceHash,  GearSubmissionDto submitted)  $default,) {final _that = this;
switch (_that) {
case _GearHistoryDto():
return $default(_that.authority,_that.sourceHash,_that.submitted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GearAuthorityDto authority,  String sourceHash,  GearSubmissionDto submitted)?  $default,) {final _that = this;
switch (_that) {
case _GearHistoryDto() when $default != null:
return $default(_that.authority,_that.sourceHash,_that.submitted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GearHistoryDto extends GearHistoryDto {
  const _GearHistoryDto({required this.authority, required this.sourceHash, required this.submitted}): super._();
  factory _GearHistoryDto.fromJson(Map<String, dynamic> json) => _$GearHistoryDtoFromJson(json);

@override final  GearAuthorityDto authority;
@override final  String sourceHash;
@override final  GearSubmissionDto submitted;

/// Create a copy of GearHistoryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearHistoryDtoCopyWith<_GearHistoryDto> get copyWith => __$GearHistoryDtoCopyWithImpl<_GearHistoryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GearHistoryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GearHistoryDto&&(identical(other.authority, authority) || other.authority == authority)&&(identical(other.sourceHash, sourceHash) || other.sourceHash == sourceHash)&&(identical(other.submitted, submitted) || other.submitted == submitted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,authority,sourceHash,submitted);

@override
String toString() {
  return 'GearHistoryDto(authority: $authority, sourceHash: $sourceHash, submitted: $submitted)';
}


}

/// @nodoc
abstract mixin class _$GearHistoryDtoCopyWith<$Res> implements $GearHistoryDtoCopyWith<$Res> {
  factory _$GearHistoryDtoCopyWith(_GearHistoryDto value, $Res Function(_GearHistoryDto) _then) = __$GearHistoryDtoCopyWithImpl;
@override @useResult
$Res call({
 GearAuthorityDto authority, String sourceHash, GearSubmissionDto submitted
});


@override $GearAuthorityDtoCopyWith<$Res> get authority;@override $GearSubmissionDtoCopyWith<$Res> get submitted;

}
/// @nodoc
class __$GearHistoryDtoCopyWithImpl<$Res>
    implements _$GearHistoryDtoCopyWith<$Res> {
  __$GearHistoryDtoCopyWithImpl(this._self, this._then);

  final _GearHistoryDto _self;
  final $Res Function(_GearHistoryDto) _then;

/// Create a copy of GearHistoryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? authority = null,Object? sourceHash = null,Object? submitted = null,}) {
  return _then(_GearHistoryDto(
authority: null == authority ? _self.authority : authority // ignore: cast_nullable_to_non_nullable
as GearAuthorityDto,sourceHash: null == sourceHash ? _self.sourceHash : sourceHash // ignore: cast_nullable_to_non_nullable
as String,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as GearSubmissionDto,
  ));
}

/// Create a copy of GearHistoryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearAuthorityDtoCopyWith<$Res> get authority {
  
  return $GearAuthorityDtoCopyWith<$Res>(_self.authority, (value) {
    return _then(_self.copyWith(authority: value));
  });
}/// Create a copy of GearHistoryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearSubmissionDtoCopyWith<$Res> get submitted {
  
  return $GearSubmissionDtoCopyWith<$Res>(_self.submitted, (value) {
    return _then(_self.copyWith(submitted: value));
  });
}
}

// dart format on
