// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingView {

 BookingDetails get details; BookingRemarks get remarks;
/// Create a copy of BookingView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingViewCopyWith<BookingView> get copyWith => _$BookingViewCopyWithImpl<BookingView>(this as BookingView, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingView&&(identical(other.details, details) || other.details == details)&&(identical(other.remarks, remarks) || other.remarks == remarks));
}


@override
int get hashCode => Object.hash(runtimeType,details,remarks);

@override
String toString() {
  return 'BookingView(details: $details, remarks: $remarks)';
}


}

/// @nodoc
abstract mixin class $BookingViewCopyWith<$Res>  {
  factory $BookingViewCopyWith(BookingView value, $Res Function(BookingView) _then) = _$BookingViewCopyWithImpl;
@useResult
$Res call({
 BookingDetails details, BookingRemarks remarks
});


$BookingDetailsCopyWith<$Res> get details;$BookingRemarksCopyWith<$Res> get remarks;

}
/// @nodoc
class _$BookingViewCopyWithImpl<$Res>
    implements $BookingViewCopyWith<$Res> {
  _$BookingViewCopyWithImpl(this._self, this._then);

  final BookingView _self;
  final $Res Function(BookingView) _then;

/// Create a copy of BookingView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? details = null,Object? remarks = null,}) {
  return _then(_self.copyWith(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as BookingDetails,remarks: null == remarks ? _self.remarks : remarks // ignore: cast_nullable_to_non_nullable
as BookingRemarks,
  ));
}
/// Create a copy of BookingView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingDetailsCopyWith<$Res> get details {
  
  return $BookingDetailsCopyWith<$Res>(_self.details, (value) {
    return _then(_self.copyWith(details: value));
  });
}/// Create a copy of BookingView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingRemarksCopyWith<$Res> get remarks {
  
  return $BookingRemarksCopyWith<$Res>(_self.remarks, (value) {
    return _then(_self.copyWith(remarks: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingView].
extension BookingViewPatterns on BookingView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingView value)  $default,){
final _that = this;
switch (_that) {
case _BookingView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingView value)?  $default,){
final _that = this;
switch (_that) {
case _BookingView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BookingDetails details,  BookingRemarks remarks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingView() when $default != null:
return $default(_that.details,_that.remarks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BookingDetails details,  BookingRemarks remarks)  $default,) {final _that = this;
switch (_that) {
case _BookingView():
return $default(_that.details,_that.remarks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BookingDetails details,  BookingRemarks remarks)?  $default,) {final _that = this;
switch (_that) {
case _BookingView() when $default != null:
return $default(_that.details,_that.remarks);case _:
  return null;

}
}

}

/// @nodoc


class _BookingView implements BookingView {
  const _BookingView({required this.details, required this.remarks});
  

@override final  BookingDetails details;
@override final  BookingRemarks remarks;

/// Create a copy of BookingView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingViewCopyWith<_BookingView> get copyWith => __$BookingViewCopyWithImpl<_BookingView>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingView&&(identical(other.details, details) || other.details == details)&&(identical(other.remarks, remarks) || other.remarks == remarks));
}


@override
int get hashCode => Object.hash(runtimeType,details,remarks);

@override
String toString() {
  return 'BookingView(details: $details, remarks: $remarks)';
}


}

/// @nodoc
abstract mixin class _$BookingViewCopyWith<$Res> implements $BookingViewCopyWith<$Res> {
  factory _$BookingViewCopyWith(_BookingView value, $Res Function(_BookingView) _then) = __$BookingViewCopyWithImpl;
@override @useResult
$Res call({
 BookingDetails details, BookingRemarks remarks
});


@override $BookingDetailsCopyWith<$Res> get details;@override $BookingRemarksCopyWith<$Res> get remarks;

}
/// @nodoc
class __$BookingViewCopyWithImpl<$Res>
    implements _$BookingViewCopyWith<$Res> {
  __$BookingViewCopyWithImpl(this._self, this._then);

  final _BookingView _self;
  final $Res Function(_BookingView) _then;

/// Create a copy of BookingView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? details = null,Object? remarks = null,}) {
  return _then(_BookingView(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as BookingDetails,remarks: null == remarks ? _self.remarks : remarks // ignore: cast_nullable_to_non_nullable
as BookingRemarks,
  ));
}

/// Create a copy of BookingView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingDetailsCopyWith<$Res> get details {
  
  return $BookingDetailsCopyWith<$Res>(_self.details, (value) {
    return _then(_self.copyWith(details: value));
  });
}/// Create a copy of BookingView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingRemarksCopyWith<$Res> get remarks {
  
  return $BookingRemarksCopyWith<$Res>(_self.remarks, (value) {
    return _then(_self.copyWith(remarks: value));
  });
}
}

// dart format on
