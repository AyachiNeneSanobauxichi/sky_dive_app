// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_media.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MediaAsset {

 String get assetId; String get fileName; String get contentType; int get byteSize; String get sha256; int get receivedBytes; MediaAssetState get state;
/// Create a copy of MediaAsset
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaAssetCopyWith<MediaAsset> get copyWith => _$MediaAssetCopyWithImpl<MediaAsset>(this as MediaAsset, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaAsset&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize)&&(identical(other.sha256, sha256) || other.sha256 == sha256)&&(identical(other.receivedBytes, receivedBytes) || other.receivedBytes == receivedBytes)&&(identical(other.state, state) || other.state == state));
}


@override
int get hashCode => Object.hash(runtimeType,assetId,fileName,contentType,byteSize,sha256,receivedBytes,state);

@override
String toString() {
  return 'MediaAsset(assetId: $assetId, fileName: $fileName, contentType: $contentType, byteSize: $byteSize, sha256: $sha256, receivedBytes: $receivedBytes, state: $state)';
}


}

/// @nodoc
abstract mixin class $MediaAssetCopyWith<$Res>  {
  factory $MediaAssetCopyWith(MediaAsset value, $Res Function(MediaAsset) _then) = _$MediaAssetCopyWithImpl;
@useResult
$Res call({
 String assetId, String fileName, String contentType, int byteSize, String sha256, int receivedBytes, MediaAssetState state
});




}
/// @nodoc
class _$MediaAssetCopyWithImpl<$Res>
    implements $MediaAssetCopyWith<$Res> {
  _$MediaAssetCopyWithImpl(this._self, this._then);

  final MediaAsset _self;
  final $Res Function(MediaAsset) _then;

/// Create a copy of MediaAsset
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
as MediaAssetState,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaAsset].
extension MediaAssetPatterns on MediaAsset {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaAsset value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaAsset() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaAsset value)  $default,){
final _that = this;
switch (_that) {
case _MediaAsset():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaAsset value)?  $default,){
final _that = this;
switch (_that) {
case _MediaAsset() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String assetId,  String fileName,  String contentType,  int byteSize,  String sha256,  int receivedBytes,  MediaAssetState state)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaAsset() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String assetId,  String fileName,  String contentType,  int byteSize,  String sha256,  int receivedBytes,  MediaAssetState state)  $default,) {final _that = this;
switch (_that) {
case _MediaAsset():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String assetId,  String fileName,  String contentType,  int byteSize,  String sha256,  int receivedBytes,  MediaAssetState state)?  $default,) {final _that = this;
switch (_that) {
case _MediaAsset() when $default != null:
return $default(_that.assetId,_that.fileName,_that.contentType,_that.byteSize,_that.sha256,_that.receivedBytes,_that.state);case _:
  return null;

}
}

}

/// @nodoc


class _MediaAsset implements MediaAsset {
  const _MediaAsset({required this.assetId, required this.fileName, required this.contentType, required this.byteSize, required this.sha256, required this.receivedBytes, required this.state});
  

@override final  String assetId;
@override final  String fileName;
@override final  String contentType;
@override final  int byteSize;
@override final  String sha256;
@override final  int receivedBytes;
@override final  MediaAssetState state;

/// Create a copy of MediaAsset
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaAssetCopyWith<_MediaAsset> get copyWith => __$MediaAssetCopyWithImpl<_MediaAsset>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaAsset&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize)&&(identical(other.sha256, sha256) || other.sha256 == sha256)&&(identical(other.receivedBytes, receivedBytes) || other.receivedBytes == receivedBytes)&&(identical(other.state, state) || other.state == state));
}


@override
int get hashCode => Object.hash(runtimeType,assetId,fileName,contentType,byteSize,sha256,receivedBytes,state);

@override
String toString() {
  return 'MediaAsset(assetId: $assetId, fileName: $fileName, contentType: $contentType, byteSize: $byteSize, sha256: $sha256, receivedBytes: $receivedBytes, state: $state)';
}


}

/// @nodoc
abstract mixin class _$MediaAssetCopyWith<$Res> implements $MediaAssetCopyWith<$Res> {
  factory _$MediaAssetCopyWith(_MediaAsset value, $Res Function(_MediaAsset) _then) = __$MediaAssetCopyWithImpl;
@override @useResult
$Res call({
 String assetId, String fileName, String contentType, int byteSize, String sha256, int receivedBytes, MediaAssetState state
});




}
/// @nodoc
class __$MediaAssetCopyWithImpl<$Res>
    implements _$MediaAssetCopyWith<$Res> {
  __$MediaAssetCopyWithImpl(this._self, this._then);

  final _MediaAsset _self;
  final $Res Function(_MediaAsset) _then;

/// Create a copy of MediaAsset
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? assetId = null,Object? fileName = null,Object? contentType = null,Object? byteSize = null,Object? sha256 = null,Object? receivedBytes = null,Object? state = null,}) {
  return _then(_MediaAsset(
assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,byteSize: null == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int,sha256: null == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String,receivedBytes: null == receivedBytes ? _self.receivedBytes : receivedBytes // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as MediaAssetState,
  ));
}


}

/// @nodoc
mixin _$MediaDelivery {

 String get deliveryId; MediaDeliveryState get state; DateTime? get createdAt;
/// Create a copy of MediaDelivery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaDeliveryCopyWith<MediaDelivery> get copyWith => _$MediaDeliveryCopyWithImpl<MediaDelivery>(this as MediaDelivery, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaDelivery&&(identical(other.deliveryId, deliveryId) || other.deliveryId == deliveryId)&&(identical(other.state, state) || other.state == state)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,deliveryId,state,createdAt);

@override
String toString() {
  return 'MediaDelivery(deliveryId: $deliveryId, state: $state, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $MediaDeliveryCopyWith<$Res>  {
  factory $MediaDeliveryCopyWith(MediaDelivery value, $Res Function(MediaDelivery) _then) = _$MediaDeliveryCopyWithImpl;
@useResult
$Res call({
 String deliveryId, MediaDeliveryState state, DateTime? createdAt
});




}
/// @nodoc
class _$MediaDeliveryCopyWithImpl<$Res>
    implements $MediaDeliveryCopyWith<$Res> {
  _$MediaDeliveryCopyWithImpl(this._self, this._then);

  final MediaDelivery _self;
  final $Res Function(MediaDelivery) _then;

/// Create a copy of MediaDelivery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deliveryId = null,Object? state = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
deliveryId: null == deliveryId ? _self.deliveryId : deliveryId // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as MediaDeliveryState,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaDelivery].
extension MediaDeliveryPatterns on MediaDelivery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaDelivery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaDelivery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaDelivery value)  $default,){
final _that = this;
switch (_that) {
case _MediaDelivery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaDelivery value)?  $default,){
final _that = this;
switch (_that) {
case _MediaDelivery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String deliveryId,  MediaDeliveryState state,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaDelivery() when $default != null:
return $default(_that.deliveryId,_that.state,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String deliveryId,  MediaDeliveryState state,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _MediaDelivery():
return $default(_that.deliveryId,_that.state,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String deliveryId,  MediaDeliveryState state,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _MediaDelivery() when $default != null:
return $default(_that.deliveryId,_that.state,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _MediaDelivery implements MediaDelivery {
  const _MediaDelivery({required this.deliveryId, required this.state, this.createdAt});
  

@override final  String deliveryId;
@override final  MediaDeliveryState state;
@override final  DateTime? createdAt;

/// Create a copy of MediaDelivery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaDeliveryCopyWith<_MediaDelivery> get copyWith => __$MediaDeliveryCopyWithImpl<_MediaDelivery>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaDelivery&&(identical(other.deliveryId, deliveryId) || other.deliveryId == deliveryId)&&(identical(other.state, state) || other.state == state)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,deliveryId,state,createdAt);

@override
String toString() {
  return 'MediaDelivery(deliveryId: $deliveryId, state: $state, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$MediaDeliveryCopyWith<$Res> implements $MediaDeliveryCopyWith<$Res> {
  factory _$MediaDeliveryCopyWith(_MediaDelivery value, $Res Function(_MediaDelivery) _then) = __$MediaDeliveryCopyWithImpl;
@override @useResult
$Res call({
 String deliveryId, MediaDeliveryState state, DateTime? createdAt
});




}
/// @nodoc
class __$MediaDeliveryCopyWithImpl<$Res>
    implements _$MediaDeliveryCopyWith<$Res> {
  __$MediaDeliveryCopyWithImpl(this._self, this._then);

  final _MediaDelivery _self;
  final $Res Function(_MediaDelivery) _then;

/// Create a copy of MediaDelivery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deliveryId = null,Object? state = null,Object? createdAt = freezed,}) {
  return _then(_MediaDelivery(
deliveryId: null == deliveryId ? _self.deliveryId : deliveryId // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as MediaDeliveryState,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$MediaOverview {

 String get customerName;/// 服务端是否配置了素材暂存目录；没配置时不能上传。
 bool get configured; int get maximumFileBytes; int get chunkBytes; List<MediaAsset> get assets; List<MediaDelivery> get deliveries;
/// Create a copy of MediaOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaOverviewCopyWith<MediaOverview> get copyWith => _$MediaOverviewCopyWithImpl<MediaOverview>(this as MediaOverview, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaOverview&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.configured, configured) || other.configured == configured)&&(identical(other.maximumFileBytes, maximumFileBytes) || other.maximumFileBytes == maximumFileBytes)&&(identical(other.chunkBytes, chunkBytes) || other.chunkBytes == chunkBytes)&&const DeepCollectionEquality().equals(other.assets, assets)&&const DeepCollectionEquality().equals(other.deliveries, deliveries));
}


@override
int get hashCode => Object.hash(runtimeType,customerName,configured,maximumFileBytes,chunkBytes,const DeepCollectionEquality().hash(assets),const DeepCollectionEquality().hash(deliveries));

@override
String toString() {
  return 'MediaOverview(customerName: $customerName, configured: $configured, maximumFileBytes: $maximumFileBytes, chunkBytes: $chunkBytes, assets: $assets, deliveries: $deliveries)';
}


}

/// @nodoc
abstract mixin class $MediaOverviewCopyWith<$Res>  {
  factory $MediaOverviewCopyWith(MediaOverview value, $Res Function(MediaOverview) _then) = _$MediaOverviewCopyWithImpl;
@useResult
$Res call({
 String customerName, bool configured, int maximumFileBytes, int chunkBytes, List<MediaAsset> assets, List<MediaDelivery> deliveries
});




}
/// @nodoc
class _$MediaOverviewCopyWithImpl<$Res>
    implements $MediaOverviewCopyWith<$Res> {
  _$MediaOverviewCopyWithImpl(this._self, this._then);

  final MediaOverview _self;
  final $Res Function(MediaOverview) _then;

/// Create a copy of MediaOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customerName = null,Object? configured = null,Object? maximumFileBytes = null,Object? chunkBytes = null,Object? assets = null,Object? deliveries = null,}) {
  return _then(_self.copyWith(
customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,configured: null == configured ? _self.configured : configured // ignore: cast_nullable_to_non_nullable
as bool,maximumFileBytes: null == maximumFileBytes ? _self.maximumFileBytes : maximumFileBytes // ignore: cast_nullable_to_non_nullable
as int,chunkBytes: null == chunkBytes ? _self.chunkBytes : chunkBytes // ignore: cast_nullable_to_non_nullable
as int,assets: null == assets ? _self.assets : assets // ignore: cast_nullable_to_non_nullable
as List<MediaAsset>,deliveries: null == deliveries ? _self.deliveries : deliveries // ignore: cast_nullable_to_non_nullable
as List<MediaDelivery>,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaOverview].
extension MediaOverviewPatterns on MediaOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaOverview value)  $default,){
final _that = this;
switch (_that) {
case _MediaOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaOverview value)?  $default,){
final _that = this;
switch (_that) {
case _MediaOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String customerName,  bool configured,  int maximumFileBytes,  int chunkBytes,  List<MediaAsset> assets,  List<MediaDelivery> deliveries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaOverview() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String customerName,  bool configured,  int maximumFileBytes,  int chunkBytes,  List<MediaAsset> assets,  List<MediaDelivery> deliveries)  $default,) {final _that = this;
switch (_that) {
case _MediaOverview():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String customerName,  bool configured,  int maximumFileBytes,  int chunkBytes,  List<MediaAsset> assets,  List<MediaDelivery> deliveries)?  $default,) {final _that = this;
switch (_that) {
case _MediaOverview() when $default != null:
return $default(_that.customerName,_that.configured,_that.maximumFileBytes,_that.chunkBytes,_that.assets,_that.deliveries);case _:
  return null;

}
}

}

/// @nodoc


class _MediaOverview extends MediaOverview {
  const _MediaOverview({required this.customerName, required this.configured, required this.maximumFileBytes, required this.chunkBytes, required final  List<MediaAsset> assets, required final  List<MediaDelivery> deliveries}): _assets = assets,_deliveries = deliveries,super._();
  

@override final  String customerName;
/// 服务端是否配置了素材暂存目录；没配置时不能上传。
@override final  bool configured;
@override final  int maximumFileBytes;
@override final  int chunkBytes;
 final  List<MediaAsset> _assets;
@override List<MediaAsset> get assets {
  if (_assets is EqualUnmodifiableListView) return _assets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_assets);
}

 final  List<MediaDelivery> _deliveries;
@override List<MediaDelivery> get deliveries {
  if (_deliveries is EqualUnmodifiableListView) return _deliveries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_deliveries);
}


/// Create a copy of MediaOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaOverviewCopyWith<_MediaOverview> get copyWith => __$MediaOverviewCopyWithImpl<_MediaOverview>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaOverview&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.configured, configured) || other.configured == configured)&&(identical(other.maximumFileBytes, maximumFileBytes) || other.maximumFileBytes == maximumFileBytes)&&(identical(other.chunkBytes, chunkBytes) || other.chunkBytes == chunkBytes)&&const DeepCollectionEquality().equals(other._assets, _assets)&&const DeepCollectionEquality().equals(other._deliveries, _deliveries));
}


@override
int get hashCode => Object.hash(runtimeType,customerName,configured,maximumFileBytes,chunkBytes,const DeepCollectionEquality().hash(_assets),const DeepCollectionEquality().hash(_deliveries));

@override
String toString() {
  return 'MediaOverview(customerName: $customerName, configured: $configured, maximumFileBytes: $maximumFileBytes, chunkBytes: $chunkBytes, assets: $assets, deliveries: $deliveries)';
}


}

/// @nodoc
abstract mixin class _$MediaOverviewCopyWith<$Res> implements $MediaOverviewCopyWith<$Res> {
  factory _$MediaOverviewCopyWith(_MediaOverview value, $Res Function(_MediaOverview) _then) = __$MediaOverviewCopyWithImpl;
@override @useResult
$Res call({
 String customerName, bool configured, int maximumFileBytes, int chunkBytes, List<MediaAsset> assets, List<MediaDelivery> deliveries
});




}
/// @nodoc
class __$MediaOverviewCopyWithImpl<$Res>
    implements _$MediaOverviewCopyWith<$Res> {
  __$MediaOverviewCopyWithImpl(this._self, this._then);

  final _MediaOverview _self;
  final $Res Function(_MediaOverview) _then;

/// Create a copy of MediaOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customerName = null,Object? configured = null,Object? maximumFileBytes = null,Object? chunkBytes = null,Object? assets = null,Object? deliveries = null,}) {
  return _then(_MediaOverview(
customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,configured: null == configured ? _self.configured : configured // ignore: cast_nullable_to_non_nullable
as bool,maximumFileBytes: null == maximumFileBytes ? _self.maximumFileBytes : maximumFileBytes // ignore: cast_nullable_to_non_nullable
as int,chunkBytes: null == chunkBytes ? _self.chunkBytes : chunkBytes // ignore: cast_nullable_to_non_nullable
as int,assets: null == assets ? _self._assets : assets // ignore: cast_nullable_to_non_nullable
as List<MediaAsset>,deliveries: null == deliveries ? _self._deliveries : deliveries // ignore: cast_nullable_to_non_nullable
as List<MediaDelivery>,
  ));
}


}

/// @nodoc
mixin _$MediaDraft {

 String get id; String get name; String get contentType; int get byteSize; String get sha256;
/// Create a copy of MediaDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaDraftCopyWith<MediaDraft> get copyWith => _$MediaDraftCopyWithImpl<MediaDraft>(this as MediaDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize)&&(identical(other.sha256, sha256) || other.sha256 == sha256));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,contentType,byteSize,sha256);

@override
String toString() {
  return 'MediaDraft(id: $id, name: $name, contentType: $contentType, byteSize: $byteSize, sha256: $sha256)';
}


}

/// @nodoc
abstract mixin class $MediaDraftCopyWith<$Res>  {
  factory $MediaDraftCopyWith(MediaDraft value, $Res Function(MediaDraft) _then) = _$MediaDraftCopyWithImpl;
@useResult
$Res call({
 String id, String name, String contentType, int byteSize, String sha256
});




}
/// @nodoc
class _$MediaDraftCopyWithImpl<$Res>
    implements $MediaDraftCopyWith<$Res> {
  _$MediaDraftCopyWithImpl(this._self, this._then);

  final MediaDraft _self;
  final $Res Function(MediaDraft) _then;

/// Create a copy of MediaDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? contentType = null,Object? byteSize = null,Object? sha256 = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,byteSize: null == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int,sha256: null == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaDraft].
extension MediaDraftPatterns on MediaDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaDraft value)  $default,){
final _that = this;
switch (_that) {
case _MediaDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaDraft value)?  $default,){
final _that = this;
switch (_that) {
case _MediaDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String contentType,  int byteSize,  String sha256)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaDraft() when $default != null:
return $default(_that.id,_that.name,_that.contentType,_that.byteSize,_that.sha256);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String contentType,  int byteSize,  String sha256)  $default,) {final _that = this;
switch (_that) {
case _MediaDraft():
return $default(_that.id,_that.name,_that.contentType,_that.byteSize,_that.sha256);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String contentType,  int byteSize,  String sha256)?  $default,) {final _that = this;
switch (_that) {
case _MediaDraft() when $default != null:
return $default(_that.id,_that.name,_that.contentType,_that.byteSize,_that.sha256);case _:
  return null;

}
}

}

/// @nodoc


class _MediaDraft implements MediaDraft {
  const _MediaDraft({required this.id, required this.name, required this.contentType, required this.byteSize, required this.sha256});
  

@override final  String id;
@override final  String name;
@override final  String contentType;
@override final  int byteSize;
@override final  String sha256;

/// Create a copy of MediaDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaDraftCopyWith<_MediaDraft> get copyWith => __$MediaDraftCopyWithImpl<_MediaDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize)&&(identical(other.sha256, sha256) || other.sha256 == sha256));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,contentType,byteSize,sha256);

@override
String toString() {
  return 'MediaDraft(id: $id, name: $name, contentType: $contentType, byteSize: $byteSize, sha256: $sha256)';
}


}

/// @nodoc
abstract mixin class _$MediaDraftCopyWith<$Res> implements $MediaDraftCopyWith<$Res> {
  factory _$MediaDraftCopyWith(_MediaDraft value, $Res Function(_MediaDraft) _then) = __$MediaDraftCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String contentType, int byteSize, String sha256
});




}
/// @nodoc
class __$MediaDraftCopyWithImpl<$Res>
    implements _$MediaDraftCopyWith<$Res> {
  __$MediaDraftCopyWithImpl(this._self, this._then);

  final _MediaDraft _self;
  final $Res Function(_MediaDraft) _then;

/// Create a copy of MediaDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? contentType = null,Object? byteSize = null,Object? sha256 = null,}) {
  return _then(_MediaDraft(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,byteSize: null == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int,sha256: null == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
