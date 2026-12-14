// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingSummary {

 String get bookingId; int get loadId; String get planeNo; String get customerName; String? get birthday; String? get email; String? get phone; double? get weight; int get bookingStatus; int get changeCount; int get cameraCount; String get groupId; String? get groupName; BookingSection get section; int get revision; DateTime get startAt; DateTime get endAt;
/// Create a copy of BookingSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingSummaryCopyWith<BookingSummary> get copyWith => _$BookingSummaryCopyWithImpl<BookingSummary>(this as BookingSummary, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingSummary&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.loadId, loadId) || other.loadId == loadId)&&(identical(other.planeNo, planeNo) || other.planeNo == planeNo)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.birthday, birthday) || other.birthday == birthday)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.bookingStatus, bookingStatus) || other.bookingStatus == bookingStatus)&&(identical(other.changeCount, changeCount) || other.changeCount == changeCount)&&(identical(other.cameraCount, cameraCount) || other.cameraCount == cameraCount)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.section, section) || other.section == section)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt));
}


@override
int get hashCode => Object.hash(runtimeType,bookingId,loadId,planeNo,customerName,birthday,email,phone,weight,bookingStatus,changeCount,cameraCount,groupId,groupName,section,revision,startAt,endAt);

@override
String toString() {
  return 'BookingSummary(bookingId: $bookingId, loadId: $loadId, planeNo: $planeNo, customerName: $customerName, birthday: $birthday, email: $email, phone: $phone, weight: $weight, bookingStatus: $bookingStatus, changeCount: $changeCount, cameraCount: $cameraCount, groupId: $groupId, groupName: $groupName, section: $section, revision: $revision, startAt: $startAt, endAt: $endAt)';
}


}

/// @nodoc
abstract mixin class $BookingSummaryCopyWith<$Res>  {
  factory $BookingSummaryCopyWith(BookingSummary value, $Res Function(BookingSummary) _then) = _$BookingSummaryCopyWithImpl;
@useResult
$Res call({
 String bookingId, int loadId, String planeNo, String customerName, String? birthday, String? email, String? phone, double? weight, int bookingStatus, int changeCount, int cameraCount, String groupId, String? groupName, BookingSection section, int revision, DateTime startAt, DateTime endAt
});




}
/// @nodoc
class _$BookingSummaryCopyWithImpl<$Res>
    implements $BookingSummaryCopyWith<$Res> {
  _$BookingSummaryCopyWithImpl(this._self, this._then);

  final BookingSummary _self;
  final $Res Function(BookingSummary) _then;

/// Create a copy of BookingSummary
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
as BookingSection,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingSummary].
extension BookingSummaryPatterns on BookingSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingSummary value)  $default,){
final _that = this;
switch (_that) {
case _BookingSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingSummary value)?  $default,){
final _that = this;
switch (_that) {
case _BookingSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String bookingId,  int loadId,  String planeNo,  String customerName,  String? birthday,  String? email,  String? phone,  double? weight,  int bookingStatus,  int changeCount,  int cameraCount,  String groupId,  String? groupName,  BookingSection section,  int revision,  DateTime startAt,  DateTime endAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingSummary() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String bookingId,  int loadId,  String planeNo,  String customerName,  String? birthday,  String? email,  String? phone,  double? weight,  int bookingStatus,  int changeCount,  int cameraCount,  String groupId,  String? groupName,  BookingSection section,  int revision,  DateTime startAt,  DateTime endAt)  $default,) {final _that = this;
switch (_that) {
case _BookingSummary():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String bookingId,  int loadId,  String planeNo,  String customerName,  String? birthday,  String? email,  String? phone,  double? weight,  int bookingStatus,  int changeCount,  int cameraCount,  String groupId,  String? groupName,  BookingSection section,  int revision,  DateTime startAt,  DateTime endAt)?  $default,) {final _that = this;
switch (_that) {
case _BookingSummary() when $default != null:
return $default(_that.bookingId,_that.loadId,_that.planeNo,_that.customerName,_that.birthday,_that.email,_that.phone,_that.weight,_that.bookingStatus,_that.changeCount,_that.cameraCount,_that.groupId,_that.groupName,_that.section,_that.revision,_that.startAt,_that.endAt);case _:
  return null;

}
}

}

/// @nodoc


class _BookingSummary extends BookingSummary {
  const _BookingSummary({required this.bookingId, required this.loadId, required this.planeNo, required this.customerName, this.birthday, this.email, this.phone, this.weight, required this.bookingStatus, required this.changeCount, required this.cameraCount, required this.groupId, this.groupName, required this.section, required this.revision, required this.startAt, required this.endAt}): super._();
  

@override final  String bookingId;
@override final  int loadId;
@override final  String planeNo;
@override final  String customerName;
@override final  String? birthday;
@override final  String? email;
@override final  String? phone;
@override final  double? weight;
@override final  int bookingStatus;
@override final  int changeCount;
@override final  int cameraCount;
@override final  String groupId;
@override final  String? groupName;
@override final  BookingSection section;
@override final  int revision;
@override final  DateTime startAt;
@override final  DateTime endAt;

/// Create a copy of BookingSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingSummaryCopyWith<_BookingSummary> get copyWith => __$BookingSummaryCopyWithImpl<_BookingSummary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingSummary&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.loadId, loadId) || other.loadId == loadId)&&(identical(other.planeNo, planeNo) || other.planeNo == planeNo)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.birthday, birthday) || other.birthday == birthday)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.bookingStatus, bookingStatus) || other.bookingStatus == bookingStatus)&&(identical(other.changeCount, changeCount) || other.changeCount == changeCount)&&(identical(other.cameraCount, cameraCount) || other.cameraCount == cameraCount)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.section, section) || other.section == section)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt));
}


@override
int get hashCode => Object.hash(runtimeType,bookingId,loadId,planeNo,customerName,birthday,email,phone,weight,bookingStatus,changeCount,cameraCount,groupId,groupName,section,revision,startAt,endAt);

@override
String toString() {
  return 'BookingSummary(bookingId: $bookingId, loadId: $loadId, planeNo: $planeNo, customerName: $customerName, birthday: $birthday, email: $email, phone: $phone, weight: $weight, bookingStatus: $bookingStatus, changeCount: $changeCount, cameraCount: $cameraCount, groupId: $groupId, groupName: $groupName, section: $section, revision: $revision, startAt: $startAt, endAt: $endAt)';
}


}

/// @nodoc
abstract mixin class _$BookingSummaryCopyWith<$Res> implements $BookingSummaryCopyWith<$Res> {
  factory _$BookingSummaryCopyWith(_BookingSummary value, $Res Function(_BookingSummary) _then) = __$BookingSummaryCopyWithImpl;
@override @useResult
$Res call({
 String bookingId, int loadId, String planeNo, String customerName, String? birthday, String? email, String? phone, double? weight, int bookingStatus, int changeCount, int cameraCount, String groupId, String? groupName, BookingSection section, int revision, DateTime startAt, DateTime endAt
});




}
/// @nodoc
class __$BookingSummaryCopyWithImpl<$Res>
    implements _$BookingSummaryCopyWith<$Res> {
  __$BookingSummaryCopyWithImpl(this._self, this._then);

  final _BookingSummary _self;
  final $Res Function(_BookingSummary) _then;

/// Create a copy of BookingSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? loadId = null,Object? planeNo = null,Object? customerName = null,Object? birthday = freezed,Object? email = freezed,Object? phone = freezed,Object? weight = freezed,Object? bookingStatus = null,Object? changeCount = null,Object? cameraCount = null,Object? groupId = null,Object? groupName = freezed,Object? section = null,Object? revision = null,Object? startAt = null,Object? endAt = null,}) {
  return _then(_BookingSummary(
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
as BookingSection,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$ReserverInfo {

/// 1 双人伞（含手持摄影），2 双人伞（不含手持摄影）。
 int get course; int get cameraNumber; String get userName; String? get userNameKana; String? get phone; String? get email;/// 1 男 / 2 女。
 int? get gender;/// `yyyy-MM-dd`。
 String? get birthDate; double? get height; double? get weight; String? get bloodType; String? get postalCode; String? get address; String? get emergencyContactName; String? get emergencyContactPhone;/// 1 朋友 / 2 亲人 / 3 同事 / 4 其他。
 int? get emergencyContactRelationship; String? get emergencyContactAddress;/// 1 私家车 / 2 公共交通。
 int? get transport;/// 备注（BB 字段名沿用 `otherDisease`）。
 String? get otherDisease;
/// Create a copy of ReserverInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReserverInfoCopyWith<ReserverInfo> get copyWith => _$ReserverInfoCopyWithImpl<ReserverInfo>(this as ReserverInfo, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReserverInfo&&(identical(other.course, course) || other.course == course)&&(identical(other.cameraNumber, cameraNumber) || other.cameraNumber == cameraNumber)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userNameKana, userNameKana) || other.userNameKana == userNameKana)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.bloodType, bloodType) || other.bloodType == bloodType)&&(identical(other.postalCode, postalCode) || other.postalCode == postalCode)&&(identical(other.address, address) || other.address == address)&&(identical(other.emergencyContactName, emergencyContactName) || other.emergencyContactName == emergencyContactName)&&(identical(other.emergencyContactPhone, emergencyContactPhone) || other.emergencyContactPhone == emergencyContactPhone)&&(identical(other.emergencyContactRelationship, emergencyContactRelationship) || other.emergencyContactRelationship == emergencyContactRelationship)&&(identical(other.emergencyContactAddress, emergencyContactAddress) || other.emergencyContactAddress == emergencyContactAddress)&&(identical(other.transport, transport) || other.transport == transport)&&(identical(other.otherDisease, otherDisease) || other.otherDisease == otherDisease));
}


@override
int get hashCode => Object.hashAll([runtimeType,course,cameraNumber,userName,userNameKana,phone,email,gender,birthDate,height,weight,bloodType,postalCode,address,emergencyContactName,emergencyContactPhone,emergencyContactRelationship,emergencyContactAddress,transport,otherDisease]);

@override
String toString() {
  return 'ReserverInfo(course: $course, cameraNumber: $cameraNumber, userName: $userName, userNameKana: $userNameKana, phone: $phone, email: $email, gender: $gender, birthDate: $birthDate, height: $height, weight: $weight, bloodType: $bloodType, postalCode: $postalCode, address: $address, emergencyContactName: $emergencyContactName, emergencyContactPhone: $emergencyContactPhone, emergencyContactRelationship: $emergencyContactRelationship, emergencyContactAddress: $emergencyContactAddress, transport: $transport, otherDisease: $otherDisease)';
}


}

/// @nodoc
abstract mixin class $ReserverInfoCopyWith<$Res>  {
  factory $ReserverInfoCopyWith(ReserverInfo value, $Res Function(ReserverInfo) _then) = _$ReserverInfoCopyWithImpl;
@useResult
$Res call({
 int course, int cameraNumber, String userName, String? userNameKana, String? phone, String? email, int? gender, String? birthDate, double? height, double? weight, String? bloodType, String? postalCode, String? address, String? emergencyContactName, String? emergencyContactPhone, int? emergencyContactRelationship, String? emergencyContactAddress, int? transport, String? otherDisease
});




}
/// @nodoc
class _$ReserverInfoCopyWithImpl<$Res>
    implements $ReserverInfoCopyWith<$Res> {
  _$ReserverInfoCopyWithImpl(this._self, this._then);

  final ReserverInfo _self;
  final $Res Function(ReserverInfo) _then;

/// Create a copy of ReserverInfo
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


/// Adds pattern-matching-related methods to [ReserverInfo].
extension ReserverInfoPatterns on ReserverInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReserverInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReserverInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReserverInfo value)  $default,){
final _that = this;
switch (_that) {
case _ReserverInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReserverInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ReserverInfo() when $default != null:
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
case _ReserverInfo() when $default != null:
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
case _ReserverInfo():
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
case _ReserverInfo() when $default != null:
return $default(_that.course,_that.cameraNumber,_that.userName,_that.userNameKana,_that.phone,_that.email,_that.gender,_that.birthDate,_that.height,_that.weight,_that.bloodType,_that.postalCode,_that.address,_that.emergencyContactName,_that.emergencyContactPhone,_that.emergencyContactRelationship,_that.emergencyContactAddress,_that.transport,_that.otherDisease);case _:
  return null;

}
}

}

/// @nodoc


class _ReserverInfo implements ReserverInfo {
  const _ReserverInfo({required this.course, required this.cameraNumber, required this.userName, this.userNameKana, this.phone, this.email, this.gender, this.birthDate, this.height, this.weight, this.bloodType, this.postalCode, this.address, this.emergencyContactName, this.emergencyContactPhone, this.emergencyContactRelationship, this.emergencyContactAddress, this.transport, this.otherDisease});
  

/// 1 双人伞（含手持摄影），2 双人伞（不含手持摄影）。
@override final  int course;
@override final  int cameraNumber;
@override final  String userName;
@override final  String? userNameKana;
@override final  String? phone;
@override final  String? email;
/// 1 男 / 2 女。
@override final  int? gender;
/// `yyyy-MM-dd`。
@override final  String? birthDate;
@override final  double? height;
@override final  double? weight;
@override final  String? bloodType;
@override final  String? postalCode;
@override final  String? address;
@override final  String? emergencyContactName;
@override final  String? emergencyContactPhone;
/// 1 朋友 / 2 亲人 / 3 同事 / 4 其他。
@override final  int? emergencyContactRelationship;
@override final  String? emergencyContactAddress;
/// 1 私家车 / 2 公共交通。
@override final  int? transport;
/// 备注（BB 字段名沿用 `otherDisease`）。
@override final  String? otherDisease;

/// Create a copy of ReserverInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReserverInfoCopyWith<_ReserverInfo> get copyWith => __$ReserverInfoCopyWithImpl<_ReserverInfo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReserverInfo&&(identical(other.course, course) || other.course == course)&&(identical(other.cameraNumber, cameraNumber) || other.cameraNumber == cameraNumber)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userNameKana, userNameKana) || other.userNameKana == userNameKana)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.bloodType, bloodType) || other.bloodType == bloodType)&&(identical(other.postalCode, postalCode) || other.postalCode == postalCode)&&(identical(other.address, address) || other.address == address)&&(identical(other.emergencyContactName, emergencyContactName) || other.emergencyContactName == emergencyContactName)&&(identical(other.emergencyContactPhone, emergencyContactPhone) || other.emergencyContactPhone == emergencyContactPhone)&&(identical(other.emergencyContactRelationship, emergencyContactRelationship) || other.emergencyContactRelationship == emergencyContactRelationship)&&(identical(other.emergencyContactAddress, emergencyContactAddress) || other.emergencyContactAddress == emergencyContactAddress)&&(identical(other.transport, transport) || other.transport == transport)&&(identical(other.otherDisease, otherDisease) || other.otherDisease == otherDisease));
}


@override
int get hashCode => Object.hashAll([runtimeType,course,cameraNumber,userName,userNameKana,phone,email,gender,birthDate,height,weight,bloodType,postalCode,address,emergencyContactName,emergencyContactPhone,emergencyContactRelationship,emergencyContactAddress,transport,otherDisease]);

@override
String toString() {
  return 'ReserverInfo(course: $course, cameraNumber: $cameraNumber, userName: $userName, userNameKana: $userNameKana, phone: $phone, email: $email, gender: $gender, birthDate: $birthDate, height: $height, weight: $weight, bloodType: $bloodType, postalCode: $postalCode, address: $address, emergencyContactName: $emergencyContactName, emergencyContactPhone: $emergencyContactPhone, emergencyContactRelationship: $emergencyContactRelationship, emergencyContactAddress: $emergencyContactAddress, transport: $transport, otherDisease: $otherDisease)';
}


}

/// @nodoc
abstract mixin class _$ReserverInfoCopyWith<$Res> implements $ReserverInfoCopyWith<$Res> {
  factory _$ReserverInfoCopyWith(_ReserverInfo value, $Res Function(_ReserverInfo) _then) = __$ReserverInfoCopyWithImpl;
@override @useResult
$Res call({
 int course, int cameraNumber, String userName, String? userNameKana, String? phone, String? email, int? gender, String? birthDate, double? height, double? weight, String? bloodType, String? postalCode, String? address, String? emergencyContactName, String? emergencyContactPhone, int? emergencyContactRelationship, String? emergencyContactAddress, int? transport, String? otherDisease
});




}
/// @nodoc
class __$ReserverInfoCopyWithImpl<$Res>
    implements _$ReserverInfoCopyWith<$Res> {
  __$ReserverInfoCopyWithImpl(this._self, this._then);

  final _ReserverInfo _self;
  final $Res Function(_ReserverInfo) _then;

/// Create a copy of ReserverInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? course = null,Object? cameraNumber = null,Object? userName = null,Object? userNameKana = freezed,Object? phone = freezed,Object? email = freezed,Object? gender = freezed,Object? birthDate = freezed,Object? height = freezed,Object? weight = freezed,Object? bloodType = freezed,Object? postalCode = freezed,Object? address = freezed,Object? emergencyContactName = freezed,Object? emergencyContactPhone = freezed,Object? emergencyContactRelationship = freezed,Object? emergencyContactAddress = freezed,Object? transport = freezed,Object? otherDisease = freezed,}) {
  return _then(_ReserverInfo(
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
mixin _$BookingDetails {

 BookingSummary get booking; ReserverInfo get info; int? get billingAmount; int? get depositAmount;/// 1 未支付 / 2 已支付 / 3 退款中 / 4 已退款。
 int? get depositStatus; bool get cancelDisabled;
/// Create a copy of BookingDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingDetailsCopyWith<BookingDetails> get copyWith => _$BookingDetailsCopyWithImpl<BookingDetails>(this as BookingDetails, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingDetails&&(identical(other.booking, booking) || other.booking == booking)&&(identical(other.info, info) || other.info == info)&&(identical(other.billingAmount, billingAmount) || other.billingAmount == billingAmount)&&(identical(other.depositAmount, depositAmount) || other.depositAmount == depositAmount)&&(identical(other.depositStatus, depositStatus) || other.depositStatus == depositStatus)&&(identical(other.cancelDisabled, cancelDisabled) || other.cancelDisabled == cancelDisabled));
}


@override
int get hashCode => Object.hash(runtimeType,booking,info,billingAmount,depositAmount,depositStatus,cancelDisabled);

@override
String toString() {
  return 'BookingDetails(booking: $booking, info: $info, billingAmount: $billingAmount, depositAmount: $depositAmount, depositStatus: $depositStatus, cancelDisabled: $cancelDisabled)';
}


}

/// @nodoc
abstract mixin class $BookingDetailsCopyWith<$Res>  {
  factory $BookingDetailsCopyWith(BookingDetails value, $Res Function(BookingDetails) _then) = _$BookingDetailsCopyWithImpl;
@useResult
$Res call({
 BookingSummary booking, ReserverInfo info, int? billingAmount, int? depositAmount, int? depositStatus, bool cancelDisabled
});


$BookingSummaryCopyWith<$Res> get booking;$ReserverInfoCopyWith<$Res> get info;

}
/// @nodoc
class _$BookingDetailsCopyWithImpl<$Res>
    implements $BookingDetailsCopyWith<$Res> {
  _$BookingDetailsCopyWithImpl(this._self, this._then);

  final BookingDetails _self;
  final $Res Function(BookingDetails) _then;

/// Create a copy of BookingDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? booking = null,Object? info = null,Object? billingAmount = freezed,Object? depositAmount = freezed,Object? depositStatus = freezed,Object? cancelDisabled = null,}) {
  return _then(_self.copyWith(
booking: null == booking ? _self.booking : booking // ignore: cast_nullable_to_non_nullable
as BookingSummary,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as ReserverInfo,billingAmount: freezed == billingAmount ? _self.billingAmount : billingAmount // ignore: cast_nullable_to_non_nullable
as int?,depositAmount: freezed == depositAmount ? _self.depositAmount : depositAmount // ignore: cast_nullable_to_non_nullable
as int?,depositStatus: freezed == depositStatus ? _self.depositStatus : depositStatus // ignore: cast_nullable_to_non_nullable
as int?,cancelDisabled: null == cancelDisabled ? _self.cancelDisabled : cancelDisabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of BookingDetails
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingSummaryCopyWith<$Res> get booking {
  
  return $BookingSummaryCopyWith<$Res>(_self.booking, (value) {
    return _then(_self.copyWith(booking: value));
  });
}/// Create a copy of BookingDetails
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReserverInfoCopyWith<$Res> get info {
  
  return $ReserverInfoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingDetails].
extension BookingDetailsPatterns on BookingDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingDetails value)  $default,){
final _that = this;
switch (_that) {
case _BookingDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingDetails value)?  $default,){
final _that = this;
switch (_that) {
case _BookingDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BookingSummary booking,  ReserverInfo info,  int? billingAmount,  int? depositAmount,  int? depositStatus,  bool cancelDisabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingDetails() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BookingSummary booking,  ReserverInfo info,  int? billingAmount,  int? depositAmount,  int? depositStatus,  bool cancelDisabled)  $default,) {final _that = this;
switch (_that) {
case _BookingDetails():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BookingSummary booking,  ReserverInfo info,  int? billingAmount,  int? depositAmount,  int? depositStatus,  bool cancelDisabled)?  $default,) {final _that = this;
switch (_that) {
case _BookingDetails() when $default != null:
return $default(_that.booking,_that.info,_that.billingAmount,_that.depositAmount,_that.depositStatus,_that.cancelDisabled);case _:
  return null;

}
}

}

/// @nodoc


class _BookingDetails implements BookingDetails {
  const _BookingDetails({required this.booking, required this.info, this.billingAmount, this.depositAmount, this.depositStatus, required this.cancelDisabled});
  

@override final  BookingSummary booking;
@override final  ReserverInfo info;
@override final  int? billingAmount;
@override final  int? depositAmount;
/// 1 未支付 / 2 已支付 / 3 退款中 / 4 已退款。
@override final  int? depositStatus;
@override final  bool cancelDisabled;

/// Create a copy of BookingDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingDetailsCopyWith<_BookingDetails> get copyWith => __$BookingDetailsCopyWithImpl<_BookingDetails>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingDetails&&(identical(other.booking, booking) || other.booking == booking)&&(identical(other.info, info) || other.info == info)&&(identical(other.billingAmount, billingAmount) || other.billingAmount == billingAmount)&&(identical(other.depositAmount, depositAmount) || other.depositAmount == depositAmount)&&(identical(other.depositStatus, depositStatus) || other.depositStatus == depositStatus)&&(identical(other.cancelDisabled, cancelDisabled) || other.cancelDisabled == cancelDisabled));
}


@override
int get hashCode => Object.hash(runtimeType,booking,info,billingAmount,depositAmount,depositStatus,cancelDisabled);

@override
String toString() {
  return 'BookingDetails(booking: $booking, info: $info, billingAmount: $billingAmount, depositAmount: $depositAmount, depositStatus: $depositStatus, cancelDisabled: $cancelDisabled)';
}


}

/// @nodoc
abstract mixin class _$BookingDetailsCopyWith<$Res> implements $BookingDetailsCopyWith<$Res> {
  factory _$BookingDetailsCopyWith(_BookingDetails value, $Res Function(_BookingDetails) _then) = __$BookingDetailsCopyWithImpl;
@override @useResult
$Res call({
 BookingSummary booking, ReserverInfo info, int? billingAmount, int? depositAmount, int? depositStatus, bool cancelDisabled
});


@override $BookingSummaryCopyWith<$Res> get booking;@override $ReserverInfoCopyWith<$Res> get info;

}
/// @nodoc
class __$BookingDetailsCopyWithImpl<$Res>
    implements _$BookingDetailsCopyWith<$Res> {
  __$BookingDetailsCopyWithImpl(this._self, this._then);

  final _BookingDetails _self;
  final $Res Function(_BookingDetails) _then;

/// Create a copy of BookingDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? booking = null,Object? info = null,Object? billingAmount = freezed,Object? depositAmount = freezed,Object? depositStatus = freezed,Object? cancelDisabled = null,}) {
  return _then(_BookingDetails(
booking: null == booking ? _self.booking : booking // ignore: cast_nullable_to_non_nullable
as BookingSummary,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as ReserverInfo,billingAmount: freezed == billingAmount ? _self.billingAmount : billingAmount // ignore: cast_nullable_to_non_nullable
as int?,depositAmount: freezed == depositAmount ? _self.depositAmount : depositAmount // ignore: cast_nullable_to_non_nullable
as int?,depositStatus: freezed == depositStatus ? _self.depositStatus : depositStatus // ignore: cast_nullable_to_non_nullable
as int?,cancelDisabled: null == cancelDisabled ? _self.cancelDisabled : cancelDisabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of BookingDetails
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingSummaryCopyWith<$Res> get booking {
  
  return $BookingSummaryCopyWith<$Res>(_self.booking, (value) {
    return _then(_self.copyWith(booking: value));
  });
}/// Create a copy of BookingDetails
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReserverInfoCopyWith<$Res> get info {
  
  return $ReserverInfoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}

/// @nodoc
mixin _$BookingRemarks {

 String get content; int get revision;
/// Create a copy of BookingRemarks
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingRemarksCopyWith<BookingRemarks> get copyWith => _$BookingRemarksCopyWithImpl<BookingRemarks>(this as BookingRemarks, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingRemarks&&(identical(other.content, content) || other.content == content)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,content,revision);

@override
String toString() {
  return 'BookingRemarks(content: $content, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $BookingRemarksCopyWith<$Res>  {
  factory $BookingRemarksCopyWith(BookingRemarks value, $Res Function(BookingRemarks) _then) = _$BookingRemarksCopyWithImpl;
@useResult
$Res call({
 String content, int revision
});




}
/// @nodoc
class _$BookingRemarksCopyWithImpl<$Res>
    implements $BookingRemarksCopyWith<$Res> {
  _$BookingRemarksCopyWithImpl(this._self, this._then);

  final BookingRemarks _self;
  final $Res Function(BookingRemarks) _then;

/// Create a copy of BookingRemarks
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? content = null,Object? revision = null,}) {
  return _then(_self.copyWith(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingRemarks].
extension BookingRemarksPatterns on BookingRemarks {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingRemarks value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingRemarks() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingRemarks value)  $default,){
final _that = this;
switch (_that) {
case _BookingRemarks():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingRemarks value)?  $default,){
final _that = this;
switch (_that) {
case _BookingRemarks() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String content,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingRemarks() when $default != null:
return $default(_that.content,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String content,  int revision)  $default,) {final _that = this;
switch (_that) {
case _BookingRemarks():
return $default(_that.content,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String content,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _BookingRemarks() when $default != null:
return $default(_that.content,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _BookingRemarks implements BookingRemarks {
  const _BookingRemarks({required this.content, required this.revision});
  

@override final  String content;
@override final  int revision;

/// Create a copy of BookingRemarks
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingRemarksCopyWith<_BookingRemarks> get copyWith => __$BookingRemarksCopyWithImpl<_BookingRemarks>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingRemarks&&(identical(other.content, content) || other.content == content)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,content,revision);

@override
String toString() {
  return 'BookingRemarks(content: $content, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$BookingRemarksCopyWith<$Res> implements $BookingRemarksCopyWith<$Res> {
  factory _$BookingRemarksCopyWith(_BookingRemarks value, $Res Function(_BookingRemarks) _then) = __$BookingRemarksCopyWithImpl;
@override @useResult
$Res call({
 String content, int revision
});




}
/// @nodoc
class __$BookingRemarksCopyWithImpl<$Res>
    implements _$BookingRemarksCopyWith<$Res> {
  __$BookingRemarksCopyWithImpl(this._self, this._then);

  final _BookingRemarks _self;
  final $Res Function(_BookingRemarks) _then;

/// Create a copy of BookingRemarks
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? content = null,Object? revision = null,}) {
  return _then(_BookingRemarks(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$OverdueBooking {

 String get bookingId; String get customerName; String? get phone; String get planeNo; int get revision; DateTime get startAt;
/// Create a copy of OverdueBooking
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverdueBookingCopyWith<OverdueBooking> get copyWith => _$OverdueBookingCopyWithImpl<OverdueBooking>(this as OverdueBooking, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverdueBooking&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.planeNo, planeNo) || other.planeNo == planeNo)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.startAt, startAt) || other.startAt == startAt));
}


@override
int get hashCode => Object.hash(runtimeType,bookingId,customerName,phone,planeNo,revision,startAt);

@override
String toString() {
  return 'OverdueBooking(bookingId: $bookingId, customerName: $customerName, phone: $phone, planeNo: $planeNo, revision: $revision, startAt: $startAt)';
}


}

/// @nodoc
abstract mixin class $OverdueBookingCopyWith<$Res>  {
  factory $OverdueBookingCopyWith(OverdueBooking value, $Res Function(OverdueBooking) _then) = _$OverdueBookingCopyWithImpl;
@useResult
$Res call({
 String bookingId, String customerName, String? phone, String planeNo, int revision, DateTime startAt
});




}
/// @nodoc
class _$OverdueBookingCopyWithImpl<$Res>
    implements $OverdueBookingCopyWith<$Res> {
  _$OverdueBookingCopyWithImpl(this._self, this._then);

  final OverdueBooking _self;
  final $Res Function(OverdueBooking) _then;

/// Create a copy of OverdueBooking
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookingId = null,Object? customerName = null,Object? phone = freezed,Object? planeNo = null,Object? revision = null,Object? startAt = null,}) {
  return _then(_self.copyWith(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,planeNo: null == planeNo ? _self.planeNo : planeNo // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [OverdueBooking].
extension OverdueBookingPatterns on OverdueBooking {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverdueBooking value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverdueBooking() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverdueBooking value)  $default,){
final _that = this;
switch (_that) {
case _OverdueBooking():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverdueBooking value)?  $default,){
final _that = this;
switch (_that) {
case _OverdueBooking() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String bookingId,  String customerName,  String? phone,  String planeNo,  int revision,  DateTime startAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverdueBooking() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String bookingId,  String customerName,  String? phone,  String planeNo,  int revision,  DateTime startAt)  $default,) {final _that = this;
switch (_that) {
case _OverdueBooking():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String bookingId,  String customerName,  String? phone,  String planeNo,  int revision,  DateTime startAt)?  $default,) {final _that = this;
switch (_that) {
case _OverdueBooking() when $default != null:
return $default(_that.bookingId,_that.customerName,_that.phone,_that.planeNo,_that.revision,_that.startAt);case _:
  return null;

}
}

}

/// @nodoc


class _OverdueBooking implements OverdueBooking {
  const _OverdueBooking({required this.bookingId, required this.customerName, this.phone, required this.planeNo, required this.revision, required this.startAt});
  

@override final  String bookingId;
@override final  String customerName;
@override final  String? phone;
@override final  String planeNo;
@override final  int revision;
@override final  DateTime startAt;

/// Create a copy of OverdueBooking
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverdueBookingCopyWith<_OverdueBooking> get copyWith => __$OverdueBookingCopyWithImpl<_OverdueBooking>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverdueBooking&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.planeNo, planeNo) || other.planeNo == planeNo)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.startAt, startAt) || other.startAt == startAt));
}


@override
int get hashCode => Object.hash(runtimeType,bookingId,customerName,phone,planeNo,revision,startAt);

@override
String toString() {
  return 'OverdueBooking(bookingId: $bookingId, customerName: $customerName, phone: $phone, planeNo: $planeNo, revision: $revision, startAt: $startAt)';
}


}

/// @nodoc
abstract mixin class _$OverdueBookingCopyWith<$Res> implements $OverdueBookingCopyWith<$Res> {
  factory _$OverdueBookingCopyWith(_OverdueBooking value, $Res Function(_OverdueBooking) _then) = __$OverdueBookingCopyWithImpl;
@override @useResult
$Res call({
 String bookingId, String customerName, String? phone, String planeNo, int revision, DateTime startAt
});




}
/// @nodoc
class __$OverdueBookingCopyWithImpl<$Res>
    implements _$OverdueBookingCopyWith<$Res> {
  __$OverdueBookingCopyWithImpl(this._self, this._then);

  final _OverdueBooking _self;
  final $Res Function(_OverdueBooking) _then;

/// Create a copy of OverdueBooking
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? customerName = null,Object? phone = freezed,Object? planeNo = null,Object? revision = null,Object? startAt = null,}) {
  return _then(_OverdueBooking(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,planeNo: null == planeNo ? _self.planeNo : planeNo // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$SlotDeletionPreview {

 int get loadId; int get revision; List<String> get customerNames; String get token;/// `PHYSICAL` 表示物理删除。
 bool get physical;/// 0 = 物理删除；4 / 5 = 取消 / 删除标记。
 int get status;
/// Create a copy of SlotDeletionPreview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SlotDeletionPreviewCopyWith<SlotDeletionPreview> get copyWith => _$SlotDeletionPreviewCopyWithImpl<SlotDeletionPreview>(this as SlotDeletionPreview, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SlotDeletionPreview&&(identical(other.loadId, loadId) || other.loadId == loadId)&&(identical(other.revision, revision) || other.revision == revision)&&const DeepCollectionEquality().equals(other.customerNames, customerNames)&&(identical(other.token, token) || other.token == token)&&(identical(other.physical, physical) || other.physical == physical)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,loadId,revision,const DeepCollectionEquality().hash(customerNames),token,physical,status);

@override
String toString() {
  return 'SlotDeletionPreview(loadId: $loadId, revision: $revision, customerNames: $customerNames, token: $token, physical: $physical, status: $status)';
}


}

/// @nodoc
abstract mixin class $SlotDeletionPreviewCopyWith<$Res>  {
  factory $SlotDeletionPreviewCopyWith(SlotDeletionPreview value, $Res Function(SlotDeletionPreview) _then) = _$SlotDeletionPreviewCopyWithImpl;
@useResult
$Res call({
 int loadId, int revision, List<String> customerNames, String token, bool physical, int status
});




}
/// @nodoc
class _$SlotDeletionPreviewCopyWithImpl<$Res>
    implements $SlotDeletionPreviewCopyWith<$Res> {
  _$SlotDeletionPreviewCopyWithImpl(this._self, this._then);

  final SlotDeletionPreview _self;
  final $Res Function(SlotDeletionPreview) _then;

/// Create a copy of SlotDeletionPreview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadId = null,Object? revision = null,Object? customerNames = null,Object? token = null,Object? physical = null,Object? status = null,}) {
  return _then(_self.copyWith(
loadId: null == loadId ? _self.loadId : loadId // ignore: cast_nullable_to_non_nullable
as int,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,customerNames: null == customerNames ? _self.customerNames : customerNames // ignore: cast_nullable_to_non_nullable
as List<String>,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,physical: null == physical ? _self.physical : physical // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SlotDeletionPreview].
extension SlotDeletionPreviewPatterns on SlotDeletionPreview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SlotDeletionPreview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SlotDeletionPreview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SlotDeletionPreview value)  $default,){
final _that = this;
switch (_that) {
case _SlotDeletionPreview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SlotDeletionPreview value)?  $default,){
final _that = this;
switch (_that) {
case _SlotDeletionPreview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int loadId,  int revision,  List<String> customerNames,  String token,  bool physical,  int status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SlotDeletionPreview() when $default != null:
return $default(_that.loadId,_that.revision,_that.customerNames,_that.token,_that.physical,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int loadId,  int revision,  List<String> customerNames,  String token,  bool physical,  int status)  $default,) {final _that = this;
switch (_that) {
case _SlotDeletionPreview():
return $default(_that.loadId,_that.revision,_that.customerNames,_that.token,_that.physical,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int loadId,  int revision,  List<String> customerNames,  String token,  bool physical,  int status)?  $default,) {final _that = this;
switch (_that) {
case _SlotDeletionPreview() when $default != null:
return $default(_that.loadId,_that.revision,_that.customerNames,_that.token,_that.physical,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _SlotDeletionPreview implements SlotDeletionPreview {
  const _SlotDeletionPreview({required this.loadId, required this.revision, required final  List<String> customerNames, required this.token, required this.physical, required this.status}): _customerNames = customerNames;
  

@override final  int loadId;
@override final  int revision;
 final  List<String> _customerNames;
@override List<String> get customerNames {
  if (_customerNames is EqualUnmodifiableListView) return _customerNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_customerNames);
}

@override final  String token;
/// `PHYSICAL` 表示物理删除。
@override final  bool physical;
/// 0 = 物理删除；4 / 5 = 取消 / 删除标记。
@override final  int status;

/// Create a copy of SlotDeletionPreview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SlotDeletionPreviewCopyWith<_SlotDeletionPreview> get copyWith => __$SlotDeletionPreviewCopyWithImpl<_SlotDeletionPreview>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SlotDeletionPreview&&(identical(other.loadId, loadId) || other.loadId == loadId)&&(identical(other.revision, revision) || other.revision == revision)&&const DeepCollectionEquality().equals(other._customerNames, _customerNames)&&(identical(other.token, token) || other.token == token)&&(identical(other.physical, physical) || other.physical == physical)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,loadId,revision,const DeepCollectionEquality().hash(_customerNames),token,physical,status);

@override
String toString() {
  return 'SlotDeletionPreview(loadId: $loadId, revision: $revision, customerNames: $customerNames, token: $token, physical: $physical, status: $status)';
}


}

/// @nodoc
abstract mixin class _$SlotDeletionPreviewCopyWith<$Res> implements $SlotDeletionPreviewCopyWith<$Res> {
  factory _$SlotDeletionPreviewCopyWith(_SlotDeletionPreview value, $Res Function(_SlotDeletionPreview) _then) = __$SlotDeletionPreviewCopyWithImpl;
@override @useResult
$Res call({
 int loadId, int revision, List<String> customerNames, String token, bool physical, int status
});




}
/// @nodoc
class __$SlotDeletionPreviewCopyWithImpl<$Res>
    implements _$SlotDeletionPreviewCopyWith<$Res> {
  __$SlotDeletionPreviewCopyWithImpl(this._self, this._then);

  final _SlotDeletionPreview _self;
  final $Res Function(_SlotDeletionPreview) _then;

/// Create a copy of SlotDeletionPreview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadId = null,Object? revision = null,Object? customerNames = null,Object? token = null,Object? physical = null,Object? status = null,}) {
  return _then(_SlotDeletionPreview(
loadId: null == loadId ? _self.loadId : loadId // ignore: cast_nullable_to_non_nullable
as int,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,customerNames: null == customerNames ? _self._customerNames : customerNames // ignore: cast_nullable_to_non_nullable
as List<String>,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,physical: null == physical ? _self.physical : physical // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
