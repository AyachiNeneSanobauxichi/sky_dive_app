// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'equipment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GearDocument {

 String get id; String get name; String get type; int? get byteSize; String? get sha256;
/// Create a copy of GearDocument
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearDocumentCopyWith<GearDocument> get copyWith => _$GearDocumentCopyWithImpl<GearDocument>(this as GearDocument, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearDocument&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize)&&(identical(other.sha256, sha256) || other.sha256 == sha256));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,type,byteSize,sha256);

@override
String toString() {
  return 'GearDocument(id: $id, name: $name, type: $type, byteSize: $byteSize, sha256: $sha256)';
}


}

/// @nodoc
abstract mixin class $GearDocumentCopyWith<$Res>  {
  factory $GearDocumentCopyWith(GearDocument value, $Res Function(GearDocument) _then) = _$GearDocumentCopyWithImpl;
@useResult
$Res call({
 String id, String name, String type, int? byteSize, String? sha256
});




}
/// @nodoc
class _$GearDocumentCopyWithImpl<$Res>
    implements $GearDocumentCopyWith<$Res> {
  _$GearDocumentCopyWithImpl(this._self, this._then);

  final GearDocument _self;
  final $Res Function(GearDocument) _then;

/// Create a copy of GearDocument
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


/// Adds pattern-matching-related methods to [GearDocument].
extension GearDocumentPatterns on GearDocument {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GearDocument value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GearDocument() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GearDocument value)  $default,){
final _that = this;
switch (_that) {
case _GearDocument():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GearDocument value)?  $default,){
final _that = this;
switch (_that) {
case _GearDocument() when $default != null:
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
case _GearDocument() when $default != null:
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
case _GearDocument():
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
case _GearDocument() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.byteSize,_that.sha256);case _:
  return null;

}
}

}

/// @nodoc


class _GearDocument implements GearDocument {
  const _GearDocument({required this.id, required this.name, required this.type, this.byteSize, this.sha256});
  

@override final  String id;
@override final  String name;
@override final  String type;
@override final  int? byteSize;
@override final  String? sha256;

/// Create a copy of GearDocument
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearDocumentCopyWith<_GearDocument> get copyWith => __$GearDocumentCopyWithImpl<_GearDocument>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GearDocument&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize)&&(identical(other.sha256, sha256) || other.sha256 == sha256));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,type,byteSize,sha256);

@override
String toString() {
  return 'GearDocument(id: $id, name: $name, type: $type, byteSize: $byteSize, sha256: $sha256)';
}


}

/// @nodoc
abstract mixin class _$GearDocumentCopyWith<$Res> implements $GearDocumentCopyWith<$Res> {
  factory _$GearDocumentCopyWith(_GearDocument value, $Res Function(_GearDocument) _then) = __$GearDocumentCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String type, int? byteSize, String? sha256
});




}
/// @nodoc
class __$GearDocumentCopyWithImpl<$Res>
    implements _$GearDocumentCopyWith<$Res> {
  __$GearDocumentCopyWithImpl(this._self, this._then);

  final _GearDocument _self;
  final $Res Function(_GearDocument) _then;

/// Create a copy of GearDocument
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,Object? byteSize = freezed,Object? sha256 = freezed,}) {
  return _then(_GearDocument(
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
mixin _$MainPoolItem {

 String get id; String get brand; double get size; String? get remarks;/// 备伞可用（不可用的伞包不能加入 / 叠伞）。
 bool get available;/// 已加入主伞池。
 bool get included; String get status; int get revision; int get packingToday; DateTime? get lastPackedAt; String? get lastPackedBy; String? get rigName; GearDocument? get containerPhoto;
/// Create a copy of MainPoolItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MainPoolItemCopyWith<MainPoolItem> get copyWith => _$MainPoolItemCopyWithImpl<MainPoolItem>(this as MainPoolItem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MainPoolItem&&(identical(other.id, id) || other.id == id)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.size, size) || other.size == size)&&(identical(other.remarks, remarks) || other.remarks == remarks)&&(identical(other.available, available) || other.available == available)&&(identical(other.included, included) || other.included == included)&&(identical(other.status, status) || other.status == status)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.packingToday, packingToday) || other.packingToday == packingToday)&&(identical(other.lastPackedAt, lastPackedAt) || other.lastPackedAt == lastPackedAt)&&(identical(other.lastPackedBy, lastPackedBy) || other.lastPackedBy == lastPackedBy)&&(identical(other.rigName, rigName) || other.rigName == rigName)&&(identical(other.containerPhoto, containerPhoto) || other.containerPhoto == containerPhoto));
}


@override
int get hashCode => Object.hash(runtimeType,id,brand,size,remarks,available,included,status,revision,packingToday,lastPackedAt,lastPackedBy,rigName,containerPhoto);

@override
String toString() {
  return 'MainPoolItem(id: $id, brand: $brand, size: $size, remarks: $remarks, available: $available, included: $included, status: $status, revision: $revision, packingToday: $packingToday, lastPackedAt: $lastPackedAt, lastPackedBy: $lastPackedBy, rigName: $rigName, containerPhoto: $containerPhoto)';
}


}

/// @nodoc
abstract mixin class $MainPoolItemCopyWith<$Res>  {
  factory $MainPoolItemCopyWith(MainPoolItem value, $Res Function(MainPoolItem) _then) = _$MainPoolItemCopyWithImpl;
@useResult
$Res call({
 String id, String brand, double size, String? remarks, bool available, bool included, String status, int revision, int packingToday, DateTime? lastPackedAt, String? lastPackedBy, String? rigName, GearDocument? containerPhoto
});


$GearDocumentCopyWith<$Res>? get containerPhoto;

}
/// @nodoc
class _$MainPoolItemCopyWithImpl<$Res>
    implements $MainPoolItemCopyWith<$Res> {
  _$MainPoolItemCopyWithImpl(this._self, this._then);

  final MainPoolItem _self;
  final $Res Function(MainPoolItem) _then;

/// Create a copy of MainPoolItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? brand = null,Object? size = null,Object? remarks = freezed,Object? available = null,Object? included = null,Object? status = null,Object? revision = null,Object? packingToday = null,Object? lastPackedAt = freezed,Object? lastPackedBy = freezed,Object? rigName = freezed,Object? containerPhoto = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as double,remarks: freezed == remarks ? _self.remarks : remarks // ignore: cast_nullable_to_non_nullable
as String?,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,included: null == included ? _self.included : included // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,packingToday: null == packingToday ? _self.packingToday : packingToday // ignore: cast_nullable_to_non_nullable
as int,lastPackedAt: freezed == lastPackedAt ? _self.lastPackedAt : lastPackedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastPackedBy: freezed == lastPackedBy ? _self.lastPackedBy : lastPackedBy // ignore: cast_nullable_to_non_nullable
as String?,rigName: freezed == rigName ? _self.rigName : rigName // ignore: cast_nullable_to_non_nullable
as String?,containerPhoto: freezed == containerPhoto ? _self.containerPhoto : containerPhoto // ignore: cast_nullable_to_non_nullable
as GearDocument?,
  ));
}
/// Create a copy of MainPoolItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearDocumentCopyWith<$Res>? get containerPhoto {
    if (_self.containerPhoto == null) {
    return null;
  }

  return $GearDocumentCopyWith<$Res>(_self.containerPhoto!, (value) {
    return _then(_self.copyWith(containerPhoto: value));
  });
}
}


/// Adds pattern-matching-related methods to [MainPoolItem].
extension MainPoolItemPatterns on MainPoolItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MainPoolItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MainPoolItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MainPoolItem value)  $default,){
final _that = this;
switch (_that) {
case _MainPoolItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MainPoolItem value)?  $default,){
final _that = this;
switch (_that) {
case _MainPoolItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String brand,  double size,  String? remarks,  bool available,  bool included,  String status,  int revision,  int packingToday,  DateTime? lastPackedAt,  String? lastPackedBy,  String? rigName,  GearDocument? containerPhoto)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MainPoolItem() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String brand,  double size,  String? remarks,  bool available,  bool included,  String status,  int revision,  int packingToday,  DateTime? lastPackedAt,  String? lastPackedBy,  String? rigName,  GearDocument? containerPhoto)  $default,) {final _that = this;
switch (_that) {
case _MainPoolItem():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String brand,  double size,  String? remarks,  bool available,  bool included,  String status,  int revision,  int packingToday,  DateTime? lastPackedAt,  String? lastPackedBy,  String? rigName,  GearDocument? containerPhoto)?  $default,) {final _that = this;
switch (_that) {
case _MainPoolItem() when $default != null:
return $default(_that.id,_that.brand,_that.size,_that.remarks,_that.available,_that.included,_that.status,_that.revision,_that.packingToday,_that.lastPackedAt,_that.lastPackedBy,_that.rigName,_that.containerPhoto);case _:
  return null;

}
}

}

/// @nodoc


class _MainPoolItem implements MainPoolItem {
  const _MainPoolItem({required this.id, required this.brand, required this.size, this.remarks, required this.available, required this.included, required this.status, required this.revision, required this.packingToday, this.lastPackedAt, this.lastPackedBy, this.rigName, this.containerPhoto});
  

@override final  String id;
@override final  String brand;
@override final  double size;
@override final  String? remarks;
/// 备伞可用（不可用的伞包不能加入 / 叠伞）。
@override final  bool available;
/// 已加入主伞池。
@override final  bool included;
@override final  String status;
@override final  int revision;
@override final  int packingToday;
@override final  DateTime? lastPackedAt;
@override final  String? lastPackedBy;
@override final  String? rigName;
@override final  GearDocument? containerPhoto;

/// Create a copy of MainPoolItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MainPoolItemCopyWith<_MainPoolItem> get copyWith => __$MainPoolItemCopyWithImpl<_MainPoolItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MainPoolItem&&(identical(other.id, id) || other.id == id)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.size, size) || other.size == size)&&(identical(other.remarks, remarks) || other.remarks == remarks)&&(identical(other.available, available) || other.available == available)&&(identical(other.included, included) || other.included == included)&&(identical(other.status, status) || other.status == status)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.packingToday, packingToday) || other.packingToday == packingToday)&&(identical(other.lastPackedAt, lastPackedAt) || other.lastPackedAt == lastPackedAt)&&(identical(other.lastPackedBy, lastPackedBy) || other.lastPackedBy == lastPackedBy)&&(identical(other.rigName, rigName) || other.rigName == rigName)&&(identical(other.containerPhoto, containerPhoto) || other.containerPhoto == containerPhoto));
}


@override
int get hashCode => Object.hash(runtimeType,id,brand,size,remarks,available,included,status,revision,packingToday,lastPackedAt,lastPackedBy,rigName,containerPhoto);

@override
String toString() {
  return 'MainPoolItem(id: $id, brand: $brand, size: $size, remarks: $remarks, available: $available, included: $included, status: $status, revision: $revision, packingToday: $packingToday, lastPackedAt: $lastPackedAt, lastPackedBy: $lastPackedBy, rigName: $rigName, containerPhoto: $containerPhoto)';
}


}

/// @nodoc
abstract mixin class _$MainPoolItemCopyWith<$Res> implements $MainPoolItemCopyWith<$Res> {
  factory _$MainPoolItemCopyWith(_MainPoolItem value, $Res Function(_MainPoolItem) _then) = __$MainPoolItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String brand, double size, String? remarks, bool available, bool included, String status, int revision, int packingToday, DateTime? lastPackedAt, String? lastPackedBy, String? rigName, GearDocument? containerPhoto
});


@override $GearDocumentCopyWith<$Res>? get containerPhoto;

}
/// @nodoc
class __$MainPoolItemCopyWithImpl<$Res>
    implements _$MainPoolItemCopyWith<$Res> {
  __$MainPoolItemCopyWithImpl(this._self, this._then);

  final _MainPoolItem _self;
  final $Res Function(_MainPoolItem) _then;

/// Create a copy of MainPoolItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? brand = null,Object? size = null,Object? remarks = freezed,Object? available = null,Object? included = null,Object? status = null,Object? revision = null,Object? packingToday = null,Object? lastPackedAt = freezed,Object? lastPackedBy = freezed,Object? rigName = freezed,Object? containerPhoto = freezed,}) {
  return _then(_MainPoolItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as double,remarks: freezed == remarks ? _self.remarks : remarks // ignore: cast_nullable_to_non_nullable
as String?,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,included: null == included ? _self.included : included // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,packingToday: null == packingToday ? _self.packingToday : packingToday // ignore: cast_nullable_to_non_nullable
as int,lastPackedAt: freezed == lastPackedAt ? _self.lastPackedAt : lastPackedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastPackedBy: freezed == lastPackedBy ? _self.lastPackedBy : lastPackedBy // ignore: cast_nullable_to_non_nullable
as String?,rigName: freezed == rigName ? _self.rigName : rigName // ignore: cast_nullable_to_non_nullable
as String?,containerPhoto: freezed == containerPhoto ? _self.containerPhoto : containerPhoto // ignore: cast_nullable_to_non_nullable
as GearDocument?,
  ));
}

/// Create a copy of MainPoolItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearDocumentCopyWith<$Res>? get containerPhoto {
    if (_self.containerPhoto == null) {
    return null;
  }

  return $GearDocumentCopyWith<$Res>(_self.containerPhoto!, (value) {
    return _then(_self.copyWith(containerPhoto: value));
  });
}
}

/// @nodoc
mixin _$PackingCount {

 String get accountId; String get name; int get count;
/// Create a copy of PackingCount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PackingCountCopyWith<PackingCount> get copyWith => _$PackingCountCopyWithImpl<PackingCount>(this as PackingCount, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PackingCount&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode => Object.hash(runtimeType,accountId,name,count);

@override
String toString() {
  return 'PackingCount(accountId: $accountId, name: $name, count: $count)';
}


}

/// @nodoc
abstract mixin class $PackingCountCopyWith<$Res>  {
  factory $PackingCountCopyWith(PackingCount value, $Res Function(PackingCount) _then) = _$PackingCountCopyWithImpl;
@useResult
$Res call({
 String accountId, String name, int count
});




}
/// @nodoc
class _$PackingCountCopyWithImpl<$Res>
    implements $PackingCountCopyWith<$Res> {
  _$PackingCountCopyWithImpl(this._self, this._then);

  final PackingCount _self;
  final $Res Function(PackingCount) _then;

/// Create a copy of PackingCount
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


/// Adds pattern-matching-related methods to [PackingCount].
extension PackingCountPatterns on PackingCount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PackingCount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PackingCount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PackingCount value)  $default,){
final _that = this;
switch (_that) {
case _PackingCount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PackingCount value)?  $default,){
final _that = this;
switch (_that) {
case _PackingCount() when $default != null:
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
case _PackingCount() when $default != null:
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
case _PackingCount():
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
case _PackingCount() when $default != null:
return $default(_that.accountId,_that.name,_that.count);case _:
  return null;

}
}

}

/// @nodoc


class _PackingCount implements PackingCount {
  const _PackingCount({required this.accountId, required this.name, required this.count});
  

@override final  String accountId;
@override final  String name;
@override final  int count;

/// Create a copy of PackingCount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PackingCountCopyWith<_PackingCount> get copyWith => __$PackingCountCopyWithImpl<_PackingCount>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PackingCount&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode => Object.hash(runtimeType,accountId,name,count);

@override
String toString() {
  return 'PackingCount(accountId: $accountId, name: $name, count: $count)';
}


}

/// @nodoc
abstract mixin class _$PackingCountCopyWith<$Res> implements $PackingCountCopyWith<$Res> {
  factory _$PackingCountCopyWith(_PackingCount value, $Res Function(_PackingCount) _then) = __$PackingCountCopyWithImpl;
@override @useResult
$Res call({
 String accountId, String name, int count
});




}
/// @nodoc
class __$PackingCountCopyWithImpl<$Res>
    implements _$PackingCountCopyWith<$Res> {
  __$PackingCountCopyWithImpl(this._self, this._then);

  final _PackingCount _self;
  final $Res Function(_PackingCount) _then;

/// Create a copy of PackingCount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountId = null,Object? name = null,Object? count = null,}) {
  return _then(_PackingCount(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$GearSubmission {

 String? get rigName; String get mainCanopyBrand; double get mainCanopySize; String? get mainCanopyDom; String? get reserveParachuteBrand; double? get reserveParachuteSize; String? get reserveParachuteDom; String? get aadBrand; String? get aadDom; String? get lastRepackDate; int? get mainCanopyUseCount; int? get reserveUseCount; int? get reserveRepackCount; int? get aadUseCount; String? get aadMaintenanceDate; String? get ownerName; Map<GearDocumentSlot, GearDocument> get documents;
/// Create a copy of GearSubmission
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearSubmissionCopyWith<GearSubmission> get copyWith => _$GearSubmissionCopyWithImpl<GearSubmission>(this as GearSubmission, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearSubmission&&(identical(other.rigName, rigName) || other.rigName == rigName)&&(identical(other.mainCanopyBrand, mainCanopyBrand) || other.mainCanopyBrand == mainCanopyBrand)&&(identical(other.mainCanopySize, mainCanopySize) || other.mainCanopySize == mainCanopySize)&&(identical(other.mainCanopyDom, mainCanopyDom) || other.mainCanopyDom == mainCanopyDom)&&(identical(other.reserveParachuteBrand, reserveParachuteBrand) || other.reserveParachuteBrand == reserveParachuteBrand)&&(identical(other.reserveParachuteSize, reserveParachuteSize) || other.reserveParachuteSize == reserveParachuteSize)&&(identical(other.reserveParachuteDom, reserveParachuteDom) || other.reserveParachuteDom == reserveParachuteDom)&&(identical(other.aadBrand, aadBrand) || other.aadBrand == aadBrand)&&(identical(other.aadDom, aadDom) || other.aadDom == aadDom)&&(identical(other.lastRepackDate, lastRepackDate) || other.lastRepackDate == lastRepackDate)&&(identical(other.mainCanopyUseCount, mainCanopyUseCount) || other.mainCanopyUseCount == mainCanopyUseCount)&&(identical(other.reserveUseCount, reserveUseCount) || other.reserveUseCount == reserveUseCount)&&(identical(other.reserveRepackCount, reserveRepackCount) || other.reserveRepackCount == reserveRepackCount)&&(identical(other.aadUseCount, aadUseCount) || other.aadUseCount == aadUseCount)&&(identical(other.aadMaintenanceDate, aadMaintenanceDate) || other.aadMaintenanceDate == aadMaintenanceDate)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&const DeepCollectionEquality().equals(other.documents, documents));
}


@override
int get hashCode => Object.hash(runtimeType,rigName,mainCanopyBrand,mainCanopySize,mainCanopyDom,reserveParachuteBrand,reserveParachuteSize,reserveParachuteDom,aadBrand,aadDom,lastRepackDate,mainCanopyUseCount,reserveUseCount,reserveRepackCount,aadUseCount,aadMaintenanceDate,ownerName,const DeepCollectionEquality().hash(documents));

@override
String toString() {
  return 'GearSubmission(rigName: $rigName, mainCanopyBrand: $mainCanopyBrand, mainCanopySize: $mainCanopySize, mainCanopyDom: $mainCanopyDom, reserveParachuteBrand: $reserveParachuteBrand, reserveParachuteSize: $reserveParachuteSize, reserveParachuteDom: $reserveParachuteDom, aadBrand: $aadBrand, aadDom: $aadDom, lastRepackDate: $lastRepackDate, mainCanopyUseCount: $mainCanopyUseCount, reserveUseCount: $reserveUseCount, reserveRepackCount: $reserveRepackCount, aadUseCount: $aadUseCount, aadMaintenanceDate: $aadMaintenanceDate, ownerName: $ownerName, documents: $documents)';
}


}

/// @nodoc
abstract mixin class $GearSubmissionCopyWith<$Res>  {
  factory $GearSubmissionCopyWith(GearSubmission value, $Res Function(GearSubmission) _then) = _$GearSubmissionCopyWithImpl;
@useResult
$Res call({
 String? rigName, String mainCanopyBrand, double mainCanopySize, String? mainCanopyDom, String? reserveParachuteBrand, double? reserveParachuteSize, String? reserveParachuteDom, String? aadBrand, String? aadDom, String? lastRepackDate, int? mainCanopyUseCount, int? reserveUseCount, int? reserveRepackCount, int? aadUseCount, String? aadMaintenanceDate, String? ownerName, Map<GearDocumentSlot, GearDocument> documents
});




}
/// @nodoc
class _$GearSubmissionCopyWithImpl<$Res>
    implements $GearSubmissionCopyWith<$Res> {
  _$GearSubmissionCopyWithImpl(this._self, this._then);

  final GearSubmission _self;
  final $Res Function(GearSubmission) _then;

/// Create a copy of GearSubmission
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rigName = freezed,Object? mainCanopyBrand = null,Object? mainCanopySize = null,Object? mainCanopyDom = freezed,Object? reserveParachuteBrand = freezed,Object? reserveParachuteSize = freezed,Object? reserveParachuteDom = freezed,Object? aadBrand = freezed,Object? aadDom = freezed,Object? lastRepackDate = freezed,Object? mainCanopyUseCount = freezed,Object? reserveUseCount = freezed,Object? reserveRepackCount = freezed,Object? aadUseCount = freezed,Object? aadMaintenanceDate = freezed,Object? ownerName = freezed,Object? documents = null,}) {
  return _then(_self.copyWith(
rigName: freezed == rigName ? _self.rigName : rigName // ignore: cast_nullable_to_non_nullable
as String?,mainCanopyBrand: null == mainCanopyBrand ? _self.mainCanopyBrand : mainCanopyBrand // ignore: cast_nullable_to_non_nullable
as String,mainCanopySize: null == mainCanopySize ? _self.mainCanopySize : mainCanopySize // ignore: cast_nullable_to_non_nullable
as double,mainCanopyDom: freezed == mainCanopyDom ? _self.mainCanopyDom : mainCanopyDom // ignore: cast_nullable_to_non_nullable
as String?,reserveParachuteBrand: freezed == reserveParachuteBrand ? _self.reserveParachuteBrand : reserveParachuteBrand // ignore: cast_nullable_to_non_nullable
as String?,reserveParachuteSize: freezed == reserveParachuteSize ? _self.reserveParachuteSize : reserveParachuteSize // ignore: cast_nullable_to_non_nullable
as double?,reserveParachuteDom: freezed == reserveParachuteDom ? _self.reserveParachuteDom : reserveParachuteDom // ignore: cast_nullable_to_non_nullable
as String?,aadBrand: freezed == aadBrand ? _self.aadBrand : aadBrand // ignore: cast_nullable_to_non_nullable
as String?,aadDom: freezed == aadDom ? _self.aadDom : aadDom // ignore: cast_nullable_to_non_nullable
as String?,lastRepackDate: freezed == lastRepackDate ? _self.lastRepackDate : lastRepackDate // ignore: cast_nullable_to_non_nullable
as String?,mainCanopyUseCount: freezed == mainCanopyUseCount ? _self.mainCanopyUseCount : mainCanopyUseCount // ignore: cast_nullable_to_non_nullable
as int?,reserveUseCount: freezed == reserveUseCount ? _self.reserveUseCount : reserveUseCount // ignore: cast_nullable_to_non_nullable
as int?,reserveRepackCount: freezed == reserveRepackCount ? _self.reserveRepackCount : reserveRepackCount // ignore: cast_nullable_to_non_nullable
as int?,aadUseCount: freezed == aadUseCount ? _self.aadUseCount : aadUseCount // ignore: cast_nullable_to_non_nullable
as int?,aadMaintenanceDate: freezed == aadMaintenanceDate ? _self.aadMaintenanceDate : aadMaintenanceDate // ignore: cast_nullable_to_non_nullable
as String?,ownerName: freezed == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String?,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as Map<GearDocumentSlot, GearDocument>,
  ));
}

}


/// Adds pattern-matching-related methods to [GearSubmission].
extension GearSubmissionPatterns on GearSubmission {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GearSubmission value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GearSubmission() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GearSubmission value)  $default,){
final _that = this;
switch (_that) {
case _GearSubmission():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GearSubmission value)?  $default,){
final _that = this;
switch (_that) {
case _GearSubmission() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? rigName,  String mainCanopyBrand,  double mainCanopySize,  String? mainCanopyDom,  String? reserveParachuteBrand,  double? reserveParachuteSize,  String? reserveParachuteDom,  String? aadBrand,  String? aadDom,  String? lastRepackDate,  int? mainCanopyUseCount,  int? reserveUseCount,  int? reserveRepackCount,  int? aadUseCount,  String? aadMaintenanceDate,  String? ownerName,  Map<GearDocumentSlot, GearDocument> documents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GearSubmission() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? rigName,  String mainCanopyBrand,  double mainCanopySize,  String? mainCanopyDom,  String? reserveParachuteBrand,  double? reserveParachuteSize,  String? reserveParachuteDom,  String? aadBrand,  String? aadDom,  String? lastRepackDate,  int? mainCanopyUseCount,  int? reserveUseCount,  int? reserveRepackCount,  int? aadUseCount,  String? aadMaintenanceDate,  String? ownerName,  Map<GearDocumentSlot, GearDocument> documents)  $default,) {final _that = this;
switch (_that) {
case _GearSubmission():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? rigName,  String mainCanopyBrand,  double mainCanopySize,  String? mainCanopyDom,  String? reserveParachuteBrand,  double? reserveParachuteSize,  String? reserveParachuteDom,  String? aadBrand,  String? aadDom,  String? lastRepackDate,  int? mainCanopyUseCount,  int? reserveUseCount,  int? reserveRepackCount,  int? aadUseCount,  String? aadMaintenanceDate,  String? ownerName,  Map<GearDocumentSlot, GearDocument> documents)?  $default,) {final _that = this;
switch (_that) {
case _GearSubmission() when $default != null:
return $default(_that.rigName,_that.mainCanopyBrand,_that.mainCanopySize,_that.mainCanopyDom,_that.reserveParachuteBrand,_that.reserveParachuteSize,_that.reserveParachuteDom,_that.aadBrand,_that.aadDom,_that.lastRepackDate,_that.mainCanopyUseCount,_that.reserveUseCount,_that.reserveRepackCount,_that.aadUseCount,_that.aadMaintenanceDate,_that.ownerName,_that.documents);case _:
  return null;

}
}

}

/// @nodoc


class _GearSubmission implements GearSubmission {
  const _GearSubmission({this.rigName, required this.mainCanopyBrand, required this.mainCanopySize, this.mainCanopyDom, this.reserveParachuteBrand, this.reserveParachuteSize, this.reserveParachuteDom, this.aadBrand, this.aadDom, this.lastRepackDate, this.mainCanopyUseCount, this.reserveUseCount, this.reserveRepackCount, this.aadUseCount, this.aadMaintenanceDate, this.ownerName, final  Map<GearDocumentSlot, GearDocument> documents = const <GearDocumentSlot, GearDocument>{}}): _documents = documents;
  

@override final  String? rigName;
@override final  String mainCanopyBrand;
@override final  double mainCanopySize;
@override final  String? mainCanopyDom;
@override final  String? reserveParachuteBrand;
@override final  double? reserveParachuteSize;
@override final  String? reserveParachuteDom;
@override final  String? aadBrand;
@override final  String? aadDom;
@override final  String? lastRepackDate;
@override final  int? mainCanopyUseCount;
@override final  int? reserveUseCount;
@override final  int? reserveRepackCount;
@override final  int? aadUseCount;
@override final  String? aadMaintenanceDate;
@override final  String? ownerName;
 final  Map<GearDocumentSlot, GearDocument> _documents;
@override@JsonKey() Map<GearDocumentSlot, GearDocument> get documents {
  if (_documents is EqualUnmodifiableMapView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_documents);
}


/// Create a copy of GearSubmission
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearSubmissionCopyWith<_GearSubmission> get copyWith => __$GearSubmissionCopyWithImpl<_GearSubmission>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GearSubmission&&(identical(other.rigName, rigName) || other.rigName == rigName)&&(identical(other.mainCanopyBrand, mainCanopyBrand) || other.mainCanopyBrand == mainCanopyBrand)&&(identical(other.mainCanopySize, mainCanopySize) || other.mainCanopySize == mainCanopySize)&&(identical(other.mainCanopyDom, mainCanopyDom) || other.mainCanopyDom == mainCanopyDom)&&(identical(other.reserveParachuteBrand, reserveParachuteBrand) || other.reserveParachuteBrand == reserveParachuteBrand)&&(identical(other.reserveParachuteSize, reserveParachuteSize) || other.reserveParachuteSize == reserveParachuteSize)&&(identical(other.reserveParachuteDom, reserveParachuteDom) || other.reserveParachuteDom == reserveParachuteDom)&&(identical(other.aadBrand, aadBrand) || other.aadBrand == aadBrand)&&(identical(other.aadDom, aadDom) || other.aadDom == aadDom)&&(identical(other.lastRepackDate, lastRepackDate) || other.lastRepackDate == lastRepackDate)&&(identical(other.mainCanopyUseCount, mainCanopyUseCount) || other.mainCanopyUseCount == mainCanopyUseCount)&&(identical(other.reserveUseCount, reserveUseCount) || other.reserveUseCount == reserveUseCount)&&(identical(other.reserveRepackCount, reserveRepackCount) || other.reserveRepackCount == reserveRepackCount)&&(identical(other.aadUseCount, aadUseCount) || other.aadUseCount == aadUseCount)&&(identical(other.aadMaintenanceDate, aadMaintenanceDate) || other.aadMaintenanceDate == aadMaintenanceDate)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&const DeepCollectionEquality().equals(other._documents, _documents));
}


@override
int get hashCode => Object.hash(runtimeType,rigName,mainCanopyBrand,mainCanopySize,mainCanopyDom,reserveParachuteBrand,reserveParachuteSize,reserveParachuteDom,aadBrand,aadDom,lastRepackDate,mainCanopyUseCount,reserveUseCount,reserveRepackCount,aadUseCount,aadMaintenanceDate,ownerName,const DeepCollectionEquality().hash(_documents));

@override
String toString() {
  return 'GearSubmission(rigName: $rigName, mainCanopyBrand: $mainCanopyBrand, mainCanopySize: $mainCanopySize, mainCanopyDom: $mainCanopyDom, reserveParachuteBrand: $reserveParachuteBrand, reserveParachuteSize: $reserveParachuteSize, reserveParachuteDom: $reserveParachuteDom, aadBrand: $aadBrand, aadDom: $aadDom, lastRepackDate: $lastRepackDate, mainCanopyUseCount: $mainCanopyUseCount, reserveUseCount: $reserveUseCount, reserveRepackCount: $reserveRepackCount, aadUseCount: $aadUseCount, aadMaintenanceDate: $aadMaintenanceDate, ownerName: $ownerName, documents: $documents)';
}


}

/// @nodoc
abstract mixin class _$GearSubmissionCopyWith<$Res> implements $GearSubmissionCopyWith<$Res> {
  factory _$GearSubmissionCopyWith(_GearSubmission value, $Res Function(_GearSubmission) _then) = __$GearSubmissionCopyWithImpl;
@override @useResult
$Res call({
 String? rigName, String mainCanopyBrand, double mainCanopySize, String? mainCanopyDom, String? reserveParachuteBrand, double? reserveParachuteSize, String? reserveParachuteDom, String? aadBrand, String? aadDom, String? lastRepackDate, int? mainCanopyUseCount, int? reserveUseCount, int? reserveRepackCount, int? aadUseCount, String? aadMaintenanceDate, String? ownerName, Map<GearDocumentSlot, GearDocument> documents
});




}
/// @nodoc
class __$GearSubmissionCopyWithImpl<$Res>
    implements _$GearSubmissionCopyWith<$Res> {
  __$GearSubmissionCopyWithImpl(this._self, this._then);

  final _GearSubmission _self;
  final $Res Function(_GearSubmission) _then;

/// Create a copy of GearSubmission
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rigName = freezed,Object? mainCanopyBrand = null,Object? mainCanopySize = null,Object? mainCanopyDom = freezed,Object? reserveParachuteBrand = freezed,Object? reserveParachuteSize = freezed,Object? reserveParachuteDom = freezed,Object? aadBrand = freezed,Object? aadDom = freezed,Object? lastRepackDate = freezed,Object? mainCanopyUseCount = freezed,Object? reserveUseCount = freezed,Object? reserveRepackCount = freezed,Object? aadUseCount = freezed,Object? aadMaintenanceDate = freezed,Object? ownerName = freezed,Object? documents = null,}) {
  return _then(_GearSubmission(
rigName: freezed == rigName ? _self.rigName : rigName // ignore: cast_nullable_to_non_nullable
as String?,mainCanopyBrand: null == mainCanopyBrand ? _self.mainCanopyBrand : mainCanopyBrand // ignore: cast_nullable_to_non_nullable
as String,mainCanopySize: null == mainCanopySize ? _self.mainCanopySize : mainCanopySize // ignore: cast_nullable_to_non_nullable
as double,mainCanopyDom: freezed == mainCanopyDom ? _self.mainCanopyDom : mainCanopyDom // ignore: cast_nullable_to_non_nullable
as String?,reserveParachuteBrand: freezed == reserveParachuteBrand ? _self.reserveParachuteBrand : reserveParachuteBrand // ignore: cast_nullable_to_non_nullable
as String?,reserveParachuteSize: freezed == reserveParachuteSize ? _self.reserveParachuteSize : reserveParachuteSize // ignore: cast_nullable_to_non_nullable
as double?,reserveParachuteDom: freezed == reserveParachuteDom ? _self.reserveParachuteDom : reserveParachuteDom // ignore: cast_nullable_to_non_nullable
as String?,aadBrand: freezed == aadBrand ? _self.aadBrand : aadBrand // ignore: cast_nullable_to_non_nullable
as String?,aadDom: freezed == aadDom ? _self.aadDom : aadDom // ignore: cast_nullable_to_non_nullable
as String?,lastRepackDate: freezed == lastRepackDate ? _self.lastRepackDate : lastRepackDate // ignore: cast_nullable_to_non_nullable
as String?,mainCanopyUseCount: freezed == mainCanopyUseCount ? _self.mainCanopyUseCount : mainCanopyUseCount // ignore: cast_nullable_to_non_nullable
as int?,reserveUseCount: freezed == reserveUseCount ? _self.reserveUseCount : reserveUseCount // ignore: cast_nullable_to_non_nullable
as int?,reserveRepackCount: freezed == reserveRepackCount ? _self.reserveRepackCount : reserveRepackCount // ignore: cast_nullable_to_non_nullable
as int?,aadUseCount: freezed == aadUseCount ? _self.aadUseCount : aadUseCount // ignore: cast_nullable_to_non_nullable
as int?,aadMaintenanceDate: freezed == aadMaintenanceDate ? _self.aadMaintenanceDate : aadMaintenanceDate // ignore: cast_nullable_to_non_nullable
as String?,ownerName: freezed == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String?,documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as Map<GearDocumentSlot, GearDocument>,
  ));
}


}

/// @nodoc
mixin _$GearAuthority {

 String get eventId; String get action; bool get approved; String? get confirmedRepackDate; int get repackDurationDays; String? get repackValidUntil; String get note; int get revision; String get engineerName; DateTime get confirmedAt;
/// Create a copy of GearAuthority
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearAuthorityCopyWith<GearAuthority> get copyWith => _$GearAuthorityCopyWithImpl<GearAuthority>(this as GearAuthority, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearAuthority&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.action, action) || other.action == action)&&(identical(other.approved, approved) || other.approved == approved)&&(identical(other.confirmedRepackDate, confirmedRepackDate) || other.confirmedRepackDate == confirmedRepackDate)&&(identical(other.repackDurationDays, repackDurationDays) || other.repackDurationDays == repackDurationDays)&&(identical(other.repackValidUntil, repackValidUntil) || other.repackValidUntil == repackValidUntil)&&(identical(other.note, note) || other.note == note)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.engineerName, engineerName) || other.engineerName == engineerName)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt));
}


@override
int get hashCode => Object.hash(runtimeType,eventId,action,approved,confirmedRepackDate,repackDurationDays,repackValidUntil,note,revision,engineerName,confirmedAt);

@override
String toString() {
  return 'GearAuthority(eventId: $eventId, action: $action, approved: $approved, confirmedRepackDate: $confirmedRepackDate, repackDurationDays: $repackDurationDays, repackValidUntil: $repackValidUntil, note: $note, revision: $revision, engineerName: $engineerName, confirmedAt: $confirmedAt)';
}


}

/// @nodoc
abstract mixin class $GearAuthorityCopyWith<$Res>  {
  factory $GearAuthorityCopyWith(GearAuthority value, $Res Function(GearAuthority) _then) = _$GearAuthorityCopyWithImpl;
@useResult
$Res call({
 String eventId, String action, bool approved, String? confirmedRepackDate, int repackDurationDays, String? repackValidUntil, String note, int revision, String engineerName, DateTime confirmedAt
});




}
/// @nodoc
class _$GearAuthorityCopyWithImpl<$Res>
    implements $GearAuthorityCopyWith<$Res> {
  _$GearAuthorityCopyWithImpl(this._self, this._then);

  final GearAuthority _self;
  final $Res Function(GearAuthority) _then;

/// Create a copy of GearAuthority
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
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [GearAuthority].
extension GearAuthorityPatterns on GearAuthority {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GearAuthority value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GearAuthority() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GearAuthority value)  $default,){
final _that = this;
switch (_that) {
case _GearAuthority():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GearAuthority value)?  $default,){
final _that = this;
switch (_that) {
case _GearAuthority() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eventId,  String action,  bool approved,  String? confirmedRepackDate,  int repackDurationDays,  String? repackValidUntil,  String note,  int revision,  String engineerName,  DateTime confirmedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GearAuthority() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eventId,  String action,  bool approved,  String? confirmedRepackDate,  int repackDurationDays,  String? repackValidUntil,  String note,  int revision,  String engineerName,  DateTime confirmedAt)  $default,) {final _that = this;
switch (_that) {
case _GearAuthority():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eventId,  String action,  bool approved,  String? confirmedRepackDate,  int repackDurationDays,  String? repackValidUntil,  String note,  int revision,  String engineerName,  DateTime confirmedAt)?  $default,) {final _that = this;
switch (_that) {
case _GearAuthority() when $default != null:
return $default(_that.eventId,_that.action,_that.approved,_that.confirmedRepackDate,_that.repackDurationDays,_that.repackValidUntil,_that.note,_that.revision,_that.engineerName,_that.confirmedAt);case _:
  return null;

}
}

}

/// @nodoc


class _GearAuthority implements GearAuthority {
  const _GearAuthority({required this.eventId, required this.action, required this.approved, this.confirmedRepackDate, required this.repackDurationDays, this.repackValidUntil, required this.note, required this.revision, required this.engineerName, required this.confirmedAt});
  

@override final  String eventId;
@override final  String action;
@override final  bool approved;
@override final  String? confirmedRepackDate;
@override final  int repackDurationDays;
@override final  String? repackValidUntil;
@override final  String note;
@override final  int revision;
@override final  String engineerName;
@override final  DateTime confirmedAt;

/// Create a copy of GearAuthority
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearAuthorityCopyWith<_GearAuthority> get copyWith => __$GearAuthorityCopyWithImpl<_GearAuthority>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GearAuthority&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.action, action) || other.action == action)&&(identical(other.approved, approved) || other.approved == approved)&&(identical(other.confirmedRepackDate, confirmedRepackDate) || other.confirmedRepackDate == confirmedRepackDate)&&(identical(other.repackDurationDays, repackDurationDays) || other.repackDurationDays == repackDurationDays)&&(identical(other.repackValidUntil, repackValidUntil) || other.repackValidUntil == repackValidUntil)&&(identical(other.note, note) || other.note == note)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.engineerName, engineerName) || other.engineerName == engineerName)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt));
}


@override
int get hashCode => Object.hash(runtimeType,eventId,action,approved,confirmedRepackDate,repackDurationDays,repackValidUntil,note,revision,engineerName,confirmedAt);

@override
String toString() {
  return 'GearAuthority(eventId: $eventId, action: $action, approved: $approved, confirmedRepackDate: $confirmedRepackDate, repackDurationDays: $repackDurationDays, repackValidUntil: $repackValidUntil, note: $note, revision: $revision, engineerName: $engineerName, confirmedAt: $confirmedAt)';
}


}

/// @nodoc
abstract mixin class _$GearAuthorityCopyWith<$Res> implements $GearAuthorityCopyWith<$Res> {
  factory _$GearAuthorityCopyWith(_GearAuthority value, $Res Function(_GearAuthority) _then) = __$GearAuthorityCopyWithImpl;
@override @useResult
$Res call({
 String eventId, String action, bool approved, String? confirmedRepackDate, int repackDurationDays, String? repackValidUntil, String note, int revision, String engineerName, DateTime confirmedAt
});




}
/// @nodoc
class __$GearAuthorityCopyWithImpl<$Res>
    implements _$GearAuthorityCopyWith<$Res> {
  __$GearAuthorityCopyWithImpl(this._self, this._then);

  final _GearAuthority _self;
  final $Res Function(_GearAuthority) _then;

/// Create a copy of GearAuthority
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? action = null,Object? approved = null,Object? confirmedRepackDate = freezed,Object? repackDurationDays = null,Object? repackValidUntil = freezed,Object? note = null,Object? revision = null,Object? engineerName = null,Object? confirmedAt = null,}) {
  return _then(_GearAuthority(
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
as DateTime,
  ));
}


}

/// @nodoc
mixin _$Gear {

 String get equipmentId; String? get memberId; String get memberName; String? get loginNo;/// 申报内容指纹：写入时回传，服务端据此拒绝基于旧内容的修改。
 String get sourceHash; GearSubmission get submitted; GearAuthority? get authority; bool get pendingReview; String? get category; bool get expiryBlocksFlight;
/// Create a copy of Gear
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearCopyWith<Gear> get copyWith => _$GearCopyWithImpl<Gear>(this as Gear, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Gear&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.memberName, memberName) || other.memberName == memberName)&&(identical(other.loginNo, loginNo) || other.loginNo == loginNo)&&(identical(other.sourceHash, sourceHash) || other.sourceHash == sourceHash)&&(identical(other.submitted, submitted) || other.submitted == submitted)&&(identical(other.authority, authority) || other.authority == authority)&&(identical(other.pendingReview, pendingReview) || other.pendingReview == pendingReview)&&(identical(other.category, category) || other.category == category)&&(identical(other.expiryBlocksFlight, expiryBlocksFlight) || other.expiryBlocksFlight == expiryBlocksFlight));
}


@override
int get hashCode => Object.hash(runtimeType,equipmentId,memberId,memberName,loginNo,sourceHash,submitted,authority,pendingReview,category,expiryBlocksFlight);

@override
String toString() {
  return 'Gear(equipmentId: $equipmentId, memberId: $memberId, memberName: $memberName, loginNo: $loginNo, sourceHash: $sourceHash, submitted: $submitted, authority: $authority, pendingReview: $pendingReview, category: $category, expiryBlocksFlight: $expiryBlocksFlight)';
}


}

/// @nodoc
abstract mixin class $GearCopyWith<$Res>  {
  factory $GearCopyWith(Gear value, $Res Function(Gear) _then) = _$GearCopyWithImpl;
@useResult
$Res call({
 String equipmentId, String? memberId, String memberName, String? loginNo, String sourceHash, GearSubmission submitted, GearAuthority? authority, bool pendingReview, String? category, bool expiryBlocksFlight
});


$GearSubmissionCopyWith<$Res> get submitted;$GearAuthorityCopyWith<$Res>? get authority;

}
/// @nodoc
class _$GearCopyWithImpl<$Res>
    implements $GearCopyWith<$Res> {
  _$GearCopyWithImpl(this._self, this._then);

  final Gear _self;
  final $Res Function(Gear) _then;

/// Create a copy of Gear
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? equipmentId = null,Object? memberId = freezed,Object? memberName = null,Object? loginNo = freezed,Object? sourceHash = null,Object? submitted = null,Object? authority = freezed,Object? pendingReview = null,Object? category = freezed,Object? expiryBlocksFlight = null,}) {
  return _then(_self.copyWith(
equipmentId: null == equipmentId ? _self.equipmentId : equipmentId // ignore: cast_nullable_to_non_nullable
as String,memberId: freezed == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String?,memberName: null == memberName ? _self.memberName : memberName // ignore: cast_nullable_to_non_nullable
as String,loginNo: freezed == loginNo ? _self.loginNo : loginNo // ignore: cast_nullable_to_non_nullable
as String?,sourceHash: null == sourceHash ? _self.sourceHash : sourceHash // ignore: cast_nullable_to_non_nullable
as String,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as GearSubmission,authority: freezed == authority ? _self.authority : authority // ignore: cast_nullable_to_non_nullable
as GearAuthority?,pendingReview: null == pendingReview ? _self.pendingReview : pendingReview // ignore: cast_nullable_to_non_nullable
as bool,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,expiryBlocksFlight: null == expiryBlocksFlight ? _self.expiryBlocksFlight : expiryBlocksFlight // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of Gear
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearSubmissionCopyWith<$Res> get submitted {
  
  return $GearSubmissionCopyWith<$Res>(_self.submitted, (value) {
    return _then(_self.copyWith(submitted: value));
  });
}/// Create a copy of Gear
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearAuthorityCopyWith<$Res>? get authority {
    if (_self.authority == null) {
    return null;
  }

  return $GearAuthorityCopyWith<$Res>(_self.authority!, (value) {
    return _then(_self.copyWith(authority: value));
  });
}
}


/// Adds pattern-matching-related methods to [Gear].
extension GearPatterns on Gear {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Gear value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Gear() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Gear value)  $default,){
final _that = this;
switch (_that) {
case _Gear():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Gear value)?  $default,){
final _that = this;
switch (_that) {
case _Gear() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String equipmentId,  String? memberId,  String memberName,  String? loginNo,  String sourceHash,  GearSubmission submitted,  GearAuthority? authority,  bool pendingReview,  String? category,  bool expiryBlocksFlight)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Gear() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String equipmentId,  String? memberId,  String memberName,  String? loginNo,  String sourceHash,  GearSubmission submitted,  GearAuthority? authority,  bool pendingReview,  String? category,  bool expiryBlocksFlight)  $default,) {final _that = this;
switch (_that) {
case _Gear():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String equipmentId,  String? memberId,  String memberName,  String? loginNo,  String sourceHash,  GearSubmission submitted,  GearAuthority? authority,  bool pendingReview,  String? category,  bool expiryBlocksFlight)?  $default,) {final _that = this;
switch (_that) {
case _Gear() when $default != null:
return $default(_that.equipmentId,_that.memberId,_that.memberName,_that.loginNo,_that.sourceHash,_that.submitted,_that.authority,_that.pendingReview,_that.category,_that.expiryBlocksFlight);case _:
  return null;

}
}

}

/// @nodoc


class _Gear extends Gear {
  const _Gear({required this.equipmentId, this.memberId, required this.memberName, this.loginNo, required this.sourceHash, required this.submitted, this.authority, required this.pendingReview, this.category, required this.expiryBlocksFlight}): super._();
  

@override final  String equipmentId;
@override final  String? memberId;
@override final  String memberName;
@override final  String? loginNo;
/// 申报内容指纹：写入时回传，服务端据此拒绝基于旧内容的修改。
@override final  String sourceHash;
@override final  GearSubmission submitted;
@override final  GearAuthority? authority;
@override final  bool pendingReview;
@override final  String? category;
@override final  bool expiryBlocksFlight;

/// Create a copy of Gear
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearCopyWith<_Gear> get copyWith => __$GearCopyWithImpl<_Gear>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Gear&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.memberName, memberName) || other.memberName == memberName)&&(identical(other.loginNo, loginNo) || other.loginNo == loginNo)&&(identical(other.sourceHash, sourceHash) || other.sourceHash == sourceHash)&&(identical(other.submitted, submitted) || other.submitted == submitted)&&(identical(other.authority, authority) || other.authority == authority)&&(identical(other.pendingReview, pendingReview) || other.pendingReview == pendingReview)&&(identical(other.category, category) || other.category == category)&&(identical(other.expiryBlocksFlight, expiryBlocksFlight) || other.expiryBlocksFlight == expiryBlocksFlight));
}


@override
int get hashCode => Object.hash(runtimeType,equipmentId,memberId,memberName,loginNo,sourceHash,submitted,authority,pendingReview,category,expiryBlocksFlight);

@override
String toString() {
  return 'Gear(equipmentId: $equipmentId, memberId: $memberId, memberName: $memberName, loginNo: $loginNo, sourceHash: $sourceHash, submitted: $submitted, authority: $authority, pendingReview: $pendingReview, category: $category, expiryBlocksFlight: $expiryBlocksFlight)';
}


}

/// @nodoc
abstract mixin class _$GearCopyWith<$Res> implements $GearCopyWith<$Res> {
  factory _$GearCopyWith(_Gear value, $Res Function(_Gear) _then) = __$GearCopyWithImpl;
@override @useResult
$Res call({
 String equipmentId, String? memberId, String memberName, String? loginNo, String sourceHash, GearSubmission submitted, GearAuthority? authority, bool pendingReview, String? category, bool expiryBlocksFlight
});


@override $GearSubmissionCopyWith<$Res> get submitted;@override $GearAuthorityCopyWith<$Res>? get authority;

}
/// @nodoc
class __$GearCopyWithImpl<$Res>
    implements _$GearCopyWith<$Res> {
  __$GearCopyWithImpl(this._self, this._then);

  final _Gear _self;
  final $Res Function(_Gear) _then;

/// Create a copy of Gear
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? equipmentId = null,Object? memberId = freezed,Object? memberName = null,Object? loginNo = freezed,Object? sourceHash = null,Object? submitted = null,Object? authority = freezed,Object? pendingReview = null,Object? category = freezed,Object? expiryBlocksFlight = null,}) {
  return _then(_Gear(
equipmentId: null == equipmentId ? _self.equipmentId : equipmentId // ignore: cast_nullable_to_non_nullable
as String,memberId: freezed == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String?,memberName: null == memberName ? _self.memberName : memberName // ignore: cast_nullable_to_non_nullable
as String,loginNo: freezed == loginNo ? _self.loginNo : loginNo // ignore: cast_nullable_to_non_nullable
as String?,sourceHash: null == sourceHash ? _self.sourceHash : sourceHash // ignore: cast_nullable_to_non_nullable
as String,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as GearSubmission,authority: freezed == authority ? _self.authority : authority // ignore: cast_nullable_to_non_nullable
as GearAuthority?,pendingReview: null == pendingReview ? _self.pendingReview : pendingReview // ignore: cast_nullable_to_non_nullable
as bool,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,expiryBlocksFlight: null == expiryBlocksFlight ? _self.expiryBlocksFlight : expiryBlocksFlight // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of Gear
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearSubmissionCopyWith<$Res> get submitted {
  
  return $GearSubmissionCopyWith<$Res>(_self.submitted, (value) {
    return _then(_self.copyWith(submitted: value));
  });
}/// Create a copy of Gear
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearAuthorityCopyWith<$Res>? get authority {
    if (_self.authority == null) {
    return null;
  }

  return $GearAuthorityCopyWith<$Res>(_self.authority!, (value) {
    return _then(_self.copyWith(authority: value));
  });
}
}

/// @nodoc
mixin _$GearHistory {

 GearAuthority get authority; String get sourceHash; GearSubmission get submitted;
/// Create a copy of GearHistory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearHistoryCopyWith<GearHistory> get copyWith => _$GearHistoryCopyWithImpl<GearHistory>(this as GearHistory, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearHistory&&(identical(other.authority, authority) || other.authority == authority)&&(identical(other.sourceHash, sourceHash) || other.sourceHash == sourceHash)&&(identical(other.submitted, submitted) || other.submitted == submitted));
}


@override
int get hashCode => Object.hash(runtimeType,authority,sourceHash,submitted);

@override
String toString() {
  return 'GearHistory(authority: $authority, sourceHash: $sourceHash, submitted: $submitted)';
}


}

/// @nodoc
abstract mixin class $GearHistoryCopyWith<$Res>  {
  factory $GearHistoryCopyWith(GearHistory value, $Res Function(GearHistory) _then) = _$GearHistoryCopyWithImpl;
@useResult
$Res call({
 GearAuthority authority, String sourceHash, GearSubmission submitted
});


$GearAuthorityCopyWith<$Res> get authority;$GearSubmissionCopyWith<$Res> get submitted;

}
/// @nodoc
class _$GearHistoryCopyWithImpl<$Res>
    implements $GearHistoryCopyWith<$Res> {
  _$GearHistoryCopyWithImpl(this._self, this._then);

  final GearHistory _self;
  final $Res Function(GearHistory) _then;

/// Create a copy of GearHistory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? authority = null,Object? sourceHash = null,Object? submitted = null,}) {
  return _then(_self.copyWith(
authority: null == authority ? _self.authority : authority // ignore: cast_nullable_to_non_nullable
as GearAuthority,sourceHash: null == sourceHash ? _self.sourceHash : sourceHash // ignore: cast_nullable_to_non_nullable
as String,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as GearSubmission,
  ));
}
/// Create a copy of GearHistory
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearAuthorityCopyWith<$Res> get authority {
  
  return $GearAuthorityCopyWith<$Res>(_self.authority, (value) {
    return _then(_self.copyWith(authority: value));
  });
}/// Create a copy of GearHistory
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearSubmissionCopyWith<$Res> get submitted {
  
  return $GearSubmissionCopyWith<$Res>(_self.submitted, (value) {
    return _then(_self.copyWith(submitted: value));
  });
}
}


/// Adds pattern-matching-related methods to [GearHistory].
extension GearHistoryPatterns on GearHistory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GearHistory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GearHistory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GearHistory value)  $default,){
final _that = this;
switch (_that) {
case _GearHistory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GearHistory value)?  $default,){
final _that = this;
switch (_that) {
case _GearHistory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GearAuthority authority,  String sourceHash,  GearSubmission submitted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GearHistory() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GearAuthority authority,  String sourceHash,  GearSubmission submitted)  $default,) {final _that = this;
switch (_that) {
case _GearHistory():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GearAuthority authority,  String sourceHash,  GearSubmission submitted)?  $default,) {final _that = this;
switch (_that) {
case _GearHistory() when $default != null:
return $default(_that.authority,_that.sourceHash,_that.submitted);case _:
  return null;

}
}

}

/// @nodoc


class _GearHistory implements GearHistory {
  const _GearHistory({required this.authority, required this.sourceHash, required this.submitted});
  

@override final  GearAuthority authority;
@override final  String sourceHash;
@override final  GearSubmission submitted;

/// Create a copy of GearHistory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearHistoryCopyWith<_GearHistory> get copyWith => __$GearHistoryCopyWithImpl<_GearHistory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GearHistory&&(identical(other.authority, authority) || other.authority == authority)&&(identical(other.sourceHash, sourceHash) || other.sourceHash == sourceHash)&&(identical(other.submitted, submitted) || other.submitted == submitted));
}


@override
int get hashCode => Object.hash(runtimeType,authority,sourceHash,submitted);

@override
String toString() {
  return 'GearHistory(authority: $authority, sourceHash: $sourceHash, submitted: $submitted)';
}


}

/// @nodoc
abstract mixin class _$GearHistoryCopyWith<$Res> implements $GearHistoryCopyWith<$Res> {
  factory _$GearHistoryCopyWith(_GearHistory value, $Res Function(_GearHistory) _then) = __$GearHistoryCopyWithImpl;
@override @useResult
$Res call({
 GearAuthority authority, String sourceHash, GearSubmission submitted
});


@override $GearAuthorityCopyWith<$Res> get authority;@override $GearSubmissionCopyWith<$Res> get submitted;

}
/// @nodoc
class __$GearHistoryCopyWithImpl<$Res>
    implements _$GearHistoryCopyWith<$Res> {
  __$GearHistoryCopyWithImpl(this._self, this._then);

  final _GearHistory _self;
  final $Res Function(_GearHistory) _then;

/// Create a copy of GearHistory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? authority = null,Object? sourceHash = null,Object? submitted = null,}) {
  return _then(_GearHistory(
authority: null == authority ? _self.authority : authority // ignore: cast_nullable_to_non_nullable
as GearAuthority,sourceHash: null == sourceHash ? _self.sourceHash : sourceHash // ignore: cast_nullable_to_non_nullable
as String,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as GearSubmission,
  ));
}

/// Create a copy of GearHistory
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearAuthorityCopyWith<$Res> get authority {
  
  return $GearAuthorityCopyWith<$Res>(_self.authority, (value) {
    return _then(_self.copyWith(authority: value));
  });
}/// Create a copy of GearHistory
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearSubmissionCopyWith<$Res> get submitted {
  
  return $GearSubmissionCopyWith<$Res>(_self.submitted, (value) {
    return _then(_self.copyWith(submitted: value));
  });
}
}

/// @nodoc
mixin _$GearAttachment {

 String get id; String get name; String get type; Uint8List get bytes;
/// Create a copy of GearAttachment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearAttachmentCopyWith<GearAttachment> get copyWith => _$GearAttachmentCopyWithImpl<GearAttachment>(this as GearAttachment, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearAttachment&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.bytes, bytes));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,type,const DeepCollectionEquality().hash(bytes));

@override
String toString() {
  return 'GearAttachment(id: $id, name: $name, type: $type, bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class $GearAttachmentCopyWith<$Res>  {
  factory $GearAttachmentCopyWith(GearAttachment value, $Res Function(GearAttachment) _then) = _$GearAttachmentCopyWithImpl;
@useResult
$Res call({
 String id, String name, String type, Uint8List bytes
});




}
/// @nodoc
class _$GearAttachmentCopyWithImpl<$Res>
    implements $GearAttachmentCopyWith<$Res> {
  _$GearAttachmentCopyWithImpl(this._self, this._then);

  final GearAttachment _self;
  final $Res Function(GearAttachment) _then;

/// Create a copy of GearAttachment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? type = null,Object? bytes = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}

}


/// Adds pattern-matching-related methods to [GearAttachment].
extension GearAttachmentPatterns on GearAttachment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GearAttachment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GearAttachment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GearAttachment value)  $default,){
final _that = this;
switch (_that) {
case _GearAttachment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GearAttachment value)?  $default,){
final _that = this;
switch (_that) {
case _GearAttachment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String type,  Uint8List bytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GearAttachment() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.bytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String type,  Uint8List bytes)  $default,) {final _that = this;
switch (_that) {
case _GearAttachment():
return $default(_that.id,_that.name,_that.type,_that.bytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String type,  Uint8List bytes)?  $default,) {final _that = this;
switch (_that) {
case _GearAttachment() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.bytes);case _:
  return null;

}
}

}

/// @nodoc


class _GearAttachment implements GearAttachment {
  const _GearAttachment({required this.id, required this.name, required this.type, required this.bytes});
  

@override final  String id;
@override final  String name;
@override final  String type;
@override final  Uint8List bytes;

/// Create a copy of GearAttachment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearAttachmentCopyWith<_GearAttachment> get copyWith => __$GearAttachmentCopyWithImpl<_GearAttachment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GearAttachment&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.bytes, bytes));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,type,const DeepCollectionEquality().hash(bytes));

@override
String toString() {
  return 'GearAttachment(id: $id, name: $name, type: $type, bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class _$GearAttachmentCopyWith<$Res> implements $GearAttachmentCopyWith<$Res> {
  factory _$GearAttachmentCopyWith(_GearAttachment value, $Res Function(_GearAttachment) _then) = __$GearAttachmentCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String type, Uint8List bytes
});




}
/// @nodoc
class __$GearAttachmentCopyWithImpl<$Res>
    implements _$GearAttachmentCopyWith<$Res> {
  __$GearAttachmentCopyWithImpl(this._self, this._then);

  final _GearAttachment _self;
  final $Res Function(_GearAttachment) _then;

/// Create a copy of GearAttachment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,Object? bytes = null,}) {
  return _then(_GearAttachment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

/// @nodoc
mixin _$GearDraft {

 String get rigName; GearCategory get category; String get mainCanopyBrand; double? get mainCanopySize; String? get mainCanopyDom; int? get mainCanopyUseCount; String get reserveParachuteBrand; double? get reserveParachuteSize; String? get reserveParachuteDom; int? get reserveUseCount; int? get reserveRepackCount; String get aadBrand; String? get aadDom; int? get aadUseCount; String? get aadMaintenanceDate; String? get lastRepackDate; String get ownerName; bool? get approved; String get note; Map<GearDocumentSlot, GearAttachment> get documents; Set<GearDocumentSlot> get removedSlots; String? get sourceHash; int get revision;
/// Create a copy of GearDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearDraftCopyWith<GearDraft> get copyWith => _$GearDraftCopyWithImpl<GearDraft>(this as GearDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearDraft&&(identical(other.rigName, rigName) || other.rigName == rigName)&&(identical(other.category, category) || other.category == category)&&(identical(other.mainCanopyBrand, mainCanopyBrand) || other.mainCanopyBrand == mainCanopyBrand)&&(identical(other.mainCanopySize, mainCanopySize) || other.mainCanopySize == mainCanopySize)&&(identical(other.mainCanopyDom, mainCanopyDom) || other.mainCanopyDom == mainCanopyDom)&&(identical(other.mainCanopyUseCount, mainCanopyUseCount) || other.mainCanopyUseCount == mainCanopyUseCount)&&(identical(other.reserveParachuteBrand, reserveParachuteBrand) || other.reserveParachuteBrand == reserveParachuteBrand)&&(identical(other.reserveParachuteSize, reserveParachuteSize) || other.reserveParachuteSize == reserveParachuteSize)&&(identical(other.reserveParachuteDom, reserveParachuteDom) || other.reserveParachuteDom == reserveParachuteDom)&&(identical(other.reserveUseCount, reserveUseCount) || other.reserveUseCount == reserveUseCount)&&(identical(other.reserveRepackCount, reserveRepackCount) || other.reserveRepackCount == reserveRepackCount)&&(identical(other.aadBrand, aadBrand) || other.aadBrand == aadBrand)&&(identical(other.aadDom, aadDom) || other.aadDom == aadDom)&&(identical(other.aadUseCount, aadUseCount) || other.aadUseCount == aadUseCount)&&(identical(other.aadMaintenanceDate, aadMaintenanceDate) || other.aadMaintenanceDate == aadMaintenanceDate)&&(identical(other.lastRepackDate, lastRepackDate) || other.lastRepackDate == lastRepackDate)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.approved, approved) || other.approved == approved)&&(identical(other.note, note) || other.note == note)&&const DeepCollectionEquality().equals(other.documents, documents)&&const DeepCollectionEquality().equals(other.removedSlots, removedSlots)&&(identical(other.sourceHash, sourceHash) || other.sourceHash == sourceHash)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hashAll([runtimeType,rigName,category,mainCanopyBrand,mainCanopySize,mainCanopyDom,mainCanopyUseCount,reserveParachuteBrand,reserveParachuteSize,reserveParachuteDom,reserveUseCount,reserveRepackCount,aadBrand,aadDom,aadUseCount,aadMaintenanceDate,lastRepackDate,ownerName,approved,note,const DeepCollectionEquality().hash(documents),const DeepCollectionEquality().hash(removedSlots),sourceHash,revision]);

@override
String toString() {
  return 'GearDraft(rigName: $rigName, category: $category, mainCanopyBrand: $mainCanopyBrand, mainCanopySize: $mainCanopySize, mainCanopyDom: $mainCanopyDom, mainCanopyUseCount: $mainCanopyUseCount, reserveParachuteBrand: $reserveParachuteBrand, reserveParachuteSize: $reserveParachuteSize, reserveParachuteDom: $reserveParachuteDom, reserveUseCount: $reserveUseCount, reserveRepackCount: $reserveRepackCount, aadBrand: $aadBrand, aadDom: $aadDom, aadUseCount: $aadUseCount, aadMaintenanceDate: $aadMaintenanceDate, lastRepackDate: $lastRepackDate, ownerName: $ownerName, approved: $approved, note: $note, documents: $documents, removedSlots: $removedSlots, sourceHash: $sourceHash, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $GearDraftCopyWith<$Res>  {
  factory $GearDraftCopyWith(GearDraft value, $Res Function(GearDraft) _then) = _$GearDraftCopyWithImpl;
@useResult
$Res call({
 String rigName, GearCategory category, String mainCanopyBrand, double? mainCanopySize, String? mainCanopyDom, int? mainCanopyUseCount, String reserveParachuteBrand, double? reserveParachuteSize, String? reserveParachuteDom, int? reserveUseCount, int? reserveRepackCount, String aadBrand, String? aadDom, int? aadUseCount, String? aadMaintenanceDate, String? lastRepackDate, String ownerName, bool? approved, String note, Map<GearDocumentSlot, GearAttachment> documents, Set<GearDocumentSlot> removedSlots, String? sourceHash, int revision
});




}
/// @nodoc
class _$GearDraftCopyWithImpl<$Res>
    implements $GearDraftCopyWith<$Res> {
  _$GearDraftCopyWithImpl(this._self, this._then);

  final GearDraft _self;
  final $Res Function(GearDraft) _then;

/// Create a copy of GearDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rigName = null,Object? category = null,Object? mainCanopyBrand = null,Object? mainCanopySize = freezed,Object? mainCanopyDom = freezed,Object? mainCanopyUseCount = freezed,Object? reserveParachuteBrand = null,Object? reserveParachuteSize = freezed,Object? reserveParachuteDom = freezed,Object? reserveUseCount = freezed,Object? reserveRepackCount = freezed,Object? aadBrand = null,Object? aadDom = freezed,Object? aadUseCount = freezed,Object? aadMaintenanceDate = freezed,Object? lastRepackDate = freezed,Object? ownerName = null,Object? approved = freezed,Object? note = null,Object? documents = null,Object? removedSlots = null,Object? sourceHash = freezed,Object? revision = null,}) {
  return _then(_self.copyWith(
rigName: null == rigName ? _self.rigName : rigName // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as GearCategory,mainCanopyBrand: null == mainCanopyBrand ? _self.mainCanopyBrand : mainCanopyBrand // ignore: cast_nullable_to_non_nullable
as String,mainCanopySize: freezed == mainCanopySize ? _self.mainCanopySize : mainCanopySize // ignore: cast_nullable_to_non_nullable
as double?,mainCanopyDom: freezed == mainCanopyDom ? _self.mainCanopyDom : mainCanopyDom // ignore: cast_nullable_to_non_nullable
as String?,mainCanopyUseCount: freezed == mainCanopyUseCount ? _self.mainCanopyUseCount : mainCanopyUseCount // ignore: cast_nullable_to_non_nullable
as int?,reserveParachuteBrand: null == reserveParachuteBrand ? _self.reserveParachuteBrand : reserveParachuteBrand // ignore: cast_nullable_to_non_nullable
as String,reserveParachuteSize: freezed == reserveParachuteSize ? _self.reserveParachuteSize : reserveParachuteSize // ignore: cast_nullable_to_non_nullable
as double?,reserveParachuteDom: freezed == reserveParachuteDom ? _self.reserveParachuteDom : reserveParachuteDom // ignore: cast_nullable_to_non_nullable
as String?,reserveUseCount: freezed == reserveUseCount ? _self.reserveUseCount : reserveUseCount // ignore: cast_nullable_to_non_nullable
as int?,reserveRepackCount: freezed == reserveRepackCount ? _self.reserveRepackCount : reserveRepackCount // ignore: cast_nullable_to_non_nullable
as int?,aadBrand: null == aadBrand ? _self.aadBrand : aadBrand // ignore: cast_nullable_to_non_nullable
as String,aadDom: freezed == aadDom ? _self.aadDom : aadDom // ignore: cast_nullable_to_non_nullable
as String?,aadUseCount: freezed == aadUseCount ? _self.aadUseCount : aadUseCount // ignore: cast_nullable_to_non_nullable
as int?,aadMaintenanceDate: freezed == aadMaintenanceDate ? _self.aadMaintenanceDate : aadMaintenanceDate // ignore: cast_nullable_to_non_nullable
as String?,lastRepackDate: freezed == lastRepackDate ? _self.lastRepackDate : lastRepackDate // ignore: cast_nullable_to_non_nullable
as String?,ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,approved: freezed == approved ? _self.approved : approved // ignore: cast_nullable_to_non_nullable
as bool?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as Map<GearDocumentSlot, GearAttachment>,removedSlots: null == removedSlots ? _self.removedSlots : removedSlots // ignore: cast_nullable_to_non_nullable
as Set<GearDocumentSlot>,sourceHash: freezed == sourceHash ? _self.sourceHash : sourceHash // ignore: cast_nullable_to_non_nullable
as String?,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GearDraft].
extension GearDraftPatterns on GearDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GearDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GearDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GearDraft value)  $default,){
final _that = this;
switch (_that) {
case _GearDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GearDraft value)?  $default,){
final _that = this;
switch (_that) {
case _GearDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String rigName,  GearCategory category,  String mainCanopyBrand,  double? mainCanopySize,  String? mainCanopyDom,  int? mainCanopyUseCount,  String reserveParachuteBrand,  double? reserveParachuteSize,  String? reserveParachuteDom,  int? reserveUseCount,  int? reserveRepackCount,  String aadBrand,  String? aadDom,  int? aadUseCount,  String? aadMaintenanceDate,  String? lastRepackDate,  String ownerName,  bool? approved,  String note,  Map<GearDocumentSlot, GearAttachment> documents,  Set<GearDocumentSlot> removedSlots,  String? sourceHash,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GearDraft() when $default != null:
return $default(_that.rigName,_that.category,_that.mainCanopyBrand,_that.mainCanopySize,_that.mainCanopyDom,_that.mainCanopyUseCount,_that.reserveParachuteBrand,_that.reserveParachuteSize,_that.reserveParachuteDom,_that.reserveUseCount,_that.reserveRepackCount,_that.aadBrand,_that.aadDom,_that.aadUseCount,_that.aadMaintenanceDate,_that.lastRepackDate,_that.ownerName,_that.approved,_that.note,_that.documents,_that.removedSlots,_that.sourceHash,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String rigName,  GearCategory category,  String mainCanopyBrand,  double? mainCanopySize,  String? mainCanopyDom,  int? mainCanopyUseCount,  String reserveParachuteBrand,  double? reserveParachuteSize,  String? reserveParachuteDom,  int? reserveUseCount,  int? reserveRepackCount,  String aadBrand,  String? aadDom,  int? aadUseCount,  String? aadMaintenanceDate,  String? lastRepackDate,  String ownerName,  bool? approved,  String note,  Map<GearDocumentSlot, GearAttachment> documents,  Set<GearDocumentSlot> removedSlots,  String? sourceHash,  int revision)  $default,) {final _that = this;
switch (_that) {
case _GearDraft():
return $default(_that.rigName,_that.category,_that.mainCanopyBrand,_that.mainCanopySize,_that.mainCanopyDom,_that.mainCanopyUseCount,_that.reserveParachuteBrand,_that.reserveParachuteSize,_that.reserveParachuteDom,_that.reserveUseCount,_that.reserveRepackCount,_that.aadBrand,_that.aadDom,_that.aadUseCount,_that.aadMaintenanceDate,_that.lastRepackDate,_that.ownerName,_that.approved,_that.note,_that.documents,_that.removedSlots,_that.sourceHash,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String rigName,  GearCategory category,  String mainCanopyBrand,  double? mainCanopySize,  String? mainCanopyDom,  int? mainCanopyUseCount,  String reserveParachuteBrand,  double? reserveParachuteSize,  String? reserveParachuteDom,  int? reserveUseCount,  int? reserveRepackCount,  String aadBrand,  String? aadDom,  int? aadUseCount,  String? aadMaintenanceDate,  String? lastRepackDate,  String ownerName,  bool? approved,  String note,  Map<GearDocumentSlot, GearAttachment> documents,  Set<GearDocumentSlot> removedSlots,  String? sourceHash,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _GearDraft() when $default != null:
return $default(_that.rigName,_that.category,_that.mainCanopyBrand,_that.mainCanopySize,_that.mainCanopyDom,_that.mainCanopyUseCount,_that.reserveParachuteBrand,_that.reserveParachuteSize,_that.reserveParachuteDom,_that.reserveUseCount,_that.reserveRepackCount,_that.aadBrand,_that.aadDom,_that.aadUseCount,_that.aadMaintenanceDate,_that.lastRepackDate,_that.ownerName,_that.approved,_that.note,_that.documents,_that.removedSlots,_that.sourceHash,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _GearDraft extends GearDraft {
  const _GearDraft({this.rigName = "", this.category = GearCategory.rental, this.mainCanopyBrand = "", this.mainCanopySize, this.mainCanopyDom, this.mainCanopyUseCount, this.reserveParachuteBrand = "", this.reserveParachuteSize, this.reserveParachuteDom, this.reserveUseCount, this.reserveRepackCount, this.aadBrand = "", this.aadDom, this.aadUseCount, this.aadMaintenanceDate, this.lastRepackDate, this.ownerName = "", this.approved, this.note = "", final  Map<GearDocumentSlot, GearAttachment> documents = const <GearDocumentSlot, GearAttachment>{}, final  Set<GearDocumentSlot> removedSlots = const <GearDocumentSlot>{}, this.sourceHash, this.revision = 0}): _documents = documents,_removedSlots = removedSlots,super._();
  

@override@JsonKey() final  String rigName;
@override@JsonKey() final  GearCategory category;
@override@JsonKey() final  String mainCanopyBrand;
@override final  double? mainCanopySize;
@override final  String? mainCanopyDom;
@override final  int? mainCanopyUseCount;
@override@JsonKey() final  String reserveParachuteBrand;
@override final  double? reserveParachuteSize;
@override final  String? reserveParachuteDom;
@override final  int? reserveUseCount;
@override final  int? reserveRepackCount;
@override@JsonKey() final  String aadBrand;
@override final  String? aadDom;
@override final  int? aadUseCount;
@override final  String? aadMaintenanceDate;
@override final  String? lastRepackDate;
@override@JsonKey() final  String ownerName;
@override final  bool? approved;
@override@JsonKey() final  String note;
 final  Map<GearDocumentSlot, GearAttachment> _documents;
@override@JsonKey() Map<GearDocumentSlot, GearAttachment> get documents {
  if (_documents is EqualUnmodifiableMapView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_documents);
}

 final  Set<GearDocumentSlot> _removedSlots;
@override@JsonKey() Set<GearDocumentSlot> get removedSlots {
  if (_removedSlots is EqualUnmodifiableSetView) return _removedSlots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_removedSlots);
}

@override final  String? sourceHash;
@override@JsonKey() final  int revision;

/// Create a copy of GearDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearDraftCopyWith<_GearDraft> get copyWith => __$GearDraftCopyWithImpl<_GearDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GearDraft&&(identical(other.rigName, rigName) || other.rigName == rigName)&&(identical(other.category, category) || other.category == category)&&(identical(other.mainCanopyBrand, mainCanopyBrand) || other.mainCanopyBrand == mainCanopyBrand)&&(identical(other.mainCanopySize, mainCanopySize) || other.mainCanopySize == mainCanopySize)&&(identical(other.mainCanopyDom, mainCanopyDom) || other.mainCanopyDom == mainCanopyDom)&&(identical(other.mainCanopyUseCount, mainCanopyUseCount) || other.mainCanopyUseCount == mainCanopyUseCount)&&(identical(other.reserveParachuteBrand, reserveParachuteBrand) || other.reserveParachuteBrand == reserveParachuteBrand)&&(identical(other.reserveParachuteSize, reserveParachuteSize) || other.reserveParachuteSize == reserveParachuteSize)&&(identical(other.reserveParachuteDom, reserveParachuteDom) || other.reserveParachuteDom == reserveParachuteDom)&&(identical(other.reserveUseCount, reserveUseCount) || other.reserveUseCount == reserveUseCount)&&(identical(other.reserveRepackCount, reserveRepackCount) || other.reserveRepackCount == reserveRepackCount)&&(identical(other.aadBrand, aadBrand) || other.aadBrand == aadBrand)&&(identical(other.aadDom, aadDom) || other.aadDom == aadDom)&&(identical(other.aadUseCount, aadUseCount) || other.aadUseCount == aadUseCount)&&(identical(other.aadMaintenanceDate, aadMaintenanceDate) || other.aadMaintenanceDate == aadMaintenanceDate)&&(identical(other.lastRepackDate, lastRepackDate) || other.lastRepackDate == lastRepackDate)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.approved, approved) || other.approved == approved)&&(identical(other.note, note) || other.note == note)&&const DeepCollectionEquality().equals(other._documents, _documents)&&const DeepCollectionEquality().equals(other._removedSlots, _removedSlots)&&(identical(other.sourceHash, sourceHash) || other.sourceHash == sourceHash)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hashAll([runtimeType,rigName,category,mainCanopyBrand,mainCanopySize,mainCanopyDom,mainCanopyUseCount,reserveParachuteBrand,reserveParachuteSize,reserveParachuteDom,reserveUseCount,reserveRepackCount,aadBrand,aadDom,aadUseCount,aadMaintenanceDate,lastRepackDate,ownerName,approved,note,const DeepCollectionEquality().hash(_documents),const DeepCollectionEquality().hash(_removedSlots),sourceHash,revision]);

@override
String toString() {
  return 'GearDraft(rigName: $rigName, category: $category, mainCanopyBrand: $mainCanopyBrand, mainCanopySize: $mainCanopySize, mainCanopyDom: $mainCanopyDom, mainCanopyUseCount: $mainCanopyUseCount, reserveParachuteBrand: $reserveParachuteBrand, reserveParachuteSize: $reserveParachuteSize, reserveParachuteDom: $reserveParachuteDom, reserveUseCount: $reserveUseCount, reserveRepackCount: $reserveRepackCount, aadBrand: $aadBrand, aadDom: $aadDom, aadUseCount: $aadUseCount, aadMaintenanceDate: $aadMaintenanceDate, lastRepackDate: $lastRepackDate, ownerName: $ownerName, approved: $approved, note: $note, documents: $documents, removedSlots: $removedSlots, sourceHash: $sourceHash, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$GearDraftCopyWith<$Res> implements $GearDraftCopyWith<$Res> {
  factory _$GearDraftCopyWith(_GearDraft value, $Res Function(_GearDraft) _then) = __$GearDraftCopyWithImpl;
@override @useResult
$Res call({
 String rigName, GearCategory category, String mainCanopyBrand, double? mainCanopySize, String? mainCanopyDom, int? mainCanopyUseCount, String reserveParachuteBrand, double? reserveParachuteSize, String? reserveParachuteDom, int? reserveUseCount, int? reserveRepackCount, String aadBrand, String? aadDom, int? aadUseCount, String? aadMaintenanceDate, String? lastRepackDate, String ownerName, bool? approved, String note, Map<GearDocumentSlot, GearAttachment> documents, Set<GearDocumentSlot> removedSlots, String? sourceHash, int revision
});




}
/// @nodoc
class __$GearDraftCopyWithImpl<$Res>
    implements _$GearDraftCopyWith<$Res> {
  __$GearDraftCopyWithImpl(this._self, this._then);

  final _GearDraft _self;
  final $Res Function(_GearDraft) _then;

/// Create a copy of GearDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rigName = null,Object? category = null,Object? mainCanopyBrand = null,Object? mainCanopySize = freezed,Object? mainCanopyDom = freezed,Object? mainCanopyUseCount = freezed,Object? reserveParachuteBrand = null,Object? reserveParachuteSize = freezed,Object? reserveParachuteDom = freezed,Object? reserveUseCount = freezed,Object? reserveRepackCount = freezed,Object? aadBrand = null,Object? aadDom = freezed,Object? aadUseCount = freezed,Object? aadMaintenanceDate = freezed,Object? lastRepackDate = freezed,Object? ownerName = null,Object? approved = freezed,Object? note = null,Object? documents = null,Object? removedSlots = null,Object? sourceHash = freezed,Object? revision = null,}) {
  return _then(_GearDraft(
rigName: null == rigName ? _self.rigName : rigName // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as GearCategory,mainCanopyBrand: null == mainCanopyBrand ? _self.mainCanopyBrand : mainCanopyBrand // ignore: cast_nullable_to_non_nullable
as String,mainCanopySize: freezed == mainCanopySize ? _self.mainCanopySize : mainCanopySize // ignore: cast_nullable_to_non_nullable
as double?,mainCanopyDom: freezed == mainCanopyDom ? _self.mainCanopyDom : mainCanopyDom // ignore: cast_nullable_to_non_nullable
as String?,mainCanopyUseCount: freezed == mainCanopyUseCount ? _self.mainCanopyUseCount : mainCanopyUseCount // ignore: cast_nullable_to_non_nullable
as int?,reserveParachuteBrand: null == reserveParachuteBrand ? _self.reserveParachuteBrand : reserveParachuteBrand // ignore: cast_nullable_to_non_nullable
as String,reserveParachuteSize: freezed == reserveParachuteSize ? _self.reserveParachuteSize : reserveParachuteSize // ignore: cast_nullable_to_non_nullable
as double?,reserveParachuteDom: freezed == reserveParachuteDom ? _self.reserveParachuteDom : reserveParachuteDom // ignore: cast_nullable_to_non_nullable
as String?,reserveUseCount: freezed == reserveUseCount ? _self.reserveUseCount : reserveUseCount // ignore: cast_nullable_to_non_nullable
as int?,reserveRepackCount: freezed == reserveRepackCount ? _self.reserveRepackCount : reserveRepackCount // ignore: cast_nullable_to_non_nullable
as int?,aadBrand: null == aadBrand ? _self.aadBrand : aadBrand // ignore: cast_nullable_to_non_nullable
as String,aadDom: freezed == aadDom ? _self.aadDom : aadDom // ignore: cast_nullable_to_non_nullable
as String?,aadUseCount: freezed == aadUseCount ? _self.aadUseCount : aadUseCount // ignore: cast_nullable_to_non_nullable
as int?,aadMaintenanceDate: freezed == aadMaintenanceDate ? _self.aadMaintenanceDate : aadMaintenanceDate // ignore: cast_nullable_to_non_nullable
as String?,lastRepackDate: freezed == lastRepackDate ? _self.lastRepackDate : lastRepackDate // ignore: cast_nullable_to_non_nullable
as String?,ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,approved: freezed == approved ? _self.approved : approved // ignore: cast_nullable_to_non_nullable
as bool?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as Map<GearDocumentSlot, GearAttachment>,removedSlots: null == removedSlots ? _self._removedSlots : removedSlots // ignore: cast_nullable_to_non_nullable
as Set<GearDocumentSlot>,sourceHash: freezed == sourceHash ? _self.sourceHash : sourceHash // ignore: cast_nullable_to_non_nullable
as String?,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
