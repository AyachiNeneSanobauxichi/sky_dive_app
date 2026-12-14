// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'registration_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ParticipationDto {

 String get participationId; String get bookingId; String get businessDate; String get customerName; num? get weight; String get arrivedAt; bool get paid; String? get paymentConfirmedAt; String get state; int get revision; String? get admittedAt; bool get documentsConfirmed; int get cameraRequired; num? get confirmedWeightKg; String? get weightConfirmedAt;
/// Create a copy of ParticipationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParticipationDtoCopyWith<ParticipationDto> get copyWith => _$ParticipationDtoCopyWithImpl<ParticipationDto>(this as ParticipationDto, _$identity);

  /// Serializes this ParticipationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParticipationDto&&(identical(other.participationId, participationId) || other.participationId == participationId)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.arrivedAt, arrivedAt) || other.arrivedAt == arrivedAt)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.paymentConfirmedAt, paymentConfirmedAt) || other.paymentConfirmedAt == paymentConfirmedAt)&&(identical(other.state, state) || other.state == state)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.admittedAt, admittedAt) || other.admittedAt == admittedAt)&&(identical(other.documentsConfirmed, documentsConfirmed) || other.documentsConfirmed == documentsConfirmed)&&(identical(other.cameraRequired, cameraRequired) || other.cameraRequired == cameraRequired)&&(identical(other.confirmedWeightKg, confirmedWeightKg) || other.confirmedWeightKg == confirmedWeightKg)&&(identical(other.weightConfirmedAt, weightConfirmedAt) || other.weightConfirmedAt == weightConfirmedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,participationId,bookingId,businessDate,customerName,weight,arrivedAt,paid,paymentConfirmedAt,state,revision,admittedAt,documentsConfirmed,cameraRequired,confirmedWeightKg,weightConfirmedAt);

@override
String toString() {
  return 'ParticipationDto(participationId: $participationId, bookingId: $bookingId, businessDate: $businessDate, customerName: $customerName, weight: $weight, arrivedAt: $arrivedAt, paid: $paid, paymentConfirmedAt: $paymentConfirmedAt, state: $state, revision: $revision, admittedAt: $admittedAt, documentsConfirmed: $documentsConfirmed, cameraRequired: $cameraRequired, confirmedWeightKg: $confirmedWeightKg, weightConfirmedAt: $weightConfirmedAt)';
}


}

/// @nodoc
abstract mixin class $ParticipationDtoCopyWith<$Res>  {
  factory $ParticipationDtoCopyWith(ParticipationDto value, $Res Function(ParticipationDto) _then) = _$ParticipationDtoCopyWithImpl;
@useResult
$Res call({
 String participationId, String bookingId, String businessDate, String customerName, num? weight, String arrivedAt, bool paid, String? paymentConfirmedAt, String state, int revision, String? admittedAt, bool documentsConfirmed, int cameraRequired, num? confirmedWeightKg, String? weightConfirmedAt
});




}
/// @nodoc
class _$ParticipationDtoCopyWithImpl<$Res>
    implements $ParticipationDtoCopyWith<$Res> {
  _$ParticipationDtoCopyWithImpl(this._self, this._then);

  final ParticipationDto _self;
  final $Res Function(ParticipationDto) _then;

/// Create a copy of ParticipationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? participationId = null,Object? bookingId = null,Object? businessDate = null,Object? customerName = null,Object? weight = freezed,Object? arrivedAt = null,Object? paid = null,Object? paymentConfirmedAt = freezed,Object? state = null,Object? revision = null,Object? admittedAt = freezed,Object? documentsConfirmed = null,Object? cameraRequired = null,Object? confirmedWeightKg = freezed,Object? weightConfirmedAt = freezed,}) {
  return _then(_self.copyWith(
participationId: null == participationId ? _self.participationId : participationId // ignore: cast_nullable_to_non_nullable
as String,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as num?,arrivedAt: null == arrivedAt ? _self.arrivedAt : arrivedAt // ignore: cast_nullable_to_non_nullable
as String,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as bool,paymentConfirmedAt: freezed == paymentConfirmedAt ? _self.paymentConfirmedAt : paymentConfirmedAt // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,admittedAt: freezed == admittedAt ? _self.admittedAt : admittedAt // ignore: cast_nullable_to_non_nullable
as String?,documentsConfirmed: null == documentsConfirmed ? _self.documentsConfirmed : documentsConfirmed // ignore: cast_nullable_to_non_nullable
as bool,cameraRequired: null == cameraRequired ? _self.cameraRequired : cameraRequired // ignore: cast_nullable_to_non_nullable
as int,confirmedWeightKg: freezed == confirmedWeightKg ? _self.confirmedWeightKg : confirmedWeightKg // ignore: cast_nullable_to_non_nullable
as num?,weightConfirmedAt: freezed == weightConfirmedAt ? _self.weightConfirmedAt : weightConfirmedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ParticipationDto].
extension ParticipationDtoPatterns on ParticipationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParticipationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParticipationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParticipationDto value)  $default,){
final _that = this;
switch (_that) {
case _ParticipationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParticipationDto value)?  $default,){
final _that = this;
switch (_that) {
case _ParticipationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String participationId,  String bookingId,  String businessDate,  String customerName,  num? weight,  String arrivedAt,  bool paid,  String? paymentConfirmedAt,  String state,  int revision,  String? admittedAt,  bool documentsConfirmed,  int cameraRequired,  num? confirmedWeightKg,  String? weightConfirmedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParticipationDto() when $default != null:
return $default(_that.participationId,_that.bookingId,_that.businessDate,_that.customerName,_that.weight,_that.arrivedAt,_that.paid,_that.paymentConfirmedAt,_that.state,_that.revision,_that.admittedAt,_that.documentsConfirmed,_that.cameraRequired,_that.confirmedWeightKg,_that.weightConfirmedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String participationId,  String bookingId,  String businessDate,  String customerName,  num? weight,  String arrivedAt,  bool paid,  String? paymentConfirmedAt,  String state,  int revision,  String? admittedAt,  bool documentsConfirmed,  int cameraRequired,  num? confirmedWeightKg,  String? weightConfirmedAt)  $default,) {final _that = this;
switch (_that) {
case _ParticipationDto():
return $default(_that.participationId,_that.bookingId,_that.businessDate,_that.customerName,_that.weight,_that.arrivedAt,_that.paid,_that.paymentConfirmedAt,_that.state,_that.revision,_that.admittedAt,_that.documentsConfirmed,_that.cameraRequired,_that.confirmedWeightKg,_that.weightConfirmedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String participationId,  String bookingId,  String businessDate,  String customerName,  num? weight,  String arrivedAt,  bool paid,  String? paymentConfirmedAt,  String state,  int revision,  String? admittedAt,  bool documentsConfirmed,  int cameraRequired,  num? confirmedWeightKg,  String? weightConfirmedAt)?  $default,) {final _that = this;
switch (_that) {
case _ParticipationDto() when $default != null:
return $default(_that.participationId,_that.bookingId,_that.businessDate,_that.customerName,_that.weight,_that.arrivedAt,_that.paid,_that.paymentConfirmedAt,_that.state,_that.revision,_that.admittedAt,_that.documentsConfirmed,_that.cameraRequired,_that.confirmedWeightKg,_that.weightConfirmedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParticipationDto extends ParticipationDto {
  const _ParticipationDto({required this.participationId, required this.bookingId, required this.businessDate, required this.customerName, this.weight, required this.arrivedAt, required this.paid, this.paymentConfirmedAt, required this.state, required this.revision, this.admittedAt, required this.documentsConfirmed, this.cameraRequired = 0, this.confirmedWeightKg, this.weightConfirmedAt}): super._();
  factory _ParticipationDto.fromJson(Map<String, dynamic> json) => _$ParticipationDtoFromJson(json);

@override final  String participationId;
@override final  String bookingId;
@override final  String businessDate;
@override final  String customerName;
@override final  num? weight;
@override final  String arrivedAt;
@override final  bool paid;
@override final  String? paymentConfirmedAt;
@override final  String state;
@override final  int revision;
@override final  String? admittedAt;
@override final  bool documentsConfirmed;
@override@JsonKey() final  int cameraRequired;
@override final  num? confirmedWeightKg;
@override final  String? weightConfirmedAt;

/// Create a copy of ParticipationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParticipationDtoCopyWith<_ParticipationDto> get copyWith => __$ParticipationDtoCopyWithImpl<_ParticipationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParticipationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParticipationDto&&(identical(other.participationId, participationId) || other.participationId == participationId)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.arrivedAt, arrivedAt) || other.arrivedAt == arrivedAt)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.paymentConfirmedAt, paymentConfirmedAt) || other.paymentConfirmedAt == paymentConfirmedAt)&&(identical(other.state, state) || other.state == state)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.admittedAt, admittedAt) || other.admittedAt == admittedAt)&&(identical(other.documentsConfirmed, documentsConfirmed) || other.documentsConfirmed == documentsConfirmed)&&(identical(other.cameraRequired, cameraRequired) || other.cameraRequired == cameraRequired)&&(identical(other.confirmedWeightKg, confirmedWeightKg) || other.confirmedWeightKg == confirmedWeightKg)&&(identical(other.weightConfirmedAt, weightConfirmedAt) || other.weightConfirmedAt == weightConfirmedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,participationId,bookingId,businessDate,customerName,weight,arrivedAt,paid,paymentConfirmedAt,state,revision,admittedAt,documentsConfirmed,cameraRequired,confirmedWeightKg,weightConfirmedAt);

@override
String toString() {
  return 'ParticipationDto(participationId: $participationId, bookingId: $bookingId, businessDate: $businessDate, customerName: $customerName, weight: $weight, arrivedAt: $arrivedAt, paid: $paid, paymentConfirmedAt: $paymentConfirmedAt, state: $state, revision: $revision, admittedAt: $admittedAt, documentsConfirmed: $documentsConfirmed, cameraRequired: $cameraRequired, confirmedWeightKg: $confirmedWeightKg, weightConfirmedAt: $weightConfirmedAt)';
}


}

/// @nodoc
abstract mixin class _$ParticipationDtoCopyWith<$Res> implements $ParticipationDtoCopyWith<$Res> {
  factory _$ParticipationDtoCopyWith(_ParticipationDto value, $Res Function(_ParticipationDto) _then) = __$ParticipationDtoCopyWithImpl;
@override @useResult
$Res call({
 String participationId, String bookingId, String businessDate, String customerName, num? weight, String arrivedAt, bool paid, String? paymentConfirmedAt, String state, int revision, String? admittedAt, bool documentsConfirmed, int cameraRequired, num? confirmedWeightKg, String? weightConfirmedAt
});




}
/// @nodoc
class __$ParticipationDtoCopyWithImpl<$Res>
    implements _$ParticipationDtoCopyWith<$Res> {
  __$ParticipationDtoCopyWithImpl(this._self, this._then);

  final _ParticipationDto _self;
  final $Res Function(_ParticipationDto) _then;

/// Create a copy of ParticipationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? participationId = null,Object? bookingId = null,Object? businessDate = null,Object? customerName = null,Object? weight = freezed,Object? arrivedAt = null,Object? paid = null,Object? paymentConfirmedAt = freezed,Object? state = null,Object? revision = null,Object? admittedAt = freezed,Object? documentsConfirmed = null,Object? cameraRequired = null,Object? confirmedWeightKg = freezed,Object? weightConfirmedAt = freezed,}) {
  return _then(_ParticipationDto(
participationId: null == participationId ? _self.participationId : participationId // ignore: cast_nullable_to_non_nullable
as String,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as num?,arrivedAt: null == arrivedAt ? _self.arrivedAt : arrivedAt // ignore: cast_nullable_to_non_nullable
as String,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as bool,paymentConfirmedAt: freezed == paymentConfirmedAt ? _self.paymentConfirmedAt : paymentConfirmedAt // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,admittedAt: freezed == admittedAt ? _self.admittedAt : admittedAt // ignore: cast_nullable_to_non_nullable
as String?,documentsConfirmed: null == documentsConfirmed ? _self.documentsConfirmed : documentsConfirmed // ignore: cast_nullable_to_non_nullable
as bool,cameraRequired: null == cameraRequired ? _self.cameraRequired : cameraRequired // ignore: cast_nullable_to_non_nullable
as int,confirmedWeightKg: freezed == confirmedWeightKg ? _self.confirmedWeightKg : confirmedWeightKg // ignore: cast_nullable_to_non_nullable
as num?,weightConfirmedAt: freezed == weightConfirmedAt ? _self.weightConfirmedAt : weightConfirmedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CheckinTermsDto {

 String get locale; String get version; Map<String, String> get documents; int get revision;
/// Create a copy of CheckinTermsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckinTermsDtoCopyWith<CheckinTermsDto> get copyWith => _$CheckinTermsDtoCopyWithImpl<CheckinTermsDto>(this as CheckinTermsDto, _$identity);

  /// Serializes this CheckinTermsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckinTermsDto&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other.documents, documents)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,locale,version,const DeepCollectionEquality().hash(documents),revision);

@override
String toString() {
  return 'CheckinTermsDto(locale: $locale, version: $version, documents: $documents, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $CheckinTermsDtoCopyWith<$Res>  {
  factory $CheckinTermsDtoCopyWith(CheckinTermsDto value, $Res Function(CheckinTermsDto) _then) = _$CheckinTermsDtoCopyWithImpl;
@useResult
$Res call({
 String locale, String version, Map<String, String> documents, int revision
});




}
/// @nodoc
class _$CheckinTermsDtoCopyWithImpl<$Res>
    implements $CheckinTermsDtoCopyWith<$Res> {
  _$CheckinTermsDtoCopyWithImpl(this._self, this._then);

  final CheckinTermsDto _self;
  final $Res Function(CheckinTermsDto) _then;

/// Create a copy of CheckinTermsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? locale = null,Object? version = null,Object? documents = null,Object? revision = null,}) {
  return _then(_self.copyWith(
locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as Map<String, String>,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckinTermsDto].
extension CheckinTermsDtoPatterns on CheckinTermsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckinTermsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckinTermsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckinTermsDto value)  $default,){
final _that = this;
switch (_that) {
case _CheckinTermsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckinTermsDto value)?  $default,){
final _that = this;
switch (_that) {
case _CheckinTermsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String locale,  String version,  Map<String, String> documents,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckinTermsDto() when $default != null:
return $default(_that.locale,_that.version,_that.documents,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String locale,  String version,  Map<String, String> documents,  int revision)  $default,) {final _that = this;
switch (_that) {
case _CheckinTermsDto():
return $default(_that.locale,_that.version,_that.documents,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String locale,  String version,  Map<String, String> documents,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _CheckinTermsDto() when $default != null:
return $default(_that.locale,_that.version,_that.documents,_that.revision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CheckinTermsDto extends CheckinTermsDto {
  const _CheckinTermsDto({required this.locale, required this.version, final  Map<String, String> documents = const <String, String>{}, required this.revision}): _documents = documents,super._();
  factory _CheckinTermsDto.fromJson(Map<String, dynamic> json) => _$CheckinTermsDtoFromJson(json);

@override final  String locale;
@override final  String version;
 final  Map<String, String> _documents;
@override@JsonKey() Map<String, String> get documents {
  if (_documents is EqualUnmodifiableMapView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_documents);
}

@override final  int revision;

/// Create a copy of CheckinTermsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckinTermsDtoCopyWith<_CheckinTermsDto> get copyWith => __$CheckinTermsDtoCopyWithImpl<_CheckinTermsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CheckinTermsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckinTermsDto&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other._documents, _documents)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,locale,version,const DeepCollectionEquality().hash(_documents),revision);

@override
String toString() {
  return 'CheckinTermsDto(locale: $locale, version: $version, documents: $documents, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$CheckinTermsDtoCopyWith<$Res> implements $CheckinTermsDtoCopyWith<$Res> {
  factory _$CheckinTermsDtoCopyWith(_CheckinTermsDto value, $Res Function(_CheckinTermsDto) _then) = __$CheckinTermsDtoCopyWithImpl;
@override @useResult
$Res call({
 String locale, String version, Map<String, String> documents, int revision
});




}
/// @nodoc
class __$CheckinTermsDtoCopyWithImpl<$Res>
    implements _$CheckinTermsDtoCopyWith<$Res> {
  __$CheckinTermsDtoCopyWithImpl(this._self, this._then);

  final _CheckinTermsDto _self;
  final $Res Function(_CheckinTermsDto) _then;

/// Create a copy of CheckinTermsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? locale = null,Object? version = null,Object? documents = null,Object? revision = null,}) {
  return _then(_CheckinTermsDto(
locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as Map<String, String>,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$GiftSettlementDto {

 bool get valid; String? get reason; String get orderAt; num get faceAmount; num get deductedAmount; num get grossAmount; num get payableAmount;
/// Create a copy of GiftSettlementDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GiftSettlementDtoCopyWith<GiftSettlementDto> get copyWith => _$GiftSettlementDtoCopyWithImpl<GiftSettlementDto>(this as GiftSettlementDto, _$identity);

  /// Serializes this GiftSettlementDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GiftSettlementDto&&(identical(other.valid, valid) || other.valid == valid)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.orderAt, orderAt) || other.orderAt == orderAt)&&(identical(other.faceAmount, faceAmount) || other.faceAmount == faceAmount)&&(identical(other.deductedAmount, deductedAmount) || other.deductedAmount == deductedAmount)&&(identical(other.grossAmount, grossAmount) || other.grossAmount == grossAmount)&&(identical(other.payableAmount, payableAmount) || other.payableAmount == payableAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,valid,reason,orderAt,faceAmount,deductedAmount,grossAmount,payableAmount);

@override
String toString() {
  return 'GiftSettlementDto(valid: $valid, reason: $reason, orderAt: $orderAt, faceAmount: $faceAmount, deductedAmount: $deductedAmount, grossAmount: $grossAmount, payableAmount: $payableAmount)';
}


}

/// @nodoc
abstract mixin class $GiftSettlementDtoCopyWith<$Res>  {
  factory $GiftSettlementDtoCopyWith(GiftSettlementDto value, $Res Function(GiftSettlementDto) _then) = _$GiftSettlementDtoCopyWithImpl;
@useResult
$Res call({
 bool valid, String? reason, String orderAt, num faceAmount, num deductedAmount, num grossAmount, num payableAmount
});




}
/// @nodoc
class _$GiftSettlementDtoCopyWithImpl<$Res>
    implements $GiftSettlementDtoCopyWith<$Res> {
  _$GiftSettlementDtoCopyWithImpl(this._self, this._then);

  final GiftSettlementDto _self;
  final $Res Function(GiftSettlementDto) _then;

/// Create a copy of GiftSettlementDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? valid = null,Object? reason = freezed,Object? orderAt = null,Object? faceAmount = null,Object? deductedAmount = null,Object? grossAmount = null,Object? payableAmount = null,}) {
  return _then(_self.copyWith(
valid: null == valid ? _self.valid : valid // ignore: cast_nullable_to_non_nullable
as bool,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,orderAt: null == orderAt ? _self.orderAt : orderAt // ignore: cast_nullable_to_non_nullable
as String,faceAmount: null == faceAmount ? _self.faceAmount : faceAmount // ignore: cast_nullable_to_non_nullable
as num,deductedAmount: null == deductedAmount ? _self.deductedAmount : deductedAmount // ignore: cast_nullable_to_non_nullable
as num,grossAmount: null == grossAmount ? _self.grossAmount : grossAmount // ignore: cast_nullable_to_non_nullable
as num,payableAmount: null == payableAmount ? _self.payableAmount : payableAmount // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [GiftSettlementDto].
extension GiftSettlementDtoPatterns on GiftSettlementDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GiftSettlementDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GiftSettlementDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GiftSettlementDto value)  $default,){
final _that = this;
switch (_that) {
case _GiftSettlementDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GiftSettlementDto value)?  $default,){
final _that = this;
switch (_that) {
case _GiftSettlementDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool valid,  String? reason,  String orderAt,  num faceAmount,  num deductedAmount,  num grossAmount,  num payableAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GiftSettlementDto() when $default != null:
return $default(_that.valid,_that.reason,_that.orderAt,_that.faceAmount,_that.deductedAmount,_that.grossAmount,_that.payableAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool valid,  String? reason,  String orderAt,  num faceAmount,  num deductedAmount,  num grossAmount,  num payableAmount)  $default,) {final _that = this;
switch (_that) {
case _GiftSettlementDto():
return $default(_that.valid,_that.reason,_that.orderAt,_that.faceAmount,_that.deductedAmount,_that.grossAmount,_that.payableAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool valid,  String? reason,  String orderAt,  num faceAmount,  num deductedAmount,  num grossAmount,  num payableAmount)?  $default,) {final _that = this;
switch (_that) {
case _GiftSettlementDto() when $default != null:
return $default(_that.valid,_that.reason,_that.orderAt,_that.faceAmount,_that.deductedAmount,_that.grossAmount,_that.payableAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GiftSettlementDto extends GiftSettlementDto {
  const _GiftSettlementDto({required this.valid, this.reason, required this.orderAt, required this.faceAmount, required this.deductedAmount, required this.grossAmount, required this.payableAmount}): super._();
  factory _GiftSettlementDto.fromJson(Map<String, dynamic> json) => _$GiftSettlementDtoFromJson(json);

@override final  bool valid;
@override final  String? reason;
@override final  String orderAt;
@override final  num faceAmount;
@override final  num deductedAmount;
@override final  num grossAmount;
@override final  num payableAmount;

/// Create a copy of GiftSettlementDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GiftSettlementDtoCopyWith<_GiftSettlementDto> get copyWith => __$GiftSettlementDtoCopyWithImpl<_GiftSettlementDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GiftSettlementDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GiftSettlementDto&&(identical(other.valid, valid) || other.valid == valid)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.orderAt, orderAt) || other.orderAt == orderAt)&&(identical(other.faceAmount, faceAmount) || other.faceAmount == faceAmount)&&(identical(other.deductedAmount, deductedAmount) || other.deductedAmount == deductedAmount)&&(identical(other.grossAmount, grossAmount) || other.grossAmount == grossAmount)&&(identical(other.payableAmount, payableAmount) || other.payableAmount == payableAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,valid,reason,orderAt,faceAmount,deductedAmount,grossAmount,payableAmount);

@override
String toString() {
  return 'GiftSettlementDto(valid: $valid, reason: $reason, orderAt: $orderAt, faceAmount: $faceAmount, deductedAmount: $deductedAmount, grossAmount: $grossAmount, payableAmount: $payableAmount)';
}


}

/// @nodoc
abstract mixin class _$GiftSettlementDtoCopyWith<$Res> implements $GiftSettlementDtoCopyWith<$Res> {
  factory _$GiftSettlementDtoCopyWith(_GiftSettlementDto value, $Res Function(_GiftSettlementDto) _then) = __$GiftSettlementDtoCopyWithImpl;
@override @useResult
$Res call({
 bool valid, String? reason, String orderAt, num faceAmount, num deductedAmount, num grossAmount, num payableAmount
});




}
/// @nodoc
class __$GiftSettlementDtoCopyWithImpl<$Res>
    implements _$GiftSettlementDtoCopyWith<$Res> {
  __$GiftSettlementDtoCopyWithImpl(this._self, this._then);

  final _GiftSettlementDto _self;
  final $Res Function(_GiftSettlementDto) _then;

/// Create a copy of GiftSettlementDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? valid = null,Object? reason = freezed,Object? orderAt = null,Object? faceAmount = null,Object? deductedAmount = null,Object? grossAmount = null,Object? payableAmount = null,}) {
  return _then(_GiftSettlementDto(
valid: null == valid ? _self.valid : valid // ignore: cast_nullable_to_non_nullable
as bool,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,orderAt: null == orderAt ? _self.orderAt : orderAt // ignore: cast_nullable_to_non_nullable
as String,faceAmount: null == faceAmount ? _self.faceAmount : faceAmount // ignore: cast_nullable_to_non_nullable
as num,deductedAmount: null == deductedAmount ? _self.deductedAmount : deductedAmount // ignore: cast_nullable_to_non_nullable
as num,grossAmount: null == grossAmount ? _self.grossAmount : grossAmount // ignore: cast_nullable_to_non_nullable
as num,payableAmount: null == payableAmount ? _self.payableAmount : payableAmount // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}

// dart format on
