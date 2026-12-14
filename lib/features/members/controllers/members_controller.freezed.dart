// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'members_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MemberOverview {

 MemberSettlement get settlement; List<MemberApplication> get applications;
/// Create a copy of MemberOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberOverviewCopyWith<MemberOverview> get copyWith => _$MemberOverviewCopyWithImpl<MemberOverview>(this as MemberOverview, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberOverview&&(identical(other.settlement, settlement) || other.settlement == settlement)&&const DeepCollectionEquality().equals(other.applications, applications));
}


@override
int get hashCode => Object.hash(runtimeType,settlement,const DeepCollectionEquality().hash(applications));

@override
String toString() {
  return 'MemberOverview(settlement: $settlement, applications: $applications)';
}


}

/// @nodoc
abstract mixin class $MemberOverviewCopyWith<$Res>  {
  factory $MemberOverviewCopyWith(MemberOverview value, $Res Function(MemberOverview) _then) = _$MemberOverviewCopyWithImpl;
@useResult
$Res call({
 MemberSettlement settlement, List<MemberApplication> applications
});


$MemberSettlementCopyWith<$Res> get settlement;

}
/// @nodoc
class _$MemberOverviewCopyWithImpl<$Res>
    implements $MemberOverviewCopyWith<$Res> {
  _$MemberOverviewCopyWithImpl(this._self, this._then);

  final MemberOverview _self;
  final $Res Function(MemberOverview) _then;

/// Create a copy of MemberOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? settlement = null,Object? applications = null,}) {
  return _then(_self.copyWith(
settlement: null == settlement ? _self.settlement : settlement // ignore: cast_nullable_to_non_nullable
as MemberSettlement,applications: null == applications ? _self.applications : applications // ignore: cast_nullable_to_non_nullable
as List<MemberApplication>,
  ));
}
/// Create a copy of MemberOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberSettlementCopyWith<$Res> get settlement {
  
  return $MemberSettlementCopyWith<$Res>(_self.settlement, (value) {
    return _then(_self.copyWith(settlement: value));
  });
}
}


/// Adds pattern-matching-related methods to [MemberOverview].
extension MemberOverviewPatterns on MemberOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberOverview value)  $default,){
final _that = this;
switch (_that) {
case _MemberOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberOverview value)?  $default,){
final _that = this;
switch (_that) {
case _MemberOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MemberSettlement settlement,  List<MemberApplication> applications)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberOverview() when $default != null:
return $default(_that.settlement,_that.applications);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MemberSettlement settlement,  List<MemberApplication> applications)  $default,) {final _that = this;
switch (_that) {
case _MemberOverview():
return $default(_that.settlement,_that.applications);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MemberSettlement settlement,  List<MemberApplication> applications)?  $default,) {final _that = this;
switch (_that) {
case _MemberOverview() when $default != null:
return $default(_that.settlement,_that.applications);case _:
  return null;

}
}

}

/// @nodoc


class _MemberOverview implements MemberOverview {
  const _MemberOverview({required this.settlement, required final  List<MemberApplication> applications}): _applications = applications;
  

@override final  MemberSettlement settlement;
 final  List<MemberApplication> _applications;
@override List<MemberApplication> get applications {
  if (_applications is EqualUnmodifiableListView) return _applications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_applications);
}


/// Create a copy of MemberOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberOverviewCopyWith<_MemberOverview> get copyWith => __$MemberOverviewCopyWithImpl<_MemberOverview>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberOverview&&(identical(other.settlement, settlement) || other.settlement == settlement)&&const DeepCollectionEquality().equals(other._applications, _applications));
}


@override
int get hashCode => Object.hash(runtimeType,settlement,const DeepCollectionEquality().hash(_applications));

@override
String toString() {
  return 'MemberOverview(settlement: $settlement, applications: $applications)';
}


}

/// @nodoc
abstract mixin class _$MemberOverviewCopyWith<$Res> implements $MemberOverviewCopyWith<$Res> {
  factory _$MemberOverviewCopyWith(_MemberOverview value, $Res Function(_MemberOverview) _then) = __$MemberOverviewCopyWithImpl;
@override @useResult
$Res call({
 MemberSettlement settlement, List<MemberApplication> applications
});


@override $MemberSettlementCopyWith<$Res> get settlement;

}
/// @nodoc
class __$MemberOverviewCopyWithImpl<$Res>
    implements _$MemberOverviewCopyWith<$Res> {
  __$MemberOverviewCopyWithImpl(this._self, this._then);

  final _MemberOverview _self;
  final $Res Function(_MemberOverview) _then;

/// Create a copy of MemberOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? settlement = null,Object? applications = null,}) {
  return _then(_MemberOverview(
settlement: null == settlement ? _self.settlement : settlement // ignore: cast_nullable_to_non_nullable
as MemberSettlement,applications: null == applications ? _self._applications : applications // ignore: cast_nullable_to_non_nullable
as List<MemberApplication>,
  ));
}

/// Create a copy of MemberOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberSettlementCopyWith<$Res> get settlement {
  
  return $MemberSettlementCopyWith<$Res>(_self.settlement, (value) {
    return _then(_self.copyWith(settlement: value));
  });
}
}

/// @nodoc
mixin _$MemberApplicationView {

 MemberApplicationDetail get detail; MemberSettlement get settlement; List<MemberReviewEvent> get reviews;
/// Create a copy of MemberApplicationView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberApplicationViewCopyWith<MemberApplicationView> get copyWith => _$MemberApplicationViewCopyWithImpl<MemberApplicationView>(this as MemberApplicationView, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberApplicationView&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.settlement, settlement) || other.settlement == settlement)&&const DeepCollectionEquality().equals(other.reviews, reviews));
}


@override
int get hashCode => Object.hash(runtimeType,detail,settlement,const DeepCollectionEquality().hash(reviews));

@override
String toString() {
  return 'MemberApplicationView(detail: $detail, settlement: $settlement, reviews: $reviews)';
}


}

/// @nodoc
abstract mixin class $MemberApplicationViewCopyWith<$Res>  {
  factory $MemberApplicationViewCopyWith(MemberApplicationView value, $Res Function(MemberApplicationView) _then) = _$MemberApplicationViewCopyWithImpl;
@useResult
$Res call({
 MemberApplicationDetail detail, MemberSettlement settlement, List<MemberReviewEvent> reviews
});


$MemberApplicationDetailCopyWith<$Res> get detail;$MemberSettlementCopyWith<$Res> get settlement;

}
/// @nodoc
class _$MemberApplicationViewCopyWithImpl<$Res>
    implements $MemberApplicationViewCopyWith<$Res> {
  _$MemberApplicationViewCopyWithImpl(this._self, this._then);

  final MemberApplicationView _self;
  final $Res Function(MemberApplicationView) _then;

/// Create a copy of MemberApplicationView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? detail = null,Object? settlement = null,Object? reviews = null,}) {
  return _then(_self.copyWith(
detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as MemberApplicationDetail,settlement: null == settlement ? _self.settlement : settlement // ignore: cast_nullable_to_non_nullable
as MemberSettlement,reviews: null == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as List<MemberReviewEvent>,
  ));
}
/// Create a copy of MemberApplicationView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberApplicationDetailCopyWith<$Res> get detail {
  
  return $MemberApplicationDetailCopyWith<$Res>(_self.detail, (value) {
    return _then(_self.copyWith(detail: value));
  });
}/// Create a copy of MemberApplicationView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberSettlementCopyWith<$Res> get settlement {
  
  return $MemberSettlementCopyWith<$Res>(_self.settlement, (value) {
    return _then(_self.copyWith(settlement: value));
  });
}
}


/// Adds pattern-matching-related methods to [MemberApplicationView].
extension MemberApplicationViewPatterns on MemberApplicationView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberApplicationView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberApplicationView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberApplicationView value)  $default,){
final _that = this;
switch (_that) {
case _MemberApplicationView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberApplicationView value)?  $default,){
final _that = this;
switch (_that) {
case _MemberApplicationView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MemberApplicationDetail detail,  MemberSettlement settlement,  List<MemberReviewEvent> reviews)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberApplicationView() when $default != null:
return $default(_that.detail,_that.settlement,_that.reviews);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MemberApplicationDetail detail,  MemberSettlement settlement,  List<MemberReviewEvent> reviews)  $default,) {final _that = this;
switch (_that) {
case _MemberApplicationView():
return $default(_that.detail,_that.settlement,_that.reviews);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MemberApplicationDetail detail,  MemberSettlement settlement,  List<MemberReviewEvent> reviews)?  $default,) {final _that = this;
switch (_that) {
case _MemberApplicationView() when $default != null:
return $default(_that.detail,_that.settlement,_that.reviews);case _:
  return null;

}
}

}

/// @nodoc


class _MemberApplicationView extends MemberApplicationView {
  const _MemberApplicationView({required this.detail, required this.settlement, required final  List<MemberReviewEvent> reviews}): _reviews = reviews,super._();
  

@override final  MemberApplicationDetail detail;
@override final  MemberSettlement settlement;
 final  List<MemberReviewEvent> _reviews;
@override List<MemberReviewEvent> get reviews {
  if (_reviews is EqualUnmodifiableListView) return _reviews;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reviews);
}


/// Create a copy of MemberApplicationView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberApplicationViewCopyWith<_MemberApplicationView> get copyWith => __$MemberApplicationViewCopyWithImpl<_MemberApplicationView>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberApplicationView&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.settlement, settlement) || other.settlement == settlement)&&const DeepCollectionEquality().equals(other._reviews, _reviews));
}


@override
int get hashCode => Object.hash(runtimeType,detail,settlement,const DeepCollectionEquality().hash(_reviews));

@override
String toString() {
  return 'MemberApplicationView(detail: $detail, settlement: $settlement, reviews: $reviews)';
}


}

/// @nodoc
abstract mixin class _$MemberApplicationViewCopyWith<$Res> implements $MemberApplicationViewCopyWith<$Res> {
  factory _$MemberApplicationViewCopyWith(_MemberApplicationView value, $Res Function(_MemberApplicationView) _then) = __$MemberApplicationViewCopyWithImpl;
@override @useResult
$Res call({
 MemberApplicationDetail detail, MemberSettlement settlement, List<MemberReviewEvent> reviews
});


@override $MemberApplicationDetailCopyWith<$Res> get detail;@override $MemberSettlementCopyWith<$Res> get settlement;

}
/// @nodoc
class __$MemberApplicationViewCopyWithImpl<$Res>
    implements _$MemberApplicationViewCopyWith<$Res> {
  __$MemberApplicationViewCopyWithImpl(this._self, this._then);

  final _MemberApplicationView _self;
  final $Res Function(_MemberApplicationView) _then;

/// Create a copy of MemberApplicationView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? detail = null,Object? settlement = null,Object? reviews = null,}) {
  return _then(_MemberApplicationView(
detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as MemberApplicationDetail,settlement: null == settlement ? _self.settlement : settlement // ignore: cast_nullable_to_non_nullable
as MemberSettlement,reviews: null == reviews ? _self._reviews : reviews // ignore: cast_nullable_to_non_nullable
as List<MemberReviewEvent>,
  ));
}

/// Create a copy of MemberApplicationView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberApplicationDetailCopyWith<$Res> get detail {
  
  return $MemberApplicationDetailCopyWith<$Res>(_self.detail, (value) {
    return _then(_self.copyWith(detail: value));
  });
}/// Create a copy of MemberApplicationView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberSettlementCopyWith<$Res> get settlement {
  
  return $MemberSettlementCopyWith<$Res>(_self.settlement, (value) {
    return _then(_self.copyWith(settlement: value));
  });
}
}

/// @nodoc
mixin _$MemberPaymentView {

 MemberSettlement get settlement; List<MemberPaymentEvent> get events;
/// Create a copy of MemberPaymentView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberPaymentViewCopyWith<MemberPaymentView> get copyWith => _$MemberPaymentViewCopyWithImpl<MemberPaymentView>(this as MemberPaymentView, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberPaymentView&&(identical(other.settlement, settlement) || other.settlement == settlement)&&const DeepCollectionEquality().equals(other.events, events));
}


@override
int get hashCode => Object.hash(runtimeType,settlement,const DeepCollectionEquality().hash(events));

@override
String toString() {
  return 'MemberPaymentView(settlement: $settlement, events: $events)';
}


}

/// @nodoc
abstract mixin class $MemberPaymentViewCopyWith<$Res>  {
  factory $MemberPaymentViewCopyWith(MemberPaymentView value, $Res Function(MemberPaymentView) _then) = _$MemberPaymentViewCopyWithImpl;
@useResult
$Res call({
 MemberSettlement settlement, List<MemberPaymentEvent> events
});


$MemberSettlementCopyWith<$Res> get settlement;

}
/// @nodoc
class _$MemberPaymentViewCopyWithImpl<$Res>
    implements $MemberPaymentViewCopyWith<$Res> {
  _$MemberPaymentViewCopyWithImpl(this._self, this._then);

  final MemberPaymentView _self;
  final $Res Function(MemberPaymentView) _then;

/// Create a copy of MemberPaymentView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? settlement = null,Object? events = null,}) {
  return _then(_self.copyWith(
settlement: null == settlement ? _self.settlement : settlement // ignore: cast_nullable_to_non_nullable
as MemberSettlement,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as List<MemberPaymentEvent>,
  ));
}
/// Create a copy of MemberPaymentView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberSettlementCopyWith<$Res> get settlement {
  
  return $MemberSettlementCopyWith<$Res>(_self.settlement, (value) {
    return _then(_self.copyWith(settlement: value));
  });
}
}


/// Adds pattern-matching-related methods to [MemberPaymentView].
extension MemberPaymentViewPatterns on MemberPaymentView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberPaymentView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberPaymentView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberPaymentView value)  $default,){
final _that = this;
switch (_that) {
case _MemberPaymentView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberPaymentView value)?  $default,){
final _that = this;
switch (_that) {
case _MemberPaymentView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MemberSettlement settlement,  List<MemberPaymentEvent> events)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberPaymentView() when $default != null:
return $default(_that.settlement,_that.events);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MemberSettlement settlement,  List<MemberPaymentEvent> events)  $default,) {final _that = this;
switch (_that) {
case _MemberPaymentView():
return $default(_that.settlement,_that.events);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MemberSettlement settlement,  List<MemberPaymentEvent> events)?  $default,) {final _that = this;
switch (_that) {
case _MemberPaymentView() when $default != null:
return $default(_that.settlement,_that.events);case _:
  return null;

}
}

}

/// @nodoc


class _MemberPaymentView implements MemberPaymentView {
  const _MemberPaymentView({required this.settlement, required final  List<MemberPaymentEvent> events}): _events = events;
  

@override final  MemberSettlement settlement;
 final  List<MemberPaymentEvent> _events;
@override List<MemberPaymentEvent> get events {
  if (_events is EqualUnmodifiableListView) return _events;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_events);
}


/// Create a copy of MemberPaymentView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberPaymentViewCopyWith<_MemberPaymentView> get copyWith => __$MemberPaymentViewCopyWithImpl<_MemberPaymentView>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberPaymentView&&(identical(other.settlement, settlement) || other.settlement == settlement)&&const DeepCollectionEquality().equals(other._events, _events));
}


@override
int get hashCode => Object.hash(runtimeType,settlement,const DeepCollectionEquality().hash(_events));

@override
String toString() {
  return 'MemberPaymentView(settlement: $settlement, events: $events)';
}


}

/// @nodoc
abstract mixin class _$MemberPaymentViewCopyWith<$Res> implements $MemberPaymentViewCopyWith<$Res> {
  factory _$MemberPaymentViewCopyWith(_MemberPaymentView value, $Res Function(_MemberPaymentView) _then) = __$MemberPaymentViewCopyWithImpl;
@override @useResult
$Res call({
 MemberSettlement settlement, List<MemberPaymentEvent> events
});


@override $MemberSettlementCopyWith<$Res> get settlement;

}
/// @nodoc
class __$MemberPaymentViewCopyWithImpl<$Res>
    implements _$MemberPaymentViewCopyWith<$Res> {
  __$MemberPaymentViewCopyWithImpl(this._self, this._then);

  final _MemberPaymentView _self;
  final $Res Function(_MemberPaymentView) _then;

/// Create a copy of MemberPaymentView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? settlement = null,Object? events = null,}) {
  return _then(_MemberPaymentView(
settlement: null == settlement ? _self.settlement : settlement // ignore: cast_nullable_to_non_nullable
as MemberSettlement,events: null == events ? _self._events : events // ignore: cast_nullable_to_non_nullable
as List<MemberPaymentEvent>,
  ));
}

/// Create a copy of MemberPaymentView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberSettlementCopyWith<$Res> get settlement {
  
  return $MemberSettlementCopyWith<$Res>(_self.settlement, (value) {
    return _then(_self.copyWith(settlement: value));
  });
}
}

// dart format on
