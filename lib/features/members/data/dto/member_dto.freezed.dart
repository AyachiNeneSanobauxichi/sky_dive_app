// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MemberSummaryDto {

 String get memberId; String get loginNo; String get registrationType; String get name; String? get nickname; String? get documentReviewedAt;
/// Create a copy of MemberSummaryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberSummaryDtoCopyWith<MemberSummaryDto> get copyWith => _$MemberSummaryDtoCopyWithImpl<MemberSummaryDto>(this as MemberSummaryDto, _$identity);

  /// Serializes this MemberSummaryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberSummaryDto&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.loginNo, loginNo) || other.loginNo == loginNo)&&(identical(other.registrationType, registrationType) || other.registrationType == registrationType)&&(identical(other.name, name) || other.name == name)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.documentReviewedAt, documentReviewedAt) || other.documentReviewedAt == documentReviewedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,memberId,loginNo,registrationType,name,nickname,documentReviewedAt);

@override
String toString() {
  return 'MemberSummaryDto(memberId: $memberId, loginNo: $loginNo, registrationType: $registrationType, name: $name, nickname: $nickname, documentReviewedAt: $documentReviewedAt)';
}


}

/// @nodoc
abstract mixin class $MemberSummaryDtoCopyWith<$Res>  {
  factory $MemberSummaryDtoCopyWith(MemberSummaryDto value, $Res Function(MemberSummaryDto) _then) = _$MemberSummaryDtoCopyWithImpl;
@useResult
$Res call({
 String memberId, String loginNo, String registrationType, String name, String? nickname, String? documentReviewedAt
});




}
/// @nodoc
class _$MemberSummaryDtoCopyWithImpl<$Res>
    implements $MemberSummaryDtoCopyWith<$Res> {
  _$MemberSummaryDtoCopyWithImpl(this._self, this._then);

  final MemberSummaryDto _self;
  final $Res Function(MemberSummaryDto) _then;

/// Create a copy of MemberSummaryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? memberId = null,Object? loginNo = null,Object? registrationType = null,Object? name = null,Object? nickname = freezed,Object? documentReviewedAt = freezed,}) {
  return _then(_self.copyWith(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,loginNo: null == loginNo ? _self.loginNo : loginNo // ignore: cast_nullable_to_non_nullable
as String,registrationType: null == registrationType ? _self.registrationType : registrationType // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,documentReviewedAt: freezed == documentReviewedAt ? _self.documentReviewedAt : documentReviewedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberSummaryDto].
extension MemberSummaryDtoPatterns on MemberSummaryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberSummaryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberSummaryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberSummaryDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberSummaryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberSummaryDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberSummaryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String memberId,  String loginNo,  String registrationType,  String name,  String? nickname,  String? documentReviewedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberSummaryDto() when $default != null:
return $default(_that.memberId,_that.loginNo,_that.registrationType,_that.name,_that.nickname,_that.documentReviewedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String memberId,  String loginNo,  String registrationType,  String name,  String? nickname,  String? documentReviewedAt)  $default,) {final _that = this;
switch (_that) {
case _MemberSummaryDto():
return $default(_that.memberId,_that.loginNo,_that.registrationType,_that.name,_that.nickname,_that.documentReviewedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String memberId,  String loginNo,  String registrationType,  String name,  String? nickname,  String? documentReviewedAt)?  $default,) {final _that = this;
switch (_that) {
case _MemberSummaryDto() when $default != null:
return $default(_that.memberId,_that.loginNo,_that.registrationType,_that.name,_that.nickname,_that.documentReviewedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberSummaryDto extends MemberSummaryDto {
  const _MemberSummaryDto({required this.memberId, required this.loginNo, required this.registrationType, required this.name, this.nickname, this.documentReviewedAt}): super._();
  factory _MemberSummaryDto.fromJson(Map<String, dynamic> json) => _$MemberSummaryDtoFromJson(json);

@override final  String memberId;
@override final  String loginNo;
@override final  String registrationType;
@override final  String name;
@override final  String? nickname;
@override final  String? documentReviewedAt;

/// Create a copy of MemberSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberSummaryDtoCopyWith<_MemberSummaryDto> get copyWith => __$MemberSummaryDtoCopyWithImpl<_MemberSummaryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberSummaryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberSummaryDto&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.loginNo, loginNo) || other.loginNo == loginNo)&&(identical(other.registrationType, registrationType) || other.registrationType == registrationType)&&(identical(other.name, name) || other.name == name)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.documentReviewedAt, documentReviewedAt) || other.documentReviewedAt == documentReviewedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,memberId,loginNo,registrationType,name,nickname,documentReviewedAt);

@override
String toString() {
  return 'MemberSummaryDto(memberId: $memberId, loginNo: $loginNo, registrationType: $registrationType, name: $name, nickname: $nickname, documentReviewedAt: $documentReviewedAt)';
}


}

/// @nodoc
abstract mixin class _$MemberSummaryDtoCopyWith<$Res> implements $MemberSummaryDtoCopyWith<$Res> {
  factory _$MemberSummaryDtoCopyWith(_MemberSummaryDto value, $Res Function(_MemberSummaryDto) _then) = __$MemberSummaryDtoCopyWithImpl;
@override @useResult
$Res call({
 String memberId, String loginNo, String registrationType, String name, String? nickname, String? documentReviewedAt
});




}
/// @nodoc
class __$MemberSummaryDtoCopyWithImpl<$Res>
    implements _$MemberSummaryDtoCopyWith<$Res> {
  __$MemberSummaryDtoCopyWithImpl(this._self, this._then);

  final _MemberSummaryDto _self;
  final $Res Function(_MemberSummaryDto) _then;

/// Create a copy of MemberSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? memberId = null,Object? loginNo = null,Object? registrationType = null,Object? name = null,Object? nickname = freezed,Object? documentReviewedAt = freezed,}) {
  return _then(_MemberSummaryDto(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,loginNo: null == loginNo ? _self.loginNo : loginNo // ignore: cast_nullable_to_non_nullable
as String,registrationType: null == registrationType ? _self.registrationType : registrationType // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,documentReviewedAt: freezed == documentReviewedAt ? _self.documentReviewedAt : documentReviewedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MemberApplicationDto {

 String get applicationId; int get revision; String get kind; String get submittedAt; bool get legacyReceipt;
/// Create a copy of MemberApplicationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberApplicationDtoCopyWith<MemberApplicationDto> get copyWith => _$MemberApplicationDtoCopyWithImpl<MemberApplicationDto>(this as MemberApplicationDto, _$identity);

  /// Serializes this MemberApplicationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberApplicationDto&&(identical(other.applicationId, applicationId) || other.applicationId == applicationId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.legacyReceipt, legacyReceipt) || other.legacyReceipt == legacyReceipt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,applicationId,revision,kind,submittedAt,legacyReceipt);

@override
String toString() {
  return 'MemberApplicationDto(applicationId: $applicationId, revision: $revision, kind: $kind, submittedAt: $submittedAt, legacyReceipt: $legacyReceipt)';
}


}

/// @nodoc
abstract mixin class $MemberApplicationDtoCopyWith<$Res>  {
  factory $MemberApplicationDtoCopyWith(MemberApplicationDto value, $Res Function(MemberApplicationDto) _then) = _$MemberApplicationDtoCopyWithImpl;
@useResult
$Res call({
 String applicationId, int revision, String kind, String submittedAt, bool legacyReceipt
});




}
/// @nodoc
class _$MemberApplicationDtoCopyWithImpl<$Res>
    implements $MemberApplicationDtoCopyWith<$Res> {
  _$MemberApplicationDtoCopyWithImpl(this._self, this._then);

  final MemberApplicationDto _self;
  final $Res Function(MemberApplicationDto) _then;

/// Create a copy of MemberApplicationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? applicationId = null,Object? revision = null,Object? kind = null,Object? submittedAt = null,Object? legacyReceipt = null,}) {
  return _then(_self.copyWith(
applicationId: null == applicationId ? _self.applicationId : applicationId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,submittedAt: null == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String,legacyReceipt: null == legacyReceipt ? _self.legacyReceipt : legacyReceipt // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberApplicationDto].
extension MemberApplicationDtoPatterns on MemberApplicationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberApplicationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberApplicationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberApplicationDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberApplicationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberApplicationDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberApplicationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String applicationId,  int revision,  String kind,  String submittedAt,  bool legacyReceipt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberApplicationDto() when $default != null:
return $default(_that.applicationId,_that.revision,_that.kind,_that.submittedAt,_that.legacyReceipt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String applicationId,  int revision,  String kind,  String submittedAt,  bool legacyReceipt)  $default,) {final _that = this;
switch (_that) {
case _MemberApplicationDto():
return $default(_that.applicationId,_that.revision,_that.kind,_that.submittedAt,_that.legacyReceipt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String applicationId,  int revision,  String kind,  String submittedAt,  bool legacyReceipt)?  $default,) {final _that = this;
switch (_that) {
case _MemberApplicationDto() when $default != null:
return $default(_that.applicationId,_that.revision,_that.kind,_that.submittedAt,_that.legacyReceipt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberApplicationDto extends MemberApplicationDto {
  const _MemberApplicationDto({required this.applicationId, required this.revision, required this.kind, required this.submittedAt, this.legacyReceipt = false}): super._();
  factory _MemberApplicationDto.fromJson(Map<String, dynamic> json) => _$MemberApplicationDtoFromJson(json);

@override final  String applicationId;
@override final  int revision;
@override final  String kind;
@override final  String submittedAt;
@override@JsonKey() final  bool legacyReceipt;

/// Create a copy of MemberApplicationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberApplicationDtoCopyWith<_MemberApplicationDto> get copyWith => __$MemberApplicationDtoCopyWithImpl<_MemberApplicationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberApplicationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberApplicationDto&&(identical(other.applicationId, applicationId) || other.applicationId == applicationId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.legacyReceipt, legacyReceipt) || other.legacyReceipt == legacyReceipt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,applicationId,revision,kind,submittedAt,legacyReceipt);

@override
String toString() {
  return 'MemberApplicationDto(applicationId: $applicationId, revision: $revision, kind: $kind, submittedAt: $submittedAt, legacyReceipt: $legacyReceipt)';
}


}

/// @nodoc
abstract mixin class _$MemberApplicationDtoCopyWith<$Res> implements $MemberApplicationDtoCopyWith<$Res> {
  factory _$MemberApplicationDtoCopyWith(_MemberApplicationDto value, $Res Function(_MemberApplicationDto) _then) = __$MemberApplicationDtoCopyWithImpl;
@override @useResult
$Res call({
 String applicationId, int revision, String kind, String submittedAt, bool legacyReceipt
});




}
/// @nodoc
class __$MemberApplicationDtoCopyWithImpl<$Res>
    implements _$MemberApplicationDtoCopyWith<$Res> {
  __$MemberApplicationDtoCopyWithImpl(this._self, this._then);

  final _MemberApplicationDto _self;
  final $Res Function(_MemberApplicationDto) _then;

/// Create a copy of MemberApplicationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? applicationId = null,Object? revision = null,Object? kind = null,Object? submittedAt = null,Object? legacyReceipt = null,}) {
  return _then(_MemberApplicationDto(
applicationId: null == applicationId ? _self.applicationId : applicationId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,submittedAt: null == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String,legacyReceipt: null == legacyReceipt ? _self.legacyReceipt : legacyReceipt // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$MemberFileDto {

 String get fileId; String get category; String get fileName; String get contentType; int get byteSize; String get sha256;
/// Create a copy of MemberFileDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberFileDtoCopyWith<MemberFileDto> get copyWith => _$MemberFileDtoCopyWithImpl<MemberFileDto>(this as MemberFileDto, _$identity);

  /// Serializes this MemberFileDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberFileDto&&(identical(other.fileId, fileId) || other.fileId == fileId)&&(identical(other.category, category) || other.category == category)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize)&&(identical(other.sha256, sha256) || other.sha256 == sha256));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fileId,category,fileName,contentType,byteSize,sha256);

@override
String toString() {
  return 'MemberFileDto(fileId: $fileId, category: $category, fileName: $fileName, contentType: $contentType, byteSize: $byteSize, sha256: $sha256)';
}


}

/// @nodoc
abstract mixin class $MemberFileDtoCopyWith<$Res>  {
  factory $MemberFileDtoCopyWith(MemberFileDto value, $Res Function(MemberFileDto) _then) = _$MemberFileDtoCopyWithImpl;
@useResult
$Res call({
 String fileId, String category, String fileName, String contentType, int byteSize, String sha256
});




}
/// @nodoc
class _$MemberFileDtoCopyWithImpl<$Res>
    implements $MemberFileDtoCopyWith<$Res> {
  _$MemberFileDtoCopyWithImpl(this._self, this._then);

  final MemberFileDto _self;
  final $Res Function(MemberFileDto) _then;

/// Create a copy of MemberFileDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fileId = null,Object? category = null,Object? fileName = null,Object? contentType = null,Object? byteSize = null,Object? sha256 = null,}) {
  return _then(_self.copyWith(
fileId: null == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,byteSize: null == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int,sha256: null == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberFileDto].
extension MemberFileDtoPatterns on MemberFileDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberFileDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberFileDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberFileDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberFileDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberFileDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberFileDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fileId,  String category,  String fileName,  String contentType,  int byteSize,  String sha256)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberFileDto() when $default != null:
return $default(_that.fileId,_that.category,_that.fileName,_that.contentType,_that.byteSize,_that.sha256);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fileId,  String category,  String fileName,  String contentType,  int byteSize,  String sha256)  $default,) {final _that = this;
switch (_that) {
case _MemberFileDto():
return $default(_that.fileId,_that.category,_that.fileName,_that.contentType,_that.byteSize,_that.sha256);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fileId,  String category,  String fileName,  String contentType,  int byteSize,  String sha256)?  $default,) {final _that = this;
switch (_that) {
case _MemberFileDto() when $default != null:
return $default(_that.fileId,_that.category,_that.fileName,_that.contentType,_that.byteSize,_that.sha256);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberFileDto extends MemberFileDto {
  const _MemberFileDto({required this.fileId, required this.category, required this.fileName, required this.contentType, required this.byteSize, required this.sha256}): super._();
  factory _MemberFileDto.fromJson(Map<String, dynamic> json) => _$MemberFileDtoFromJson(json);

@override final  String fileId;
@override final  String category;
@override final  String fileName;
@override final  String contentType;
@override final  int byteSize;
@override final  String sha256;

/// Create a copy of MemberFileDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberFileDtoCopyWith<_MemberFileDto> get copyWith => __$MemberFileDtoCopyWithImpl<_MemberFileDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberFileDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberFileDto&&(identical(other.fileId, fileId) || other.fileId == fileId)&&(identical(other.category, category) || other.category == category)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize)&&(identical(other.sha256, sha256) || other.sha256 == sha256));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fileId,category,fileName,contentType,byteSize,sha256);

@override
String toString() {
  return 'MemberFileDto(fileId: $fileId, category: $category, fileName: $fileName, contentType: $contentType, byteSize: $byteSize, sha256: $sha256)';
}


}

/// @nodoc
abstract mixin class _$MemberFileDtoCopyWith<$Res> implements $MemberFileDtoCopyWith<$Res> {
  factory _$MemberFileDtoCopyWith(_MemberFileDto value, $Res Function(_MemberFileDto) _then) = __$MemberFileDtoCopyWithImpl;
@override @useResult
$Res call({
 String fileId, String category, String fileName, String contentType, int byteSize, String sha256
});




}
/// @nodoc
class __$MemberFileDtoCopyWithImpl<$Res>
    implements _$MemberFileDtoCopyWith<$Res> {
  __$MemberFileDtoCopyWithImpl(this._self, this._then);

  final _MemberFileDto _self;
  final $Res Function(_MemberFileDto) _then;

/// Create a copy of MemberFileDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fileId = null,Object? category = null,Object? fileName = null,Object? contentType = null,Object? byteSize = null,Object? sha256 = null,}) {
  return _then(_MemberFileDto(
fileId: null == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,byteSize: null == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int,sha256: null == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MemberSnapshotDto {

 String? get firstName; String? get lastName; String? get email; String? get mobilePhone; String? get streetLine1; String? get birthDate; num? get height; num? get exitWeight; String? get associationName; String? get associationNumber; String? get licenseNumber; String? get licenseDateRow; int? get totalJumps; String? get emergencyContactName; String? get emergencyContactPhone; String? get medicationsStatus; String? get medications; String? get medicationAllergiesStatus; String? get medicationAllergies; String? get insuranceCompany; String? get insurancePolicyNumber; String? get insuranceExpirationDate; String? get otherNotes;
/// Create a copy of MemberSnapshotDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberSnapshotDtoCopyWith<MemberSnapshotDto> get copyWith => _$MemberSnapshotDtoCopyWithImpl<MemberSnapshotDto>(this as MemberSnapshotDto, _$identity);

  /// Serializes this MemberSnapshotDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberSnapshotDto&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.mobilePhone, mobilePhone) || other.mobilePhone == mobilePhone)&&(identical(other.streetLine1, streetLine1) || other.streetLine1 == streetLine1)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.height, height) || other.height == height)&&(identical(other.exitWeight, exitWeight) || other.exitWeight == exitWeight)&&(identical(other.associationName, associationName) || other.associationName == associationName)&&(identical(other.associationNumber, associationNumber) || other.associationNumber == associationNumber)&&(identical(other.licenseNumber, licenseNumber) || other.licenseNumber == licenseNumber)&&(identical(other.licenseDateRow, licenseDateRow) || other.licenseDateRow == licenseDateRow)&&(identical(other.totalJumps, totalJumps) || other.totalJumps == totalJumps)&&(identical(other.emergencyContactName, emergencyContactName) || other.emergencyContactName == emergencyContactName)&&(identical(other.emergencyContactPhone, emergencyContactPhone) || other.emergencyContactPhone == emergencyContactPhone)&&(identical(other.medicationsStatus, medicationsStatus) || other.medicationsStatus == medicationsStatus)&&(identical(other.medications, medications) || other.medications == medications)&&(identical(other.medicationAllergiesStatus, medicationAllergiesStatus) || other.medicationAllergiesStatus == medicationAllergiesStatus)&&(identical(other.medicationAllergies, medicationAllergies) || other.medicationAllergies == medicationAllergies)&&(identical(other.insuranceCompany, insuranceCompany) || other.insuranceCompany == insuranceCompany)&&(identical(other.insurancePolicyNumber, insurancePolicyNumber) || other.insurancePolicyNumber == insurancePolicyNumber)&&(identical(other.insuranceExpirationDate, insuranceExpirationDate) || other.insuranceExpirationDate == insuranceExpirationDate)&&(identical(other.otherNotes, otherNotes) || other.otherNotes == otherNotes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,firstName,lastName,email,mobilePhone,streetLine1,birthDate,height,exitWeight,associationName,associationNumber,licenseNumber,licenseDateRow,totalJumps,emergencyContactName,emergencyContactPhone,medicationsStatus,medications,medicationAllergiesStatus,medicationAllergies,insuranceCompany,insurancePolicyNumber,insuranceExpirationDate,otherNotes]);

@override
String toString() {
  return 'MemberSnapshotDto(firstName: $firstName, lastName: $lastName, email: $email, mobilePhone: $mobilePhone, streetLine1: $streetLine1, birthDate: $birthDate, height: $height, exitWeight: $exitWeight, associationName: $associationName, associationNumber: $associationNumber, licenseNumber: $licenseNumber, licenseDateRow: $licenseDateRow, totalJumps: $totalJumps, emergencyContactName: $emergencyContactName, emergencyContactPhone: $emergencyContactPhone, medicationsStatus: $medicationsStatus, medications: $medications, medicationAllergiesStatus: $medicationAllergiesStatus, medicationAllergies: $medicationAllergies, insuranceCompany: $insuranceCompany, insurancePolicyNumber: $insurancePolicyNumber, insuranceExpirationDate: $insuranceExpirationDate, otherNotes: $otherNotes)';
}


}

/// @nodoc
abstract mixin class $MemberSnapshotDtoCopyWith<$Res>  {
  factory $MemberSnapshotDtoCopyWith(MemberSnapshotDto value, $Res Function(MemberSnapshotDto) _then) = _$MemberSnapshotDtoCopyWithImpl;
@useResult
$Res call({
 String? firstName, String? lastName, String? email, String? mobilePhone, String? streetLine1, String? birthDate, num? height, num? exitWeight, String? associationName, String? associationNumber, String? licenseNumber, String? licenseDateRow, int? totalJumps, String? emergencyContactName, String? emergencyContactPhone, String? medicationsStatus, String? medications, String? medicationAllergiesStatus, String? medicationAllergies, String? insuranceCompany, String? insurancePolicyNumber, String? insuranceExpirationDate, String? otherNotes
});




}
/// @nodoc
class _$MemberSnapshotDtoCopyWithImpl<$Res>
    implements $MemberSnapshotDtoCopyWith<$Res> {
  _$MemberSnapshotDtoCopyWithImpl(this._self, this._then);

  final MemberSnapshotDto _self;
  final $Res Function(MemberSnapshotDto) _then;

/// Create a copy of MemberSnapshotDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? firstName = freezed,Object? lastName = freezed,Object? email = freezed,Object? mobilePhone = freezed,Object? streetLine1 = freezed,Object? birthDate = freezed,Object? height = freezed,Object? exitWeight = freezed,Object? associationName = freezed,Object? associationNumber = freezed,Object? licenseNumber = freezed,Object? licenseDateRow = freezed,Object? totalJumps = freezed,Object? emergencyContactName = freezed,Object? emergencyContactPhone = freezed,Object? medicationsStatus = freezed,Object? medications = freezed,Object? medicationAllergiesStatus = freezed,Object? medicationAllergies = freezed,Object? insuranceCompany = freezed,Object? insurancePolicyNumber = freezed,Object? insuranceExpirationDate = freezed,Object? otherNotes = freezed,}) {
  return _then(_self.copyWith(
firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,mobilePhone: freezed == mobilePhone ? _self.mobilePhone : mobilePhone // ignore: cast_nullable_to_non_nullable
as String?,streetLine1: freezed == streetLine1 ? _self.streetLine1 : streetLine1 // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as num?,exitWeight: freezed == exitWeight ? _self.exitWeight : exitWeight // ignore: cast_nullable_to_non_nullable
as num?,associationName: freezed == associationName ? _self.associationName : associationName // ignore: cast_nullable_to_non_nullable
as String?,associationNumber: freezed == associationNumber ? _self.associationNumber : associationNumber // ignore: cast_nullable_to_non_nullable
as String?,licenseNumber: freezed == licenseNumber ? _self.licenseNumber : licenseNumber // ignore: cast_nullable_to_non_nullable
as String?,licenseDateRow: freezed == licenseDateRow ? _self.licenseDateRow : licenseDateRow // ignore: cast_nullable_to_non_nullable
as String?,totalJumps: freezed == totalJumps ? _self.totalJumps : totalJumps // ignore: cast_nullable_to_non_nullable
as int?,emergencyContactName: freezed == emergencyContactName ? _self.emergencyContactName : emergencyContactName // ignore: cast_nullable_to_non_nullable
as String?,emergencyContactPhone: freezed == emergencyContactPhone ? _self.emergencyContactPhone : emergencyContactPhone // ignore: cast_nullable_to_non_nullable
as String?,medicationsStatus: freezed == medicationsStatus ? _self.medicationsStatus : medicationsStatus // ignore: cast_nullable_to_non_nullable
as String?,medications: freezed == medications ? _self.medications : medications // ignore: cast_nullable_to_non_nullable
as String?,medicationAllergiesStatus: freezed == medicationAllergiesStatus ? _self.medicationAllergiesStatus : medicationAllergiesStatus // ignore: cast_nullable_to_non_nullable
as String?,medicationAllergies: freezed == medicationAllergies ? _self.medicationAllergies : medicationAllergies // ignore: cast_nullable_to_non_nullable
as String?,insuranceCompany: freezed == insuranceCompany ? _self.insuranceCompany : insuranceCompany // ignore: cast_nullable_to_non_nullable
as String?,insurancePolicyNumber: freezed == insurancePolicyNumber ? _self.insurancePolicyNumber : insurancePolicyNumber // ignore: cast_nullable_to_non_nullable
as String?,insuranceExpirationDate: freezed == insuranceExpirationDate ? _self.insuranceExpirationDate : insuranceExpirationDate // ignore: cast_nullable_to_non_nullable
as String?,otherNotes: freezed == otherNotes ? _self.otherNotes : otherNotes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberSnapshotDto].
extension MemberSnapshotDtoPatterns on MemberSnapshotDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberSnapshotDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberSnapshotDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberSnapshotDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberSnapshotDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberSnapshotDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberSnapshotDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? firstName,  String? lastName,  String? email,  String? mobilePhone,  String? streetLine1,  String? birthDate,  num? height,  num? exitWeight,  String? associationName,  String? associationNumber,  String? licenseNumber,  String? licenseDateRow,  int? totalJumps,  String? emergencyContactName,  String? emergencyContactPhone,  String? medicationsStatus,  String? medications,  String? medicationAllergiesStatus,  String? medicationAllergies,  String? insuranceCompany,  String? insurancePolicyNumber,  String? insuranceExpirationDate,  String? otherNotes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberSnapshotDto() when $default != null:
return $default(_that.firstName,_that.lastName,_that.email,_that.mobilePhone,_that.streetLine1,_that.birthDate,_that.height,_that.exitWeight,_that.associationName,_that.associationNumber,_that.licenseNumber,_that.licenseDateRow,_that.totalJumps,_that.emergencyContactName,_that.emergencyContactPhone,_that.medicationsStatus,_that.medications,_that.medicationAllergiesStatus,_that.medicationAllergies,_that.insuranceCompany,_that.insurancePolicyNumber,_that.insuranceExpirationDate,_that.otherNotes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? firstName,  String? lastName,  String? email,  String? mobilePhone,  String? streetLine1,  String? birthDate,  num? height,  num? exitWeight,  String? associationName,  String? associationNumber,  String? licenseNumber,  String? licenseDateRow,  int? totalJumps,  String? emergencyContactName,  String? emergencyContactPhone,  String? medicationsStatus,  String? medications,  String? medicationAllergiesStatus,  String? medicationAllergies,  String? insuranceCompany,  String? insurancePolicyNumber,  String? insuranceExpirationDate,  String? otherNotes)  $default,) {final _that = this;
switch (_that) {
case _MemberSnapshotDto():
return $default(_that.firstName,_that.lastName,_that.email,_that.mobilePhone,_that.streetLine1,_that.birthDate,_that.height,_that.exitWeight,_that.associationName,_that.associationNumber,_that.licenseNumber,_that.licenseDateRow,_that.totalJumps,_that.emergencyContactName,_that.emergencyContactPhone,_that.medicationsStatus,_that.medications,_that.medicationAllergiesStatus,_that.medicationAllergies,_that.insuranceCompany,_that.insurancePolicyNumber,_that.insuranceExpirationDate,_that.otherNotes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? firstName,  String? lastName,  String? email,  String? mobilePhone,  String? streetLine1,  String? birthDate,  num? height,  num? exitWeight,  String? associationName,  String? associationNumber,  String? licenseNumber,  String? licenseDateRow,  int? totalJumps,  String? emergencyContactName,  String? emergencyContactPhone,  String? medicationsStatus,  String? medications,  String? medicationAllergiesStatus,  String? medicationAllergies,  String? insuranceCompany,  String? insurancePolicyNumber,  String? insuranceExpirationDate,  String? otherNotes)?  $default,) {final _that = this;
switch (_that) {
case _MemberSnapshotDto() when $default != null:
return $default(_that.firstName,_that.lastName,_that.email,_that.mobilePhone,_that.streetLine1,_that.birthDate,_that.height,_that.exitWeight,_that.associationName,_that.associationNumber,_that.licenseNumber,_that.licenseDateRow,_that.totalJumps,_that.emergencyContactName,_that.emergencyContactPhone,_that.medicationsStatus,_that.medications,_that.medicationAllergiesStatus,_that.medicationAllergies,_that.insuranceCompany,_that.insurancePolicyNumber,_that.insuranceExpirationDate,_that.otherNotes);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _MemberSnapshotDto extends MemberSnapshotDto {
  const _MemberSnapshotDto({this.firstName, this.lastName, this.email, this.mobilePhone, this.streetLine1, this.birthDate, this.height, this.exitWeight, this.associationName, this.associationNumber, this.licenseNumber, this.licenseDateRow, this.totalJumps, this.emergencyContactName, this.emergencyContactPhone, this.medicationsStatus, this.medications, this.medicationAllergiesStatus, this.medicationAllergies, this.insuranceCompany, this.insurancePolicyNumber, this.insuranceExpirationDate, this.otherNotes}): super._();
  factory _MemberSnapshotDto.fromJson(Map<String, dynamic> json) => _$MemberSnapshotDtoFromJson(json);

@override final  String? firstName;
@override final  String? lastName;
@override final  String? email;
@override final  String? mobilePhone;
@override final  String? streetLine1;
@override final  String? birthDate;
@override final  num? height;
@override final  num? exitWeight;
@override final  String? associationName;
@override final  String? associationNumber;
@override final  String? licenseNumber;
@override final  String? licenseDateRow;
@override final  int? totalJumps;
@override final  String? emergencyContactName;
@override final  String? emergencyContactPhone;
@override final  String? medicationsStatus;
@override final  String? medications;
@override final  String? medicationAllergiesStatus;
@override final  String? medicationAllergies;
@override final  String? insuranceCompany;
@override final  String? insurancePolicyNumber;
@override final  String? insuranceExpirationDate;
@override final  String? otherNotes;

/// Create a copy of MemberSnapshotDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberSnapshotDtoCopyWith<_MemberSnapshotDto> get copyWith => __$MemberSnapshotDtoCopyWithImpl<_MemberSnapshotDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberSnapshotDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberSnapshotDto&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.mobilePhone, mobilePhone) || other.mobilePhone == mobilePhone)&&(identical(other.streetLine1, streetLine1) || other.streetLine1 == streetLine1)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.height, height) || other.height == height)&&(identical(other.exitWeight, exitWeight) || other.exitWeight == exitWeight)&&(identical(other.associationName, associationName) || other.associationName == associationName)&&(identical(other.associationNumber, associationNumber) || other.associationNumber == associationNumber)&&(identical(other.licenseNumber, licenseNumber) || other.licenseNumber == licenseNumber)&&(identical(other.licenseDateRow, licenseDateRow) || other.licenseDateRow == licenseDateRow)&&(identical(other.totalJumps, totalJumps) || other.totalJumps == totalJumps)&&(identical(other.emergencyContactName, emergencyContactName) || other.emergencyContactName == emergencyContactName)&&(identical(other.emergencyContactPhone, emergencyContactPhone) || other.emergencyContactPhone == emergencyContactPhone)&&(identical(other.medicationsStatus, medicationsStatus) || other.medicationsStatus == medicationsStatus)&&(identical(other.medications, medications) || other.medications == medications)&&(identical(other.medicationAllergiesStatus, medicationAllergiesStatus) || other.medicationAllergiesStatus == medicationAllergiesStatus)&&(identical(other.medicationAllergies, medicationAllergies) || other.medicationAllergies == medicationAllergies)&&(identical(other.insuranceCompany, insuranceCompany) || other.insuranceCompany == insuranceCompany)&&(identical(other.insurancePolicyNumber, insurancePolicyNumber) || other.insurancePolicyNumber == insurancePolicyNumber)&&(identical(other.insuranceExpirationDate, insuranceExpirationDate) || other.insuranceExpirationDate == insuranceExpirationDate)&&(identical(other.otherNotes, otherNotes) || other.otherNotes == otherNotes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,firstName,lastName,email,mobilePhone,streetLine1,birthDate,height,exitWeight,associationName,associationNumber,licenseNumber,licenseDateRow,totalJumps,emergencyContactName,emergencyContactPhone,medicationsStatus,medications,medicationAllergiesStatus,medicationAllergies,insuranceCompany,insurancePolicyNumber,insuranceExpirationDate,otherNotes]);

@override
String toString() {
  return 'MemberSnapshotDto(firstName: $firstName, lastName: $lastName, email: $email, mobilePhone: $mobilePhone, streetLine1: $streetLine1, birthDate: $birthDate, height: $height, exitWeight: $exitWeight, associationName: $associationName, associationNumber: $associationNumber, licenseNumber: $licenseNumber, licenseDateRow: $licenseDateRow, totalJumps: $totalJumps, emergencyContactName: $emergencyContactName, emergencyContactPhone: $emergencyContactPhone, medicationsStatus: $medicationsStatus, medications: $medications, medicationAllergiesStatus: $medicationAllergiesStatus, medicationAllergies: $medicationAllergies, insuranceCompany: $insuranceCompany, insurancePolicyNumber: $insurancePolicyNumber, insuranceExpirationDate: $insuranceExpirationDate, otherNotes: $otherNotes)';
}


}

/// @nodoc
abstract mixin class _$MemberSnapshotDtoCopyWith<$Res> implements $MemberSnapshotDtoCopyWith<$Res> {
  factory _$MemberSnapshotDtoCopyWith(_MemberSnapshotDto value, $Res Function(_MemberSnapshotDto) _then) = __$MemberSnapshotDtoCopyWithImpl;
@override @useResult
$Res call({
 String? firstName, String? lastName, String? email, String? mobilePhone, String? streetLine1, String? birthDate, num? height, num? exitWeight, String? associationName, String? associationNumber, String? licenseNumber, String? licenseDateRow, int? totalJumps, String? emergencyContactName, String? emergencyContactPhone, String? medicationsStatus, String? medications, String? medicationAllergiesStatus, String? medicationAllergies, String? insuranceCompany, String? insurancePolicyNumber, String? insuranceExpirationDate, String? otherNotes
});




}
/// @nodoc
class __$MemberSnapshotDtoCopyWithImpl<$Res>
    implements _$MemberSnapshotDtoCopyWith<$Res> {
  __$MemberSnapshotDtoCopyWithImpl(this._self, this._then);

  final _MemberSnapshotDto _self;
  final $Res Function(_MemberSnapshotDto) _then;

/// Create a copy of MemberSnapshotDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? firstName = freezed,Object? lastName = freezed,Object? email = freezed,Object? mobilePhone = freezed,Object? streetLine1 = freezed,Object? birthDate = freezed,Object? height = freezed,Object? exitWeight = freezed,Object? associationName = freezed,Object? associationNumber = freezed,Object? licenseNumber = freezed,Object? licenseDateRow = freezed,Object? totalJumps = freezed,Object? emergencyContactName = freezed,Object? emergencyContactPhone = freezed,Object? medicationsStatus = freezed,Object? medications = freezed,Object? medicationAllergiesStatus = freezed,Object? medicationAllergies = freezed,Object? insuranceCompany = freezed,Object? insurancePolicyNumber = freezed,Object? insuranceExpirationDate = freezed,Object? otherNotes = freezed,}) {
  return _then(_MemberSnapshotDto(
firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,mobilePhone: freezed == mobilePhone ? _self.mobilePhone : mobilePhone // ignore: cast_nullable_to_non_nullable
as String?,streetLine1: freezed == streetLine1 ? _self.streetLine1 : streetLine1 // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as num?,exitWeight: freezed == exitWeight ? _self.exitWeight : exitWeight // ignore: cast_nullable_to_non_nullable
as num?,associationName: freezed == associationName ? _self.associationName : associationName // ignore: cast_nullable_to_non_nullable
as String?,associationNumber: freezed == associationNumber ? _self.associationNumber : associationNumber // ignore: cast_nullable_to_non_nullable
as String?,licenseNumber: freezed == licenseNumber ? _self.licenseNumber : licenseNumber // ignore: cast_nullable_to_non_nullable
as String?,licenseDateRow: freezed == licenseDateRow ? _self.licenseDateRow : licenseDateRow // ignore: cast_nullable_to_non_nullable
as String?,totalJumps: freezed == totalJumps ? _self.totalJumps : totalJumps // ignore: cast_nullable_to_non_nullable
as int?,emergencyContactName: freezed == emergencyContactName ? _self.emergencyContactName : emergencyContactName // ignore: cast_nullable_to_non_nullable
as String?,emergencyContactPhone: freezed == emergencyContactPhone ? _self.emergencyContactPhone : emergencyContactPhone // ignore: cast_nullable_to_non_nullable
as String?,medicationsStatus: freezed == medicationsStatus ? _self.medicationsStatus : medicationsStatus // ignore: cast_nullable_to_non_nullable
as String?,medications: freezed == medications ? _self.medications : medications // ignore: cast_nullable_to_non_nullable
as String?,medicationAllergiesStatus: freezed == medicationAllergiesStatus ? _self.medicationAllergiesStatus : medicationAllergiesStatus // ignore: cast_nullable_to_non_nullable
as String?,medicationAllergies: freezed == medicationAllergies ? _self.medicationAllergies : medicationAllergies // ignore: cast_nullable_to_non_nullable
as String?,insuranceCompany: freezed == insuranceCompany ? _self.insuranceCompany : insuranceCompany // ignore: cast_nullable_to_non_nullable
as String?,insurancePolicyNumber: freezed == insurancePolicyNumber ? _self.insurancePolicyNumber : insurancePolicyNumber // ignore: cast_nullable_to_non_nullable
as String?,insuranceExpirationDate: freezed == insuranceExpirationDate ? _self.insuranceExpirationDate : insuranceExpirationDate // ignore: cast_nullable_to_non_nullable
as String?,otherNotes: freezed == otherNotes ? _self.otherNotes : otherNotes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MemberApplicationDetailDto {

 String get applicationId; String get memberId; int get revision; MemberSnapshotDto? get snapshot; bool get legacyReceipt; List<MemberFileDto> get files;
/// Create a copy of MemberApplicationDetailDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberApplicationDetailDtoCopyWith<MemberApplicationDetailDto> get copyWith => _$MemberApplicationDetailDtoCopyWithImpl<MemberApplicationDetailDto>(this as MemberApplicationDetailDto, _$identity);

  /// Serializes this MemberApplicationDetailDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberApplicationDetailDto&&(identical(other.applicationId, applicationId) || other.applicationId == applicationId)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot)&&(identical(other.legacyReceipt, legacyReceipt) || other.legacyReceipt == legacyReceipt)&&const DeepCollectionEquality().equals(other.files, files));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,applicationId,memberId,revision,snapshot,legacyReceipt,const DeepCollectionEquality().hash(files));

@override
String toString() {
  return 'MemberApplicationDetailDto(applicationId: $applicationId, memberId: $memberId, revision: $revision, snapshot: $snapshot, legacyReceipt: $legacyReceipt, files: $files)';
}


}

/// @nodoc
abstract mixin class $MemberApplicationDetailDtoCopyWith<$Res>  {
  factory $MemberApplicationDetailDtoCopyWith(MemberApplicationDetailDto value, $Res Function(MemberApplicationDetailDto) _then) = _$MemberApplicationDetailDtoCopyWithImpl;
@useResult
$Res call({
 String applicationId, String memberId, int revision, MemberSnapshotDto? snapshot, bool legacyReceipt, List<MemberFileDto> files
});


$MemberSnapshotDtoCopyWith<$Res>? get snapshot;

}
/// @nodoc
class _$MemberApplicationDetailDtoCopyWithImpl<$Res>
    implements $MemberApplicationDetailDtoCopyWith<$Res> {
  _$MemberApplicationDetailDtoCopyWithImpl(this._self, this._then);

  final MemberApplicationDetailDto _self;
  final $Res Function(MemberApplicationDetailDto) _then;

/// Create a copy of MemberApplicationDetailDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? applicationId = null,Object? memberId = null,Object? revision = null,Object? snapshot = freezed,Object? legacyReceipt = null,Object? files = null,}) {
  return _then(_self.copyWith(
applicationId: null == applicationId ? _self.applicationId : applicationId // ignore: cast_nullable_to_non_nullable
as String,memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,snapshot: freezed == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as MemberSnapshotDto?,legacyReceipt: null == legacyReceipt ? _self.legacyReceipt : legacyReceipt // ignore: cast_nullable_to_non_nullable
as bool,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<MemberFileDto>,
  ));
}
/// Create a copy of MemberApplicationDetailDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberSnapshotDtoCopyWith<$Res>? get snapshot {
    if (_self.snapshot == null) {
    return null;
  }

  return $MemberSnapshotDtoCopyWith<$Res>(_self.snapshot!, (value) {
    return _then(_self.copyWith(snapshot: value));
  });
}
}


/// Adds pattern-matching-related methods to [MemberApplicationDetailDto].
extension MemberApplicationDetailDtoPatterns on MemberApplicationDetailDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberApplicationDetailDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberApplicationDetailDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberApplicationDetailDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberApplicationDetailDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberApplicationDetailDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberApplicationDetailDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String applicationId,  String memberId,  int revision,  MemberSnapshotDto? snapshot,  bool legacyReceipt,  List<MemberFileDto> files)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberApplicationDetailDto() when $default != null:
return $default(_that.applicationId,_that.memberId,_that.revision,_that.snapshot,_that.legacyReceipt,_that.files);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String applicationId,  String memberId,  int revision,  MemberSnapshotDto? snapshot,  bool legacyReceipt,  List<MemberFileDto> files)  $default,) {final _that = this;
switch (_that) {
case _MemberApplicationDetailDto():
return $default(_that.applicationId,_that.memberId,_that.revision,_that.snapshot,_that.legacyReceipt,_that.files);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String applicationId,  String memberId,  int revision,  MemberSnapshotDto? snapshot,  bool legacyReceipt,  List<MemberFileDto> files)?  $default,) {final _that = this;
switch (_that) {
case _MemberApplicationDetailDto() when $default != null:
return $default(_that.applicationId,_that.memberId,_that.revision,_that.snapshot,_that.legacyReceipt,_that.files);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberApplicationDetailDto extends MemberApplicationDetailDto {
  const _MemberApplicationDetailDto({required this.applicationId, required this.memberId, required this.revision, this.snapshot, this.legacyReceipt = false, final  List<MemberFileDto> files = const <MemberFileDto>[]}): _files = files,super._();
  factory _MemberApplicationDetailDto.fromJson(Map<String, dynamic> json) => _$MemberApplicationDetailDtoFromJson(json);

@override final  String applicationId;
@override final  String memberId;
@override final  int revision;
@override final  MemberSnapshotDto? snapshot;
@override@JsonKey() final  bool legacyReceipt;
 final  List<MemberFileDto> _files;
@override@JsonKey() List<MemberFileDto> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}


/// Create a copy of MemberApplicationDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberApplicationDetailDtoCopyWith<_MemberApplicationDetailDto> get copyWith => __$MemberApplicationDetailDtoCopyWithImpl<_MemberApplicationDetailDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberApplicationDetailDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberApplicationDetailDto&&(identical(other.applicationId, applicationId) || other.applicationId == applicationId)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot)&&(identical(other.legacyReceipt, legacyReceipt) || other.legacyReceipt == legacyReceipt)&&const DeepCollectionEquality().equals(other._files, _files));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,applicationId,memberId,revision,snapshot,legacyReceipt,const DeepCollectionEquality().hash(_files));

@override
String toString() {
  return 'MemberApplicationDetailDto(applicationId: $applicationId, memberId: $memberId, revision: $revision, snapshot: $snapshot, legacyReceipt: $legacyReceipt, files: $files)';
}


}

/// @nodoc
abstract mixin class _$MemberApplicationDetailDtoCopyWith<$Res> implements $MemberApplicationDetailDtoCopyWith<$Res> {
  factory _$MemberApplicationDetailDtoCopyWith(_MemberApplicationDetailDto value, $Res Function(_MemberApplicationDetailDto) _then) = __$MemberApplicationDetailDtoCopyWithImpl;
@override @useResult
$Res call({
 String applicationId, String memberId, int revision, MemberSnapshotDto? snapshot, bool legacyReceipt, List<MemberFileDto> files
});


@override $MemberSnapshotDtoCopyWith<$Res>? get snapshot;

}
/// @nodoc
class __$MemberApplicationDetailDtoCopyWithImpl<$Res>
    implements _$MemberApplicationDetailDtoCopyWith<$Res> {
  __$MemberApplicationDetailDtoCopyWithImpl(this._self, this._then);

  final _MemberApplicationDetailDto _self;
  final $Res Function(_MemberApplicationDetailDto) _then;

/// Create a copy of MemberApplicationDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? applicationId = null,Object? memberId = null,Object? revision = null,Object? snapshot = freezed,Object? legacyReceipt = null,Object? files = null,}) {
  return _then(_MemberApplicationDetailDto(
applicationId: null == applicationId ? _self.applicationId : applicationId // ignore: cast_nullable_to_non_nullable
as String,memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,snapshot: freezed == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as MemberSnapshotDto?,legacyReceipt: null == legacyReceipt ? _self.legacyReceipt : legacyReceipt // ignore: cast_nullable_to_non_nullable
as bool,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<MemberFileDto>,
  ));
}

/// Create a copy of MemberApplicationDetailDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberSnapshotDtoCopyWith<$Res>? get snapshot {
    if (_self.snapshot == null) {
    return null;
  }

  return $MemberSnapshotDtoCopyWith<$Res>(_self.snapshot!, (value) {
    return _then(_self.copyWith(snapshot: value));
  });
}
}


/// @nodoc
mixin _$MemberReviewEventDto {

 String get eventId; String get module; String get decision; String get reason; String get actorName; String get completedAt;
/// Create a copy of MemberReviewEventDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberReviewEventDtoCopyWith<MemberReviewEventDto> get copyWith => _$MemberReviewEventDtoCopyWithImpl<MemberReviewEventDto>(this as MemberReviewEventDto, _$identity);

  /// Serializes this MemberReviewEventDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberReviewEventDto&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.module, module) || other.module == module)&&(identical(other.decision, decision) || other.decision == decision)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.actorName, actorName) || other.actorName == actorName)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,eventId,module,decision,reason,actorName,completedAt);

@override
String toString() {
  return 'MemberReviewEventDto(eventId: $eventId, module: $module, decision: $decision, reason: $reason, actorName: $actorName, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class $MemberReviewEventDtoCopyWith<$Res>  {
  factory $MemberReviewEventDtoCopyWith(MemberReviewEventDto value, $Res Function(MemberReviewEventDto) _then) = _$MemberReviewEventDtoCopyWithImpl;
@useResult
$Res call({
 String eventId, String module, String decision, String reason, String actorName, String completedAt
});




}
/// @nodoc
class _$MemberReviewEventDtoCopyWithImpl<$Res>
    implements $MemberReviewEventDtoCopyWith<$Res> {
  _$MemberReviewEventDtoCopyWithImpl(this._self, this._then);

  final MemberReviewEventDto _self;
  final $Res Function(MemberReviewEventDto) _then;

/// Create a copy of MemberReviewEventDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? module = null,Object? decision = null,Object? reason = null,Object? actorName = null,Object? completedAt = null,}) {
  return _then(_self.copyWith(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,module: null == module ? _self.module : module // ignore: cast_nullable_to_non_nullable
as String,decision: null == decision ? _self.decision : decision // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,actorName: null == actorName ? _self.actorName : actorName // ignore: cast_nullable_to_non_nullable
as String,completedAt: null == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberReviewEventDto].
extension MemberReviewEventDtoPatterns on MemberReviewEventDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberReviewEventDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberReviewEventDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberReviewEventDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberReviewEventDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberReviewEventDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberReviewEventDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eventId,  String module,  String decision,  String reason,  String actorName,  String completedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberReviewEventDto() when $default != null:
return $default(_that.eventId,_that.module,_that.decision,_that.reason,_that.actorName,_that.completedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eventId,  String module,  String decision,  String reason,  String actorName,  String completedAt)  $default,) {final _that = this;
switch (_that) {
case _MemberReviewEventDto():
return $default(_that.eventId,_that.module,_that.decision,_that.reason,_that.actorName,_that.completedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eventId,  String module,  String decision,  String reason,  String actorName,  String completedAt)?  $default,) {final _that = this;
switch (_that) {
case _MemberReviewEventDto() when $default != null:
return $default(_that.eventId,_that.module,_that.decision,_that.reason,_that.actorName,_that.completedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberReviewEventDto extends MemberReviewEventDto {
  const _MemberReviewEventDto({required this.eventId, required this.module, required this.decision, this.reason = "", required this.actorName, required this.completedAt}): super._();
  factory _MemberReviewEventDto.fromJson(Map<String, dynamic> json) => _$MemberReviewEventDtoFromJson(json);

@override final  String eventId;
@override final  String module;
@override final  String decision;
@override@JsonKey() final  String reason;
@override final  String actorName;
@override final  String completedAt;

/// Create a copy of MemberReviewEventDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberReviewEventDtoCopyWith<_MemberReviewEventDto> get copyWith => __$MemberReviewEventDtoCopyWithImpl<_MemberReviewEventDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberReviewEventDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberReviewEventDto&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.module, module) || other.module == module)&&(identical(other.decision, decision) || other.decision == decision)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.actorName, actorName) || other.actorName == actorName)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,eventId,module,decision,reason,actorName,completedAt);

@override
String toString() {
  return 'MemberReviewEventDto(eventId: $eventId, module: $module, decision: $decision, reason: $reason, actorName: $actorName, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class _$MemberReviewEventDtoCopyWith<$Res> implements $MemberReviewEventDtoCopyWith<$Res> {
  factory _$MemberReviewEventDtoCopyWith(_MemberReviewEventDto value, $Res Function(_MemberReviewEventDto) _then) = __$MemberReviewEventDtoCopyWithImpl;
@override @useResult
$Res call({
 String eventId, String module, String decision, String reason, String actorName, String completedAt
});




}
/// @nodoc
class __$MemberReviewEventDtoCopyWithImpl<$Res>
    implements _$MemberReviewEventDtoCopyWith<$Res> {
  __$MemberReviewEventDtoCopyWithImpl(this._self, this._then);

  final _MemberReviewEventDto _self;
  final $Res Function(_MemberReviewEventDto) _then;

/// Create a copy of MemberReviewEventDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? module = null,Object? decision = null,Object? reason = null,Object? actorName = null,Object? completedAt = null,}) {
  return _then(_MemberReviewEventDto(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,module: null == module ? _self.module : module // ignore: cast_nullable_to_non_nullable
as String,decision: null == decision ? _self.decision : decision // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,actorName: null == actorName ? _self.actorName : actorName // ignore: cast_nullable_to_non_nullable
as String,completedAt: null == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MemberOriginDto {

 String get applicationId; int get revision;
/// Create a copy of MemberOriginDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberOriginDtoCopyWith<MemberOriginDto> get copyWith => _$MemberOriginDtoCopyWithImpl<MemberOriginDto>(this as MemberOriginDto, _$identity);

  /// Serializes this MemberOriginDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberOriginDto&&(identical(other.applicationId, applicationId) || other.applicationId == applicationId)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,applicationId,revision);

@override
String toString() {
  return 'MemberOriginDto(applicationId: $applicationId, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $MemberOriginDtoCopyWith<$Res>  {
  factory $MemberOriginDtoCopyWith(MemberOriginDto value, $Res Function(MemberOriginDto) _then) = _$MemberOriginDtoCopyWithImpl;
@useResult
$Res call({
 String applicationId, int revision
});




}
/// @nodoc
class _$MemberOriginDtoCopyWithImpl<$Res>
    implements $MemberOriginDtoCopyWith<$Res> {
  _$MemberOriginDtoCopyWithImpl(this._self, this._then);

  final MemberOriginDto _self;
  final $Res Function(MemberOriginDto) _then;

/// Create a copy of MemberOriginDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? applicationId = null,Object? revision = null,}) {
  return _then(_self.copyWith(
applicationId: null == applicationId ? _self.applicationId : applicationId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberOriginDto].
extension MemberOriginDtoPatterns on MemberOriginDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberOriginDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberOriginDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberOriginDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberOriginDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberOriginDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberOriginDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String applicationId,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberOriginDto() when $default != null:
return $default(_that.applicationId,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String applicationId,  int revision)  $default,) {final _that = this;
switch (_that) {
case _MemberOriginDto():
return $default(_that.applicationId,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String applicationId,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _MemberOriginDto() when $default != null:
return $default(_that.applicationId,_that.revision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberOriginDto implements MemberOriginDto {
  const _MemberOriginDto({required this.applicationId, required this.revision});
  factory _MemberOriginDto.fromJson(Map<String, dynamic> json) => _$MemberOriginDtoFromJson(json);

@override final  String applicationId;
@override final  int revision;

/// Create a copy of MemberOriginDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberOriginDtoCopyWith<_MemberOriginDto> get copyWith => __$MemberOriginDtoCopyWithImpl<_MemberOriginDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberOriginDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberOriginDto&&(identical(other.applicationId, applicationId) || other.applicationId == applicationId)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,applicationId,revision);

@override
String toString() {
  return 'MemberOriginDto(applicationId: $applicationId, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$MemberOriginDtoCopyWith<$Res> implements $MemberOriginDtoCopyWith<$Res> {
  factory _$MemberOriginDtoCopyWith(_MemberOriginDto value, $Res Function(_MemberOriginDto) _then) = __$MemberOriginDtoCopyWithImpl;
@override @useResult
$Res call({
 String applicationId, int revision
});




}
/// @nodoc
class __$MemberOriginDtoCopyWithImpl<$Res>
    implements _$MemberOriginDtoCopyWith<$Res> {
  __$MemberOriginDtoCopyWithImpl(this._self, this._then);

  final _MemberOriginDto _self;
  final $Res Function(_MemberOriginDto) _then;

/// Create a copy of MemberOriginDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? applicationId = null,Object? revision = null,}) {
  return _then(_MemberOriginDto(
applicationId: null == applicationId ? _self.applicationId : applicationId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MemberModuleReviewDto {

 int get status;
/// Create a copy of MemberModuleReviewDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberModuleReviewDtoCopyWith<MemberModuleReviewDto> get copyWith => _$MemberModuleReviewDtoCopyWithImpl<MemberModuleReviewDto>(this as MemberModuleReviewDto, _$identity);

  /// Serializes this MemberModuleReviewDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberModuleReviewDto&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status);

@override
String toString() {
  return 'MemberModuleReviewDto(status: $status)';
}


}

/// @nodoc
abstract mixin class $MemberModuleReviewDtoCopyWith<$Res>  {
  factory $MemberModuleReviewDtoCopyWith(MemberModuleReviewDto value, $Res Function(MemberModuleReviewDto) _then) = _$MemberModuleReviewDtoCopyWithImpl;
@useResult
$Res call({
 int status
});




}
/// @nodoc
class _$MemberModuleReviewDtoCopyWithImpl<$Res>
    implements $MemberModuleReviewDtoCopyWith<$Res> {
  _$MemberModuleReviewDtoCopyWithImpl(this._self, this._then);

  final MemberModuleReviewDto _self;
  final $Res Function(MemberModuleReviewDto) _then;

/// Create a copy of MemberModuleReviewDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberModuleReviewDto].
extension MemberModuleReviewDtoPatterns on MemberModuleReviewDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberModuleReviewDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberModuleReviewDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberModuleReviewDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberModuleReviewDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberModuleReviewDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberModuleReviewDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberModuleReviewDto() when $default != null:
return $default(_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int status)  $default,) {final _that = this;
switch (_that) {
case _MemberModuleReviewDto():
return $default(_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int status)?  $default,) {final _that = this;
switch (_that) {
case _MemberModuleReviewDto() when $default != null:
return $default(_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberModuleReviewDto implements MemberModuleReviewDto {
  const _MemberModuleReviewDto({this.status = 0});
  factory _MemberModuleReviewDto.fromJson(Map<String, dynamic> json) => _$MemberModuleReviewDtoFromJson(json);

@override@JsonKey() final  int status;

/// Create a copy of MemberModuleReviewDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberModuleReviewDtoCopyWith<_MemberModuleReviewDto> get copyWith => __$MemberModuleReviewDtoCopyWithImpl<_MemberModuleReviewDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberModuleReviewDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberModuleReviewDto&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status);

@override
String toString() {
  return 'MemberModuleReviewDto(status: $status)';
}


}

/// @nodoc
abstract mixin class _$MemberModuleReviewDtoCopyWith<$Res> implements $MemberModuleReviewDtoCopyWith<$Res> {
  factory _$MemberModuleReviewDtoCopyWith(_MemberModuleReviewDto value, $Res Function(_MemberModuleReviewDto) _then) = __$MemberModuleReviewDtoCopyWithImpl;
@override @useResult
$Res call({
 int status
});




}
/// @nodoc
class __$MemberModuleReviewDtoCopyWithImpl<$Res>
    implements _$MemberModuleReviewDtoCopyWith<$Res> {
  __$MemberModuleReviewDtoCopyWithImpl(this._self, this._then);

  final _MemberModuleReviewDto _self;
  final $Res Function(_MemberModuleReviewDto) _then;

/// Create a copy of MemberModuleReviewDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,}) {
  return _then(_MemberModuleReviewDto(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MemberFacilityDto {

 String? get establishedEndDate; bool get legacyReviewRequired; Map<String, MemberModuleReviewDto> get moduleReviews;
/// Create a copy of MemberFacilityDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberFacilityDtoCopyWith<MemberFacilityDto> get copyWith => _$MemberFacilityDtoCopyWithImpl<MemberFacilityDto>(this as MemberFacilityDto, _$identity);

  /// Serializes this MemberFacilityDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberFacilityDto&&(identical(other.establishedEndDate, establishedEndDate) || other.establishedEndDate == establishedEndDate)&&(identical(other.legacyReviewRequired, legacyReviewRequired) || other.legacyReviewRequired == legacyReviewRequired)&&const DeepCollectionEquality().equals(other.moduleReviews, moduleReviews));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,establishedEndDate,legacyReviewRequired,const DeepCollectionEquality().hash(moduleReviews));

@override
String toString() {
  return 'MemberFacilityDto(establishedEndDate: $establishedEndDate, legacyReviewRequired: $legacyReviewRequired, moduleReviews: $moduleReviews)';
}


}

/// @nodoc
abstract mixin class $MemberFacilityDtoCopyWith<$Res>  {
  factory $MemberFacilityDtoCopyWith(MemberFacilityDto value, $Res Function(MemberFacilityDto) _then) = _$MemberFacilityDtoCopyWithImpl;
@useResult
$Res call({
 String? establishedEndDate, bool legacyReviewRequired, Map<String, MemberModuleReviewDto> moduleReviews
});




}
/// @nodoc
class _$MemberFacilityDtoCopyWithImpl<$Res>
    implements $MemberFacilityDtoCopyWith<$Res> {
  _$MemberFacilityDtoCopyWithImpl(this._self, this._then);

  final MemberFacilityDto _self;
  final $Res Function(MemberFacilityDto) _then;

/// Create a copy of MemberFacilityDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? establishedEndDate = freezed,Object? legacyReviewRequired = null,Object? moduleReviews = null,}) {
  return _then(_self.copyWith(
establishedEndDate: freezed == establishedEndDate ? _self.establishedEndDate : establishedEndDate // ignore: cast_nullable_to_non_nullable
as String?,legacyReviewRequired: null == legacyReviewRequired ? _self.legacyReviewRequired : legacyReviewRequired // ignore: cast_nullable_to_non_nullable
as bool,moduleReviews: null == moduleReviews ? _self.moduleReviews : moduleReviews // ignore: cast_nullable_to_non_nullable
as Map<String, MemberModuleReviewDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberFacilityDto].
extension MemberFacilityDtoPatterns on MemberFacilityDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberFacilityDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberFacilityDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberFacilityDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberFacilityDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberFacilityDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberFacilityDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? establishedEndDate,  bool legacyReviewRequired,  Map<String, MemberModuleReviewDto> moduleReviews)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberFacilityDto() when $default != null:
return $default(_that.establishedEndDate,_that.legacyReviewRequired,_that.moduleReviews);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? establishedEndDate,  bool legacyReviewRequired,  Map<String, MemberModuleReviewDto> moduleReviews)  $default,) {final _that = this;
switch (_that) {
case _MemberFacilityDto():
return $default(_that.establishedEndDate,_that.legacyReviewRequired,_that.moduleReviews);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? establishedEndDate,  bool legacyReviewRequired,  Map<String, MemberModuleReviewDto> moduleReviews)?  $default,) {final _that = this;
switch (_that) {
case _MemberFacilityDto() when $default != null:
return $default(_that.establishedEndDate,_that.legacyReviewRequired,_that.moduleReviews);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberFacilityDto implements MemberFacilityDto {
  const _MemberFacilityDto({this.establishedEndDate, this.legacyReviewRequired = false, final  Map<String, MemberModuleReviewDto> moduleReviews = const <String, MemberModuleReviewDto>{}}): _moduleReviews = moduleReviews;
  factory _MemberFacilityDto.fromJson(Map<String, dynamic> json) => _$MemberFacilityDtoFromJson(json);

@override final  String? establishedEndDate;
@override@JsonKey() final  bool legacyReviewRequired;
 final  Map<String, MemberModuleReviewDto> _moduleReviews;
@override@JsonKey() Map<String, MemberModuleReviewDto> get moduleReviews {
  if (_moduleReviews is EqualUnmodifiableMapView) return _moduleReviews;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_moduleReviews);
}


/// Create a copy of MemberFacilityDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberFacilityDtoCopyWith<_MemberFacilityDto> get copyWith => __$MemberFacilityDtoCopyWithImpl<_MemberFacilityDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberFacilityDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberFacilityDto&&(identical(other.establishedEndDate, establishedEndDate) || other.establishedEndDate == establishedEndDate)&&(identical(other.legacyReviewRequired, legacyReviewRequired) || other.legacyReviewRequired == legacyReviewRequired)&&const DeepCollectionEquality().equals(other._moduleReviews, _moduleReviews));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,establishedEndDate,legacyReviewRequired,const DeepCollectionEquality().hash(_moduleReviews));

@override
String toString() {
  return 'MemberFacilityDto(establishedEndDate: $establishedEndDate, legacyReviewRequired: $legacyReviewRequired, moduleReviews: $moduleReviews)';
}


}

/// @nodoc
abstract mixin class _$MemberFacilityDtoCopyWith<$Res> implements $MemberFacilityDtoCopyWith<$Res> {
  factory _$MemberFacilityDtoCopyWith(_MemberFacilityDto value, $Res Function(_MemberFacilityDto) _then) = __$MemberFacilityDtoCopyWithImpl;
@override @useResult
$Res call({
 String? establishedEndDate, bool legacyReviewRequired, Map<String, MemberModuleReviewDto> moduleReviews
});




}
/// @nodoc
class __$MemberFacilityDtoCopyWithImpl<$Res>
    implements _$MemberFacilityDtoCopyWith<$Res> {
  __$MemberFacilityDtoCopyWithImpl(this._self, this._then);

  final _MemberFacilityDto _self;
  final $Res Function(_MemberFacilityDto) _then;

/// Create a copy of MemberFacilityDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? establishedEndDate = freezed,Object? legacyReviewRequired = null,Object? moduleReviews = null,}) {
  return _then(_MemberFacilityDto(
establishedEndDate: freezed == establishedEndDate ? _self.establishedEndDate : establishedEndDate // ignore: cast_nullable_to_non_nullable
as String?,legacyReviewRequired: null == legacyReviewRequired ? _self.legacyReviewRequired : legacyReviewRequired // ignore: cast_nullable_to_non_nullable
as bool,moduleReviews: null == moduleReviews ? _self._moduleReviews : moduleReviews // ignore: cast_nullable_to_non_nullable
as Map<String, MemberModuleReviewDto>,
  ));
}


}


/// @nodoc
mixin _$MemberInsuranceDto {

 String? get establishedEndDate;
/// Create a copy of MemberInsuranceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberInsuranceDtoCopyWith<MemberInsuranceDto> get copyWith => _$MemberInsuranceDtoCopyWithImpl<MemberInsuranceDto>(this as MemberInsuranceDto, _$identity);

  /// Serializes this MemberInsuranceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberInsuranceDto&&(identical(other.establishedEndDate, establishedEndDate) || other.establishedEndDate == establishedEndDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,establishedEndDate);

@override
String toString() {
  return 'MemberInsuranceDto(establishedEndDate: $establishedEndDate)';
}


}

/// @nodoc
abstract mixin class $MemberInsuranceDtoCopyWith<$Res>  {
  factory $MemberInsuranceDtoCopyWith(MemberInsuranceDto value, $Res Function(MemberInsuranceDto) _then) = _$MemberInsuranceDtoCopyWithImpl;
@useResult
$Res call({
 String? establishedEndDate
});




}
/// @nodoc
class _$MemberInsuranceDtoCopyWithImpl<$Res>
    implements $MemberInsuranceDtoCopyWith<$Res> {
  _$MemberInsuranceDtoCopyWithImpl(this._self, this._then);

  final MemberInsuranceDto _self;
  final $Res Function(MemberInsuranceDto) _then;

/// Create a copy of MemberInsuranceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? establishedEndDate = freezed,}) {
  return _then(_self.copyWith(
establishedEndDate: freezed == establishedEndDate ? _self.establishedEndDate : establishedEndDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberInsuranceDto].
extension MemberInsuranceDtoPatterns on MemberInsuranceDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberInsuranceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberInsuranceDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberInsuranceDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberInsuranceDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberInsuranceDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberInsuranceDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? establishedEndDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberInsuranceDto() when $default != null:
return $default(_that.establishedEndDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? establishedEndDate)  $default,) {final _that = this;
switch (_that) {
case _MemberInsuranceDto():
return $default(_that.establishedEndDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? establishedEndDate)?  $default,) {final _that = this;
switch (_that) {
case _MemberInsuranceDto() when $default != null:
return $default(_that.establishedEndDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberInsuranceDto implements MemberInsuranceDto {
  const _MemberInsuranceDto({this.establishedEndDate});
  factory _MemberInsuranceDto.fromJson(Map<String, dynamic> json) => _$MemberInsuranceDtoFromJson(json);

@override final  String? establishedEndDate;

/// Create a copy of MemberInsuranceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberInsuranceDtoCopyWith<_MemberInsuranceDto> get copyWith => __$MemberInsuranceDtoCopyWithImpl<_MemberInsuranceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberInsuranceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberInsuranceDto&&(identical(other.establishedEndDate, establishedEndDate) || other.establishedEndDate == establishedEndDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,establishedEndDate);

@override
String toString() {
  return 'MemberInsuranceDto(establishedEndDate: $establishedEndDate)';
}


}

/// @nodoc
abstract mixin class _$MemberInsuranceDtoCopyWith<$Res> implements $MemberInsuranceDtoCopyWith<$Res> {
  factory _$MemberInsuranceDtoCopyWith(_MemberInsuranceDto value, $Res Function(_MemberInsuranceDto) _then) = __$MemberInsuranceDtoCopyWithImpl;
@override @useResult
$Res call({
 String? establishedEndDate
});




}
/// @nodoc
class __$MemberInsuranceDtoCopyWithImpl<$Res>
    implements _$MemberInsuranceDtoCopyWith<$Res> {
  __$MemberInsuranceDtoCopyWithImpl(this._self, this._then);

  final _MemberInsuranceDto _self;
  final $Res Function(_MemberInsuranceDto) _then;

/// Create a copy of MemberInsuranceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? establishedEndDate = freezed,}) {
  return _then(_MemberInsuranceDto(
establishedEndDate: freezed == establishedEndDate ? _self.establishedEndDate : establishedEndDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MemberSettlementDto {

 String get memberId; String get registrationType; int get applicationRevision; int get operationsRevision; bool get documentsApproved; bool get facilityPending; bool get insurancePending; bool get coursePending; bool get giftPending; GiftSettlementDto? get giftCard; MemberOriginDto? get facilityOrigin; MemberOriginDto? get insuranceOrigin; MemberOriginDto? get courseOrigin; MemberFacilityDto get facility; MemberInsuranceDto get insurance;
/// Create a copy of MemberSettlementDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberSettlementDtoCopyWith<MemberSettlementDto> get copyWith => _$MemberSettlementDtoCopyWithImpl<MemberSettlementDto>(this as MemberSettlementDto, _$identity);

  /// Serializes this MemberSettlementDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberSettlementDto&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.registrationType, registrationType) || other.registrationType == registrationType)&&(identical(other.applicationRevision, applicationRevision) || other.applicationRevision == applicationRevision)&&(identical(other.operationsRevision, operationsRevision) || other.operationsRevision == operationsRevision)&&(identical(other.documentsApproved, documentsApproved) || other.documentsApproved == documentsApproved)&&(identical(other.facilityPending, facilityPending) || other.facilityPending == facilityPending)&&(identical(other.insurancePending, insurancePending) || other.insurancePending == insurancePending)&&(identical(other.coursePending, coursePending) || other.coursePending == coursePending)&&(identical(other.giftPending, giftPending) || other.giftPending == giftPending)&&(identical(other.giftCard, giftCard) || other.giftCard == giftCard)&&(identical(other.facilityOrigin, facilityOrigin) || other.facilityOrigin == facilityOrigin)&&(identical(other.insuranceOrigin, insuranceOrigin) || other.insuranceOrigin == insuranceOrigin)&&(identical(other.courseOrigin, courseOrigin) || other.courseOrigin == courseOrigin)&&(identical(other.facility, facility) || other.facility == facility)&&(identical(other.insurance, insurance) || other.insurance == insurance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,memberId,registrationType,applicationRevision,operationsRevision,documentsApproved,facilityPending,insurancePending,coursePending,giftPending,giftCard,facilityOrigin,insuranceOrigin,courseOrigin,facility,insurance);

@override
String toString() {
  return 'MemberSettlementDto(memberId: $memberId, registrationType: $registrationType, applicationRevision: $applicationRevision, operationsRevision: $operationsRevision, documentsApproved: $documentsApproved, facilityPending: $facilityPending, insurancePending: $insurancePending, coursePending: $coursePending, giftPending: $giftPending, giftCard: $giftCard, facilityOrigin: $facilityOrigin, insuranceOrigin: $insuranceOrigin, courseOrigin: $courseOrigin, facility: $facility, insurance: $insurance)';
}


}

/// @nodoc
abstract mixin class $MemberSettlementDtoCopyWith<$Res>  {
  factory $MemberSettlementDtoCopyWith(MemberSettlementDto value, $Res Function(MemberSettlementDto) _then) = _$MemberSettlementDtoCopyWithImpl;
@useResult
$Res call({
 String memberId, String registrationType, int applicationRevision, int operationsRevision, bool documentsApproved, bool facilityPending, bool insurancePending, bool coursePending, bool giftPending, GiftSettlementDto? giftCard, MemberOriginDto? facilityOrigin, MemberOriginDto? insuranceOrigin, MemberOriginDto? courseOrigin, MemberFacilityDto facility, MemberInsuranceDto insurance
});


$GiftSettlementDtoCopyWith<$Res>? get giftCard;$MemberOriginDtoCopyWith<$Res>? get facilityOrigin;$MemberOriginDtoCopyWith<$Res>? get insuranceOrigin;$MemberOriginDtoCopyWith<$Res>? get courseOrigin;$MemberFacilityDtoCopyWith<$Res> get facility;$MemberInsuranceDtoCopyWith<$Res> get insurance;

}
/// @nodoc
class _$MemberSettlementDtoCopyWithImpl<$Res>
    implements $MemberSettlementDtoCopyWith<$Res> {
  _$MemberSettlementDtoCopyWithImpl(this._self, this._then);

  final MemberSettlementDto _self;
  final $Res Function(MemberSettlementDto) _then;

/// Create a copy of MemberSettlementDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? memberId = null,Object? registrationType = null,Object? applicationRevision = null,Object? operationsRevision = null,Object? documentsApproved = null,Object? facilityPending = null,Object? insurancePending = null,Object? coursePending = null,Object? giftPending = null,Object? giftCard = freezed,Object? facilityOrigin = freezed,Object? insuranceOrigin = freezed,Object? courseOrigin = freezed,Object? facility = null,Object? insurance = null,}) {
  return _then(_self.copyWith(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,registrationType: null == registrationType ? _self.registrationType : registrationType // ignore: cast_nullable_to_non_nullable
as String,applicationRevision: null == applicationRevision ? _self.applicationRevision : applicationRevision // ignore: cast_nullable_to_non_nullable
as int,operationsRevision: null == operationsRevision ? _self.operationsRevision : operationsRevision // ignore: cast_nullable_to_non_nullable
as int,documentsApproved: null == documentsApproved ? _self.documentsApproved : documentsApproved // ignore: cast_nullable_to_non_nullable
as bool,facilityPending: null == facilityPending ? _self.facilityPending : facilityPending // ignore: cast_nullable_to_non_nullable
as bool,insurancePending: null == insurancePending ? _self.insurancePending : insurancePending // ignore: cast_nullable_to_non_nullable
as bool,coursePending: null == coursePending ? _self.coursePending : coursePending // ignore: cast_nullable_to_non_nullable
as bool,giftPending: null == giftPending ? _self.giftPending : giftPending // ignore: cast_nullable_to_non_nullable
as bool,giftCard: freezed == giftCard ? _self.giftCard : giftCard // ignore: cast_nullable_to_non_nullable
as GiftSettlementDto?,facilityOrigin: freezed == facilityOrigin ? _self.facilityOrigin : facilityOrigin // ignore: cast_nullable_to_non_nullable
as MemberOriginDto?,insuranceOrigin: freezed == insuranceOrigin ? _self.insuranceOrigin : insuranceOrigin // ignore: cast_nullable_to_non_nullable
as MemberOriginDto?,courseOrigin: freezed == courseOrigin ? _self.courseOrigin : courseOrigin // ignore: cast_nullable_to_non_nullable
as MemberOriginDto?,facility: null == facility ? _self.facility : facility // ignore: cast_nullable_to_non_nullable
as MemberFacilityDto,insurance: null == insurance ? _self.insurance : insurance // ignore: cast_nullable_to_non_nullable
as MemberInsuranceDto,
  ));
}
/// Create a copy of MemberSettlementDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GiftSettlementDtoCopyWith<$Res>? get giftCard {
    if (_self.giftCard == null) {
    return null;
  }

  return $GiftSettlementDtoCopyWith<$Res>(_self.giftCard!, (value) {
    return _then(_self.copyWith(giftCard: value));
  });
}/// Create a copy of MemberSettlementDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberOriginDtoCopyWith<$Res>? get facilityOrigin {
    if (_self.facilityOrigin == null) {
    return null;
  }

  return $MemberOriginDtoCopyWith<$Res>(_self.facilityOrigin!, (value) {
    return _then(_self.copyWith(facilityOrigin: value));
  });
}/// Create a copy of MemberSettlementDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberOriginDtoCopyWith<$Res>? get insuranceOrigin {
    if (_self.insuranceOrigin == null) {
    return null;
  }

  return $MemberOriginDtoCopyWith<$Res>(_self.insuranceOrigin!, (value) {
    return _then(_self.copyWith(insuranceOrigin: value));
  });
}/// Create a copy of MemberSettlementDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberOriginDtoCopyWith<$Res>? get courseOrigin {
    if (_self.courseOrigin == null) {
    return null;
  }

  return $MemberOriginDtoCopyWith<$Res>(_self.courseOrigin!, (value) {
    return _then(_self.copyWith(courseOrigin: value));
  });
}/// Create a copy of MemberSettlementDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberFacilityDtoCopyWith<$Res> get facility {
  
  return $MemberFacilityDtoCopyWith<$Res>(_self.facility, (value) {
    return _then(_self.copyWith(facility: value));
  });
}/// Create a copy of MemberSettlementDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberInsuranceDtoCopyWith<$Res> get insurance {
  
  return $MemberInsuranceDtoCopyWith<$Res>(_self.insurance, (value) {
    return _then(_self.copyWith(insurance: value));
  });
}
}


/// Adds pattern-matching-related methods to [MemberSettlementDto].
extension MemberSettlementDtoPatterns on MemberSettlementDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberSettlementDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberSettlementDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberSettlementDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberSettlementDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberSettlementDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberSettlementDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String memberId,  String registrationType,  int applicationRevision,  int operationsRevision,  bool documentsApproved,  bool facilityPending,  bool insurancePending,  bool coursePending,  bool giftPending,  GiftSettlementDto? giftCard,  MemberOriginDto? facilityOrigin,  MemberOriginDto? insuranceOrigin,  MemberOriginDto? courseOrigin,  MemberFacilityDto facility,  MemberInsuranceDto insurance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberSettlementDto() when $default != null:
return $default(_that.memberId,_that.registrationType,_that.applicationRevision,_that.operationsRevision,_that.documentsApproved,_that.facilityPending,_that.insurancePending,_that.coursePending,_that.giftPending,_that.giftCard,_that.facilityOrigin,_that.insuranceOrigin,_that.courseOrigin,_that.facility,_that.insurance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String memberId,  String registrationType,  int applicationRevision,  int operationsRevision,  bool documentsApproved,  bool facilityPending,  bool insurancePending,  bool coursePending,  bool giftPending,  GiftSettlementDto? giftCard,  MemberOriginDto? facilityOrigin,  MemberOriginDto? insuranceOrigin,  MemberOriginDto? courseOrigin,  MemberFacilityDto facility,  MemberInsuranceDto insurance)  $default,) {final _that = this;
switch (_that) {
case _MemberSettlementDto():
return $default(_that.memberId,_that.registrationType,_that.applicationRevision,_that.operationsRevision,_that.documentsApproved,_that.facilityPending,_that.insurancePending,_that.coursePending,_that.giftPending,_that.giftCard,_that.facilityOrigin,_that.insuranceOrigin,_that.courseOrigin,_that.facility,_that.insurance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String memberId,  String registrationType,  int applicationRevision,  int operationsRevision,  bool documentsApproved,  bool facilityPending,  bool insurancePending,  bool coursePending,  bool giftPending,  GiftSettlementDto? giftCard,  MemberOriginDto? facilityOrigin,  MemberOriginDto? insuranceOrigin,  MemberOriginDto? courseOrigin,  MemberFacilityDto facility,  MemberInsuranceDto insurance)?  $default,) {final _that = this;
switch (_that) {
case _MemberSettlementDto() when $default != null:
return $default(_that.memberId,_that.registrationType,_that.applicationRevision,_that.operationsRevision,_that.documentsApproved,_that.facilityPending,_that.insurancePending,_that.coursePending,_that.giftPending,_that.giftCard,_that.facilityOrigin,_that.insuranceOrigin,_that.courseOrigin,_that.facility,_that.insurance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberSettlementDto extends MemberSettlementDto {
  const _MemberSettlementDto({required this.memberId, required this.registrationType, required this.applicationRevision, required this.operationsRevision, required this.documentsApproved, required this.facilityPending, required this.insurancePending, required this.coursePending, required this.giftPending, this.giftCard, this.facilityOrigin, this.insuranceOrigin, this.courseOrigin, required this.facility, required this.insurance}): super._();
  factory _MemberSettlementDto.fromJson(Map<String, dynamic> json) => _$MemberSettlementDtoFromJson(json);

@override final  String memberId;
@override final  String registrationType;
@override final  int applicationRevision;
@override final  int operationsRevision;
@override final  bool documentsApproved;
@override final  bool facilityPending;
@override final  bool insurancePending;
@override final  bool coursePending;
@override final  bool giftPending;
@override final  GiftSettlementDto? giftCard;
@override final  MemberOriginDto? facilityOrigin;
@override final  MemberOriginDto? insuranceOrigin;
@override final  MemberOriginDto? courseOrigin;
@override final  MemberFacilityDto facility;
@override final  MemberInsuranceDto insurance;

/// Create a copy of MemberSettlementDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberSettlementDtoCopyWith<_MemberSettlementDto> get copyWith => __$MemberSettlementDtoCopyWithImpl<_MemberSettlementDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberSettlementDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberSettlementDto&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.registrationType, registrationType) || other.registrationType == registrationType)&&(identical(other.applicationRevision, applicationRevision) || other.applicationRevision == applicationRevision)&&(identical(other.operationsRevision, operationsRevision) || other.operationsRevision == operationsRevision)&&(identical(other.documentsApproved, documentsApproved) || other.documentsApproved == documentsApproved)&&(identical(other.facilityPending, facilityPending) || other.facilityPending == facilityPending)&&(identical(other.insurancePending, insurancePending) || other.insurancePending == insurancePending)&&(identical(other.coursePending, coursePending) || other.coursePending == coursePending)&&(identical(other.giftPending, giftPending) || other.giftPending == giftPending)&&(identical(other.giftCard, giftCard) || other.giftCard == giftCard)&&(identical(other.facilityOrigin, facilityOrigin) || other.facilityOrigin == facilityOrigin)&&(identical(other.insuranceOrigin, insuranceOrigin) || other.insuranceOrigin == insuranceOrigin)&&(identical(other.courseOrigin, courseOrigin) || other.courseOrigin == courseOrigin)&&(identical(other.facility, facility) || other.facility == facility)&&(identical(other.insurance, insurance) || other.insurance == insurance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,memberId,registrationType,applicationRevision,operationsRevision,documentsApproved,facilityPending,insurancePending,coursePending,giftPending,giftCard,facilityOrigin,insuranceOrigin,courseOrigin,facility,insurance);

@override
String toString() {
  return 'MemberSettlementDto(memberId: $memberId, registrationType: $registrationType, applicationRevision: $applicationRevision, operationsRevision: $operationsRevision, documentsApproved: $documentsApproved, facilityPending: $facilityPending, insurancePending: $insurancePending, coursePending: $coursePending, giftPending: $giftPending, giftCard: $giftCard, facilityOrigin: $facilityOrigin, insuranceOrigin: $insuranceOrigin, courseOrigin: $courseOrigin, facility: $facility, insurance: $insurance)';
}


}

/// @nodoc
abstract mixin class _$MemberSettlementDtoCopyWith<$Res> implements $MemberSettlementDtoCopyWith<$Res> {
  factory _$MemberSettlementDtoCopyWith(_MemberSettlementDto value, $Res Function(_MemberSettlementDto) _then) = __$MemberSettlementDtoCopyWithImpl;
@override @useResult
$Res call({
 String memberId, String registrationType, int applicationRevision, int operationsRevision, bool documentsApproved, bool facilityPending, bool insurancePending, bool coursePending, bool giftPending, GiftSettlementDto? giftCard, MemberOriginDto? facilityOrigin, MemberOriginDto? insuranceOrigin, MemberOriginDto? courseOrigin, MemberFacilityDto facility, MemberInsuranceDto insurance
});


@override $GiftSettlementDtoCopyWith<$Res>? get giftCard;@override $MemberOriginDtoCopyWith<$Res>? get facilityOrigin;@override $MemberOriginDtoCopyWith<$Res>? get insuranceOrigin;@override $MemberOriginDtoCopyWith<$Res>? get courseOrigin;@override $MemberFacilityDtoCopyWith<$Res> get facility;@override $MemberInsuranceDtoCopyWith<$Res> get insurance;

}
/// @nodoc
class __$MemberSettlementDtoCopyWithImpl<$Res>
    implements _$MemberSettlementDtoCopyWith<$Res> {
  __$MemberSettlementDtoCopyWithImpl(this._self, this._then);

  final _MemberSettlementDto _self;
  final $Res Function(_MemberSettlementDto) _then;

/// Create a copy of MemberSettlementDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? memberId = null,Object? registrationType = null,Object? applicationRevision = null,Object? operationsRevision = null,Object? documentsApproved = null,Object? facilityPending = null,Object? insurancePending = null,Object? coursePending = null,Object? giftPending = null,Object? giftCard = freezed,Object? facilityOrigin = freezed,Object? insuranceOrigin = freezed,Object? courseOrigin = freezed,Object? facility = null,Object? insurance = null,}) {
  return _then(_MemberSettlementDto(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,registrationType: null == registrationType ? _self.registrationType : registrationType // ignore: cast_nullable_to_non_nullable
as String,applicationRevision: null == applicationRevision ? _self.applicationRevision : applicationRevision // ignore: cast_nullable_to_non_nullable
as int,operationsRevision: null == operationsRevision ? _self.operationsRevision : operationsRevision // ignore: cast_nullable_to_non_nullable
as int,documentsApproved: null == documentsApproved ? _self.documentsApproved : documentsApproved // ignore: cast_nullable_to_non_nullable
as bool,facilityPending: null == facilityPending ? _self.facilityPending : facilityPending // ignore: cast_nullable_to_non_nullable
as bool,insurancePending: null == insurancePending ? _self.insurancePending : insurancePending // ignore: cast_nullable_to_non_nullable
as bool,coursePending: null == coursePending ? _self.coursePending : coursePending // ignore: cast_nullable_to_non_nullable
as bool,giftPending: null == giftPending ? _self.giftPending : giftPending // ignore: cast_nullable_to_non_nullable
as bool,giftCard: freezed == giftCard ? _self.giftCard : giftCard // ignore: cast_nullable_to_non_nullable
as GiftSettlementDto?,facilityOrigin: freezed == facilityOrigin ? _self.facilityOrigin : facilityOrigin // ignore: cast_nullable_to_non_nullable
as MemberOriginDto?,insuranceOrigin: freezed == insuranceOrigin ? _self.insuranceOrigin : insuranceOrigin // ignore: cast_nullable_to_non_nullable
as MemberOriginDto?,courseOrigin: freezed == courseOrigin ? _self.courseOrigin : courseOrigin // ignore: cast_nullable_to_non_nullable
as MemberOriginDto?,facility: null == facility ? _self.facility : facility // ignore: cast_nullable_to_non_nullable
as MemberFacilityDto,insurance: null == insurance ? _self.insurance : insurance // ignore: cast_nullable_to_non_nullable
as MemberInsuranceDto,
  ));
}

/// Create a copy of MemberSettlementDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GiftSettlementDtoCopyWith<$Res>? get giftCard {
    if (_self.giftCard == null) {
    return null;
  }

  return $GiftSettlementDtoCopyWith<$Res>(_self.giftCard!, (value) {
    return _then(_self.copyWith(giftCard: value));
  });
}/// Create a copy of MemberSettlementDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberOriginDtoCopyWith<$Res>? get facilityOrigin {
    if (_self.facilityOrigin == null) {
    return null;
  }

  return $MemberOriginDtoCopyWith<$Res>(_self.facilityOrigin!, (value) {
    return _then(_self.copyWith(facilityOrigin: value));
  });
}/// Create a copy of MemberSettlementDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberOriginDtoCopyWith<$Res>? get insuranceOrigin {
    if (_self.insuranceOrigin == null) {
    return null;
  }

  return $MemberOriginDtoCopyWith<$Res>(_self.insuranceOrigin!, (value) {
    return _then(_self.copyWith(insuranceOrigin: value));
  });
}/// Create a copy of MemberSettlementDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberOriginDtoCopyWith<$Res>? get courseOrigin {
    if (_self.courseOrigin == null) {
    return null;
  }

  return $MemberOriginDtoCopyWith<$Res>(_self.courseOrigin!, (value) {
    return _then(_self.copyWith(courseOrigin: value));
  });
}/// Create a copy of MemberSettlementDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberFacilityDtoCopyWith<$Res> get facility {
  
  return $MemberFacilityDtoCopyWith<$Res>(_self.facility, (value) {
    return _then(_self.copyWith(facility: value));
  });
}/// Create a copy of MemberSettlementDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberInsuranceDtoCopyWith<$Res> get insurance {
  
  return $MemberInsuranceDtoCopyWith<$Res>(_self.insurance, (value) {
    return _then(_self.copyWith(insurance: value));
  });
}
}


/// @nodoc
mixin _$MemberPaymentResultDto {

 String? get facilityKind;
/// Create a copy of MemberPaymentResultDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberPaymentResultDtoCopyWith<MemberPaymentResultDto> get copyWith => _$MemberPaymentResultDtoCopyWithImpl<MemberPaymentResultDto>(this as MemberPaymentResultDto, _$identity);

  /// Serializes this MemberPaymentResultDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberPaymentResultDto&&(identical(other.facilityKind, facilityKind) || other.facilityKind == facilityKind));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,facilityKind);

@override
String toString() {
  return 'MemberPaymentResultDto(facilityKind: $facilityKind)';
}


}

/// @nodoc
abstract mixin class $MemberPaymentResultDtoCopyWith<$Res>  {
  factory $MemberPaymentResultDtoCopyWith(MemberPaymentResultDto value, $Res Function(MemberPaymentResultDto) _then) = _$MemberPaymentResultDtoCopyWithImpl;
@useResult
$Res call({
 String? facilityKind
});




}
/// @nodoc
class _$MemberPaymentResultDtoCopyWithImpl<$Res>
    implements $MemberPaymentResultDtoCopyWith<$Res> {
  _$MemberPaymentResultDtoCopyWithImpl(this._self, this._then);

  final MemberPaymentResultDto _self;
  final $Res Function(MemberPaymentResultDto) _then;

/// Create a copy of MemberPaymentResultDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? facilityKind = freezed,}) {
  return _then(_self.copyWith(
facilityKind: freezed == facilityKind ? _self.facilityKind : facilityKind // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberPaymentResultDto].
extension MemberPaymentResultDtoPatterns on MemberPaymentResultDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberPaymentResultDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberPaymentResultDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberPaymentResultDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberPaymentResultDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberPaymentResultDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberPaymentResultDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? facilityKind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberPaymentResultDto() when $default != null:
return $default(_that.facilityKind);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? facilityKind)  $default,) {final _that = this;
switch (_that) {
case _MemberPaymentResultDto():
return $default(_that.facilityKind);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? facilityKind)?  $default,) {final _that = this;
switch (_that) {
case _MemberPaymentResultDto() when $default != null:
return $default(_that.facilityKind);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberPaymentResultDto implements MemberPaymentResultDto {
  const _MemberPaymentResultDto({this.facilityKind});
  factory _MemberPaymentResultDto.fromJson(Map<String, dynamic> json) => _$MemberPaymentResultDtoFromJson(json);

@override final  String? facilityKind;

/// Create a copy of MemberPaymentResultDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberPaymentResultDtoCopyWith<_MemberPaymentResultDto> get copyWith => __$MemberPaymentResultDtoCopyWithImpl<_MemberPaymentResultDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberPaymentResultDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberPaymentResultDto&&(identical(other.facilityKind, facilityKind) || other.facilityKind == facilityKind));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,facilityKind);

@override
String toString() {
  return 'MemberPaymentResultDto(facilityKind: $facilityKind)';
}


}

/// @nodoc
abstract mixin class _$MemberPaymentResultDtoCopyWith<$Res> implements $MemberPaymentResultDtoCopyWith<$Res> {
  factory _$MemberPaymentResultDtoCopyWith(_MemberPaymentResultDto value, $Res Function(_MemberPaymentResultDto) _then) = __$MemberPaymentResultDtoCopyWithImpl;
@override @useResult
$Res call({
 String? facilityKind
});




}
/// @nodoc
class __$MemberPaymentResultDtoCopyWithImpl<$Res>
    implements _$MemberPaymentResultDtoCopyWith<$Res> {
  __$MemberPaymentResultDtoCopyWithImpl(this._self, this._then);

  final _MemberPaymentResultDto _self;
  final $Res Function(_MemberPaymentResultDto) _then;

/// Create a copy of MemberPaymentResultDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? facilityKind = freezed,}) {
  return _then(_MemberPaymentResultDto(
facilityKind: freezed == facilityKind ? _self.facilityKind : facilityKind // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MemberPaymentEventDto {

 String get eventId; String get paidAt; String get actorName; String get note; MemberPaymentResultDto? get result;
/// Create a copy of MemberPaymentEventDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberPaymentEventDtoCopyWith<MemberPaymentEventDto> get copyWith => _$MemberPaymentEventDtoCopyWithImpl<MemberPaymentEventDto>(this as MemberPaymentEventDto, _$identity);

  /// Serializes this MemberPaymentEventDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberPaymentEventDto&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.actorName, actorName) || other.actorName == actorName)&&(identical(other.note, note) || other.note == note)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,eventId,paidAt,actorName,note,result);

@override
String toString() {
  return 'MemberPaymentEventDto(eventId: $eventId, paidAt: $paidAt, actorName: $actorName, note: $note, result: $result)';
}


}

/// @nodoc
abstract mixin class $MemberPaymentEventDtoCopyWith<$Res>  {
  factory $MemberPaymentEventDtoCopyWith(MemberPaymentEventDto value, $Res Function(MemberPaymentEventDto) _then) = _$MemberPaymentEventDtoCopyWithImpl;
@useResult
$Res call({
 String eventId, String paidAt, String actorName, String note, MemberPaymentResultDto? result
});


$MemberPaymentResultDtoCopyWith<$Res>? get result;

}
/// @nodoc
class _$MemberPaymentEventDtoCopyWithImpl<$Res>
    implements $MemberPaymentEventDtoCopyWith<$Res> {
  _$MemberPaymentEventDtoCopyWithImpl(this._self, this._then);

  final MemberPaymentEventDto _self;
  final $Res Function(MemberPaymentEventDto) _then;

/// Create a copy of MemberPaymentEventDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? paidAt = null,Object? actorName = null,Object? note = null,Object? result = freezed,}) {
  return _then(_self.copyWith(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,paidAt: null == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as String,actorName: null == actorName ? _self.actorName : actorName // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as MemberPaymentResultDto?,
  ));
}
/// Create a copy of MemberPaymentEventDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberPaymentResultDtoCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $MemberPaymentResultDtoCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// Adds pattern-matching-related methods to [MemberPaymentEventDto].
extension MemberPaymentEventDtoPatterns on MemberPaymentEventDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberPaymentEventDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberPaymentEventDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberPaymentEventDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberPaymentEventDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberPaymentEventDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberPaymentEventDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eventId,  String paidAt,  String actorName,  String note,  MemberPaymentResultDto? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberPaymentEventDto() when $default != null:
return $default(_that.eventId,_that.paidAt,_that.actorName,_that.note,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eventId,  String paidAt,  String actorName,  String note,  MemberPaymentResultDto? result)  $default,) {final _that = this;
switch (_that) {
case _MemberPaymentEventDto():
return $default(_that.eventId,_that.paidAt,_that.actorName,_that.note,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eventId,  String paidAt,  String actorName,  String note,  MemberPaymentResultDto? result)?  $default,) {final _that = this;
switch (_that) {
case _MemberPaymentEventDto() when $default != null:
return $default(_that.eventId,_that.paidAt,_that.actorName,_that.note,_that.result);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberPaymentEventDto extends MemberPaymentEventDto {
  const _MemberPaymentEventDto({required this.eventId, required this.paidAt, required this.actorName, this.note = "", this.result}): super._();
  factory _MemberPaymentEventDto.fromJson(Map<String, dynamic> json) => _$MemberPaymentEventDtoFromJson(json);

@override final  String eventId;
@override final  String paidAt;
@override final  String actorName;
@override@JsonKey() final  String note;
@override final  MemberPaymentResultDto? result;

/// Create a copy of MemberPaymentEventDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberPaymentEventDtoCopyWith<_MemberPaymentEventDto> get copyWith => __$MemberPaymentEventDtoCopyWithImpl<_MemberPaymentEventDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberPaymentEventDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberPaymentEventDto&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.actorName, actorName) || other.actorName == actorName)&&(identical(other.note, note) || other.note == note)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,eventId,paidAt,actorName,note,result);

@override
String toString() {
  return 'MemberPaymentEventDto(eventId: $eventId, paidAt: $paidAt, actorName: $actorName, note: $note, result: $result)';
}


}

/// @nodoc
abstract mixin class _$MemberPaymentEventDtoCopyWith<$Res> implements $MemberPaymentEventDtoCopyWith<$Res> {
  factory _$MemberPaymentEventDtoCopyWith(_MemberPaymentEventDto value, $Res Function(_MemberPaymentEventDto) _then) = __$MemberPaymentEventDtoCopyWithImpl;
@override @useResult
$Res call({
 String eventId, String paidAt, String actorName, String note, MemberPaymentResultDto? result
});


@override $MemberPaymentResultDtoCopyWith<$Res>? get result;

}
/// @nodoc
class __$MemberPaymentEventDtoCopyWithImpl<$Res>
    implements _$MemberPaymentEventDtoCopyWith<$Res> {
  __$MemberPaymentEventDtoCopyWithImpl(this._self, this._then);

  final _MemberPaymentEventDto _self;
  final $Res Function(_MemberPaymentEventDto) _then;

/// Create a copy of MemberPaymentEventDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? paidAt = null,Object? actorName = null,Object? note = null,Object? result = freezed,}) {
  return _then(_MemberPaymentEventDto(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,paidAt: null == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as String,actorName: null == actorName ? _self.actorName : actorName // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as MemberPaymentResultDto?,
  ));
}

/// Create a copy of MemberPaymentEventDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberPaymentResultDtoCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $MemberPaymentResultDtoCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// @nodoc
mixin _$MemberHealthDto {

 int get applicationRevision; bool get healthy; int get revision; String get confirmedAt;
/// Create a copy of MemberHealthDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberHealthDtoCopyWith<MemberHealthDto> get copyWith => _$MemberHealthDtoCopyWithImpl<MemberHealthDto>(this as MemberHealthDto, _$identity);

  /// Serializes this MemberHealthDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberHealthDto&&(identical(other.applicationRevision, applicationRevision) || other.applicationRevision == applicationRevision)&&(identical(other.healthy, healthy) || other.healthy == healthy)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,applicationRevision,healthy,revision,confirmedAt);

@override
String toString() {
  return 'MemberHealthDto(applicationRevision: $applicationRevision, healthy: $healthy, revision: $revision, confirmedAt: $confirmedAt)';
}


}

/// @nodoc
abstract mixin class $MemberHealthDtoCopyWith<$Res>  {
  factory $MemberHealthDtoCopyWith(MemberHealthDto value, $Res Function(MemberHealthDto) _then) = _$MemberHealthDtoCopyWithImpl;
@useResult
$Res call({
 int applicationRevision, bool healthy, int revision, String confirmedAt
});




}
/// @nodoc
class _$MemberHealthDtoCopyWithImpl<$Res>
    implements $MemberHealthDtoCopyWith<$Res> {
  _$MemberHealthDtoCopyWithImpl(this._self, this._then);

  final MemberHealthDto _self;
  final $Res Function(MemberHealthDto) _then;

/// Create a copy of MemberHealthDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? applicationRevision = null,Object? healthy = null,Object? revision = null,Object? confirmedAt = null,}) {
  return _then(_self.copyWith(
applicationRevision: null == applicationRevision ? _self.applicationRevision : applicationRevision // ignore: cast_nullable_to_non_nullable
as int,healthy: null == healthy ? _self.healthy : healthy // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,confirmedAt: null == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberHealthDto].
extension MemberHealthDtoPatterns on MemberHealthDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberHealthDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberHealthDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberHealthDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberHealthDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberHealthDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberHealthDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int applicationRevision,  bool healthy,  int revision,  String confirmedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberHealthDto() when $default != null:
return $default(_that.applicationRevision,_that.healthy,_that.revision,_that.confirmedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int applicationRevision,  bool healthy,  int revision,  String confirmedAt)  $default,) {final _that = this;
switch (_that) {
case _MemberHealthDto():
return $default(_that.applicationRevision,_that.healthy,_that.revision,_that.confirmedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int applicationRevision,  bool healthy,  int revision,  String confirmedAt)?  $default,) {final _that = this;
switch (_that) {
case _MemberHealthDto() when $default != null:
return $default(_that.applicationRevision,_that.healthy,_that.revision,_that.confirmedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberHealthDto extends MemberHealthDto {
  const _MemberHealthDto({required this.applicationRevision, required this.healthy, required this.revision, required this.confirmedAt}): super._();
  factory _MemberHealthDto.fromJson(Map<String, dynamic> json) => _$MemberHealthDtoFromJson(json);

@override final  int applicationRevision;
@override final  bool healthy;
@override final  int revision;
@override final  String confirmedAt;

/// Create a copy of MemberHealthDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberHealthDtoCopyWith<_MemberHealthDto> get copyWith => __$MemberHealthDtoCopyWithImpl<_MemberHealthDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberHealthDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberHealthDto&&(identical(other.applicationRevision, applicationRevision) || other.applicationRevision == applicationRevision)&&(identical(other.healthy, healthy) || other.healthy == healthy)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,applicationRevision,healthy,revision,confirmedAt);

@override
String toString() {
  return 'MemberHealthDto(applicationRevision: $applicationRevision, healthy: $healthy, revision: $revision, confirmedAt: $confirmedAt)';
}


}

/// @nodoc
abstract mixin class _$MemberHealthDtoCopyWith<$Res> implements $MemberHealthDtoCopyWith<$Res> {
  factory _$MemberHealthDtoCopyWith(_MemberHealthDto value, $Res Function(_MemberHealthDto) _then) = __$MemberHealthDtoCopyWithImpl;
@override @useResult
$Res call({
 int applicationRevision, bool healthy, int revision, String confirmedAt
});




}
/// @nodoc
class __$MemberHealthDtoCopyWithImpl<$Res>
    implements _$MemberHealthDtoCopyWith<$Res> {
  __$MemberHealthDtoCopyWithImpl(this._self, this._then);

  final _MemberHealthDto _self;
  final $Res Function(_MemberHealthDto) _then;

/// Create a copy of MemberHealthDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? applicationRevision = null,Object? healthy = null,Object? revision = null,Object? confirmedAt = null,}) {
  return _then(_MemberHealthDto(
applicationRevision: null == applicationRevision ? _self.applicationRevision : applicationRevision // ignore: cast_nullable_to_non_nullable
as int,healthy: null == healthy ? _self.healthy : healthy // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,confirmedAt: null == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MemberEligibilityDto {

 String get memberId; String get loginNo; String get name; String? get nickname; String get registrationType; String get businessDate; int get applicationRevision; int get operationsRevision; bool get eligibleForPool; List<String> get issues; MemberHealthDto? get health;
/// Create a copy of MemberEligibilityDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberEligibilityDtoCopyWith<MemberEligibilityDto> get copyWith => _$MemberEligibilityDtoCopyWithImpl<MemberEligibilityDto>(this as MemberEligibilityDto, _$identity);

  /// Serializes this MemberEligibilityDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberEligibilityDto&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.loginNo, loginNo) || other.loginNo == loginNo)&&(identical(other.name, name) || other.name == name)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.registrationType, registrationType) || other.registrationType == registrationType)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.applicationRevision, applicationRevision) || other.applicationRevision == applicationRevision)&&(identical(other.operationsRevision, operationsRevision) || other.operationsRevision == operationsRevision)&&(identical(other.eligibleForPool, eligibleForPool) || other.eligibleForPool == eligibleForPool)&&const DeepCollectionEquality().equals(other.issues, issues)&&(identical(other.health, health) || other.health == health));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,memberId,loginNo,name,nickname,registrationType,businessDate,applicationRevision,operationsRevision,eligibleForPool,const DeepCollectionEquality().hash(issues),health);

@override
String toString() {
  return 'MemberEligibilityDto(memberId: $memberId, loginNo: $loginNo, name: $name, nickname: $nickname, registrationType: $registrationType, businessDate: $businessDate, applicationRevision: $applicationRevision, operationsRevision: $operationsRevision, eligibleForPool: $eligibleForPool, issues: $issues, health: $health)';
}


}

/// @nodoc
abstract mixin class $MemberEligibilityDtoCopyWith<$Res>  {
  factory $MemberEligibilityDtoCopyWith(MemberEligibilityDto value, $Res Function(MemberEligibilityDto) _then) = _$MemberEligibilityDtoCopyWithImpl;
@useResult
$Res call({
 String memberId, String loginNo, String name, String? nickname, String registrationType, String businessDate, int applicationRevision, int operationsRevision, bool eligibleForPool, List<String> issues, MemberHealthDto? health
});


$MemberHealthDtoCopyWith<$Res>? get health;

}
/// @nodoc
class _$MemberEligibilityDtoCopyWithImpl<$Res>
    implements $MemberEligibilityDtoCopyWith<$Res> {
  _$MemberEligibilityDtoCopyWithImpl(this._self, this._then);

  final MemberEligibilityDto _self;
  final $Res Function(MemberEligibilityDto) _then;

/// Create a copy of MemberEligibilityDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? memberId = null,Object? loginNo = null,Object? name = null,Object? nickname = freezed,Object? registrationType = null,Object? businessDate = null,Object? applicationRevision = null,Object? operationsRevision = null,Object? eligibleForPool = null,Object? issues = null,Object? health = freezed,}) {
  return _then(_self.copyWith(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,loginNo: null == loginNo ? _self.loginNo : loginNo // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,registrationType: null == registrationType ? _self.registrationType : registrationType // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,applicationRevision: null == applicationRevision ? _self.applicationRevision : applicationRevision // ignore: cast_nullable_to_non_nullable
as int,operationsRevision: null == operationsRevision ? _self.operationsRevision : operationsRevision // ignore: cast_nullable_to_non_nullable
as int,eligibleForPool: null == eligibleForPool ? _self.eligibleForPool : eligibleForPool // ignore: cast_nullable_to_non_nullable
as bool,issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as List<String>,health: freezed == health ? _self.health : health // ignore: cast_nullable_to_non_nullable
as MemberHealthDto?,
  ));
}
/// Create a copy of MemberEligibilityDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberHealthDtoCopyWith<$Res>? get health {
    if (_self.health == null) {
    return null;
  }

  return $MemberHealthDtoCopyWith<$Res>(_self.health!, (value) {
    return _then(_self.copyWith(health: value));
  });
}
}


/// Adds pattern-matching-related methods to [MemberEligibilityDto].
extension MemberEligibilityDtoPatterns on MemberEligibilityDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberEligibilityDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberEligibilityDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberEligibilityDto value)  $default,){
final _that = this;
switch (_that) {
case _MemberEligibilityDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberEligibilityDto value)?  $default,){
final _that = this;
switch (_that) {
case _MemberEligibilityDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String memberId,  String loginNo,  String name,  String? nickname,  String registrationType,  String businessDate,  int applicationRevision,  int operationsRevision,  bool eligibleForPool,  List<String> issues,  MemberHealthDto? health)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberEligibilityDto() when $default != null:
return $default(_that.memberId,_that.loginNo,_that.name,_that.nickname,_that.registrationType,_that.businessDate,_that.applicationRevision,_that.operationsRevision,_that.eligibleForPool,_that.issues,_that.health);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String memberId,  String loginNo,  String name,  String? nickname,  String registrationType,  String businessDate,  int applicationRevision,  int operationsRevision,  bool eligibleForPool,  List<String> issues,  MemberHealthDto? health)  $default,) {final _that = this;
switch (_that) {
case _MemberEligibilityDto():
return $default(_that.memberId,_that.loginNo,_that.name,_that.nickname,_that.registrationType,_that.businessDate,_that.applicationRevision,_that.operationsRevision,_that.eligibleForPool,_that.issues,_that.health);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String memberId,  String loginNo,  String name,  String? nickname,  String registrationType,  String businessDate,  int applicationRevision,  int operationsRevision,  bool eligibleForPool,  List<String> issues,  MemberHealthDto? health)?  $default,) {final _that = this;
switch (_that) {
case _MemberEligibilityDto() when $default != null:
return $default(_that.memberId,_that.loginNo,_that.name,_that.nickname,_that.registrationType,_that.businessDate,_that.applicationRevision,_that.operationsRevision,_that.eligibleForPool,_that.issues,_that.health);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberEligibilityDto extends MemberEligibilityDto {
  const _MemberEligibilityDto({required this.memberId, required this.loginNo, required this.name, this.nickname, required this.registrationType, required this.businessDate, required this.applicationRevision, required this.operationsRevision, required this.eligibleForPool, final  List<String> issues = const <String>[], this.health}): _issues = issues,super._();
  factory _MemberEligibilityDto.fromJson(Map<String, dynamic> json) => _$MemberEligibilityDtoFromJson(json);

@override final  String memberId;
@override final  String loginNo;
@override final  String name;
@override final  String? nickname;
@override final  String registrationType;
@override final  String businessDate;
@override final  int applicationRevision;
@override final  int operationsRevision;
@override final  bool eligibleForPool;
 final  List<String> _issues;
@override@JsonKey() List<String> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}

@override final  MemberHealthDto? health;

/// Create a copy of MemberEligibilityDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberEligibilityDtoCopyWith<_MemberEligibilityDto> get copyWith => __$MemberEligibilityDtoCopyWithImpl<_MemberEligibilityDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberEligibilityDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberEligibilityDto&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.loginNo, loginNo) || other.loginNo == loginNo)&&(identical(other.name, name) || other.name == name)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.registrationType, registrationType) || other.registrationType == registrationType)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.applicationRevision, applicationRevision) || other.applicationRevision == applicationRevision)&&(identical(other.operationsRevision, operationsRevision) || other.operationsRevision == operationsRevision)&&(identical(other.eligibleForPool, eligibleForPool) || other.eligibleForPool == eligibleForPool)&&const DeepCollectionEquality().equals(other._issues, _issues)&&(identical(other.health, health) || other.health == health));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,memberId,loginNo,name,nickname,registrationType,businessDate,applicationRevision,operationsRevision,eligibleForPool,const DeepCollectionEquality().hash(_issues),health);

@override
String toString() {
  return 'MemberEligibilityDto(memberId: $memberId, loginNo: $loginNo, name: $name, nickname: $nickname, registrationType: $registrationType, businessDate: $businessDate, applicationRevision: $applicationRevision, operationsRevision: $operationsRevision, eligibleForPool: $eligibleForPool, issues: $issues, health: $health)';
}


}

/// @nodoc
abstract mixin class _$MemberEligibilityDtoCopyWith<$Res> implements $MemberEligibilityDtoCopyWith<$Res> {
  factory _$MemberEligibilityDtoCopyWith(_MemberEligibilityDto value, $Res Function(_MemberEligibilityDto) _then) = __$MemberEligibilityDtoCopyWithImpl;
@override @useResult
$Res call({
 String memberId, String loginNo, String name, String? nickname, String registrationType, String businessDate, int applicationRevision, int operationsRevision, bool eligibleForPool, List<String> issues, MemberHealthDto? health
});


@override $MemberHealthDtoCopyWith<$Res>? get health;

}
/// @nodoc
class __$MemberEligibilityDtoCopyWithImpl<$Res>
    implements _$MemberEligibilityDtoCopyWith<$Res> {
  __$MemberEligibilityDtoCopyWithImpl(this._self, this._then);

  final _MemberEligibilityDto _self;
  final $Res Function(_MemberEligibilityDto) _then;

/// Create a copy of MemberEligibilityDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? memberId = null,Object? loginNo = null,Object? name = null,Object? nickname = freezed,Object? registrationType = null,Object? businessDate = null,Object? applicationRevision = null,Object? operationsRevision = null,Object? eligibleForPool = null,Object? issues = null,Object? health = freezed,}) {
  return _then(_MemberEligibilityDto(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,loginNo: null == loginNo ? _self.loginNo : loginNo // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,registrationType: null == registrationType ? _self.registrationType : registrationType // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,applicationRevision: null == applicationRevision ? _self.applicationRevision : applicationRevision // ignore: cast_nullable_to_non_nullable
as int,operationsRevision: null == operationsRevision ? _self.operationsRevision : operationsRevision // ignore: cast_nullable_to_non_nullable
as int,eligibleForPool: null == eligibleForPool ? _self.eligibleForPool : eligibleForPool // ignore: cast_nullable_to_non_nullable
as bool,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<String>,health: freezed == health ? _self.health : health // ignore: cast_nullable_to_non_nullable
as MemberHealthDto?,
  ));
}

/// Create a copy of MemberEligibilityDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberHealthDtoCopyWith<$Res>? get health {
    if (_self.health == null) {
    return null;
  }

  return $MemberHealthDtoCopyWith<$Res>(_self.health!, (value) {
    return _then(_self.copyWith(health: value));
  });
}
}


/// @nodoc
mixin _$SchoolEvaluationDto {

 String get id; String get memberId; String get flightId; String get businessDate; int get flightNumber; String get studentName; String get loginNo; String get instructorName; String get subject; String get result; int get lessonMinutes; String get comments; String get createdAt;
/// Create a copy of SchoolEvaluationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SchoolEvaluationDtoCopyWith<SchoolEvaluationDto> get copyWith => _$SchoolEvaluationDtoCopyWithImpl<SchoolEvaluationDto>(this as SchoolEvaluationDto, _$identity);

  /// Serializes this SchoolEvaluationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SchoolEvaluationDto&&(identical(other.id, id) || other.id == id)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.flightId, flightId) || other.flightId == flightId)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.loginNo, loginNo) || other.loginNo == loginNo)&&(identical(other.instructorName, instructorName) || other.instructorName == instructorName)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.result, result) || other.result == result)&&(identical(other.lessonMinutes, lessonMinutes) || other.lessonMinutes == lessonMinutes)&&(identical(other.comments, comments) || other.comments == comments)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,memberId,flightId,businessDate,flightNumber,studentName,loginNo,instructorName,subject,result,lessonMinutes,comments,createdAt);

@override
String toString() {
  return 'SchoolEvaluationDto(id: $id, memberId: $memberId, flightId: $flightId, businessDate: $businessDate, flightNumber: $flightNumber, studentName: $studentName, loginNo: $loginNo, instructorName: $instructorName, subject: $subject, result: $result, lessonMinutes: $lessonMinutes, comments: $comments, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $SchoolEvaluationDtoCopyWith<$Res>  {
  factory $SchoolEvaluationDtoCopyWith(SchoolEvaluationDto value, $Res Function(SchoolEvaluationDto) _then) = _$SchoolEvaluationDtoCopyWithImpl;
@useResult
$Res call({
 String id, String memberId, String flightId, String businessDate, int flightNumber, String studentName, String loginNo, String instructorName, String subject, String result, int lessonMinutes, String comments, String createdAt
});




}
/// @nodoc
class _$SchoolEvaluationDtoCopyWithImpl<$Res>
    implements $SchoolEvaluationDtoCopyWith<$Res> {
  _$SchoolEvaluationDtoCopyWithImpl(this._self, this._then);

  final SchoolEvaluationDto _self;
  final $Res Function(SchoolEvaluationDto) _then;

/// Create a copy of SchoolEvaluationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? memberId = null,Object? flightId = null,Object? businessDate = null,Object? flightNumber = null,Object? studentName = null,Object? loginNo = null,Object? instructorName = null,Object? subject = null,Object? result = null,Object? lessonMinutes = null,Object? comments = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,flightId: null == flightId ? _self.flightId : flightId // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,flightNumber: null == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as int,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,loginNo: null == loginNo ? _self.loginNo : loginNo // ignore: cast_nullable_to_non_nullable
as String,instructorName: null == instructorName ? _self.instructorName : instructorName // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String,lessonMinutes: null == lessonMinutes ? _self.lessonMinutes : lessonMinutes // ignore: cast_nullable_to_non_nullable
as int,comments: null == comments ? _self.comments : comments // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SchoolEvaluationDto].
extension SchoolEvaluationDtoPatterns on SchoolEvaluationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SchoolEvaluationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SchoolEvaluationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SchoolEvaluationDto value)  $default,){
final _that = this;
switch (_that) {
case _SchoolEvaluationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SchoolEvaluationDto value)?  $default,){
final _that = this;
switch (_that) {
case _SchoolEvaluationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String memberId,  String flightId,  String businessDate,  int flightNumber,  String studentName,  String loginNo,  String instructorName,  String subject,  String result,  int lessonMinutes,  String comments,  String createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SchoolEvaluationDto() when $default != null:
return $default(_that.id,_that.memberId,_that.flightId,_that.businessDate,_that.flightNumber,_that.studentName,_that.loginNo,_that.instructorName,_that.subject,_that.result,_that.lessonMinutes,_that.comments,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String memberId,  String flightId,  String businessDate,  int flightNumber,  String studentName,  String loginNo,  String instructorName,  String subject,  String result,  int lessonMinutes,  String comments,  String createdAt)  $default,) {final _that = this;
switch (_that) {
case _SchoolEvaluationDto():
return $default(_that.id,_that.memberId,_that.flightId,_that.businessDate,_that.flightNumber,_that.studentName,_that.loginNo,_that.instructorName,_that.subject,_that.result,_that.lessonMinutes,_that.comments,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String memberId,  String flightId,  String businessDate,  int flightNumber,  String studentName,  String loginNo,  String instructorName,  String subject,  String result,  int lessonMinutes,  String comments,  String createdAt)?  $default,) {final _that = this;
switch (_that) {
case _SchoolEvaluationDto() when $default != null:
return $default(_that.id,_that.memberId,_that.flightId,_that.businessDate,_that.flightNumber,_that.studentName,_that.loginNo,_that.instructorName,_that.subject,_that.result,_that.lessonMinutes,_that.comments,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SchoolEvaluationDto extends SchoolEvaluationDto {
  const _SchoolEvaluationDto({required this.id, required this.memberId, required this.flightId, required this.businessDate, required this.flightNumber, required this.studentName, required this.loginNo, required this.instructorName, required this.subject, required this.result, required this.lessonMinutes, this.comments = "", required this.createdAt}): super._();
  factory _SchoolEvaluationDto.fromJson(Map<String, dynamic> json) => _$SchoolEvaluationDtoFromJson(json);

@override final  String id;
@override final  String memberId;
@override final  String flightId;
@override final  String businessDate;
@override final  int flightNumber;
@override final  String studentName;
@override final  String loginNo;
@override final  String instructorName;
@override final  String subject;
@override final  String result;
@override final  int lessonMinutes;
@override@JsonKey() final  String comments;
@override final  String createdAt;

/// Create a copy of SchoolEvaluationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SchoolEvaluationDtoCopyWith<_SchoolEvaluationDto> get copyWith => __$SchoolEvaluationDtoCopyWithImpl<_SchoolEvaluationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SchoolEvaluationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SchoolEvaluationDto&&(identical(other.id, id) || other.id == id)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.flightId, flightId) || other.flightId == flightId)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.loginNo, loginNo) || other.loginNo == loginNo)&&(identical(other.instructorName, instructorName) || other.instructorName == instructorName)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.result, result) || other.result == result)&&(identical(other.lessonMinutes, lessonMinutes) || other.lessonMinutes == lessonMinutes)&&(identical(other.comments, comments) || other.comments == comments)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,memberId,flightId,businessDate,flightNumber,studentName,loginNo,instructorName,subject,result,lessonMinutes,comments,createdAt);

@override
String toString() {
  return 'SchoolEvaluationDto(id: $id, memberId: $memberId, flightId: $flightId, businessDate: $businessDate, flightNumber: $flightNumber, studentName: $studentName, loginNo: $loginNo, instructorName: $instructorName, subject: $subject, result: $result, lessonMinutes: $lessonMinutes, comments: $comments, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$SchoolEvaluationDtoCopyWith<$Res> implements $SchoolEvaluationDtoCopyWith<$Res> {
  factory _$SchoolEvaluationDtoCopyWith(_SchoolEvaluationDto value, $Res Function(_SchoolEvaluationDto) _then) = __$SchoolEvaluationDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String memberId, String flightId, String businessDate, int flightNumber, String studentName, String loginNo, String instructorName, String subject, String result, int lessonMinutes, String comments, String createdAt
});




}
/// @nodoc
class __$SchoolEvaluationDtoCopyWithImpl<$Res>
    implements _$SchoolEvaluationDtoCopyWith<$Res> {
  __$SchoolEvaluationDtoCopyWithImpl(this._self, this._then);

  final _SchoolEvaluationDto _self;
  final $Res Function(_SchoolEvaluationDto) _then;

/// Create a copy of SchoolEvaluationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? memberId = null,Object? flightId = null,Object? businessDate = null,Object? flightNumber = null,Object? studentName = null,Object? loginNo = null,Object? instructorName = null,Object? subject = null,Object? result = null,Object? lessonMinutes = null,Object? comments = null,Object? createdAt = null,}) {
  return _then(_SchoolEvaluationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,flightId: null == flightId ? _self.flightId : flightId // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,flightNumber: null == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as int,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,loginNo: null == loginNo ? _self.loginNo : loginNo // ignore: cast_nullable_to_non_nullable
as String,instructorName: null == instructorName ? _self.instructorName : instructorName // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String,lessonMinutes: null == lessonMinutes ? _self.lessonMinutes : lessonMinutes // ignore: cast_nullable_to_non_nullable
as int,comments: null == comments ? _self.comments : comments // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SchoolEvaluationCandidateDto {

 String get flightId; String get businessDate; int get flightNumber; String get subject; int get revision;
/// Create a copy of SchoolEvaluationCandidateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SchoolEvaluationCandidateDtoCopyWith<SchoolEvaluationCandidateDto> get copyWith => _$SchoolEvaluationCandidateDtoCopyWithImpl<SchoolEvaluationCandidateDto>(this as SchoolEvaluationCandidateDto, _$identity);

  /// Serializes this SchoolEvaluationCandidateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SchoolEvaluationCandidateDto&&(identical(other.flightId, flightId) || other.flightId == flightId)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,flightId,businessDate,flightNumber,subject,revision);

@override
String toString() {
  return 'SchoolEvaluationCandidateDto(flightId: $flightId, businessDate: $businessDate, flightNumber: $flightNumber, subject: $subject, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $SchoolEvaluationCandidateDtoCopyWith<$Res>  {
  factory $SchoolEvaluationCandidateDtoCopyWith(SchoolEvaluationCandidateDto value, $Res Function(SchoolEvaluationCandidateDto) _then) = _$SchoolEvaluationCandidateDtoCopyWithImpl;
@useResult
$Res call({
 String flightId, String businessDate, int flightNumber, String subject, int revision
});




}
/// @nodoc
class _$SchoolEvaluationCandidateDtoCopyWithImpl<$Res>
    implements $SchoolEvaluationCandidateDtoCopyWith<$Res> {
  _$SchoolEvaluationCandidateDtoCopyWithImpl(this._self, this._then);

  final SchoolEvaluationCandidateDto _self;
  final $Res Function(SchoolEvaluationCandidateDto) _then;

/// Create a copy of SchoolEvaluationCandidateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flightId = null,Object? businessDate = null,Object? flightNumber = null,Object? subject = null,Object? revision = null,}) {
  return _then(_self.copyWith(
flightId: null == flightId ? _self.flightId : flightId // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,flightNumber: null == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as int,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SchoolEvaluationCandidateDto].
extension SchoolEvaluationCandidateDtoPatterns on SchoolEvaluationCandidateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SchoolEvaluationCandidateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SchoolEvaluationCandidateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SchoolEvaluationCandidateDto value)  $default,){
final _that = this;
switch (_that) {
case _SchoolEvaluationCandidateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SchoolEvaluationCandidateDto value)?  $default,){
final _that = this;
switch (_that) {
case _SchoolEvaluationCandidateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String flightId,  String businessDate,  int flightNumber,  String subject,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SchoolEvaluationCandidateDto() when $default != null:
return $default(_that.flightId,_that.businessDate,_that.flightNumber,_that.subject,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String flightId,  String businessDate,  int flightNumber,  String subject,  int revision)  $default,) {final _that = this;
switch (_that) {
case _SchoolEvaluationCandidateDto():
return $default(_that.flightId,_that.businessDate,_that.flightNumber,_that.subject,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String flightId,  String businessDate,  int flightNumber,  String subject,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _SchoolEvaluationCandidateDto() when $default != null:
return $default(_that.flightId,_that.businessDate,_that.flightNumber,_that.subject,_that.revision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SchoolEvaluationCandidateDto extends SchoolEvaluationCandidateDto {
  const _SchoolEvaluationCandidateDto({required this.flightId, required this.businessDate, required this.flightNumber, this.subject = "", required this.revision}): super._();
  factory _SchoolEvaluationCandidateDto.fromJson(Map<String, dynamic> json) => _$SchoolEvaluationCandidateDtoFromJson(json);

@override final  String flightId;
@override final  String businessDate;
@override final  int flightNumber;
@override@JsonKey() final  String subject;
@override final  int revision;

/// Create a copy of SchoolEvaluationCandidateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SchoolEvaluationCandidateDtoCopyWith<_SchoolEvaluationCandidateDto> get copyWith => __$SchoolEvaluationCandidateDtoCopyWithImpl<_SchoolEvaluationCandidateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SchoolEvaluationCandidateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SchoolEvaluationCandidateDto&&(identical(other.flightId, flightId) || other.flightId == flightId)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,flightId,businessDate,flightNumber,subject,revision);

@override
String toString() {
  return 'SchoolEvaluationCandidateDto(flightId: $flightId, businessDate: $businessDate, flightNumber: $flightNumber, subject: $subject, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$SchoolEvaluationCandidateDtoCopyWith<$Res> implements $SchoolEvaluationCandidateDtoCopyWith<$Res> {
  factory _$SchoolEvaluationCandidateDtoCopyWith(_SchoolEvaluationCandidateDto value, $Res Function(_SchoolEvaluationCandidateDto) _then) = __$SchoolEvaluationCandidateDtoCopyWithImpl;
@override @useResult
$Res call({
 String flightId, String businessDate, int flightNumber, String subject, int revision
});




}
/// @nodoc
class __$SchoolEvaluationCandidateDtoCopyWithImpl<$Res>
    implements _$SchoolEvaluationCandidateDtoCopyWith<$Res> {
  __$SchoolEvaluationCandidateDtoCopyWithImpl(this._self, this._then);

  final _SchoolEvaluationCandidateDto _self;
  final $Res Function(_SchoolEvaluationCandidateDto) _then;

/// Create a copy of SchoolEvaluationCandidateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flightId = null,Object? businessDate = null,Object? flightNumber = null,Object? subject = null,Object? revision = null,}) {
  return _then(_SchoolEvaluationCandidateDto(
flightId: null == flightId ? _self.flightId : flightId // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,flightNumber: null == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as int,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
