// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'participation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Participation {

 String get participationId; String get bookingId;/// 营业日 `yyyy-MM-dd`。
 String get businessDate; String get customerName;/// 预约（申报）体重；称重确认后与 [confirmedWeightKg] 一致。
 double? get weight; DateTime get arrivedAt; bool get paid; DateTime? get paymentConfirmedAt; String get state; int get revision; DateTime? get admittedAt; bool get documentsConfirmed; int get cameraRequired; double? get confirmedWeightKg; DateTime? get weightConfirmedAt;
/// Create a copy of Participation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParticipationCopyWith<Participation> get copyWith => _$ParticipationCopyWithImpl<Participation>(this as Participation, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Participation&&(identical(other.participationId, participationId) || other.participationId == participationId)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.arrivedAt, arrivedAt) || other.arrivedAt == arrivedAt)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.paymentConfirmedAt, paymentConfirmedAt) || other.paymentConfirmedAt == paymentConfirmedAt)&&(identical(other.state, state) || other.state == state)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.admittedAt, admittedAt) || other.admittedAt == admittedAt)&&(identical(other.documentsConfirmed, documentsConfirmed) || other.documentsConfirmed == documentsConfirmed)&&(identical(other.cameraRequired, cameraRequired) || other.cameraRequired == cameraRequired)&&(identical(other.confirmedWeightKg, confirmedWeightKg) || other.confirmedWeightKg == confirmedWeightKg)&&(identical(other.weightConfirmedAt, weightConfirmedAt) || other.weightConfirmedAt == weightConfirmedAt));
}


@override
int get hashCode => Object.hash(runtimeType,participationId,bookingId,businessDate,customerName,weight,arrivedAt,paid,paymentConfirmedAt,state,revision,admittedAt,documentsConfirmed,cameraRequired,confirmedWeightKg,weightConfirmedAt);

@override
String toString() {
  return 'Participation(participationId: $participationId, bookingId: $bookingId, businessDate: $businessDate, customerName: $customerName, weight: $weight, arrivedAt: $arrivedAt, paid: $paid, paymentConfirmedAt: $paymentConfirmedAt, state: $state, revision: $revision, admittedAt: $admittedAt, documentsConfirmed: $documentsConfirmed, cameraRequired: $cameraRequired, confirmedWeightKg: $confirmedWeightKg, weightConfirmedAt: $weightConfirmedAt)';
}


}

/// @nodoc
abstract mixin class $ParticipationCopyWith<$Res>  {
  factory $ParticipationCopyWith(Participation value, $Res Function(Participation) _then) = _$ParticipationCopyWithImpl;
@useResult
$Res call({
 String participationId, String bookingId, String businessDate, String customerName, double? weight, DateTime arrivedAt, bool paid, DateTime? paymentConfirmedAt, String state, int revision, DateTime? admittedAt, bool documentsConfirmed, int cameraRequired, double? confirmedWeightKg, DateTime? weightConfirmedAt
});




}
/// @nodoc
class _$ParticipationCopyWithImpl<$Res>
    implements $ParticipationCopyWith<$Res> {
  _$ParticipationCopyWithImpl(this._self, this._then);

  final Participation _self;
  final $Res Function(Participation) _then;

/// Create a copy of Participation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? participationId = null,Object? bookingId = null,Object? businessDate = null,Object? customerName = null,Object? weight = freezed,Object? arrivedAt = null,Object? paid = null,Object? paymentConfirmedAt = freezed,Object? state = null,Object? revision = null,Object? admittedAt = freezed,Object? documentsConfirmed = null,Object? cameraRequired = null,Object? confirmedWeightKg = freezed,Object? weightConfirmedAt = freezed,}) {
  return _then(_self.copyWith(
participationId: null == participationId ? _self.participationId : participationId // ignore: cast_nullable_to_non_nullable
as String,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,arrivedAt: null == arrivedAt ? _self.arrivedAt : arrivedAt // ignore: cast_nullable_to_non_nullable
as DateTime,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as bool,paymentConfirmedAt: freezed == paymentConfirmedAt ? _self.paymentConfirmedAt : paymentConfirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,admittedAt: freezed == admittedAt ? _self.admittedAt : admittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,documentsConfirmed: null == documentsConfirmed ? _self.documentsConfirmed : documentsConfirmed // ignore: cast_nullable_to_non_nullable
as bool,cameraRequired: null == cameraRequired ? _self.cameraRequired : cameraRequired // ignore: cast_nullable_to_non_nullable
as int,confirmedWeightKg: freezed == confirmedWeightKg ? _self.confirmedWeightKg : confirmedWeightKg // ignore: cast_nullable_to_non_nullable
as double?,weightConfirmedAt: freezed == weightConfirmedAt ? _self.weightConfirmedAt : weightConfirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Participation].
extension ParticipationPatterns on Participation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Participation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Participation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Participation value)  $default,){
final _that = this;
switch (_that) {
case _Participation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Participation value)?  $default,){
final _that = this;
switch (_that) {
case _Participation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String participationId,  String bookingId,  String businessDate,  String customerName,  double? weight,  DateTime arrivedAt,  bool paid,  DateTime? paymentConfirmedAt,  String state,  int revision,  DateTime? admittedAt,  bool documentsConfirmed,  int cameraRequired,  double? confirmedWeightKg,  DateTime? weightConfirmedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Participation() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String participationId,  String bookingId,  String businessDate,  String customerName,  double? weight,  DateTime arrivedAt,  bool paid,  DateTime? paymentConfirmedAt,  String state,  int revision,  DateTime? admittedAt,  bool documentsConfirmed,  int cameraRequired,  double? confirmedWeightKg,  DateTime? weightConfirmedAt)  $default,) {final _that = this;
switch (_that) {
case _Participation():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String participationId,  String bookingId,  String businessDate,  String customerName,  double? weight,  DateTime arrivedAt,  bool paid,  DateTime? paymentConfirmedAt,  String state,  int revision,  DateTime? admittedAt,  bool documentsConfirmed,  int cameraRequired,  double? confirmedWeightKg,  DateTime? weightConfirmedAt)?  $default,) {final _that = this;
switch (_that) {
case _Participation() when $default != null:
return $default(_that.participationId,_that.bookingId,_that.businessDate,_that.customerName,_that.weight,_that.arrivedAt,_that.paid,_that.paymentConfirmedAt,_that.state,_that.revision,_that.admittedAt,_that.documentsConfirmed,_that.cameraRequired,_that.confirmedWeightKg,_that.weightConfirmedAt);case _:
  return null;

}
}

}

/// @nodoc


class _Participation extends Participation {
  const _Participation({required this.participationId, required this.bookingId, required this.businessDate, required this.customerName, this.weight, required this.arrivedAt, required this.paid, this.paymentConfirmedAt, required this.state, required this.revision, this.admittedAt, required this.documentsConfirmed, required this.cameraRequired, this.confirmedWeightKg, this.weightConfirmedAt}): super._();
  

@override final  String participationId;
@override final  String bookingId;
/// 营业日 `yyyy-MM-dd`。
@override final  String businessDate;
@override final  String customerName;
/// 预约（申报）体重；称重确认后与 [confirmedWeightKg] 一致。
@override final  double? weight;
@override final  DateTime arrivedAt;
@override final  bool paid;
@override final  DateTime? paymentConfirmedAt;
@override final  String state;
@override final  int revision;
@override final  DateTime? admittedAt;
@override final  bool documentsConfirmed;
@override final  int cameraRequired;
@override final  double? confirmedWeightKg;
@override final  DateTime? weightConfirmedAt;

/// Create a copy of Participation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParticipationCopyWith<_Participation> get copyWith => __$ParticipationCopyWithImpl<_Participation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Participation&&(identical(other.participationId, participationId) || other.participationId == participationId)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.businessDate, businessDate) || other.businessDate == businessDate)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.arrivedAt, arrivedAt) || other.arrivedAt == arrivedAt)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.paymentConfirmedAt, paymentConfirmedAt) || other.paymentConfirmedAt == paymentConfirmedAt)&&(identical(other.state, state) || other.state == state)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.admittedAt, admittedAt) || other.admittedAt == admittedAt)&&(identical(other.documentsConfirmed, documentsConfirmed) || other.documentsConfirmed == documentsConfirmed)&&(identical(other.cameraRequired, cameraRequired) || other.cameraRequired == cameraRequired)&&(identical(other.confirmedWeightKg, confirmedWeightKg) || other.confirmedWeightKg == confirmedWeightKg)&&(identical(other.weightConfirmedAt, weightConfirmedAt) || other.weightConfirmedAt == weightConfirmedAt));
}


@override
int get hashCode => Object.hash(runtimeType,participationId,bookingId,businessDate,customerName,weight,arrivedAt,paid,paymentConfirmedAt,state,revision,admittedAt,documentsConfirmed,cameraRequired,confirmedWeightKg,weightConfirmedAt);

@override
String toString() {
  return 'Participation(participationId: $participationId, bookingId: $bookingId, businessDate: $businessDate, customerName: $customerName, weight: $weight, arrivedAt: $arrivedAt, paid: $paid, paymentConfirmedAt: $paymentConfirmedAt, state: $state, revision: $revision, admittedAt: $admittedAt, documentsConfirmed: $documentsConfirmed, cameraRequired: $cameraRequired, confirmedWeightKg: $confirmedWeightKg, weightConfirmedAt: $weightConfirmedAt)';
}


}

/// @nodoc
abstract mixin class _$ParticipationCopyWith<$Res> implements $ParticipationCopyWith<$Res> {
  factory _$ParticipationCopyWith(_Participation value, $Res Function(_Participation) _then) = __$ParticipationCopyWithImpl;
@override @useResult
$Res call({
 String participationId, String bookingId, String businessDate, String customerName, double? weight, DateTime arrivedAt, bool paid, DateTime? paymentConfirmedAt, String state, int revision, DateTime? admittedAt, bool documentsConfirmed, int cameraRequired, double? confirmedWeightKg, DateTime? weightConfirmedAt
});




}
/// @nodoc
class __$ParticipationCopyWithImpl<$Res>
    implements _$ParticipationCopyWith<$Res> {
  __$ParticipationCopyWithImpl(this._self, this._then);

  final _Participation _self;
  final $Res Function(_Participation) _then;

/// Create a copy of Participation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? participationId = null,Object? bookingId = null,Object? businessDate = null,Object? customerName = null,Object? weight = freezed,Object? arrivedAt = null,Object? paid = null,Object? paymentConfirmedAt = freezed,Object? state = null,Object? revision = null,Object? admittedAt = freezed,Object? documentsConfirmed = null,Object? cameraRequired = null,Object? confirmedWeightKg = freezed,Object? weightConfirmedAt = freezed,}) {
  return _then(_Participation(
participationId: null == participationId ? _self.participationId : participationId // ignore: cast_nullable_to_non_nullable
as String,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,businessDate: null == businessDate ? _self.businessDate : businessDate // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,arrivedAt: null == arrivedAt ? _self.arrivedAt : arrivedAt // ignore: cast_nullable_to_non_nullable
as DateTime,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as bool,paymentConfirmedAt: freezed == paymentConfirmedAt ? _self.paymentConfirmedAt : paymentConfirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,admittedAt: freezed == admittedAt ? _self.admittedAt : admittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,documentsConfirmed: null == documentsConfirmed ? _self.documentsConfirmed : documentsConfirmed // ignore: cast_nullable_to_non_nullable
as bool,cameraRequired: null == cameraRequired ? _self.cameraRequired : cameraRequired // ignore: cast_nullable_to_non_nullable
as int,confirmedWeightKg: freezed == confirmedWeightKg ? _self.confirmedWeightKg : confirmedWeightKg // ignore: cast_nullable_to_non_nullable
as double?,weightConfirmedAt: freezed == weightConfirmedAt ? _self.weightConfirmedAt : weightConfirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$CheckinTerms {

 String get locale; String get version; Map<String, String> get documents; int get revision;
/// Create a copy of CheckinTerms
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckinTermsCopyWith<CheckinTerms> get copyWith => _$CheckinTermsCopyWithImpl<CheckinTerms>(this as CheckinTerms, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckinTerms&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other.documents, documents)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,locale,version,const DeepCollectionEquality().hash(documents),revision);

@override
String toString() {
  return 'CheckinTerms(locale: $locale, version: $version, documents: $documents, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $CheckinTermsCopyWith<$Res>  {
  factory $CheckinTermsCopyWith(CheckinTerms value, $Res Function(CheckinTerms) _then) = _$CheckinTermsCopyWithImpl;
@useResult
$Res call({
 String locale, String version, Map<String, String> documents, int revision
});




}
/// @nodoc
class _$CheckinTermsCopyWithImpl<$Res>
    implements $CheckinTermsCopyWith<$Res> {
  _$CheckinTermsCopyWithImpl(this._self, this._then);

  final CheckinTerms _self;
  final $Res Function(CheckinTerms) _then;

/// Create a copy of CheckinTerms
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


/// Adds pattern-matching-related methods to [CheckinTerms].
extension CheckinTermsPatterns on CheckinTerms {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckinTerms value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckinTerms() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckinTerms value)  $default,){
final _that = this;
switch (_that) {
case _CheckinTerms():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckinTerms value)?  $default,){
final _that = this;
switch (_that) {
case _CheckinTerms() when $default != null:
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
case _CheckinTerms() when $default != null:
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
case _CheckinTerms():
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
case _CheckinTerms() when $default != null:
return $default(_that.locale,_that.version,_that.documents,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _CheckinTerms implements CheckinTerms {
  const _CheckinTerms({required this.locale, required this.version, required final  Map<String, String> documents, required this.revision}): _documents = documents;
  

@override final  String locale;
@override final  String version;
 final  Map<String, String> _documents;
@override Map<String, String> get documents {
  if (_documents is EqualUnmodifiableMapView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_documents);
}

@override final  int revision;

/// Create a copy of CheckinTerms
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckinTermsCopyWith<_CheckinTerms> get copyWith => __$CheckinTermsCopyWithImpl<_CheckinTerms>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckinTerms&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other._documents, _documents)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,locale,version,const DeepCollectionEquality().hash(_documents),revision);

@override
String toString() {
  return 'CheckinTerms(locale: $locale, version: $version, documents: $documents, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$CheckinTermsCopyWith<$Res> implements $CheckinTermsCopyWith<$Res> {
  factory _$CheckinTermsCopyWith(_CheckinTerms value, $Res Function(_CheckinTerms) _then) = __$CheckinTermsCopyWithImpl;
@override @useResult
$Res call({
 String locale, String version, Map<String, String> documents, int revision
});




}
/// @nodoc
class __$CheckinTermsCopyWithImpl<$Res>
    implements _$CheckinTermsCopyWith<$Res> {
  __$CheckinTermsCopyWithImpl(this._self, this._then);

  final _CheckinTerms _self;
  final $Res Function(_CheckinTerms) _then;

/// Create a copy of CheckinTerms
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? locale = null,Object? version = null,Object? documents = null,Object? revision = null,}) {
  return _then(_CheckinTerms(
locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as Map<String, String>,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$GiftSettlement {

 bool get valid;/// `DELETED` / `OUTSIDE_ORDER_VALIDITY` / 其他（停用）。
 String? get reason; DateTime get orderAt; double get faceAmount; double get deductedAmount; double get grossAmount; double get payableAmount;
/// Create a copy of GiftSettlement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GiftSettlementCopyWith<GiftSettlement> get copyWith => _$GiftSettlementCopyWithImpl<GiftSettlement>(this as GiftSettlement, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GiftSettlement&&(identical(other.valid, valid) || other.valid == valid)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.orderAt, orderAt) || other.orderAt == orderAt)&&(identical(other.faceAmount, faceAmount) || other.faceAmount == faceAmount)&&(identical(other.deductedAmount, deductedAmount) || other.deductedAmount == deductedAmount)&&(identical(other.grossAmount, grossAmount) || other.grossAmount == grossAmount)&&(identical(other.payableAmount, payableAmount) || other.payableAmount == payableAmount));
}


@override
int get hashCode => Object.hash(runtimeType,valid,reason,orderAt,faceAmount,deductedAmount,grossAmount,payableAmount);

@override
String toString() {
  return 'GiftSettlement(valid: $valid, reason: $reason, orderAt: $orderAt, faceAmount: $faceAmount, deductedAmount: $deductedAmount, grossAmount: $grossAmount, payableAmount: $payableAmount)';
}


}

/// @nodoc
abstract mixin class $GiftSettlementCopyWith<$Res>  {
  factory $GiftSettlementCopyWith(GiftSettlement value, $Res Function(GiftSettlement) _then) = _$GiftSettlementCopyWithImpl;
@useResult
$Res call({
 bool valid, String? reason, DateTime orderAt, double faceAmount, double deductedAmount, double grossAmount, double payableAmount
});




}
/// @nodoc
class _$GiftSettlementCopyWithImpl<$Res>
    implements $GiftSettlementCopyWith<$Res> {
  _$GiftSettlementCopyWithImpl(this._self, this._then);

  final GiftSettlement _self;
  final $Res Function(GiftSettlement) _then;

/// Create a copy of GiftSettlement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? valid = null,Object? reason = freezed,Object? orderAt = null,Object? faceAmount = null,Object? deductedAmount = null,Object? grossAmount = null,Object? payableAmount = null,}) {
  return _then(_self.copyWith(
valid: null == valid ? _self.valid : valid // ignore: cast_nullable_to_non_nullable
as bool,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,orderAt: null == orderAt ? _self.orderAt : orderAt // ignore: cast_nullable_to_non_nullable
as DateTime,faceAmount: null == faceAmount ? _self.faceAmount : faceAmount // ignore: cast_nullable_to_non_nullable
as double,deductedAmount: null == deductedAmount ? _self.deductedAmount : deductedAmount // ignore: cast_nullable_to_non_nullable
as double,grossAmount: null == grossAmount ? _self.grossAmount : grossAmount // ignore: cast_nullable_to_non_nullable
as double,payableAmount: null == payableAmount ? _self.payableAmount : payableAmount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [GiftSettlement].
extension GiftSettlementPatterns on GiftSettlement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GiftSettlement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GiftSettlement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GiftSettlement value)  $default,){
final _that = this;
switch (_that) {
case _GiftSettlement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GiftSettlement value)?  $default,){
final _that = this;
switch (_that) {
case _GiftSettlement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool valid,  String? reason,  DateTime orderAt,  double faceAmount,  double deductedAmount,  double grossAmount,  double payableAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GiftSettlement() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool valid,  String? reason,  DateTime orderAt,  double faceAmount,  double deductedAmount,  double grossAmount,  double payableAmount)  $default,) {final _that = this;
switch (_that) {
case _GiftSettlement():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool valid,  String? reason,  DateTime orderAt,  double faceAmount,  double deductedAmount,  double grossAmount,  double payableAmount)?  $default,) {final _that = this;
switch (_that) {
case _GiftSettlement() when $default != null:
return $default(_that.valid,_that.reason,_that.orderAt,_that.faceAmount,_that.deductedAmount,_that.grossAmount,_that.payableAmount);case _:
  return null;

}
}

}

/// @nodoc


class _GiftSettlement implements GiftSettlement {
  const _GiftSettlement({required this.valid, this.reason, required this.orderAt, required this.faceAmount, required this.deductedAmount, required this.grossAmount, required this.payableAmount});
  

@override final  bool valid;
/// `DELETED` / `OUTSIDE_ORDER_VALIDITY` / 其他（停用）。
@override final  String? reason;
@override final  DateTime orderAt;
@override final  double faceAmount;
@override final  double deductedAmount;
@override final  double grossAmount;
@override final  double payableAmount;

/// Create a copy of GiftSettlement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GiftSettlementCopyWith<_GiftSettlement> get copyWith => __$GiftSettlementCopyWithImpl<_GiftSettlement>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GiftSettlement&&(identical(other.valid, valid) || other.valid == valid)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.orderAt, orderAt) || other.orderAt == orderAt)&&(identical(other.faceAmount, faceAmount) || other.faceAmount == faceAmount)&&(identical(other.deductedAmount, deductedAmount) || other.deductedAmount == deductedAmount)&&(identical(other.grossAmount, grossAmount) || other.grossAmount == grossAmount)&&(identical(other.payableAmount, payableAmount) || other.payableAmount == payableAmount));
}


@override
int get hashCode => Object.hash(runtimeType,valid,reason,orderAt,faceAmount,deductedAmount,grossAmount,payableAmount);

@override
String toString() {
  return 'GiftSettlement(valid: $valid, reason: $reason, orderAt: $orderAt, faceAmount: $faceAmount, deductedAmount: $deductedAmount, grossAmount: $grossAmount, payableAmount: $payableAmount)';
}


}

/// @nodoc
abstract mixin class _$GiftSettlementCopyWith<$Res> implements $GiftSettlementCopyWith<$Res> {
  factory _$GiftSettlementCopyWith(_GiftSettlement value, $Res Function(_GiftSettlement) _then) = __$GiftSettlementCopyWithImpl;
@override @useResult
$Res call({
 bool valid, String? reason, DateTime orderAt, double faceAmount, double deductedAmount, double grossAmount, double payableAmount
});




}
/// @nodoc
class __$GiftSettlementCopyWithImpl<$Res>
    implements _$GiftSettlementCopyWith<$Res> {
  __$GiftSettlementCopyWithImpl(this._self, this._then);

  final _GiftSettlement _self;
  final $Res Function(_GiftSettlement) _then;

/// Create a copy of GiftSettlement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? valid = null,Object? reason = freezed,Object? orderAt = null,Object? faceAmount = null,Object? deductedAmount = null,Object? grossAmount = null,Object? payableAmount = null,}) {
  return _then(_GiftSettlement(
valid: null == valid ? _self.valid : valid // ignore: cast_nullable_to_non_nullable
as bool,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,orderAt: null == orderAt ? _self.orderAt : orderAt // ignore: cast_nullable_to_non_nullable
as DateTime,faceAmount: null == faceAmount ? _self.faceAmount : faceAmount // ignore: cast_nullable_to_non_nullable
as double,deductedAmount: null == deductedAmount ? _self.deductedAmount : deductedAmount // ignore: cast_nullable_to_non_nullable
as double,grossAmount: null == grossAmount ? _self.grossAmount : grossAmount // ignore: cast_nullable_to_non_nullable
as double,payableAmount: null == payableAmount ? _self.payableAmount : payableAmount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
