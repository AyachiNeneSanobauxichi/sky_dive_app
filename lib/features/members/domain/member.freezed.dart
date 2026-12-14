// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MemberSummary {

 String get memberId; String get loginNo; MemberType get type; String get name; String? get nickname; DateTime? get documentReviewedAt;
/// Create a copy of MemberSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberSummaryCopyWith<MemberSummary> get copyWith => _$MemberSummaryCopyWithImpl<MemberSummary>(this as MemberSummary, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberSummary&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.loginNo, loginNo) || other.loginNo == loginNo)&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.documentReviewedAt, documentReviewedAt) || other.documentReviewedAt == documentReviewedAt));
}


@override
int get hashCode => Object.hash(runtimeType,memberId,loginNo,type,name,nickname,documentReviewedAt);

@override
String toString() {
  return 'MemberSummary(memberId: $memberId, loginNo: $loginNo, type: $type, name: $name, nickname: $nickname, documentReviewedAt: $documentReviewedAt)';
}


}

/// @nodoc
abstract mixin class $MemberSummaryCopyWith<$Res>  {
  factory $MemberSummaryCopyWith(MemberSummary value, $Res Function(MemberSummary) _then) = _$MemberSummaryCopyWithImpl;
@useResult
$Res call({
 String memberId, String loginNo, MemberType type, String name, String? nickname, DateTime? documentReviewedAt
});




}
/// @nodoc
class _$MemberSummaryCopyWithImpl<$Res>
    implements $MemberSummaryCopyWith<$Res> {
  _$MemberSummaryCopyWithImpl(this._self, this._then);

  final MemberSummary _self;
  final $Res Function(MemberSummary) _then;

/// Create a copy of MemberSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? memberId = null,Object? loginNo = null,Object? type = null,Object? name = null,Object? nickname = freezed,Object? documentReviewedAt = freezed,}) {
  return _then(_self.copyWith(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,loginNo: null == loginNo ? _self.loginNo : loginNo // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MemberType,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,documentReviewedAt: freezed == documentReviewedAt ? _self.documentReviewedAt : documentReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberSummary].
extension MemberSummaryPatterns on MemberSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberSummary value)  $default,){
final _that = this;
switch (_that) {
case _MemberSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberSummary value)?  $default,){
final _that = this;
switch (_that) {
case _MemberSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String memberId,  String loginNo,  MemberType type,  String name,  String? nickname,  DateTime? documentReviewedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberSummary() when $default != null:
return $default(_that.memberId,_that.loginNo,_that.type,_that.name,_that.nickname,_that.documentReviewedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String memberId,  String loginNo,  MemberType type,  String name,  String? nickname,  DateTime? documentReviewedAt)  $default,) {final _that = this;
switch (_that) {
case _MemberSummary():
return $default(_that.memberId,_that.loginNo,_that.type,_that.name,_that.nickname,_that.documentReviewedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String memberId,  String loginNo,  MemberType type,  String name,  String? nickname,  DateTime? documentReviewedAt)?  $default,) {final _that = this;
switch (_that) {
case _MemberSummary() when $default != null:
return $default(_that.memberId,_that.loginNo,_that.type,_that.name,_that.nickname,_that.documentReviewedAt);case _:
  return null;

}
}

}

/// @nodoc


class _MemberSummary extends MemberSummary {
  const _MemberSummary({required this.memberId, required this.loginNo, required this.type, required this.name, this.nickname, this.documentReviewedAt}): super._();
  

@override final  String memberId;
@override final  String loginNo;
@override final  MemberType type;
@override final  String name;
@override final  String? nickname;
@override final  DateTime? documentReviewedAt;

/// Create a copy of MemberSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberSummaryCopyWith<_MemberSummary> get copyWith => __$MemberSummaryCopyWithImpl<_MemberSummary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberSummary&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.loginNo, loginNo) || other.loginNo == loginNo)&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.documentReviewedAt, documentReviewedAt) || other.documentReviewedAt == documentReviewedAt));
}


@override
int get hashCode => Object.hash(runtimeType,memberId,loginNo,type,name,nickname,documentReviewedAt);

@override
String toString() {
  return 'MemberSummary(memberId: $memberId, loginNo: $loginNo, type: $type, name: $name, nickname: $nickname, documentReviewedAt: $documentReviewedAt)';
}


}

/// @nodoc
abstract mixin class _$MemberSummaryCopyWith<$Res> implements $MemberSummaryCopyWith<$Res> {
  factory _$MemberSummaryCopyWith(_MemberSummary value, $Res Function(_MemberSummary) _then) = __$MemberSummaryCopyWithImpl;
@override @useResult
$Res call({
 String memberId, String loginNo, MemberType type, String name, String? nickname, DateTime? documentReviewedAt
});




}
/// @nodoc
class __$MemberSummaryCopyWithImpl<$Res>
    implements _$MemberSummaryCopyWith<$Res> {
  __$MemberSummaryCopyWithImpl(this._self, this._then);

  final _MemberSummary _self;
  final $Res Function(_MemberSummary) _then;

/// Create a copy of MemberSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? memberId = null,Object? loginNo = null,Object? type = null,Object? name = null,Object? nickname = freezed,Object? documentReviewedAt = freezed,}) {
  return _then(_MemberSummary(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,loginNo: null == loginNo ? _self.loginNo : loginNo // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MemberType,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,documentReviewedAt: freezed == documentReviewedAt ? _self.documentReviewedAt : documentReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$MemberApplication {

 String get applicationId; int get revision; String get kind; DateTime get submittedAt; bool get legacyReceipt;
/// Create a copy of MemberApplication
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberApplicationCopyWith<MemberApplication> get copyWith => _$MemberApplicationCopyWithImpl<MemberApplication>(this as MemberApplication, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberApplication&&(identical(other.applicationId, applicationId) || other.applicationId == applicationId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.legacyReceipt, legacyReceipt) || other.legacyReceipt == legacyReceipt));
}


@override
int get hashCode => Object.hash(runtimeType,applicationId,revision,kind,submittedAt,legacyReceipt);

@override
String toString() {
  return 'MemberApplication(applicationId: $applicationId, revision: $revision, kind: $kind, submittedAt: $submittedAt, legacyReceipt: $legacyReceipt)';
}


}

/// @nodoc
abstract mixin class $MemberApplicationCopyWith<$Res>  {
  factory $MemberApplicationCopyWith(MemberApplication value, $Res Function(MemberApplication) _then) = _$MemberApplicationCopyWithImpl;
@useResult
$Res call({
 String applicationId, int revision, String kind, DateTime submittedAt, bool legacyReceipt
});




}
/// @nodoc
class _$MemberApplicationCopyWithImpl<$Res>
    implements $MemberApplicationCopyWith<$Res> {
  _$MemberApplicationCopyWithImpl(this._self, this._then);

  final MemberApplication _self;
  final $Res Function(MemberApplication) _then;

/// Create a copy of MemberApplication
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? applicationId = null,Object? revision = null,Object? kind = null,Object? submittedAt = null,Object? legacyReceipt = null,}) {
  return _then(_self.copyWith(
applicationId: null == applicationId ? _self.applicationId : applicationId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,submittedAt: null == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime,legacyReceipt: null == legacyReceipt ? _self.legacyReceipt : legacyReceipt // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberApplication].
extension MemberApplicationPatterns on MemberApplication {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberApplication value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberApplication() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberApplication value)  $default,){
final _that = this;
switch (_that) {
case _MemberApplication():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberApplication value)?  $default,){
final _that = this;
switch (_that) {
case _MemberApplication() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String applicationId,  int revision,  String kind,  DateTime submittedAt,  bool legacyReceipt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberApplication() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String applicationId,  int revision,  String kind,  DateTime submittedAt,  bool legacyReceipt)  $default,) {final _that = this;
switch (_that) {
case _MemberApplication():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String applicationId,  int revision,  String kind,  DateTime submittedAt,  bool legacyReceipt)?  $default,) {final _that = this;
switch (_that) {
case _MemberApplication() when $default != null:
return $default(_that.applicationId,_that.revision,_that.kind,_that.submittedAt,_that.legacyReceipt);case _:
  return null;

}
}

}

/// @nodoc


class _MemberApplication extends MemberApplication {
  const _MemberApplication({required this.applicationId, required this.revision, required this.kind, required this.submittedAt, required this.legacyReceipt}): super._();
  

@override final  String applicationId;
@override final  int revision;
@override final  String kind;
@override final  DateTime submittedAt;
@override final  bool legacyReceipt;

/// Create a copy of MemberApplication
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberApplicationCopyWith<_MemberApplication> get copyWith => __$MemberApplicationCopyWithImpl<_MemberApplication>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberApplication&&(identical(other.applicationId, applicationId) || other.applicationId == applicationId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.legacyReceipt, legacyReceipt) || other.legacyReceipt == legacyReceipt));
}


@override
int get hashCode => Object.hash(runtimeType,applicationId,revision,kind,submittedAt,legacyReceipt);

@override
String toString() {
  return 'MemberApplication(applicationId: $applicationId, revision: $revision, kind: $kind, submittedAt: $submittedAt, legacyReceipt: $legacyReceipt)';
}


}

/// @nodoc
abstract mixin class _$MemberApplicationCopyWith<$Res> implements $MemberApplicationCopyWith<$Res> {
  factory _$MemberApplicationCopyWith(_MemberApplication value, $Res Function(_MemberApplication) _then) = __$MemberApplicationCopyWithImpl;
@override @useResult
$Res call({
 String applicationId, int revision, String kind, DateTime submittedAt, bool legacyReceipt
});




}
/// @nodoc
class __$MemberApplicationCopyWithImpl<$Res>
    implements _$MemberApplicationCopyWith<$Res> {
  __$MemberApplicationCopyWithImpl(this._self, this._then);

  final _MemberApplication _self;
  final $Res Function(_MemberApplication) _then;

/// Create a copy of MemberApplication
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? applicationId = null,Object? revision = null,Object? kind = null,Object? submittedAt = null,Object? legacyReceipt = null,}) {
  return _then(_MemberApplication(
applicationId: null == applicationId ? _self.applicationId : applicationId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,submittedAt: null == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime,legacyReceipt: null == legacyReceipt ? _self.legacyReceipt : legacyReceipt // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$MemberFile {

 String get fileId; String get category; String get fileName; String get contentType; int get byteSize; String get sha256;
/// Create a copy of MemberFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberFileCopyWith<MemberFile> get copyWith => _$MemberFileCopyWithImpl<MemberFile>(this as MemberFile, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberFile&&(identical(other.fileId, fileId) || other.fileId == fileId)&&(identical(other.category, category) || other.category == category)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize)&&(identical(other.sha256, sha256) || other.sha256 == sha256));
}


@override
int get hashCode => Object.hash(runtimeType,fileId,category,fileName,contentType,byteSize,sha256);

@override
String toString() {
  return 'MemberFile(fileId: $fileId, category: $category, fileName: $fileName, contentType: $contentType, byteSize: $byteSize, sha256: $sha256)';
}


}

/// @nodoc
abstract mixin class $MemberFileCopyWith<$Res>  {
  factory $MemberFileCopyWith(MemberFile value, $Res Function(MemberFile) _then) = _$MemberFileCopyWithImpl;
@useResult
$Res call({
 String fileId, String category, String fileName, String contentType, int byteSize, String sha256
});




}
/// @nodoc
class _$MemberFileCopyWithImpl<$Res>
    implements $MemberFileCopyWith<$Res> {
  _$MemberFileCopyWithImpl(this._self, this._then);

  final MemberFile _self;
  final $Res Function(MemberFile) _then;

/// Create a copy of MemberFile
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


/// Adds pattern-matching-related methods to [MemberFile].
extension MemberFilePatterns on MemberFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberFile value)  $default,){
final _that = this;
switch (_that) {
case _MemberFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberFile value)?  $default,){
final _that = this;
switch (_that) {
case _MemberFile() when $default != null:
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
case _MemberFile() when $default != null:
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
case _MemberFile():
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
case _MemberFile() when $default != null:
return $default(_that.fileId,_that.category,_that.fileName,_that.contentType,_that.byteSize,_that.sha256);case _:
  return null;

}
}

}

/// @nodoc


class _MemberFile implements MemberFile {
  const _MemberFile({required this.fileId, required this.category, required this.fileName, required this.contentType, required this.byteSize, required this.sha256});
  

@override final  String fileId;
@override final  String category;
@override final  String fileName;
@override final  String contentType;
@override final  int byteSize;
@override final  String sha256;

/// Create a copy of MemberFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberFileCopyWith<_MemberFile> get copyWith => __$MemberFileCopyWithImpl<_MemberFile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberFile&&(identical(other.fileId, fileId) || other.fileId == fileId)&&(identical(other.category, category) || other.category == category)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize)&&(identical(other.sha256, sha256) || other.sha256 == sha256));
}


@override
int get hashCode => Object.hash(runtimeType,fileId,category,fileName,contentType,byteSize,sha256);

@override
String toString() {
  return 'MemberFile(fileId: $fileId, category: $category, fileName: $fileName, contentType: $contentType, byteSize: $byteSize, sha256: $sha256)';
}


}

/// @nodoc
abstract mixin class _$MemberFileCopyWith<$Res> implements $MemberFileCopyWith<$Res> {
  factory _$MemberFileCopyWith(_MemberFile value, $Res Function(_MemberFile) _then) = __$MemberFileCopyWithImpl;
@override @useResult
$Res call({
 String fileId, String category, String fileName, String contentType, int byteSize, String sha256
});




}
/// @nodoc
class __$MemberFileCopyWithImpl<$Res>
    implements _$MemberFileCopyWith<$Res> {
  __$MemberFileCopyWithImpl(this._self, this._then);

  final _MemberFile _self;
  final $Res Function(_MemberFile) _then;

/// Create a copy of MemberFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fileId = null,Object? category = null,Object? fileName = null,Object? contentType = null,Object? byteSize = null,Object? sha256 = null,}) {
  return _then(_MemberFile(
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
mixin _$MemberSnapshot {

 String? get firstName; String? get lastName; String? get email; String? get mobilePhone; String? get streetLine1; String? get birthDate; double? get height; double? get exitWeight; String? get associationName; String? get associationNumber; String? get licenseNumber; String? get licenseDateRow; int? get totalJumps; String? get emergencyContactName; String? get emergencyContactPhone; String? get medicationsStatus; String? get medications; String? get medicationAllergiesStatus; String? get medicationAllergies; String? get insuranceCompany; String? get insurancePolicyNumber; String? get insuranceExpirationDate; String? get otherNotes;
/// Create a copy of MemberSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberSnapshotCopyWith<MemberSnapshot> get copyWith => _$MemberSnapshotCopyWithImpl<MemberSnapshot>(this as MemberSnapshot, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberSnapshot&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.mobilePhone, mobilePhone) || other.mobilePhone == mobilePhone)&&(identical(other.streetLine1, streetLine1) || other.streetLine1 == streetLine1)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.height, height) || other.height == height)&&(identical(other.exitWeight, exitWeight) || other.exitWeight == exitWeight)&&(identical(other.associationName, associationName) || other.associationName == associationName)&&(identical(other.associationNumber, associationNumber) || other.associationNumber == associationNumber)&&(identical(other.licenseNumber, licenseNumber) || other.licenseNumber == licenseNumber)&&(identical(other.licenseDateRow, licenseDateRow) || other.licenseDateRow == licenseDateRow)&&(identical(other.totalJumps, totalJumps) || other.totalJumps == totalJumps)&&(identical(other.emergencyContactName, emergencyContactName) || other.emergencyContactName == emergencyContactName)&&(identical(other.emergencyContactPhone, emergencyContactPhone) || other.emergencyContactPhone == emergencyContactPhone)&&(identical(other.medicationsStatus, medicationsStatus) || other.medicationsStatus == medicationsStatus)&&(identical(other.medications, medications) || other.medications == medications)&&(identical(other.medicationAllergiesStatus, medicationAllergiesStatus) || other.medicationAllergiesStatus == medicationAllergiesStatus)&&(identical(other.medicationAllergies, medicationAllergies) || other.medicationAllergies == medicationAllergies)&&(identical(other.insuranceCompany, insuranceCompany) || other.insuranceCompany == insuranceCompany)&&(identical(other.insurancePolicyNumber, insurancePolicyNumber) || other.insurancePolicyNumber == insurancePolicyNumber)&&(identical(other.insuranceExpirationDate, insuranceExpirationDate) || other.insuranceExpirationDate == insuranceExpirationDate)&&(identical(other.otherNotes, otherNotes) || other.otherNotes == otherNotes));
}


@override
int get hashCode => Object.hashAll([runtimeType,firstName,lastName,email,mobilePhone,streetLine1,birthDate,height,exitWeight,associationName,associationNumber,licenseNumber,licenseDateRow,totalJumps,emergencyContactName,emergencyContactPhone,medicationsStatus,medications,medicationAllergiesStatus,medicationAllergies,insuranceCompany,insurancePolicyNumber,insuranceExpirationDate,otherNotes]);

@override
String toString() {
  return 'MemberSnapshot(firstName: $firstName, lastName: $lastName, email: $email, mobilePhone: $mobilePhone, streetLine1: $streetLine1, birthDate: $birthDate, height: $height, exitWeight: $exitWeight, associationName: $associationName, associationNumber: $associationNumber, licenseNumber: $licenseNumber, licenseDateRow: $licenseDateRow, totalJumps: $totalJumps, emergencyContactName: $emergencyContactName, emergencyContactPhone: $emergencyContactPhone, medicationsStatus: $medicationsStatus, medications: $medications, medicationAllergiesStatus: $medicationAllergiesStatus, medicationAllergies: $medicationAllergies, insuranceCompany: $insuranceCompany, insurancePolicyNumber: $insurancePolicyNumber, insuranceExpirationDate: $insuranceExpirationDate, otherNotes: $otherNotes)';
}


}

/// @nodoc
abstract mixin class $MemberSnapshotCopyWith<$Res>  {
  factory $MemberSnapshotCopyWith(MemberSnapshot value, $Res Function(MemberSnapshot) _then) = _$MemberSnapshotCopyWithImpl;
@useResult
$Res call({
 String? firstName, String? lastName, String? email, String? mobilePhone, String? streetLine1, String? birthDate, double? height, double? exitWeight, String? associationName, String? associationNumber, String? licenseNumber, String? licenseDateRow, int? totalJumps, String? emergencyContactName, String? emergencyContactPhone, String? medicationsStatus, String? medications, String? medicationAllergiesStatus, String? medicationAllergies, String? insuranceCompany, String? insurancePolicyNumber, String? insuranceExpirationDate, String? otherNotes
});




}
/// @nodoc
class _$MemberSnapshotCopyWithImpl<$Res>
    implements $MemberSnapshotCopyWith<$Res> {
  _$MemberSnapshotCopyWithImpl(this._self, this._then);

  final MemberSnapshot _self;
  final $Res Function(MemberSnapshot) _then;

/// Create a copy of MemberSnapshot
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
as double?,exitWeight: freezed == exitWeight ? _self.exitWeight : exitWeight // ignore: cast_nullable_to_non_nullable
as double?,associationName: freezed == associationName ? _self.associationName : associationName // ignore: cast_nullable_to_non_nullable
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


/// Adds pattern-matching-related methods to [MemberSnapshot].
extension MemberSnapshotPatterns on MemberSnapshot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberSnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberSnapshot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberSnapshot value)  $default,){
final _that = this;
switch (_that) {
case _MemberSnapshot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberSnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _MemberSnapshot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? firstName,  String? lastName,  String? email,  String? mobilePhone,  String? streetLine1,  String? birthDate,  double? height,  double? exitWeight,  String? associationName,  String? associationNumber,  String? licenseNumber,  String? licenseDateRow,  int? totalJumps,  String? emergencyContactName,  String? emergencyContactPhone,  String? medicationsStatus,  String? medications,  String? medicationAllergiesStatus,  String? medicationAllergies,  String? insuranceCompany,  String? insurancePolicyNumber,  String? insuranceExpirationDate,  String? otherNotes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberSnapshot() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? firstName,  String? lastName,  String? email,  String? mobilePhone,  String? streetLine1,  String? birthDate,  double? height,  double? exitWeight,  String? associationName,  String? associationNumber,  String? licenseNumber,  String? licenseDateRow,  int? totalJumps,  String? emergencyContactName,  String? emergencyContactPhone,  String? medicationsStatus,  String? medications,  String? medicationAllergiesStatus,  String? medicationAllergies,  String? insuranceCompany,  String? insurancePolicyNumber,  String? insuranceExpirationDate,  String? otherNotes)  $default,) {final _that = this;
switch (_that) {
case _MemberSnapshot():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? firstName,  String? lastName,  String? email,  String? mobilePhone,  String? streetLine1,  String? birthDate,  double? height,  double? exitWeight,  String? associationName,  String? associationNumber,  String? licenseNumber,  String? licenseDateRow,  int? totalJumps,  String? emergencyContactName,  String? emergencyContactPhone,  String? medicationsStatus,  String? medications,  String? medicationAllergiesStatus,  String? medicationAllergies,  String? insuranceCompany,  String? insurancePolicyNumber,  String? insuranceExpirationDate,  String? otherNotes)?  $default,) {final _that = this;
switch (_that) {
case _MemberSnapshot() when $default != null:
return $default(_that.firstName,_that.lastName,_that.email,_that.mobilePhone,_that.streetLine1,_that.birthDate,_that.height,_that.exitWeight,_that.associationName,_that.associationNumber,_that.licenseNumber,_that.licenseDateRow,_that.totalJumps,_that.emergencyContactName,_that.emergencyContactPhone,_that.medicationsStatus,_that.medications,_that.medicationAllergiesStatus,_that.medicationAllergies,_that.insuranceCompany,_that.insurancePolicyNumber,_that.insuranceExpirationDate,_that.otherNotes);case _:
  return null;

}
}

}

/// @nodoc


class _MemberSnapshot implements MemberSnapshot {
  const _MemberSnapshot({this.firstName, this.lastName, this.email, this.mobilePhone, this.streetLine1, this.birthDate, this.height, this.exitWeight, this.associationName, this.associationNumber, this.licenseNumber, this.licenseDateRow, this.totalJumps, this.emergencyContactName, this.emergencyContactPhone, this.medicationsStatus, this.medications, this.medicationAllergiesStatus, this.medicationAllergies, this.insuranceCompany, this.insurancePolicyNumber, this.insuranceExpirationDate, this.otherNotes});
  

@override final  String? firstName;
@override final  String? lastName;
@override final  String? email;
@override final  String? mobilePhone;
@override final  String? streetLine1;
@override final  String? birthDate;
@override final  double? height;
@override final  double? exitWeight;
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

/// Create a copy of MemberSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberSnapshotCopyWith<_MemberSnapshot> get copyWith => __$MemberSnapshotCopyWithImpl<_MemberSnapshot>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberSnapshot&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.mobilePhone, mobilePhone) || other.mobilePhone == mobilePhone)&&(identical(other.streetLine1, streetLine1) || other.streetLine1 == streetLine1)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.height, height) || other.height == height)&&(identical(other.exitWeight, exitWeight) || other.exitWeight == exitWeight)&&(identical(other.associationName, associationName) || other.associationName == associationName)&&(identical(other.associationNumber, associationNumber) || other.associationNumber == associationNumber)&&(identical(other.licenseNumber, licenseNumber) || other.licenseNumber == licenseNumber)&&(identical(other.licenseDateRow, licenseDateRow) || other.licenseDateRow == licenseDateRow)&&(identical(other.totalJumps, totalJumps) || other.totalJumps == totalJumps)&&(identical(other.emergencyContactName, emergencyContactName) || other.emergencyContactName == emergencyContactName)&&(identical(other.emergencyContactPhone, emergencyContactPhone) || other.emergencyContactPhone == emergencyContactPhone)&&(identical(other.medicationsStatus, medicationsStatus) || other.medicationsStatus == medicationsStatus)&&(identical(other.medications, medications) || other.medications == medications)&&(identical(other.medicationAllergiesStatus, medicationAllergiesStatus) || other.medicationAllergiesStatus == medicationAllergiesStatus)&&(identical(other.medicationAllergies, medicationAllergies) || other.medicationAllergies == medicationAllergies)&&(identical(other.insuranceCompany, insuranceCompany) || other.insuranceCompany == insuranceCompany)&&(identical(other.insurancePolicyNumber, insurancePolicyNumber) || other.insurancePolicyNumber == insurancePolicyNumber)&&(identical(other.insuranceExpirationDate, insuranceExpirationDate) || other.insuranceExpirationDate == insuranceExpirationDate)&&(identical(other.otherNotes, otherNotes) || other.otherNotes == otherNotes));
}


@override
int get hashCode => Object.hashAll([runtimeType,firstName,lastName,email,mobilePhone,streetLine1,birthDate,height,exitWeight,associationName,associationNumber,licenseNumber,licenseDateRow,totalJumps,emergencyContactName,emergencyContactPhone,medicationsStatus,medications,medicationAllergiesStatus,medicationAllergies,insuranceCompany,insurancePolicyNumber,insuranceExpirationDate,otherNotes]);

@override
String toString() {
  return 'MemberSnapshot(firstName: $firstName, lastName: $lastName, email: $email, mobilePhone: $mobilePhone, streetLine1: $streetLine1, birthDate: $birthDate, height: $height, exitWeight: $exitWeight, associationName: $associationName, associationNumber: $associationNumber, licenseNumber: $licenseNumber, licenseDateRow: $licenseDateRow, totalJumps: $totalJumps, emergencyContactName: $emergencyContactName, emergencyContactPhone: $emergencyContactPhone, medicationsStatus: $medicationsStatus, medications: $medications, medicationAllergiesStatus: $medicationAllergiesStatus, medicationAllergies: $medicationAllergies, insuranceCompany: $insuranceCompany, insurancePolicyNumber: $insurancePolicyNumber, insuranceExpirationDate: $insuranceExpirationDate, otherNotes: $otherNotes)';
}


}

/// @nodoc
abstract mixin class _$MemberSnapshotCopyWith<$Res> implements $MemberSnapshotCopyWith<$Res> {
  factory _$MemberSnapshotCopyWith(_MemberSnapshot value, $Res Function(_MemberSnapshot) _then) = __$MemberSnapshotCopyWithImpl;
@override @useResult
$Res call({
 String? firstName, String? lastName, String? email, String? mobilePhone, String? streetLine1, String? birthDate, double? height, double? exitWeight, String? associationName, String? associationNumber, String? licenseNumber, String? licenseDateRow, int? totalJumps, String? emergencyContactName, String? emergencyContactPhone, String? medicationsStatus, String? medications, String? medicationAllergiesStatus, String? medicationAllergies, String? insuranceCompany, String? insurancePolicyNumber, String? insuranceExpirationDate, String? otherNotes
});




}
/// @nodoc
class __$MemberSnapshotCopyWithImpl<$Res>
    implements _$MemberSnapshotCopyWith<$Res> {
  __$MemberSnapshotCopyWithImpl(this._self, this._then);

  final _MemberSnapshot _self;
  final $Res Function(_MemberSnapshot) _then;

/// Create a copy of MemberSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? firstName = freezed,Object? lastName = freezed,Object? email = freezed,Object? mobilePhone = freezed,Object? streetLine1 = freezed,Object? birthDate = freezed,Object? height = freezed,Object? exitWeight = freezed,Object? associationName = freezed,Object? associationNumber = freezed,Object? licenseNumber = freezed,Object? licenseDateRow = freezed,Object? totalJumps = freezed,Object? emergencyContactName = freezed,Object? emergencyContactPhone = freezed,Object? medicationsStatus = freezed,Object? medications = freezed,Object? medicationAllergiesStatus = freezed,Object? medicationAllergies = freezed,Object? insuranceCompany = freezed,Object? insurancePolicyNumber = freezed,Object? insuranceExpirationDate = freezed,Object? otherNotes = freezed,}) {
  return _then(_MemberSnapshot(
firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,mobilePhone: freezed == mobilePhone ? _self.mobilePhone : mobilePhone // ignore: cast_nullable_to_non_nullable
as String?,streetLine1: freezed == streetLine1 ? _self.streetLine1 : streetLine1 // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double?,exitWeight: freezed == exitWeight ? _self.exitWeight : exitWeight // ignore: cast_nullable_to_non_nullable
as double?,associationName: freezed == associationName ? _self.associationName : associationName // ignore: cast_nullable_to_non_nullable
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
mixin _$MemberApplicationDetail {

 String get applicationId; String get memberId; int get revision; MemberSnapshot? get snapshot; bool get legacyReceipt; List<MemberFile> get files;
/// Create a copy of MemberApplicationDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberApplicationDetailCopyWith<MemberApplicationDetail> get copyWith => _$MemberApplicationDetailCopyWithImpl<MemberApplicationDetail>(this as MemberApplicationDetail, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberApplicationDetail&&(identical(other.applicationId, applicationId) || other.applicationId == applicationId)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot)&&(identical(other.legacyReceipt, legacyReceipt) || other.legacyReceipt == legacyReceipt)&&const DeepCollectionEquality().equals(other.files, files));
}


@override
int get hashCode => Object.hash(runtimeType,applicationId,memberId,revision,snapshot,legacyReceipt,const DeepCollectionEquality().hash(files));

@override
String toString() {
  return 'MemberApplicationDetail(applicationId: $applicationId, memberId: $memberId, revision: $revision, snapshot: $snapshot, legacyReceipt: $legacyReceipt, files: $files)';
}


}

/// @nodoc
abstract mixin class $MemberApplicationDetailCopyWith<$Res>  {
  factory $MemberApplicationDetailCopyWith(MemberApplicationDetail value, $Res Function(MemberApplicationDetail) _then) = _$MemberApplicationDetailCopyWithImpl;
@useResult
$Res call({
 String applicationId, String memberId, int revision, MemberSnapshot? snapshot, bool legacyReceipt, List<MemberFile> files
});


$MemberSnapshotCopyWith<$Res>? get snapshot;

}
/// @nodoc
class _$MemberApplicationDetailCopyWithImpl<$Res>
    implements $MemberApplicationDetailCopyWith<$Res> {
  _$MemberApplicationDetailCopyWithImpl(this._self, this._then);

  final MemberApplicationDetail _self;
  final $Res Function(MemberApplicationDetail) _then;

/// Create a copy of MemberApplicationDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? applicationId = null,Object? memberId = null,Object? revision = null,Object? snapshot = freezed,Object? legacyReceipt = null,Object? files = null,}) {
  return _then(_self.copyWith(
applicationId: null == applicationId ? _self.applicationId : applicationId // ignore: cast_nullable_to_non_nullable
as String,memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,snapshot: freezed == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as MemberSnapshot?,legacyReceipt: null == legacyReceipt ? _self.legacyReceipt : legacyReceipt // ignore: cast_nullable_to_non_nullable
as bool,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<MemberFile>,
  ));
}
/// Create a copy of MemberApplicationDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberSnapshotCopyWith<$Res>? get snapshot {
    if (_self.snapshot == null) {
    return null;
  }

  return $MemberSnapshotCopyWith<$Res>(_self.snapshot!, (value) {
    return _then(_self.copyWith(snapshot: value));
  });
}
}


/// Adds pattern-matching-related methods to [MemberApplicationDetail].
extension MemberApplicationDetailPatterns on MemberApplicationDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberApplicationDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberApplicationDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberApplicationDetail value)  $default,){
final _that = this;
switch (_that) {
case _MemberApplicationDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberApplicationDetail value)?  $default,){
final _that = this;
switch (_that) {
case _MemberApplicationDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String applicationId,  String memberId,  int revision,  MemberSnapshot? snapshot,  bool legacyReceipt,  List<MemberFile> files)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberApplicationDetail() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String applicationId,  String memberId,  int revision,  MemberSnapshot? snapshot,  bool legacyReceipt,  List<MemberFile> files)  $default,) {final _that = this;
switch (_that) {
case _MemberApplicationDetail():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String applicationId,  String memberId,  int revision,  MemberSnapshot? snapshot,  bool legacyReceipt,  List<MemberFile> files)?  $default,) {final _that = this;
switch (_that) {
case _MemberApplicationDetail() when $default != null:
return $default(_that.applicationId,_that.memberId,_that.revision,_that.snapshot,_that.legacyReceipt,_that.files);case _:
  return null;

}
}

}

/// @nodoc


class _MemberApplicationDetail implements MemberApplicationDetail {
  const _MemberApplicationDetail({required this.applicationId, required this.memberId, required this.revision, this.snapshot, required this.legacyReceipt, required final  List<MemberFile> files}): _files = files;
  

@override final  String applicationId;
@override final  String memberId;
@override final  int revision;
@override final  MemberSnapshot? snapshot;
@override final  bool legacyReceipt;
 final  List<MemberFile> _files;
@override List<MemberFile> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}


/// Create a copy of MemberApplicationDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberApplicationDetailCopyWith<_MemberApplicationDetail> get copyWith => __$MemberApplicationDetailCopyWithImpl<_MemberApplicationDetail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberApplicationDetail&&(identical(other.applicationId, applicationId) || other.applicationId == applicationId)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot)&&(identical(other.legacyReceipt, legacyReceipt) || other.legacyReceipt == legacyReceipt)&&const DeepCollectionEquality().equals(other._files, _files));
}


@override
int get hashCode => Object.hash(runtimeType,applicationId,memberId,revision,snapshot,legacyReceipt,const DeepCollectionEquality().hash(_files));

@override
String toString() {
  return 'MemberApplicationDetail(applicationId: $applicationId, memberId: $memberId, revision: $revision, snapshot: $snapshot, legacyReceipt: $legacyReceipt, files: $files)';
}


}

/// @nodoc
abstract mixin class _$MemberApplicationDetailCopyWith<$Res> implements $MemberApplicationDetailCopyWith<$Res> {
  factory _$MemberApplicationDetailCopyWith(_MemberApplicationDetail value, $Res Function(_MemberApplicationDetail) _then) = __$MemberApplicationDetailCopyWithImpl;
@override @useResult
$Res call({
 String applicationId, String memberId, int revision, MemberSnapshot? snapshot, bool legacyReceipt, List<MemberFile> files
});


@override $MemberSnapshotCopyWith<$Res>? get snapshot;

}
/// @nodoc
class __$MemberApplicationDetailCopyWithImpl<$Res>
    implements _$MemberApplicationDetailCopyWith<$Res> {
  __$MemberApplicationDetailCopyWithImpl(this._self, this._then);

  final _MemberApplicationDetail _self;
  final $Res Function(_MemberApplicationDetail) _then;

/// Create a copy of MemberApplicationDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? applicationId = null,Object? memberId = null,Object? revision = null,Object? snapshot = freezed,Object? legacyReceipt = null,Object? files = null,}) {
  return _then(_MemberApplicationDetail(
applicationId: null == applicationId ? _self.applicationId : applicationId // ignore: cast_nullable_to_non_nullable
as String,memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,snapshot: freezed == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as MemberSnapshot?,legacyReceipt: null == legacyReceipt ? _self.legacyReceipt : legacyReceipt // ignore: cast_nullable_to_non_nullable
as bool,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<MemberFile>,
  ));
}

/// Create a copy of MemberApplicationDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberSnapshotCopyWith<$Res>? get snapshot {
    if (_self.snapshot == null) {
    return null;
  }

  return $MemberSnapshotCopyWith<$Res>(_self.snapshot!, (value) {
    return _then(_self.copyWith(snapshot: value));
  });
}
}

/// @nodoc
mixin _$MemberReviewEvent {

 String get eventId; String get module; String get decision; String get reason; String get actorName; DateTime get completedAt;
/// Create a copy of MemberReviewEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberReviewEventCopyWith<MemberReviewEvent> get copyWith => _$MemberReviewEventCopyWithImpl<MemberReviewEvent>(this as MemberReviewEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberReviewEvent&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.module, module) || other.module == module)&&(identical(other.decision, decision) || other.decision == decision)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.actorName, actorName) || other.actorName == actorName)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}


@override
int get hashCode => Object.hash(runtimeType,eventId,module,decision,reason,actorName,completedAt);

@override
String toString() {
  return 'MemberReviewEvent(eventId: $eventId, module: $module, decision: $decision, reason: $reason, actorName: $actorName, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class $MemberReviewEventCopyWith<$Res>  {
  factory $MemberReviewEventCopyWith(MemberReviewEvent value, $Res Function(MemberReviewEvent) _then) = _$MemberReviewEventCopyWithImpl;
@useResult
$Res call({
 String eventId, String module, String decision, String reason, String actorName, DateTime completedAt
});




}
/// @nodoc
class _$MemberReviewEventCopyWithImpl<$Res>
    implements $MemberReviewEventCopyWith<$Res> {
  _$MemberReviewEventCopyWithImpl(this._self, this._then);

  final MemberReviewEvent _self;
  final $Res Function(MemberReviewEvent) _then;

/// Create a copy of MemberReviewEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? module = null,Object? decision = null,Object? reason = null,Object? actorName = null,Object? completedAt = null,}) {
  return _then(_self.copyWith(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,module: null == module ? _self.module : module // ignore: cast_nullable_to_non_nullable
as String,decision: null == decision ? _self.decision : decision // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,actorName: null == actorName ? _self.actorName : actorName // ignore: cast_nullable_to_non_nullable
as String,completedAt: null == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberReviewEvent].
extension MemberReviewEventPatterns on MemberReviewEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberReviewEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberReviewEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberReviewEvent value)  $default,){
final _that = this;
switch (_that) {
case _MemberReviewEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberReviewEvent value)?  $default,){
final _that = this;
switch (_that) {
case _MemberReviewEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eventId,  String module,  String decision,  String reason,  String actorName,  DateTime completedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberReviewEvent() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eventId,  String module,  String decision,  String reason,  String actorName,  DateTime completedAt)  $default,) {final _that = this;
switch (_that) {
case _MemberReviewEvent():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eventId,  String module,  String decision,  String reason,  String actorName,  DateTime completedAt)?  $default,) {final _that = this;
switch (_that) {
case _MemberReviewEvent() when $default != null:
return $default(_that.eventId,_that.module,_that.decision,_that.reason,_that.actorName,_that.completedAt);case _:
  return null;

}
}

}

/// @nodoc


class _MemberReviewEvent extends MemberReviewEvent {
  const _MemberReviewEvent({required this.eventId, required this.module, required this.decision, required this.reason, required this.actorName, required this.completedAt}): super._();
  

@override final  String eventId;
@override final  String module;
@override final  String decision;
@override final  String reason;
@override final  String actorName;
@override final  DateTime completedAt;

/// Create a copy of MemberReviewEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberReviewEventCopyWith<_MemberReviewEvent> get copyWith => __$MemberReviewEventCopyWithImpl<_MemberReviewEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberReviewEvent&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.module, module) || other.module == module)&&(identical(other.decision, decision) || other.decision == decision)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.actorName, actorName) || other.actorName == actorName)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}


@override
int get hashCode => Object.hash(runtimeType,eventId,module,decision,reason,actorName,completedAt);

@override
String toString() {
  return 'MemberReviewEvent(eventId: $eventId, module: $module, decision: $decision, reason: $reason, actorName: $actorName, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class _$MemberReviewEventCopyWith<$Res> implements $MemberReviewEventCopyWith<$Res> {
  factory _$MemberReviewEventCopyWith(_MemberReviewEvent value, $Res Function(_MemberReviewEvent) _then) = __$MemberReviewEventCopyWithImpl;
@override @useResult
$Res call({
 String eventId, String module, String decision, String reason, String actorName, DateTime completedAt
});




}
/// @nodoc
class __$MemberReviewEventCopyWithImpl<$Res>
    implements _$MemberReviewEventCopyWith<$Res> {
  __$MemberReviewEventCopyWithImpl(this._self, this._then);

  final _MemberReviewEvent _self;
  final $Res Function(_MemberReviewEvent) _then;

/// Create a copy of MemberReviewEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? module = null,Object? decision = null,Object? reason = null,Object? actorName = null,Object? completedAt = null,}) {
  return _then(_MemberReviewEvent(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,module: null == module ? _self.module : module // ignore: cast_nullable_to_non_nullable
as String,decision: null == decision ? _self.decision : decision // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,actorName: null == actorName ? _self.actorName : actorName // ignore: cast_nullable_to_non_nullable
as String,completedAt: null == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$MemberOrigin {

 String get applicationId; int get revision;
/// Create a copy of MemberOrigin
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberOriginCopyWith<MemberOrigin> get copyWith => _$MemberOriginCopyWithImpl<MemberOrigin>(this as MemberOrigin, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberOrigin&&(identical(other.applicationId, applicationId) || other.applicationId == applicationId)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,applicationId,revision);

@override
String toString() {
  return 'MemberOrigin(applicationId: $applicationId, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $MemberOriginCopyWith<$Res>  {
  factory $MemberOriginCopyWith(MemberOrigin value, $Res Function(MemberOrigin) _then) = _$MemberOriginCopyWithImpl;
@useResult
$Res call({
 String applicationId, int revision
});




}
/// @nodoc
class _$MemberOriginCopyWithImpl<$Res>
    implements $MemberOriginCopyWith<$Res> {
  _$MemberOriginCopyWithImpl(this._self, this._then);

  final MemberOrigin _self;
  final $Res Function(MemberOrigin) _then;

/// Create a copy of MemberOrigin
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? applicationId = null,Object? revision = null,}) {
  return _then(_self.copyWith(
applicationId: null == applicationId ? _self.applicationId : applicationId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberOrigin].
extension MemberOriginPatterns on MemberOrigin {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberOrigin value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberOrigin() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberOrigin value)  $default,){
final _that = this;
switch (_that) {
case _MemberOrigin():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberOrigin value)?  $default,){
final _that = this;
switch (_that) {
case _MemberOrigin() when $default != null:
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
case _MemberOrigin() when $default != null:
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
case _MemberOrigin():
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
case _MemberOrigin() when $default != null:
return $default(_that.applicationId,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _MemberOrigin implements MemberOrigin {
  const _MemberOrigin({required this.applicationId, required this.revision});
  

@override final  String applicationId;
@override final  int revision;

/// Create a copy of MemberOrigin
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberOriginCopyWith<_MemberOrigin> get copyWith => __$MemberOriginCopyWithImpl<_MemberOrigin>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberOrigin&&(identical(other.applicationId, applicationId) || other.applicationId == applicationId)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,applicationId,revision);

@override
String toString() {
  return 'MemberOrigin(applicationId: $applicationId, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$MemberOriginCopyWith<$Res> implements $MemberOriginCopyWith<$Res> {
  factory _$MemberOriginCopyWith(_MemberOrigin value, $Res Function(_MemberOrigin) _then) = __$MemberOriginCopyWithImpl;
@override @useResult
$Res call({
 String applicationId, int revision
});




}
/// @nodoc
class __$MemberOriginCopyWithImpl<$Res>
    implements _$MemberOriginCopyWith<$Res> {
  __$MemberOriginCopyWithImpl(this._self, this._then);

  final _MemberOrigin _self;
  final $Res Function(_MemberOrigin) _then;

/// Create a copy of MemberOrigin
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? applicationId = null,Object? revision = null,}) {
  return _then(_MemberOrigin(
applicationId: null == applicationId ? _self.applicationId : applicationId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$MemberSettlement {

 String get memberId; MemberType get type; int get applicationRevision; int get operationsRevision; bool get documentsApproved; bool get facilityPending; bool get insurancePending; bool get coursePending; bool get giftPending; GiftSettlement? get giftCard; MemberOrigin? get facilityOrigin; MemberOrigin? get insuranceOrigin; MemberOrigin? get courseOrigin; String? get facilityEndDate; String? get insuranceEndDate; bool get legacyReviewRequired; Map<String, int> get moduleReviews;
/// Create a copy of MemberSettlement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberSettlementCopyWith<MemberSettlement> get copyWith => _$MemberSettlementCopyWithImpl<MemberSettlement>(this as MemberSettlement, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberSettlement&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.type, type) || other.type == type)&&(identical(other.applicationRevision, applicationRevision) || other.applicationRevision == applicationRevision)&&(identical(other.operationsRevision, operationsRevision) || other.operationsRevision == operationsRevision)&&(identical(other.documentsApproved, documentsApproved) || other.documentsApproved == documentsApproved)&&(identical(other.facilityPending, facilityPending) || other.facilityPending == facilityPending)&&(identical(other.insurancePending, insurancePending) || other.insurancePending == insurancePending)&&(identical(other.coursePending, coursePending) || other.coursePending == coursePending)&&(identical(other.giftPending, giftPending) || other.giftPending == giftPending)&&(identical(other.giftCard, giftCard) || other.giftCard == giftCard)&&(identical(other.facilityOrigin, facilityOrigin) || other.facilityOrigin == facilityOrigin)&&(identical(other.insuranceOrigin, insuranceOrigin) || other.insuranceOrigin == insuranceOrigin)&&(identical(other.courseOrigin, courseOrigin) || other.courseOrigin == courseOrigin)&&(identical(other.facilityEndDate, facilityEndDate) || other.facilityEndDate == facilityEndDate)&&(identical(other.insuranceEndDate, insuranceEndDate) || other.insuranceEndDate == insuranceEndDate)&&(identical(other.legacyReviewRequired, legacyReviewRequired) || other.legacyReviewRequired == legacyReviewRequired)&&const DeepCollectionEquality().equals(other.moduleReviews, moduleReviews));
}


@override
int get hashCode => Object.hash(runtimeType,memberId,type,applicationRevision,operationsRevision,documentsApproved,facilityPending,insurancePending,coursePending,giftPending,giftCard,facilityOrigin,insuranceOrigin,courseOrigin,facilityEndDate,insuranceEndDate,legacyReviewRequired,const DeepCollectionEquality().hash(moduleReviews));

@override
String toString() {
  return 'MemberSettlement(memberId: $memberId, type: $type, applicationRevision: $applicationRevision, operationsRevision: $operationsRevision, documentsApproved: $documentsApproved, facilityPending: $facilityPending, insurancePending: $insurancePending, coursePending: $coursePending, giftPending: $giftPending, giftCard: $giftCard, facilityOrigin: $facilityOrigin, insuranceOrigin: $insuranceOrigin, courseOrigin: $courseOrigin, facilityEndDate: $facilityEndDate, insuranceEndDate: $insuranceEndDate, legacyReviewRequired: $legacyReviewRequired, moduleReviews: $moduleReviews)';
}


}

/// @nodoc
abstract mixin class $MemberSettlementCopyWith<$Res>  {
  factory $MemberSettlementCopyWith(MemberSettlement value, $Res Function(MemberSettlement) _then) = _$MemberSettlementCopyWithImpl;
@useResult
$Res call({
 String memberId, MemberType type, int applicationRevision, int operationsRevision, bool documentsApproved, bool facilityPending, bool insurancePending, bool coursePending, bool giftPending, GiftSettlement? giftCard, MemberOrigin? facilityOrigin, MemberOrigin? insuranceOrigin, MemberOrigin? courseOrigin, String? facilityEndDate, String? insuranceEndDate, bool legacyReviewRequired, Map<String, int> moduleReviews
});


$GiftSettlementCopyWith<$Res>? get giftCard;$MemberOriginCopyWith<$Res>? get facilityOrigin;$MemberOriginCopyWith<$Res>? get insuranceOrigin;$MemberOriginCopyWith<$Res>? get courseOrigin;

}
/// @nodoc
class _$MemberSettlementCopyWithImpl<$Res>
    implements $MemberSettlementCopyWith<$Res> {
  _$MemberSettlementCopyWithImpl(this._self, this._then);

  final MemberSettlement _self;
  final $Res Function(MemberSettlement) _then;

/// Create a copy of MemberSettlement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? memberId = null,Object? type = null,Object? applicationRevision = null,Object? operationsRevision = null,Object? documentsApproved = null,Object? facilityPending = null,Object? insurancePending = null,Object? coursePending = null,Object? giftPending = null,Object? giftCard = freezed,Object? facilityOrigin = freezed,Object? insuranceOrigin = freezed,Object? courseOrigin = freezed,Object? facilityEndDate = freezed,Object? insuranceEndDate = freezed,Object? legacyReviewRequired = null,Object? moduleReviews = null,}) {
  return _then(_self.copyWith(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MemberType,applicationRevision: null == applicationRevision ? _self.applicationRevision : applicationRevision // ignore: cast_nullable_to_non_nullable
as int,operationsRevision: null == operationsRevision ? _self.operationsRevision : operationsRevision // ignore: cast_nullable_to_non_nullable
as int,documentsApproved: null == documentsApproved ? _self.documentsApproved : documentsApproved // ignore: cast_nullable_to_non_nullable
as bool,facilityPending: null == facilityPending ? _self.facilityPending : facilityPending // ignore: cast_nullable_to_non_nullable
as bool,insurancePending: null == insurancePending ? _self.insurancePending : insurancePending // ignore: cast_nullable_to_non_nullable
as bool,coursePending: null == coursePending ? _self.coursePending : coursePending // ignore: cast_nullable_to_non_nullable
as bool,giftPending: null == giftPending ? _self.giftPending : giftPending // ignore: cast_nullable_to_non_nullable
as bool,giftCard: freezed == giftCard ? _self.giftCard : giftCard // ignore: cast_nullable_to_non_nullable
as GiftSettlement?,facilityOrigin: freezed == facilityOrigin ? _self.facilityOrigin : facilityOrigin // ignore: cast_nullable_to_non_nullable
as MemberOrigin?,insuranceOrigin: freezed == insuranceOrigin ? _self.insuranceOrigin : insuranceOrigin // ignore: cast_nullable_to_non_nullable
as MemberOrigin?,courseOrigin: freezed == courseOrigin ? _self.courseOrigin : courseOrigin // ignore: cast_nullable_to_non_nullable
as MemberOrigin?,facilityEndDate: freezed == facilityEndDate ? _self.facilityEndDate : facilityEndDate // ignore: cast_nullable_to_non_nullable
as String?,insuranceEndDate: freezed == insuranceEndDate ? _self.insuranceEndDate : insuranceEndDate // ignore: cast_nullable_to_non_nullable
as String?,legacyReviewRequired: null == legacyReviewRequired ? _self.legacyReviewRequired : legacyReviewRequired // ignore: cast_nullable_to_non_nullable
as bool,moduleReviews: null == moduleReviews ? _self.moduleReviews : moduleReviews // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}
/// Create a copy of MemberSettlement
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GiftSettlementCopyWith<$Res>? get giftCard {
    if (_self.giftCard == null) {
    return null;
  }

  return $GiftSettlementCopyWith<$Res>(_self.giftCard!, (value) {
    return _then(_self.copyWith(giftCard: value));
  });
}/// Create a copy of MemberSettlement
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberOriginCopyWith<$Res>? get facilityOrigin {
    if (_self.facilityOrigin == null) {
    return null;
  }

  return $MemberOriginCopyWith<$Res>(_self.facilityOrigin!, (value) {
    return _then(_self.copyWith(facilityOrigin: value));
  });
}/// Create a copy of MemberSettlement
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberOriginCopyWith<$Res>? get insuranceOrigin {
    if (_self.insuranceOrigin == null) {
    return null;
  }

  return $MemberOriginCopyWith<$Res>(_self.insuranceOrigin!, (value) {
    return _then(_self.copyWith(insuranceOrigin: value));
  });
}/// Create a copy of MemberSettlement
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberOriginCopyWith<$Res>? get courseOrigin {
    if (_self.courseOrigin == null) {
    return null;
  }

  return $MemberOriginCopyWith<$Res>(_self.courseOrigin!, (value) {
    return _then(_self.copyWith(courseOrigin: value));
  });
}
}


/// Adds pattern-matching-related methods to [MemberSettlement].
extension MemberSettlementPatterns on MemberSettlement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberSettlement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberSettlement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberSettlement value)  $default,){
final _that = this;
switch (_that) {
case _MemberSettlement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberSettlement value)?  $default,){
final _that = this;
switch (_that) {
case _MemberSettlement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String memberId,  MemberType type,  int applicationRevision,  int operationsRevision,  bool documentsApproved,  bool facilityPending,  bool insurancePending,  bool coursePending,  bool giftPending,  GiftSettlement? giftCard,  MemberOrigin? facilityOrigin,  MemberOrigin? insuranceOrigin,  MemberOrigin? courseOrigin,  String? facilityEndDate,  String? insuranceEndDate,  bool legacyReviewRequired,  Map<String, int> moduleReviews)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberSettlement() when $default != null:
return $default(_that.memberId,_that.type,_that.applicationRevision,_that.operationsRevision,_that.documentsApproved,_that.facilityPending,_that.insurancePending,_that.coursePending,_that.giftPending,_that.giftCard,_that.facilityOrigin,_that.insuranceOrigin,_that.courseOrigin,_that.facilityEndDate,_that.insuranceEndDate,_that.legacyReviewRequired,_that.moduleReviews);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String memberId,  MemberType type,  int applicationRevision,  int operationsRevision,  bool documentsApproved,  bool facilityPending,  bool insurancePending,  bool coursePending,  bool giftPending,  GiftSettlement? giftCard,  MemberOrigin? facilityOrigin,  MemberOrigin? insuranceOrigin,  MemberOrigin? courseOrigin,  String? facilityEndDate,  String? insuranceEndDate,  bool legacyReviewRequired,  Map<String, int> moduleReviews)  $default,) {final _that = this;
switch (_that) {
case _MemberSettlement():
return $default(_that.memberId,_that.type,_that.applicationRevision,_that.operationsRevision,_that.documentsApproved,_that.facilityPending,_that.insurancePending,_that.coursePending,_that.giftPending,_that.giftCard,_that.facilityOrigin,_that.insuranceOrigin,_that.courseOrigin,_that.facilityEndDate,_that.insuranceEndDate,_that.legacyReviewRequired,_that.moduleReviews);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String memberId,  MemberType type,  int applicationRevision,  int operationsRevision,  bool documentsApproved,  bool facilityPending,  bool insurancePending,  bool coursePending,  bool giftPending,  GiftSettlement? giftCard,  MemberOrigin? facilityOrigin,  MemberOrigin? insuranceOrigin,  MemberOrigin? courseOrigin,  String? facilityEndDate,  String? insuranceEndDate,  bool legacyReviewRequired,  Map<String, int> moduleReviews)?  $default,) {final _that = this;
switch (_that) {
case _MemberSettlement() when $default != null:
return $default(_that.memberId,_that.type,_that.applicationRevision,_that.operationsRevision,_that.documentsApproved,_that.facilityPending,_that.insurancePending,_that.coursePending,_that.giftPending,_that.giftCard,_that.facilityOrigin,_that.insuranceOrigin,_that.courseOrigin,_that.facilityEndDate,_that.insuranceEndDate,_that.legacyReviewRequired,_that.moduleReviews);case _:
  return null;

}
}

}

/// @nodoc


class _MemberSettlement implements MemberSettlement {
  const _MemberSettlement({required this.memberId, required this.type, required this.applicationRevision, required this.operationsRevision, required this.documentsApproved, required this.facilityPending, required this.insurancePending, required this.coursePending, required this.giftPending, this.giftCard, this.facilityOrigin, this.insuranceOrigin, this.courseOrigin, this.facilityEndDate, this.insuranceEndDate, required this.legacyReviewRequired, final  Map<String, int> moduleReviews = const <String, int>{}}): _moduleReviews = moduleReviews;
  

@override final  String memberId;
@override final  MemberType type;
@override final  int applicationRevision;
@override final  int operationsRevision;
@override final  bool documentsApproved;
@override final  bool facilityPending;
@override final  bool insurancePending;
@override final  bool coursePending;
@override final  bool giftPending;
@override final  GiftSettlement? giftCard;
@override final  MemberOrigin? facilityOrigin;
@override final  MemberOrigin? insuranceOrigin;
@override final  MemberOrigin? courseOrigin;
@override final  String? facilityEndDate;
@override final  String? insuranceEndDate;
@override final  bool legacyReviewRequired;
 final  Map<String, int> _moduleReviews;
@override@JsonKey() Map<String, int> get moduleReviews {
  if (_moduleReviews is EqualUnmodifiableMapView) return _moduleReviews;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_moduleReviews);
}


/// Create a copy of MemberSettlement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberSettlementCopyWith<_MemberSettlement> get copyWith => __$MemberSettlementCopyWithImpl<_MemberSettlement>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberSettlement&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.type, type) || other.type == type)&&(identical(other.applicationRevision, applicationRevision) || other.applicationRevision == applicationRevision)&&(identical(other.operationsRevision, operationsRevision) || other.operationsRevision == operationsRevision)&&(identical(other.documentsApproved, documentsApproved) || other.documentsApproved == documentsApproved)&&(identical(other.facilityPending, facilityPending) || other.facilityPending == facilityPending)&&(identical(other.insurancePending, insurancePending) || other.insurancePending == insurancePending)&&(identical(other.coursePending, coursePending) || other.coursePending == coursePending)&&(identical(other.giftPending, giftPending) || other.giftPending == giftPending)&&(identical(other.giftCard, giftCard) || other.giftCard == giftCard)&&(identical(other.facilityOrigin, facilityOrigin) || other.facilityOrigin == facilityOrigin)&&(identical(other.insuranceOrigin, insuranceOrigin) || other.insuranceOrigin == insuranceOrigin)&&(identical(other.courseOrigin, courseOrigin) || other.courseOrigin == courseOrigin)&&(identical(other.facilityEndDate, facilityEndDate) || other.facilityEndDate == facilityEndDate)&&(identical(other.insuranceEndDate, insuranceEndDate) || other.insuranceEndDate == insuranceEndDate)&&(identical(other.legacyReviewRequired, legacyReviewRequired) || other.legacyReviewRequired == legacyReviewRequired)&&const DeepCollectionEquality().equals(other._moduleReviews, _moduleReviews));
}


@override
int get hashCode => Object.hash(runtimeType,memberId,type,applicationRevision,operationsRevision,documentsApproved,facilityPending,insurancePending,coursePending,giftPending,giftCard,facilityOrigin,insuranceOrigin,courseOrigin,facilityEndDate,insuranceEndDate,legacyReviewRequired,const DeepCollectionEquality().hash(_moduleReviews));

@override
String toString() {
  return 'MemberSettlement(memberId: $memberId, type: $type, applicationRevision: $applicationRevision, operationsRevision: $operationsRevision, documentsApproved: $documentsApproved, facilityPending: $facilityPending, insurancePending: $insurancePending, coursePending: $coursePending, giftPending: $giftPending, giftCard: $giftCard, facilityOrigin: $facilityOrigin, insuranceOrigin: $insuranceOrigin, courseOrigin: $courseOrigin, facilityEndDate: $facilityEndDate, insuranceEndDate: $insuranceEndDate, legacyReviewRequired: $legacyReviewRequired, moduleReviews: $moduleReviews)';
}


}

/// @nodoc
abstract mixin class _$MemberSettlementCopyWith<$Res> implements $MemberSettlementCopyWith<$Res> {
  factory _$MemberSettlementCopyWith(_MemberSettlement value, $Res Function(_MemberSettlement) _then) = __$MemberSettlementCopyWithImpl;
@override @useResult
$Res call({
 String memberId, MemberType type, int applicationRevision, int operationsRevision, bool documentsApproved, bool facilityPending, bool insurancePending, bool coursePending, bool giftPending, GiftSettlement? giftCard, MemberOrigin? facilityOrigin, MemberOrigin? insuranceOrigin, MemberOrigin? courseOrigin, String? facilityEndDate, String? insuranceEndDate, bool legacyReviewRequired, Map<String, int> moduleReviews
});


@override $GiftSettlementCopyWith<$Res>? get giftCard;@override $MemberOriginCopyWith<$Res>? get facilityOrigin;@override $MemberOriginCopyWith<$Res>? get insuranceOrigin;@override $MemberOriginCopyWith<$Res>? get courseOrigin;

}
/// @nodoc
class __$MemberSettlementCopyWithImpl<$Res>
    implements _$MemberSettlementCopyWith<$Res> {
  __$MemberSettlementCopyWithImpl(this._self, this._then);

  final _MemberSettlement _self;
  final $Res Function(_MemberSettlement) _then;

/// Create a copy of MemberSettlement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? memberId = null,Object? type = null,Object? applicationRevision = null,Object? operationsRevision = null,Object? documentsApproved = null,Object? facilityPending = null,Object? insurancePending = null,Object? coursePending = null,Object? giftPending = null,Object? giftCard = freezed,Object? facilityOrigin = freezed,Object? insuranceOrigin = freezed,Object? courseOrigin = freezed,Object? facilityEndDate = freezed,Object? insuranceEndDate = freezed,Object? legacyReviewRequired = null,Object? moduleReviews = null,}) {
  return _then(_MemberSettlement(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MemberType,applicationRevision: null == applicationRevision ? _self.applicationRevision : applicationRevision // ignore: cast_nullable_to_non_nullable
as int,operationsRevision: null == operationsRevision ? _self.operationsRevision : operationsRevision // ignore: cast_nullable_to_non_nullable
as int,documentsApproved: null == documentsApproved ? _self.documentsApproved : documentsApproved // ignore: cast_nullable_to_non_nullable
as bool,facilityPending: null == facilityPending ? _self.facilityPending : facilityPending // ignore: cast_nullable_to_non_nullable
as bool,insurancePending: null == insurancePending ? _self.insurancePending : insurancePending // ignore: cast_nullable_to_non_nullable
as bool,coursePending: null == coursePending ? _self.coursePending : coursePending // ignore: cast_nullable_to_non_nullable
as bool,giftPending: null == giftPending ? _self.giftPending : giftPending // ignore: cast_nullable_to_non_nullable
as bool,giftCard: freezed == giftCard ? _self.giftCard : giftCard // ignore: cast_nullable_to_non_nullable
as GiftSettlement?,facilityOrigin: freezed == facilityOrigin ? _self.facilityOrigin : facilityOrigin // ignore: cast_nullable_to_non_nullable
as MemberOrigin?,insuranceOrigin: freezed == insuranceOrigin ? _self.insuranceOrigin : insuranceOrigin // ignore: cast_nullable_to_non_nullable
as MemberOrigin?,courseOrigin: freezed == courseOrigin ? _self.courseOrigin : courseOrigin // ignore: cast_nullable_to_non_nullable
as MemberOrigin?,facilityEndDate: freezed == facilityEndDate ? _self.facilityEndDate : facilityEndDate // ignore: cast_nullable_to_non_nullable
as String?,insuranceEndDate: freezed == insuranceEndDate ? _self.insuranceEndDate : insuranceEndDate // ignore: cast_nullable_to_non_nullable
as String?,legacyReviewRequired: null == legacyReviewRequired ? _self.legacyReviewRequired : legacyReviewRequired // ignore: cast_nullable_to_non_nullable
as bool,moduleReviews: null == moduleReviews ? _self._moduleReviews : moduleReviews // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}

/// Create a copy of MemberSettlement
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GiftSettlementCopyWith<$Res>? get giftCard {
    if (_self.giftCard == null) {
    return null;
  }

  return $GiftSettlementCopyWith<$Res>(_self.giftCard!, (value) {
    return _then(_self.copyWith(giftCard: value));
  });
}/// Create a copy of MemberSettlement
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberOriginCopyWith<$Res>? get facilityOrigin {
    if (_self.facilityOrigin == null) {
    return null;
  }

  return $MemberOriginCopyWith<$Res>(_self.facilityOrigin!, (value) {
    return _then(_self.copyWith(facilityOrigin: value));
  });
}/// Create a copy of MemberSettlement
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberOriginCopyWith<$Res>? get insuranceOrigin {
    if (_self.insuranceOrigin == null) {
    return null;
  }

  return $MemberOriginCopyWith<$Res>(_self.insuranceOrigin!, (value) {
    return _then(_self.copyWith(insuranceOrigin: value));
  });
}/// Create a copy of MemberSettlement
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberOriginCopyWith<$Res>? get courseOrigin {
    if (_self.courseOrigin == null) {
    return null;
  }

  return $MemberOriginCopyWith<$Res>(_self.courseOrigin!, (value) {
    return _then(_self.copyWith(courseOrigin: value));
  });
}
}

/// @nodoc
mixin _$MemberPaymentEvent {

 String get eventId; DateTime get paidAt; String get actorName; String get note; String? get facilityKind;
/// Create a copy of MemberPaymentEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberPaymentEventCopyWith<MemberPaymentEvent> get copyWith => _$MemberPaymentEventCopyWithImpl<MemberPaymentEvent>(this as MemberPaymentEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberPaymentEvent&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.actorName, actorName) || other.actorName == actorName)&&(identical(other.note, note) || other.note == note)&&(identical(other.facilityKind, facilityKind) || other.facilityKind == facilityKind));
}


@override
int get hashCode => Object.hash(runtimeType,eventId,paidAt,actorName,note,facilityKind);

@override
String toString() {
  return 'MemberPaymentEvent(eventId: $eventId, paidAt: $paidAt, actorName: $actorName, note: $note, facilityKind: $facilityKind)';
}


}

/// @nodoc
abstract mixin class $MemberPaymentEventCopyWith<$Res>  {
  factory $MemberPaymentEventCopyWith(MemberPaymentEvent value, $Res Function(MemberPaymentEvent) _then) = _$MemberPaymentEventCopyWithImpl;
@useResult
$Res call({
 String eventId, DateTime paidAt, String actorName, String note, String? facilityKind
});




}
/// @nodoc
class _$MemberPaymentEventCopyWithImpl<$Res>
    implements $MemberPaymentEventCopyWith<$Res> {
  _$MemberPaymentEventCopyWithImpl(this._self, this._then);

  final MemberPaymentEvent _self;
  final $Res Function(MemberPaymentEvent) _then;

/// Create a copy of MemberPaymentEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? paidAt = null,Object? actorName = null,Object? note = null,Object? facilityKind = freezed,}) {
  return _then(_self.copyWith(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,paidAt: null == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime,actorName: null == actorName ? _self.actorName : actorName // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,facilityKind: freezed == facilityKind ? _self.facilityKind : facilityKind // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberPaymentEvent].
extension MemberPaymentEventPatterns on MemberPaymentEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberPaymentEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberPaymentEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberPaymentEvent value)  $default,){
final _that = this;
switch (_that) {
case _MemberPaymentEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberPaymentEvent value)?  $default,){
final _that = this;
switch (_that) {
case _MemberPaymentEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eventId,  DateTime paidAt,  String actorName,  String note,  String? facilityKind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberPaymentEvent() when $default != null:
return $default(_that.eventId,_that.paidAt,_that.actorName,_that.note,_that.facilityKind);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eventId,  DateTime paidAt,  String actorName,  String note,  String? facilityKind)  $default,) {final _that = this;
switch (_that) {
case _MemberPaymentEvent():
return $default(_that.eventId,_that.paidAt,_that.actorName,_that.note,_that.facilityKind);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eventId,  DateTime paidAt,  String actorName,  String note,  String? facilityKind)?  $default,) {final _that = this;
switch (_that) {
case _MemberPaymentEvent() when $default != null:
return $default(_that.eventId,_that.paidAt,_that.actorName,_that.note,_that.facilityKind);case _:
  return null;

}
}

}

/// @nodoc


class _MemberPaymentEvent extends MemberPaymentEvent {
  const _MemberPaymentEvent({required this.eventId, required this.paidAt, required this.actorName, required this.note, this.facilityKind}): super._();
  

@override final  String eventId;
@override final  DateTime paidAt;
@override final  String actorName;
@override final  String note;
@override final  String? facilityKind;

/// Create a copy of MemberPaymentEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberPaymentEventCopyWith<_MemberPaymentEvent> get copyWith => __$MemberPaymentEventCopyWithImpl<_MemberPaymentEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberPaymentEvent&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.actorName, actorName) || other.actorName == actorName)&&(identical(other.note, note) || other.note == note)&&(identical(other.facilityKind, facilityKind) || other.facilityKind == facilityKind));
}


@override
int get hashCode => Object.hash(runtimeType,eventId,paidAt,actorName,note,facilityKind);

@override
String toString() {
  return 'MemberPaymentEvent(eventId: $eventId, paidAt: $paidAt, actorName: $actorName, note: $note, facilityKind: $facilityKind)';
}


}

/// @nodoc
abstract mixin class _$MemberPaymentEventCopyWith<$Res> implements $MemberPaymentEventCopyWith<$Res> {
  factory _$MemberPaymentEventCopyWith(_MemberPaymentEvent value, $Res Function(_MemberPaymentEvent) _then) = __$MemberPaymentEventCopyWithImpl;
@override @useResult
$Res call({
 String eventId, DateTime paidAt, String actorName, String note, String? facilityKind
});




}
/// @nodoc
class __$MemberPaymentEventCopyWithImpl<$Res>
    implements _$MemberPaymentEventCopyWith<$Res> {
  __$MemberPaymentEventCopyWithImpl(this._self, this._then);

  final _MemberPaymentEvent _self;
  final $Res Function(_MemberPaymentEvent) _then;

/// Create a copy of MemberPaymentEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? paidAt = null,Object? actorName = null,Object? note = null,Object? facilityKind = freezed,}) {
  return _then(_MemberPaymentEvent(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,paidAt: null == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime,actorName: null == actorName ? _self.actorName : actorName // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,facilityKind: freezed == facilityKind ? _self.facilityKind : facilityKind // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$MemberPaymentDraft {

 bool get facility; bool get insurance; bool get course; String get note;
/// Create a copy of MemberPaymentDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberPaymentDraftCopyWith<MemberPaymentDraft> get copyWith => _$MemberPaymentDraftCopyWithImpl<MemberPaymentDraft>(this as MemberPaymentDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberPaymentDraft&&(identical(other.facility, facility) || other.facility == facility)&&(identical(other.insurance, insurance) || other.insurance == insurance)&&(identical(other.course, course) || other.course == course)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode => Object.hash(runtimeType,facility,insurance,course,note);

@override
String toString() {
  return 'MemberPaymentDraft(facility: $facility, insurance: $insurance, course: $course, note: $note)';
}


}

/// @nodoc
abstract mixin class $MemberPaymentDraftCopyWith<$Res>  {
  factory $MemberPaymentDraftCopyWith(MemberPaymentDraft value, $Res Function(MemberPaymentDraft) _then) = _$MemberPaymentDraftCopyWithImpl;
@useResult
$Res call({
 bool facility, bool insurance, bool course, String note
});




}
/// @nodoc
class _$MemberPaymentDraftCopyWithImpl<$Res>
    implements $MemberPaymentDraftCopyWith<$Res> {
  _$MemberPaymentDraftCopyWithImpl(this._self, this._then);

  final MemberPaymentDraft _self;
  final $Res Function(MemberPaymentDraft) _then;

/// Create a copy of MemberPaymentDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? facility = null,Object? insurance = null,Object? course = null,Object? note = null,}) {
  return _then(_self.copyWith(
facility: null == facility ? _self.facility : facility // ignore: cast_nullable_to_non_nullable
as bool,insurance: null == insurance ? _self.insurance : insurance // ignore: cast_nullable_to_non_nullable
as bool,course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as bool,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberPaymentDraft].
extension MemberPaymentDraftPatterns on MemberPaymentDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberPaymentDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberPaymentDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberPaymentDraft value)  $default,){
final _that = this;
switch (_that) {
case _MemberPaymentDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberPaymentDraft value)?  $default,){
final _that = this;
switch (_that) {
case _MemberPaymentDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool facility,  bool insurance,  bool course,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberPaymentDraft() when $default != null:
return $default(_that.facility,_that.insurance,_that.course,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool facility,  bool insurance,  bool course,  String note)  $default,) {final _that = this;
switch (_that) {
case _MemberPaymentDraft():
return $default(_that.facility,_that.insurance,_that.course,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool facility,  bool insurance,  bool course,  String note)?  $default,) {final _that = this;
switch (_that) {
case _MemberPaymentDraft() when $default != null:
return $default(_that.facility,_that.insurance,_that.course,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _MemberPaymentDraft extends MemberPaymentDraft {
  const _MemberPaymentDraft({this.facility = false, this.insurance = false, this.course = false, this.note = ""}): super._();
  

@override@JsonKey() final  bool facility;
@override@JsonKey() final  bool insurance;
@override@JsonKey() final  bool course;
@override@JsonKey() final  String note;

/// Create a copy of MemberPaymentDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberPaymentDraftCopyWith<_MemberPaymentDraft> get copyWith => __$MemberPaymentDraftCopyWithImpl<_MemberPaymentDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberPaymentDraft&&(identical(other.facility, facility) || other.facility == facility)&&(identical(other.insurance, insurance) || other.insurance == insurance)&&(identical(other.course, course) || other.course == course)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode => Object.hash(runtimeType,facility,insurance,course,note);

@override
String toString() {
  return 'MemberPaymentDraft(facility: $facility, insurance: $insurance, course: $course, note: $note)';
}


}

/// @nodoc
abstract mixin class _$MemberPaymentDraftCopyWith<$Res> implements $MemberPaymentDraftCopyWith<$Res> {
  factory _$MemberPaymentDraftCopyWith(_MemberPaymentDraft value, $Res Function(_MemberPaymentDraft) _then) = __$MemberPaymentDraftCopyWithImpl;
@override @useResult
$Res call({
 bool facility, bool insurance, bool course, String note
});




}
/// @nodoc
class __$MemberPaymentDraftCopyWithImpl<$Res>
    implements _$MemberPaymentDraftCopyWith<$Res> {
  __$MemberPaymentDraftCopyWithImpl(this._self, this._then);

  final _MemberPaymentDraft _self;
  final $Res Function(_MemberPaymentDraft) _then;

/// Create a copy of MemberPaymentDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? facility = null,Object? insurance = null,Object? course = null,Object? note = null,}) {
  return _then(_MemberPaymentDraft(
facility: null == facility ? _self.facility : facility // ignore: cast_nullable_to_non_nullable
as bool,insurance: null == insurance ? _self.insurance : insurance // ignore: cast_nullable_to_non_nullable
as bool,course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as bool,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$MemberHealth {

 int get applicationRevision; bool get healthy; int get revision; DateTime get confirmedAt;
/// Create a copy of MemberHealth
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberHealthCopyWith<MemberHealth> get copyWith => _$MemberHealthCopyWithImpl<MemberHealth>(this as MemberHealth, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberHealth&&(identical(other.applicationRevision, applicationRevision) || other.applicationRevision == applicationRevision)&&(identical(other.healthy, healthy) || other.healthy == healthy)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt));
}


@override
int get hashCode => Object.hash(runtimeType,applicationRevision,healthy,revision,confirmedAt);

@override
String toString() {
  return 'MemberHealth(applicationRevision: $applicationRevision, healthy: $healthy, revision: $revision, confirmedAt: $confirmedAt)';
}


}

/// @nodoc
abstract mixin class $MemberHealthCopyWith<$Res>  {
  factory $MemberHealthCopyWith(MemberHealth value, $Res Function(MemberHealth) _then) = _$MemberHealthCopyWithImpl;
@useResult
$Res call({
 int applicationRevision, bool healthy, int revision, DateTime confirmedAt
});




}
/// @nodoc
class _$MemberHealthCopyWithImpl<$Res>
    implements $MemberHealthCopyWith<$Res> {
  _$MemberHealthCopyWithImpl(this._self, this._then);

  final MemberHealth _self;
  final $Res Function(MemberHealth) _then;

/// Create a copy of MemberHealth
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? applicationRevision = null,Object? healthy = null,Object? revision = null,Object? confirmedAt = null,}) {
  return _then(_self.copyWith(
applicationRevision: null == applicationRevision ? _self.applicationRevision : applicationRevision // ignore: cast_nullable_to_non_nullable
as int,healthy: null == healthy ? _self.healthy : healthy // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,confirmedAt: null == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberHealth].
extension MemberHealthPatterns on MemberHealth {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberHealth value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberHealth() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberHealth value)  $default,){
final _that = this;
switch (_that) {
case _MemberHealth():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberHealth value)?  $default,){
final _that = this;
switch (_that) {
case _MemberHealth() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int applicationRevision,  bool healthy,  int revision,  DateTime confirmedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberHealth() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int applicationRevision,  bool healthy,  int revision,  DateTime confirmedAt)  $default,) {final _that = this;
switch (_that) {
case _MemberHealth():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int applicationRevision,  bool healthy,  int revision,  DateTime confirmedAt)?  $default,) {final _that = this;
switch (_that) {
case _MemberHealth() when $default != null:
return $default(_that.applicationRevision,_that.healthy,_that.revision,_that.confirmedAt);case _:
  return null;

}
}

}

/// @nodoc


class _MemberHealth implements MemberHealth {
  const _MemberHealth({required this.applicationRevision, required this.healthy, required this.revision, required this.confirmedAt});
  

@override final  int applicationRevision;
@override final  bool healthy;
@override final  int revision;
@override final  DateTime confirmedAt;

/// Create a copy of MemberHealth
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberHealthCopyWith<_MemberHealth> get copyWith => __$MemberHealthCopyWithImpl<_MemberHealth>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberHealth&&(identical(other.applicationRevision, applicationRevision) || other.applicationRevision == applicationRevision)&&(identical(other.healthy, healthy) || other.healthy == healthy)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt));
}


@override
int get hashCode => Object.hash(runtimeType,applicationRevision,healthy,revision,confirmedAt);

@override
String toString() {
  return 'MemberHealth(applicationRevision: $applicationRevision, healthy: $healthy, revision: $revision, confirmedAt: $confirmedAt)';
}


}

/// @nodoc
abstract mixin class _$MemberHealthCopyWith<$Res> implements $MemberHealthCopyWith<$Res> {
  factory _$MemberHealthCopyWith(_MemberHealth value, $Res Function(_MemberHealth) _then) = __$MemberHealthCopyWithImpl;
@override @useResult
$Res call({
 int applicationRevision, bool healthy, int revision, DateTime confirmedAt
});




}
/// @nodoc
class __$MemberHealthCopyWithImpl<$Res>
    implements _$MemberHealthCopyWith<$Res> {
  __$MemberHealthCopyWithImpl(this._self, this._then);

  final _MemberHealth _self;
  final $Res Function(_MemberHealth) _then;

/// Create a copy of MemberHealth
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? applicationRevision = null,Object? healthy = null,Object? revision = null,Object? confirmedAt = null,}) {
  return _then(_MemberHealth(
applicationRevision: null == applicationRevision ? _self.applicationRevision : applicationRevision // ignore: cast_nullable_to_non_nullable
as int,healthy: null == healthy ? _self.healthy : healthy // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,confirmedAt: null == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$MemberEligibility {

 String get memberId; String get loginNo; String get name; String? get nickname; MemberType get type; String get businessDate; int get applicationRevision; int get operationsRevision; bool get eligibleForPool; List<String> get issues; MemberHealth? get health;
/// Create a copy of MemberEligibility
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberEligibilityCopyWith<MemberEligibility> get copyWith => _$MemberEligibilityCopyWithImpl<MemberEligibility>(this as MemberEligibility, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberEligibility&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.loginNo, loginNo) || other.loginNo == loginNo)&&(identical(other.name, name) || other.name == name)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.type, type) || other.type == type)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.applicationRevision, applicationRevision) || other.applicationRevision == applicationRevision)&&(identical(other.operationsRevision, operationsRevision) || other.operationsRevision == operationsRevision)&&(identical(other.eligibleForPool, eligibleForPool) || other.eligibleForPool == eligibleForPool)&&const DeepCollectionEquality().equals(other.issues, issues)&&(identical(other.health, health) || other.health == health));
}


@override
int get hashCode => Object.hash(runtimeType,memberId,loginNo,name,nickname,type,businessDate,applicationRevision,operationsRevision,eligibleForPool,const DeepCollectionEquality().hash(issues),health);

@override
String toString() {
  return 'MemberEligibility(memberId: $memberId, loginNo: $loginNo, name: $name, nickname: $nickname, type: $type, businessDate: $businessDate, applicationRevision: $applicationRevision, operationsRevision: $operationsRevision, eligibleForPool: $eligibleForPool, issues: $issues, health: $health)';
}


}

/// @nodoc
abstract mixin class $MemberEligibilityCopyWith<$Res>  {
  factory $MemberEligibilityCopyWith(MemberEligibility value, $Res Function(MemberEligibility) _then) = _$MemberEligibilityCopyWithImpl;
@useResult
$Res call({
 String memberId, String loginNo, String name, String? nickname, MemberType type, String businessDate, int applicationRevision, int operationsRevision, bool eligibleForPool, List<String> issues, MemberHealth? health
});


$MemberHealthCopyWith<$Res>? get health;

}
/// @nodoc
class _$MemberEligibilityCopyWithImpl<$Res>
    implements $MemberEligibilityCopyWith<$Res> {
  _$MemberEligibilityCopyWithImpl(this._self, this._then);

  final MemberEligibility _self;
  final $Res Function(MemberEligibility) _then;

/// Create a copy of MemberEligibility
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? memberId = null,Object? loginNo = null,Object? name = null,Object? nickname = freezed,Object? type = null,Object? businessDate = null,Object? applicationRevision = null,Object? operationsRevision = null,Object? eligibleForPool = null,Object? issues = null,Object? health = freezed,}) {
  return _then(_self.copyWith(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,loginNo: null == loginNo ? _self.loginNo : loginNo // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MemberType,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,applicationRevision: null == applicationRevision ? _self.applicationRevision : applicationRevision // ignore: cast_nullable_to_non_nullable
as int,operationsRevision: null == operationsRevision ? _self.operationsRevision : operationsRevision // ignore: cast_nullable_to_non_nullable
as int,eligibleForPool: null == eligibleForPool ? _self.eligibleForPool : eligibleForPool // ignore: cast_nullable_to_non_nullable
as bool,issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as List<String>,health: freezed == health ? _self.health : health // ignore: cast_nullable_to_non_nullable
as MemberHealth?,
  ));
}
/// Create a copy of MemberEligibility
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberHealthCopyWith<$Res>? get health {
    if (_self.health == null) {
    return null;
  }

  return $MemberHealthCopyWith<$Res>(_self.health!, (value) {
    return _then(_self.copyWith(health: value));
  });
}
}


/// Adds pattern-matching-related methods to [MemberEligibility].
extension MemberEligibilityPatterns on MemberEligibility {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberEligibility value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberEligibility() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberEligibility value)  $default,){
final _that = this;
switch (_that) {
case _MemberEligibility():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberEligibility value)?  $default,){
final _that = this;
switch (_that) {
case _MemberEligibility() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String memberId,  String loginNo,  String name,  String? nickname,  MemberType type,  String businessDate,  int applicationRevision,  int operationsRevision,  bool eligibleForPool,  List<String> issues,  MemberHealth? health)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberEligibility() when $default != null:
return $default(_that.memberId,_that.loginNo,_that.name,_that.nickname,_that.type,_that.businessDate,_that.applicationRevision,_that.operationsRevision,_that.eligibleForPool,_that.issues,_that.health);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String memberId,  String loginNo,  String name,  String? nickname,  MemberType type,  String businessDate,  int applicationRevision,  int operationsRevision,  bool eligibleForPool,  List<String> issues,  MemberHealth? health)  $default,) {final _that = this;
switch (_that) {
case _MemberEligibility():
return $default(_that.memberId,_that.loginNo,_that.name,_that.nickname,_that.type,_that.businessDate,_that.applicationRevision,_that.operationsRevision,_that.eligibleForPool,_that.issues,_that.health);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String memberId,  String loginNo,  String name,  String? nickname,  MemberType type,  String businessDate,  int applicationRevision,  int operationsRevision,  bool eligibleForPool,  List<String> issues,  MemberHealth? health)?  $default,) {final _that = this;
switch (_that) {
case _MemberEligibility() when $default != null:
return $default(_that.memberId,_that.loginNo,_that.name,_that.nickname,_that.type,_that.businessDate,_that.applicationRevision,_that.operationsRevision,_that.eligibleForPool,_that.issues,_that.health);case _:
  return null;

}
}

}

/// @nodoc


class _MemberEligibility extends MemberEligibility {
  const _MemberEligibility({required this.memberId, required this.loginNo, required this.name, this.nickname, required this.type, required this.businessDate, required this.applicationRevision, required this.operationsRevision, required this.eligibleForPool, required final  List<String> issues, this.health}): _issues = issues,super._();
  

@override final  String memberId;
@override final  String loginNo;
@override final  String name;
@override final  String? nickname;
@override final  MemberType type;
@override final  String businessDate;
@override final  int applicationRevision;
@override final  int operationsRevision;
@override final  bool eligibleForPool;
 final  List<String> _issues;
@override List<String> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}

@override final  MemberHealth? health;

/// Create a copy of MemberEligibility
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberEligibilityCopyWith<_MemberEligibility> get copyWith => __$MemberEligibilityCopyWithImpl<_MemberEligibility>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberEligibility&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.loginNo, loginNo) || other.loginNo == loginNo)&&(identical(other.name, name) || other.name == name)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.type, type) || other.type == type)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.applicationRevision, applicationRevision) || other.applicationRevision == applicationRevision)&&(identical(other.operationsRevision, operationsRevision) || other.operationsRevision == operationsRevision)&&(identical(other.eligibleForPool, eligibleForPool) || other.eligibleForPool == eligibleForPool)&&const DeepCollectionEquality().equals(other._issues, _issues)&&(identical(other.health, health) || other.health == health));
}


@override
int get hashCode => Object.hash(runtimeType,memberId,loginNo,name,nickname,type,businessDate,applicationRevision,operationsRevision,eligibleForPool,const DeepCollectionEquality().hash(_issues),health);

@override
String toString() {
  return 'MemberEligibility(memberId: $memberId, loginNo: $loginNo, name: $name, nickname: $nickname, type: $type, businessDate: $businessDate, applicationRevision: $applicationRevision, operationsRevision: $operationsRevision, eligibleForPool: $eligibleForPool, issues: $issues, health: $health)';
}


}

/// @nodoc
abstract mixin class _$MemberEligibilityCopyWith<$Res> implements $MemberEligibilityCopyWith<$Res> {
  factory _$MemberEligibilityCopyWith(_MemberEligibility value, $Res Function(_MemberEligibility) _then) = __$MemberEligibilityCopyWithImpl;
@override @useResult
$Res call({
 String memberId, String loginNo, String name, String? nickname, MemberType type, String businessDate, int applicationRevision, int operationsRevision, bool eligibleForPool, List<String> issues, MemberHealth? health
});


@override $MemberHealthCopyWith<$Res>? get health;

}
/// @nodoc
class __$MemberEligibilityCopyWithImpl<$Res>
    implements _$MemberEligibilityCopyWith<$Res> {
  __$MemberEligibilityCopyWithImpl(this._self, this._then);

  final _MemberEligibility _self;
  final $Res Function(_MemberEligibility) _then;

/// Create a copy of MemberEligibility
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? memberId = null,Object? loginNo = null,Object? name = null,Object? nickname = freezed,Object? type = null,Object? businessDate = null,Object? applicationRevision = null,Object? operationsRevision = null,Object? eligibleForPool = null,Object? issues = null,Object? health = freezed,}) {
  return _then(_MemberEligibility(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,loginNo: null == loginNo ? _self.loginNo : loginNo // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MemberType,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,applicationRevision: null == applicationRevision ? _self.applicationRevision : applicationRevision // ignore: cast_nullable_to_non_nullable
as int,operationsRevision: null == operationsRevision ? _self.operationsRevision : operationsRevision // ignore: cast_nullable_to_non_nullable
as int,eligibleForPool: null == eligibleForPool ? _self.eligibleForPool : eligibleForPool // ignore: cast_nullable_to_non_nullable
as bool,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<String>,health: freezed == health ? _self.health : health // ignore: cast_nullable_to_non_nullable
as MemberHealth?,
  ));
}

/// Create a copy of MemberEligibility
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberHealthCopyWith<$Res>? get health {
    if (_self.health == null) {
    return null;
  }

  return $MemberHealthCopyWith<$Res>(_self.health!, (value) {
    return _then(_self.copyWith(health: value));
  });
}
}

/// @nodoc
mixin _$SchoolEvaluation {

 String get id; String get memberId; String get flightId; String get businessDate; int get flightNumber; String get studentName; String get loginNo; String get instructorName; String get subject; String get result; int get lessonMinutes; String get comments; DateTime get createdAt;
/// Create a copy of SchoolEvaluation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SchoolEvaluationCopyWith<SchoolEvaluation> get copyWith => _$SchoolEvaluationCopyWithImpl<SchoolEvaluation>(this as SchoolEvaluation, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SchoolEvaluation&&(identical(other.id, id) || other.id == id)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.flightId, flightId) || other.flightId == flightId)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.loginNo, loginNo) || other.loginNo == loginNo)&&(identical(other.instructorName, instructorName) || other.instructorName == instructorName)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.result, result) || other.result == result)&&(identical(other.lessonMinutes, lessonMinutes) || other.lessonMinutes == lessonMinutes)&&(identical(other.comments, comments) || other.comments == comments)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,memberId,flightId,businessDate,flightNumber,studentName,loginNo,instructorName,subject,result,lessonMinutes,comments,createdAt);

@override
String toString() {
  return 'SchoolEvaluation(id: $id, memberId: $memberId, flightId: $flightId, businessDate: $businessDate, flightNumber: $flightNumber, studentName: $studentName, loginNo: $loginNo, instructorName: $instructorName, subject: $subject, result: $result, lessonMinutes: $lessonMinutes, comments: $comments, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $SchoolEvaluationCopyWith<$Res>  {
  factory $SchoolEvaluationCopyWith(SchoolEvaluation value, $Res Function(SchoolEvaluation) _then) = _$SchoolEvaluationCopyWithImpl;
@useResult
$Res call({
 String id, String memberId, String flightId, String businessDate, int flightNumber, String studentName, String loginNo, String instructorName, String subject, String result, int lessonMinutes, String comments, DateTime createdAt
});




}
/// @nodoc
class _$SchoolEvaluationCopyWithImpl<$Res>
    implements $SchoolEvaluationCopyWith<$Res> {
  _$SchoolEvaluationCopyWithImpl(this._self, this._then);

  final SchoolEvaluation _self;
  final $Res Function(SchoolEvaluation) _then;

/// Create a copy of SchoolEvaluation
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
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SchoolEvaluation].
extension SchoolEvaluationPatterns on SchoolEvaluation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SchoolEvaluation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SchoolEvaluation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SchoolEvaluation value)  $default,){
final _that = this;
switch (_that) {
case _SchoolEvaluation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SchoolEvaluation value)?  $default,){
final _that = this;
switch (_that) {
case _SchoolEvaluation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String memberId,  String flightId,  String businessDate,  int flightNumber,  String studentName,  String loginNo,  String instructorName,  String subject,  String result,  int lessonMinutes,  String comments,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SchoolEvaluation() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String memberId,  String flightId,  String businessDate,  int flightNumber,  String studentName,  String loginNo,  String instructorName,  String subject,  String result,  int lessonMinutes,  String comments,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _SchoolEvaluation():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String memberId,  String flightId,  String businessDate,  int flightNumber,  String studentName,  String loginNo,  String instructorName,  String subject,  String result,  int lessonMinutes,  String comments,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _SchoolEvaluation() when $default != null:
return $default(_that.id,_that.memberId,_that.flightId,_that.businessDate,_that.flightNumber,_that.studentName,_that.loginNo,_that.instructorName,_that.subject,_that.result,_that.lessonMinutes,_that.comments,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _SchoolEvaluation implements SchoolEvaluation {
  const _SchoolEvaluation({required this.id, required this.memberId, required this.flightId, required this.businessDate, required this.flightNumber, required this.studentName, required this.loginNo, required this.instructorName, required this.subject, required this.result, required this.lessonMinutes, required this.comments, required this.createdAt});
  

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
@override final  String comments;
@override final  DateTime createdAt;

/// Create a copy of SchoolEvaluation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SchoolEvaluationCopyWith<_SchoolEvaluation> get copyWith => __$SchoolEvaluationCopyWithImpl<_SchoolEvaluation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SchoolEvaluation&&(identical(other.id, id) || other.id == id)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.flightId, flightId) || other.flightId == flightId)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.loginNo, loginNo) || other.loginNo == loginNo)&&(identical(other.instructorName, instructorName) || other.instructorName == instructorName)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.result, result) || other.result == result)&&(identical(other.lessonMinutes, lessonMinutes) || other.lessonMinutes == lessonMinutes)&&(identical(other.comments, comments) || other.comments == comments)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,memberId,flightId,businessDate,flightNumber,studentName,loginNo,instructorName,subject,result,lessonMinutes,comments,createdAt);

@override
String toString() {
  return 'SchoolEvaluation(id: $id, memberId: $memberId, flightId: $flightId, businessDate: $businessDate, flightNumber: $flightNumber, studentName: $studentName, loginNo: $loginNo, instructorName: $instructorName, subject: $subject, result: $result, lessonMinutes: $lessonMinutes, comments: $comments, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$SchoolEvaluationCopyWith<$Res> implements $SchoolEvaluationCopyWith<$Res> {
  factory _$SchoolEvaluationCopyWith(_SchoolEvaluation value, $Res Function(_SchoolEvaluation) _then) = __$SchoolEvaluationCopyWithImpl;
@override @useResult
$Res call({
 String id, String memberId, String flightId, String businessDate, int flightNumber, String studentName, String loginNo, String instructorName, String subject, String result, int lessonMinutes, String comments, DateTime createdAt
});




}
/// @nodoc
class __$SchoolEvaluationCopyWithImpl<$Res>
    implements _$SchoolEvaluationCopyWith<$Res> {
  __$SchoolEvaluationCopyWithImpl(this._self, this._then);

  final _SchoolEvaluation _self;
  final $Res Function(_SchoolEvaluation) _then;

/// Create a copy of SchoolEvaluation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? memberId = null,Object? flightId = null,Object? businessDate = null,Object? flightNumber = null,Object? studentName = null,Object? loginNo = null,Object? instructorName = null,Object? subject = null,Object? result = null,Object? lessonMinutes = null,Object? comments = null,Object? createdAt = null,}) {
  return _then(_SchoolEvaluation(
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
as DateTime,
  ));
}


}

/// @nodoc
mixin _$SchoolEvaluationCandidate {

 String get flightId; String get businessDate; int get flightNumber; String get subject; int get revision;
/// Create a copy of SchoolEvaluationCandidate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SchoolEvaluationCandidateCopyWith<SchoolEvaluationCandidate> get copyWith => _$SchoolEvaluationCandidateCopyWithImpl<SchoolEvaluationCandidate>(this as SchoolEvaluationCandidate, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SchoolEvaluationCandidate&&(identical(other.flightId, flightId) || other.flightId == flightId)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,flightId,businessDate,flightNumber,subject,revision);

@override
String toString() {
  return 'SchoolEvaluationCandidate(flightId: $flightId, businessDate: $businessDate, flightNumber: $flightNumber, subject: $subject, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $SchoolEvaluationCandidateCopyWith<$Res>  {
  factory $SchoolEvaluationCandidateCopyWith(SchoolEvaluationCandidate value, $Res Function(SchoolEvaluationCandidate) _then) = _$SchoolEvaluationCandidateCopyWithImpl;
@useResult
$Res call({
 String flightId, String businessDate, int flightNumber, String subject, int revision
});




}
/// @nodoc
class _$SchoolEvaluationCandidateCopyWithImpl<$Res>
    implements $SchoolEvaluationCandidateCopyWith<$Res> {
  _$SchoolEvaluationCandidateCopyWithImpl(this._self, this._then);

  final SchoolEvaluationCandidate _self;
  final $Res Function(SchoolEvaluationCandidate) _then;

/// Create a copy of SchoolEvaluationCandidate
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


/// Adds pattern-matching-related methods to [SchoolEvaluationCandidate].
extension SchoolEvaluationCandidatePatterns on SchoolEvaluationCandidate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SchoolEvaluationCandidate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SchoolEvaluationCandidate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SchoolEvaluationCandidate value)  $default,){
final _that = this;
switch (_that) {
case _SchoolEvaluationCandidate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SchoolEvaluationCandidate value)?  $default,){
final _that = this;
switch (_that) {
case _SchoolEvaluationCandidate() when $default != null:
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
case _SchoolEvaluationCandidate() when $default != null:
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
case _SchoolEvaluationCandidate():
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
case _SchoolEvaluationCandidate() when $default != null:
return $default(_that.flightId,_that.businessDate,_that.flightNumber,_that.subject,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _SchoolEvaluationCandidate implements SchoolEvaluationCandidate {
  const _SchoolEvaluationCandidate({required this.flightId, required this.businessDate, required this.flightNumber, required this.subject, required this.revision});
  

@override final  String flightId;
@override final  String businessDate;
@override final  int flightNumber;
@override final  String subject;
@override final  int revision;

/// Create a copy of SchoolEvaluationCandidate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SchoolEvaluationCandidateCopyWith<_SchoolEvaluationCandidate> get copyWith => __$SchoolEvaluationCandidateCopyWithImpl<_SchoolEvaluationCandidate>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SchoolEvaluationCandidate&&(identical(other.flightId, flightId) || other.flightId == flightId)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,flightId,businessDate,flightNumber,subject,revision);

@override
String toString() {
  return 'SchoolEvaluationCandidate(flightId: $flightId, businessDate: $businessDate, flightNumber: $flightNumber, subject: $subject, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$SchoolEvaluationCandidateCopyWith<$Res> implements $SchoolEvaluationCandidateCopyWith<$Res> {
  factory _$SchoolEvaluationCandidateCopyWith(_SchoolEvaluationCandidate value, $Res Function(_SchoolEvaluationCandidate) _then) = __$SchoolEvaluationCandidateCopyWithImpl;
@override @useResult
$Res call({
 String flightId, String businessDate, int flightNumber, String subject, int revision
});




}
/// @nodoc
class __$SchoolEvaluationCandidateCopyWithImpl<$Res>
    implements _$SchoolEvaluationCandidateCopyWith<$Res> {
  __$SchoolEvaluationCandidateCopyWithImpl(this._self, this._then);

  final _SchoolEvaluationCandidate _self;
  final $Res Function(_SchoolEvaluationCandidate) _then;

/// Create a copy of SchoolEvaluationCandidate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flightId = null,Object? businessDate = null,Object? flightNumber = null,Object? subject = null,Object? revision = null,}) {
  return _then(_SchoolEvaluationCandidate(
flightId: null == flightId ? _self.flightId : flightId // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,flightNumber: null == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as int,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$SchoolEvaluationDraft {

 String? get flightId; String get subject; String get result; int? get minutes; String get comments;
/// Create a copy of SchoolEvaluationDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SchoolEvaluationDraftCopyWith<SchoolEvaluationDraft> get copyWith => _$SchoolEvaluationDraftCopyWithImpl<SchoolEvaluationDraft>(this as SchoolEvaluationDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SchoolEvaluationDraft&&(identical(other.flightId, flightId) || other.flightId == flightId)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.result, result) || other.result == result)&&(identical(other.minutes, minutes) || other.minutes == minutes)&&(identical(other.comments, comments) || other.comments == comments));
}


@override
int get hashCode => Object.hash(runtimeType,flightId,subject,result,minutes,comments);

@override
String toString() {
  return 'SchoolEvaluationDraft(flightId: $flightId, subject: $subject, result: $result, minutes: $minutes, comments: $comments)';
}


}

/// @nodoc
abstract mixin class $SchoolEvaluationDraftCopyWith<$Res>  {
  factory $SchoolEvaluationDraftCopyWith(SchoolEvaluationDraft value, $Res Function(SchoolEvaluationDraft) _then) = _$SchoolEvaluationDraftCopyWithImpl;
@useResult
$Res call({
 String? flightId, String subject, String result, int? minutes, String comments
});




}
/// @nodoc
class _$SchoolEvaluationDraftCopyWithImpl<$Res>
    implements $SchoolEvaluationDraftCopyWith<$Res> {
  _$SchoolEvaluationDraftCopyWithImpl(this._self, this._then);

  final SchoolEvaluationDraft _self;
  final $Res Function(SchoolEvaluationDraft) _then;

/// Create a copy of SchoolEvaluationDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flightId = freezed,Object? subject = null,Object? result = null,Object? minutes = freezed,Object? comments = null,}) {
  return _then(_self.copyWith(
flightId: freezed == flightId ? _self.flightId : flightId // ignore: cast_nullable_to_non_nullable
as String?,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String,minutes: freezed == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int?,comments: null == comments ? _self.comments : comments // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SchoolEvaluationDraft].
extension SchoolEvaluationDraftPatterns on SchoolEvaluationDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SchoolEvaluationDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SchoolEvaluationDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SchoolEvaluationDraft value)  $default,){
final _that = this;
switch (_that) {
case _SchoolEvaluationDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SchoolEvaluationDraft value)?  $default,){
final _that = this;
switch (_that) {
case _SchoolEvaluationDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? flightId,  String subject,  String result,  int? minutes,  String comments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SchoolEvaluationDraft() when $default != null:
return $default(_that.flightId,_that.subject,_that.result,_that.minutes,_that.comments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? flightId,  String subject,  String result,  int? minutes,  String comments)  $default,) {final _that = this;
switch (_that) {
case _SchoolEvaluationDraft():
return $default(_that.flightId,_that.subject,_that.result,_that.minutes,_that.comments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? flightId,  String subject,  String result,  int? minutes,  String comments)?  $default,) {final _that = this;
switch (_that) {
case _SchoolEvaluationDraft() when $default != null:
return $default(_that.flightId,_that.subject,_that.result,_that.minutes,_that.comments);case _:
  return null;

}
}

}

/// @nodoc


class _SchoolEvaluationDraft extends SchoolEvaluationDraft {
  const _SchoolEvaluationDraft({this.flightId, this.subject = "", this.result = "", this.minutes, this.comments = ""}): super._();
  

@override final  String? flightId;
@override@JsonKey() final  String subject;
@override@JsonKey() final  String result;
@override final  int? minutes;
@override@JsonKey() final  String comments;

/// Create a copy of SchoolEvaluationDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SchoolEvaluationDraftCopyWith<_SchoolEvaluationDraft> get copyWith => __$SchoolEvaluationDraftCopyWithImpl<_SchoolEvaluationDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SchoolEvaluationDraft&&(identical(other.flightId, flightId) || other.flightId == flightId)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.result, result) || other.result == result)&&(identical(other.minutes, minutes) || other.minutes == minutes)&&(identical(other.comments, comments) || other.comments == comments));
}


@override
int get hashCode => Object.hash(runtimeType,flightId,subject,result,minutes,comments);

@override
String toString() {
  return 'SchoolEvaluationDraft(flightId: $flightId, subject: $subject, result: $result, minutes: $minutes, comments: $comments)';
}


}

/// @nodoc
abstract mixin class _$SchoolEvaluationDraftCopyWith<$Res> implements $SchoolEvaluationDraftCopyWith<$Res> {
  factory _$SchoolEvaluationDraftCopyWith(_SchoolEvaluationDraft value, $Res Function(_SchoolEvaluationDraft) _then) = __$SchoolEvaluationDraftCopyWithImpl;
@override @useResult
$Res call({
 String? flightId, String subject, String result, int? minutes, String comments
});




}
/// @nodoc
class __$SchoolEvaluationDraftCopyWithImpl<$Res>
    implements _$SchoolEvaluationDraftCopyWith<$Res> {
  __$SchoolEvaluationDraftCopyWithImpl(this._self, this._then);

  final _SchoolEvaluationDraft _self;
  final $Res Function(_SchoolEvaluationDraft) _then;

/// Create a copy of SchoolEvaluationDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flightId = freezed,Object? subject = null,Object? result = null,Object? minutes = freezed,Object? comments = null,}) {
  return _then(_SchoolEvaluationDraft(
flightId: freezed == flightId ? _self.flightId : flightId // ignore: cast_nullable_to_non_nullable
as String?,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String,minutes: freezed == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int?,comments: null == comments ? _self.comments : comments // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$Paged<T> {

 List<T> get items; int get page; int get total;
/// Create a copy of Paged
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PagedCopyWith<T, Paged<T>> get copyWith => _$PagedCopyWithImpl<T, Paged<T>>(this as Paged<T>, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Paged<T>&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.page, page) || other.page == page)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),page,total);

@override
String toString() {
  return 'Paged<$T>(items: $items, page: $page, total: $total)';
}


}

/// @nodoc
abstract mixin class $PagedCopyWith<T,$Res>  {
  factory $PagedCopyWith(Paged<T> value, $Res Function(Paged<T>) _then) = _$PagedCopyWithImpl;
@useResult
$Res call({
 List<T> items, int page, int total
});




}
/// @nodoc
class _$PagedCopyWithImpl<T,$Res>
    implements $PagedCopyWith<T, $Res> {
  _$PagedCopyWithImpl(this._self, this._then);

  final Paged<T> _self;
  final $Res Function(Paged<T>) _then;

/// Create a copy of Paged
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? page = null,Object? total = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<T>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Paged].
extension PagedPatterns<T> on Paged<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Paged<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Paged() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Paged<T> value)  $default,){
final _that = this;
switch (_that) {
case _Paged():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Paged<T> value)?  $default,){
final _that = this;
switch (_that) {
case _Paged() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<T> items,  int page,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Paged() when $default != null:
return $default(_that.items,_that.page,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<T> items,  int page,  int total)  $default,) {final _that = this;
switch (_that) {
case _Paged():
return $default(_that.items,_that.page,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<T> items,  int page,  int total)?  $default,) {final _that = this;
switch (_that) {
case _Paged() when $default != null:
return $default(_that.items,_that.page,_that.total);case _:
  return null;

}
}

}

/// @nodoc


class _Paged<T> extends Paged<T> {
  const _Paged({required final  List<T> items, required this.page, required this.total}): _items = items,super._();
  

 final  List<T> _items;
@override List<T> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int page;
@override final  int total;

/// Create a copy of Paged
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PagedCopyWith<T, _Paged<T>> get copyWith => __$PagedCopyWithImpl<T, _Paged<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Paged<T>&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.page, page) || other.page == page)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),page,total);

@override
String toString() {
  return 'Paged<$T>(items: $items, page: $page, total: $total)';
}


}

/// @nodoc
abstract mixin class _$PagedCopyWith<T,$Res> implements $PagedCopyWith<T, $Res> {
  factory _$PagedCopyWith(_Paged<T> value, $Res Function(_Paged<T>) _then) = __$PagedCopyWithImpl;
@override @useResult
$Res call({
 List<T> items, int page, int total
});




}
/// @nodoc
class __$PagedCopyWithImpl<T,$Res>
    implements _$PagedCopyWith<T, $Res> {
  __$PagedCopyWithImpl(this._self, this._then);

  final _Paged<T> _self;
  final $Res Function(_Paged<T>) _then;

/// Create a copy of Paged
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? page = null,Object? total = null,}) {
  return _then(_Paged<T>(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<T>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
