// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_media_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MediaAssetDto {

 String get assetId; String get fileName; String get contentType; int get byteSize; String get sha256; int get receivedBytes; String get state;
/// Create a copy of MediaAssetDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaAssetDtoCopyWith<MediaAssetDto> get copyWith => _$MediaAssetDtoCopyWithImpl<MediaAssetDto>(this as MediaAssetDto, _$identity);

  /// Serializes this MediaAssetDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaAssetDto&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize)&&(identical(other.sha256, sha256) || other.sha256 == sha256)&&(identical(other.receivedBytes, receivedBytes) || other.receivedBytes == receivedBytes)&&(identical(other.state, state) || other.state == state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,assetId,fileName,contentType,byteSize,sha256,receivedBytes,state);

@override
String toString() {
  return 'MediaAssetDto(assetId: $assetId, fileName: $fileName, contentType: $contentType, byteSize: $byteSize, sha256: $sha256, receivedBytes: $receivedBytes, state: $state)';
}


}

/// @nodoc
abstract mixin class $MediaAssetDtoCopyWith<$Res>  {
  factory $MediaAssetDtoCopyWith(MediaAssetDto value, $Res Function(MediaAssetDto) _then) = _$MediaAssetDtoCopyWithImpl;
@useResult
$Res call({
 String assetId, String fileName, String contentType, int byteSize, String sha256, int receivedBytes, String state
});




}
/// @nodoc
class _$MediaAssetDtoCopyWithImpl<$Res>
    implements $MediaAssetDtoCopyWith<$Res> {
  _$MediaAssetDtoCopyWithImpl(this._self, this._then);

  final MediaAssetDto _self;
  final $Res Function(MediaAssetDto) _then;

/// Create a copy of MediaAssetDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? assetId = null,Object? fileName = null,Object? contentType = null,Object? byteSize = null,Object? sha256 = null,Object? receivedBytes = null,Object? state = null,}) {
  return _then(_self.copyWith(
assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,byteSize: null == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int,sha256: null == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String,receivedBytes: null == receivedBytes ? _self.receivedBytes : receivedBytes // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaAssetDto].
extension MediaAssetDtoPatterns on MediaAssetDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaAssetDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaAssetDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaAssetDto value)  $default,){
final _that = this;
switch (_that) {
case _MediaAssetDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaAssetDto value)?  $default,){
final _that = this;
switch (_that) {
case _MediaAssetDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String assetId,  String fileName,  String contentType,  int byteSize,  String sha256,  int receivedBytes,  String state)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaAssetDto() when $default != null:
return $default(_that.assetId,_that.fileName,_that.contentType,_that.byteSize,_that.sha256,_that.receivedBytes,_that.state);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String assetId,  String fileName,  String contentType,  int byteSize,  String sha256,  int receivedBytes,  String state)  $default,) {final _that = this;
switch (_that) {
case _MediaAssetDto():
return $default(_that.assetId,_that.fileName,_that.contentType,_that.byteSize,_that.sha256,_that.receivedBytes,_that.state);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String assetId,  String fileName,  String contentType,  int byteSize,  String sha256,  int receivedBytes,  String state)?  $default,) {final _that = this;
switch (_that) {
case _MediaAssetDto() when $default != null:
return $default(_that.assetId,_that.fileName,_that.contentType,_that.byteSize,_that.sha256,_that.receivedBytes,_that.state);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaAssetDto extends MediaAssetDto {
  const _MediaAssetDto({required this.assetId, this.fileName = "", this.contentType = "", this.byteSize = 0, this.sha256 = "", this.receivedBytes = 0, required this.state}): super._();
  factory _MediaAssetDto.fromJson(Map<String, dynamic> json) => _$MediaAssetDtoFromJson(json);

@override final  String assetId;
@override@JsonKey() final  String fileName;
@override@JsonKey() final  String contentType;
@override@JsonKey() final  int byteSize;
@override@JsonKey() final  String sha256;
@override@JsonKey() final  int receivedBytes;
@override final  String state;

/// Create a copy of MediaAssetDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaAssetDtoCopyWith<_MediaAssetDto> get copyWith => __$MediaAssetDtoCopyWithImpl<_MediaAssetDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaAssetDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaAssetDto&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize)&&(identical(other.sha256, sha256) || other.sha256 == sha256)&&(identical(other.receivedBytes, receivedBytes) || other.receivedBytes == receivedBytes)&&(identical(other.state, state) || other.state == state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,assetId,fileName,contentType,byteSize,sha256,receivedBytes,state);

@override
String toString() {
  return 'MediaAssetDto(assetId: $assetId, fileName: $fileName, contentType: $contentType, byteSize: $byteSize, sha256: $sha256, receivedBytes: $receivedBytes, state: $state)';
}


}

/// @nodoc
abstract mixin class _$MediaAssetDtoCopyWith<$Res> implements $MediaAssetDtoCopyWith<$Res> {
  factory _$MediaAssetDtoCopyWith(_MediaAssetDto value, $Res Function(_MediaAssetDto) _then) = __$MediaAssetDtoCopyWithImpl;
@override @useResult
$Res call({
 String assetId, String fileName, String contentType, int byteSize, String sha256, int receivedBytes, String state
});




}
/// @nodoc
class __$MediaAssetDtoCopyWithImpl<$Res>
    implements _$MediaAssetDtoCopyWith<$Res> {
  __$MediaAssetDtoCopyWithImpl(this._self, this._then);

  final _MediaAssetDto _self;
  final $Res Function(_MediaAssetDto) _then;

/// Create a copy of MediaAssetDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? assetId = null,Object? fileName = null,Object? contentType = null,Object? byteSize = null,Object? sha256 = null,Object? receivedBytes = null,Object? state = null,}) {
  return _then(_MediaAssetDto(
assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,byteSize: null == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int,sha256: null == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String,receivedBytes: null == receivedBytes ? _self.receivedBytes : receivedBytes // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MediaDeliveryDto {

 String get deliveryId; String get status; String? get createdAt;
/// Create a copy of MediaDeliveryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaDeliveryDtoCopyWith<MediaDeliveryDto> get copyWith => _$MediaDeliveryDtoCopyWithImpl<MediaDeliveryDto>(this as MediaDeliveryDto, _$identity);

  /// Serializes this MediaDeliveryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaDeliveryDto&&(identical(other.deliveryId, deliveryId) || other.deliveryId == deliveryId)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,deliveryId,status,createdAt);

@override
String toString() {
  return 'MediaDeliveryDto(deliveryId: $deliveryId, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $MediaDeliveryDtoCopyWith<$Res>  {
  factory $MediaDeliveryDtoCopyWith(MediaDeliveryDto value, $Res Function(MediaDeliveryDto) _then) = _$MediaDeliveryDtoCopyWithImpl;
@useResult
$Res call({
 String deliveryId, String status, String? createdAt
});




}
/// @nodoc
class _$MediaDeliveryDtoCopyWithImpl<$Res>
    implements $MediaDeliveryDtoCopyWith<$Res> {
  _$MediaDeliveryDtoCopyWithImpl(this._self, this._then);

  final MediaDeliveryDto _self;
  final $Res Function(MediaDeliveryDto) _then;

/// Create a copy of MediaDeliveryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deliveryId = null,Object? status = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
deliveryId: null == deliveryId ? _self.deliveryId : deliveryId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaDeliveryDto].
extension MediaDeliveryDtoPatterns on MediaDeliveryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaDeliveryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaDeliveryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaDeliveryDto value)  $default,){
final _that = this;
switch (_that) {
case _MediaDeliveryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaDeliveryDto value)?  $default,){
final _that = this;
switch (_that) {
case _MediaDeliveryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String deliveryId,  String status,  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaDeliveryDto() when $default != null:
return $default(_that.deliveryId,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String deliveryId,  String status,  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _MediaDeliveryDto():
return $default(_that.deliveryId,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String deliveryId,  String status,  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _MediaDeliveryDto() when $default != null:
return $default(_that.deliveryId,_that.status,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaDeliveryDto extends MediaDeliveryDto {
  const _MediaDeliveryDto({required this.deliveryId, required this.status, this.createdAt}): super._();
  factory _MediaDeliveryDto.fromJson(Map<String, dynamic> json) => _$MediaDeliveryDtoFromJson(json);

@override final  String deliveryId;
@override final  String status;
@override final  String? createdAt;

/// Create a copy of MediaDeliveryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaDeliveryDtoCopyWith<_MediaDeliveryDto> get copyWith => __$MediaDeliveryDtoCopyWithImpl<_MediaDeliveryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaDeliveryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaDeliveryDto&&(identical(other.deliveryId, deliveryId) || other.deliveryId == deliveryId)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,deliveryId,status,createdAt);

@override
String toString() {
  return 'MediaDeliveryDto(deliveryId: $deliveryId, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$MediaDeliveryDtoCopyWith<$Res> implements $MediaDeliveryDtoCopyWith<$Res> {
  factory _$MediaDeliveryDtoCopyWith(_MediaDeliveryDto value, $Res Function(_MediaDeliveryDto) _then) = __$MediaDeliveryDtoCopyWithImpl;
@override @useResult
$Res call({
 String deliveryId, String status, String? createdAt
});




}
/// @nodoc
class __$MediaDeliveryDtoCopyWithImpl<$Res>
    implements _$MediaDeliveryDtoCopyWith<$Res> {
  __$MediaDeliveryDtoCopyWithImpl(this._self, this._then);

  final _MediaDeliveryDto _self;
  final $Res Function(_MediaDeliveryDto) _then;

/// Create a copy of MediaDeliveryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deliveryId = null,Object? status = null,Object? createdAt = freezed,}) {
  return _then(_MediaDeliveryDto(
deliveryId: null == deliveryId ? _self.deliveryId : deliveryId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MediaOverviewDto {

 String get customerName; bool get configured; int get maximumFileBytes; int get chunkBytes; List<MediaAssetDto> get assets; List<MediaDeliveryDto> get deliveries;
/// Create a copy of MediaOverviewDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaOverviewDtoCopyWith<MediaOverviewDto> get copyWith => _$MediaOverviewDtoCopyWithImpl<MediaOverviewDto>(this as MediaOverviewDto, _$identity);

  /// Serializes this MediaOverviewDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaOverviewDto&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.configured, configured) || other.configured == configured)&&(identical(other.maximumFileBytes, maximumFileBytes) || other.maximumFileBytes == maximumFileBytes)&&(identical(other.chunkBytes, chunkBytes) || other.chunkBytes == chunkBytes)&&const DeepCollectionEquality().equals(other.assets, assets)&&const DeepCollectionEquality().equals(other.deliveries, deliveries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,customerName,configured,maximumFileBytes,chunkBytes,const DeepCollectionEquality().hash(assets),const DeepCollectionEquality().hash(deliveries));

@override
String toString() {
  return 'MediaOverviewDto(customerName: $customerName, configured: $configured, maximumFileBytes: $maximumFileBytes, chunkBytes: $chunkBytes, assets: $assets, deliveries: $deliveries)';
}


}

/// @nodoc
abstract mixin class $MediaOverviewDtoCopyWith<$Res>  {
  factory $MediaOverviewDtoCopyWith(MediaOverviewDto value, $Res Function(MediaOverviewDto) _then) = _$MediaOverviewDtoCopyWithImpl;
@useResult
$Res call({
 String customerName, bool configured, int maximumFileBytes, int chunkBytes, List<MediaAssetDto> assets, List<MediaDeliveryDto> deliveries
});




}
/// @nodoc
class _$MediaOverviewDtoCopyWithImpl<$Res>
    implements $MediaOverviewDtoCopyWith<$Res> {
  _$MediaOverviewDtoCopyWithImpl(this._self, this._then);

  final MediaOverviewDto _self;
  final $Res Function(MediaOverviewDto) _then;

/// Create a copy of MediaOverviewDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customerName = null,Object? configured = null,Object? maximumFileBytes = null,Object? chunkBytes = null,Object? assets = null,Object? deliveries = null,}) {
  return _then(_self.copyWith(
customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,configured: null == configured ? _self.configured : configured // ignore: cast_nullable_to_non_nullable
as bool,maximumFileBytes: null == maximumFileBytes ? _self.maximumFileBytes : maximumFileBytes // ignore: cast_nullable_to_non_nullable
as int,chunkBytes: null == chunkBytes ? _self.chunkBytes : chunkBytes // ignore: cast_nullable_to_non_nullable
as int,assets: null == assets ? _self.assets : assets // ignore: cast_nullable_to_non_nullable
as List<MediaAssetDto>,deliveries: null == deliveries ? _self.deliveries : deliveries // ignore: cast_nullable_to_non_nullable
as List<MediaDeliveryDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaOverviewDto].
extension MediaOverviewDtoPatterns on MediaOverviewDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaOverviewDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaOverviewDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaOverviewDto value)  $default,){
final _that = this;
switch (_that) {
case _MediaOverviewDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaOverviewDto value)?  $default,){
final _that = this;
switch (_that) {
case _MediaOverviewDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String customerName,  bool configured,  int maximumFileBytes,  int chunkBytes,  List<MediaAssetDto> assets,  List<MediaDeliveryDto> deliveries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaOverviewDto() when $default != null:
return $default(_that.customerName,_that.configured,_that.maximumFileBytes,_that.chunkBytes,_that.assets,_that.deliveries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String customerName,  bool configured,  int maximumFileBytes,  int chunkBytes,  List<MediaAssetDto> assets,  List<MediaDeliveryDto> deliveries)  $default,) {final _that = this;
switch (_that) {
case _MediaOverviewDto():
return $default(_that.customerName,_that.configured,_that.maximumFileBytes,_that.chunkBytes,_that.assets,_that.deliveries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String customerName,  bool configured,  int maximumFileBytes,  int chunkBytes,  List<MediaAssetDto> assets,  List<MediaDeliveryDto> deliveries)?  $default,) {final _that = this;
switch (_that) {
case _MediaOverviewDto() when $default != null:
return $default(_that.customerName,_that.configured,_that.maximumFileBytes,_that.chunkBytes,_that.assets,_that.deliveries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaOverviewDto extends MediaOverviewDto {
  const _MediaOverviewDto({this.customerName = "", this.configured = false, this.maximumFileBytes = 0, this.chunkBytes = 0, final  List<MediaAssetDto> assets = const <MediaAssetDto>[], final  List<MediaDeliveryDto> deliveries = const <MediaDeliveryDto>[]}): _assets = assets,_deliveries = deliveries,super._();
  factory _MediaOverviewDto.fromJson(Map<String, dynamic> json) => _$MediaOverviewDtoFromJson(json);

@override@JsonKey() final  String customerName;
@override@JsonKey() final  bool configured;
@override@JsonKey() final  int maximumFileBytes;
@override@JsonKey() final  int chunkBytes;
 final  List<MediaAssetDto> _assets;
@override@JsonKey() List<MediaAssetDto> get assets {
  if (_assets is EqualUnmodifiableListView) return _assets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_assets);
}

 final  List<MediaDeliveryDto> _deliveries;
@override@JsonKey() List<MediaDeliveryDto> get deliveries {
  if (_deliveries is EqualUnmodifiableListView) return _deliveries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_deliveries);
}


/// Create a copy of MediaOverviewDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaOverviewDtoCopyWith<_MediaOverviewDto> get copyWith => __$MediaOverviewDtoCopyWithImpl<_MediaOverviewDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaOverviewDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaOverviewDto&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.configured, configured) || other.configured == configured)&&(identical(other.maximumFileBytes, maximumFileBytes) || other.maximumFileBytes == maximumFileBytes)&&(identical(other.chunkBytes, chunkBytes) || other.chunkBytes == chunkBytes)&&const DeepCollectionEquality().equals(other._assets, _assets)&&const DeepCollectionEquality().equals(other._deliveries, _deliveries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,customerName,configured,maximumFileBytes,chunkBytes,const DeepCollectionEquality().hash(_assets),const DeepCollectionEquality().hash(_deliveries));

@override
String toString() {
  return 'MediaOverviewDto(customerName: $customerName, configured: $configured, maximumFileBytes: $maximumFileBytes, chunkBytes: $chunkBytes, assets: $assets, deliveries: $deliveries)';
}


}

/// @nodoc
abstract mixin class _$MediaOverviewDtoCopyWith<$Res> implements $MediaOverviewDtoCopyWith<$Res> {
  factory _$MediaOverviewDtoCopyWith(_MediaOverviewDto value, $Res Function(_MediaOverviewDto) _then) = __$MediaOverviewDtoCopyWithImpl;
@override @useResult
$Res call({
 String customerName, bool configured, int maximumFileBytes, int chunkBytes, List<MediaAssetDto> assets, List<MediaDeliveryDto> deliveries
});




}
/// @nodoc
class __$MediaOverviewDtoCopyWithImpl<$Res>
    implements _$MediaOverviewDtoCopyWith<$Res> {
  __$MediaOverviewDtoCopyWithImpl(this._self, this._then);

  final _MediaOverviewDto _self;
  final $Res Function(_MediaOverviewDto) _then;

/// Create a copy of MediaOverviewDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customerName = null,Object? configured = null,Object? maximumFileBytes = null,Object? chunkBytes = null,Object? assets = null,Object? deliveries = null,}) {
  return _then(_MediaOverviewDto(
customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,configured: null == configured ? _self.configured : configured // ignore: cast_nullable_to_non_nullable
as bool,maximumFileBytes: null == maximumFileBytes ? _self.maximumFileBytes : maximumFileBytes // ignore: cast_nullable_to_non_nullable
as int,chunkBytes: null == chunkBytes ? _self.chunkBytes : chunkBytes // ignore: cast_nullable_to_non_nullable
as int,assets: null == assets ? _self._assets : assets // ignore: cast_nullable_to_non_nullable
as List<MediaAssetDto>,deliveries: null == deliveries ? _self._deliveries : deliveries // ignore: cast_nullable_to_non_nullable
as List<MediaDeliveryDto>,
  ));
}


}

// dart format on
