// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_overview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingCounts {

 int get people; int get cameras;
/// Create a copy of BookingCounts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCountsCopyWith<BookingCounts> get copyWith => _$BookingCountsCopyWithImpl<BookingCounts>(this as BookingCounts, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingCounts&&(identical(other.people, people) || other.people == people)&&(identical(other.cameras, cameras) || other.cameras == cameras));
}


@override
int get hashCode => Object.hash(runtimeType,people,cameras);

@override
String toString() {
  return 'BookingCounts(people: $people, cameras: $cameras)';
}


}

/// @nodoc
abstract mixin class $BookingCountsCopyWith<$Res>  {
  factory $BookingCountsCopyWith(BookingCounts value, $Res Function(BookingCounts) _then) = _$BookingCountsCopyWithImpl;
@useResult
$Res call({
 int people, int cameras
});




}
/// @nodoc
class _$BookingCountsCopyWithImpl<$Res>
    implements $BookingCountsCopyWith<$Res> {
  _$BookingCountsCopyWithImpl(this._self, this._then);

  final BookingCounts _self;
  final $Res Function(BookingCounts) _then;

/// Create a copy of BookingCounts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? people = null,Object? cameras = null,}) {
  return _then(_self.copyWith(
people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as int,cameras: null == cameras ? _self.cameras : cameras // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingCounts].
extension BookingCountsPatterns on BookingCounts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingCounts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingCounts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingCounts value)  $default,){
final _that = this;
switch (_that) {
case _BookingCounts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingCounts value)?  $default,){
final _that = this;
switch (_that) {
case _BookingCounts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int people,  int cameras)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingCounts() when $default != null:
return $default(_that.people,_that.cameras);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int people,  int cameras)  $default,) {final _that = this;
switch (_that) {
case _BookingCounts():
return $default(_that.people,_that.cameras);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int people,  int cameras)?  $default,) {final _that = this;
switch (_that) {
case _BookingCounts() when $default != null:
return $default(_that.people,_that.cameras);case _:
  return null;

}
}

}

/// @nodoc


class _BookingCounts implements BookingCounts {
  const _BookingCounts({required this.people, required this.cameras});
  

@override final  int people;
@override final  int cameras;

/// Create a copy of BookingCounts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingCountsCopyWith<_BookingCounts> get copyWith => __$BookingCountsCopyWithImpl<_BookingCounts>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingCounts&&(identical(other.people, people) || other.people == people)&&(identical(other.cameras, cameras) || other.cameras == cameras));
}


@override
int get hashCode => Object.hash(runtimeType,people,cameras);

@override
String toString() {
  return 'BookingCounts(people: $people, cameras: $cameras)';
}


}

/// @nodoc
abstract mixin class _$BookingCountsCopyWith<$Res> implements $BookingCountsCopyWith<$Res> {
  factory _$BookingCountsCopyWith(_BookingCounts value, $Res Function(_BookingCounts) _then) = __$BookingCountsCopyWithImpl;
@override @useResult
$Res call({
 int people, int cameras
});




}
/// @nodoc
class __$BookingCountsCopyWithImpl<$Res>
    implements _$BookingCountsCopyWith<$Res> {
  __$BookingCountsCopyWithImpl(this._self, this._then);

  final _BookingCounts _self;
  final $Res Function(_BookingCounts) _then;

/// Create a copy of BookingCounts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? people = null,Object? cameras = null,}) {
  return _then(_BookingCounts(
people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as int,cameras: null == cameras ? _self.cameras : cameras // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$DailyBookingCounts {

/// 营业日（东京日历日）。只有年月日有意义，时分秒恒为 0、时区按本地解释——
/// 它表示"哪一天"，不是一个时刻，不能拿去做时区换算。
 DateTime get date; BookingCounts get counts;
/// Create a copy of DailyBookingCounts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyBookingCountsCopyWith<DailyBookingCounts> get copyWith => _$DailyBookingCountsCopyWithImpl<DailyBookingCounts>(this as DailyBookingCounts, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyBookingCounts&&(identical(other.date, date) || other.date == date)&&(identical(other.counts, counts) || other.counts == counts));
}


@override
int get hashCode => Object.hash(runtimeType,date,counts);

@override
String toString() {
  return 'DailyBookingCounts(date: $date, counts: $counts)';
}


}

/// @nodoc
abstract mixin class $DailyBookingCountsCopyWith<$Res>  {
  factory $DailyBookingCountsCopyWith(DailyBookingCounts value, $Res Function(DailyBookingCounts) _then) = _$DailyBookingCountsCopyWithImpl;
@useResult
$Res call({
 DateTime date, BookingCounts counts
});


$BookingCountsCopyWith<$Res> get counts;

}
/// @nodoc
class _$DailyBookingCountsCopyWithImpl<$Res>
    implements $DailyBookingCountsCopyWith<$Res> {
  _$DailyBookingCountsCopyWithImpl(this._self, this._then);

  final DailyBookingCounts _self;
  final $Res Function(DailyBookingCounts) _then;

/// Create a copy of DailyBookingCounts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? counts = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as BookingCounts,
  ));
}
/// Create a copy of DailyBookingCounts
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingCountsCopyWith<$Res> get counts {
  
  return $BookingCountsCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}


/// Adds pattern-matching-related methods to [DailyBookingCounts].
extension DailyBookingCountsPatterns on DailyBookingCounts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyBookingCounts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyBookingCounts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyBookingCounts value)  $default,){
final _that = this;
switch (_that) {
case _DailyBookingCounts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyBookingCounts value)?  $default,){
final _that = this;
switch (_that) {
case _DailyBookingCounts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  BookingCounts counts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyBookingCounts() when $default != null:
return $default(_that.date,_that.counts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  BookingCounts counts)  $default,) {final _that = this;
switch (_that) {
case _DailyBookingCounts():
return $default(_that.date,_that.counts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  BookingCounts counts)?  $default,) {final _that = this;
switch (_that) {
case _DailyBookingCounts() when $default != null:
return $default(_that.date,_that.counts);case _:
  return null;

}
}

}

/// @nodoc


class _DailyBookingCounts implements DailyBookingCounts {
  const _DailyBookingCounts({required this.date, required this.counts});
  

/// 营业日（东京日历日）。只有年月日有意义，时分秒恒为 0、时区按本地解释——
/// 它表示"哪一天"，不是一个时刻，不能拿去做时区换算。
@override final  DateTime date;
@override final  BookingCounts counts;

/// Create a copy of DailyBookingCounts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyBookingCountsCopyWith<_DailyBookingCounts> get copyWith => __$DailyBookingCountsCopyWithImpl<_DailyBookingCounts>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyBookingCounts&&(identical(other.date, date) || other.date == date)&&(identical(other.counts, counts) || other.counts == counts));
}


@override
int get hashCode => Object.hash(runtimeType,date,counts);

@override
String toString() {
  return 'DailyBookingCounts(date: $date, counts: $counts)';
}


}

/// @nodoc
abstract mixin class _$DailyBookingCountsCopyWith<$Res> implements $DailyBookingCountsCopyWith<$Res> {
  factory _$DailyBookingCountsCopyWith(_DailyBookingCounts value, $Res Function(_DailyBookingCounts) _then) = __$DailyBookingCountsCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, BookingCounts counts
});


@override $BookingCountsCopyWith<$Res> get counts;

}
/// @nodoc
class __$DailyBookingCountsCopyWithImpl<$Res>
    implements _$DailyBookingCountsCopyWith<$Res> {
  __$DailyBookingCountsCopyWithImpl(this._self, this._then);

  final _DailyBookingCounts _self;
  final $Res Function(_DailyBookingCounts) _then;

/// Create a copy of DailyBookingCounts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? counts = null,}) {
  return _then(_DailyBookingCounts(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as BookingCounts,
  ));
}

/// Create a copy of DailyBookingCounts
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingCountsCopyWith<$Res> get counts {
  
  return $BookingCountsCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}

/// @nodoc
mixin _$BookingOverview {

 BookingCounts get future; BookingCounts get month; List<DailyBookingCounts> get days;
/// Create a copy of BookingOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingOverviewCopyWith<BookingOverview> get copyWith => _$BookingOverviewCopyWithImpl<BookingOverview>(this as BookingOverview, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingOverview&&(identical(other.future, future) || other.future == future)&&(identical(other.month, month) || other.month == month)&&const DeepCollectionEquality().equals(other.days, days));
}


@override
int get hashCode => Object.hash(runtimeType,future,month,const DeepCollectionEquality().hash(days));

@override
String toString() {
  return 'BookingOverview(future: $future, month: $month, days: $days)';
}


}

/// @nodoc
abstract mixin class $BookingOverviewCopyWith<$Res>  {
  factory $BookingOverviewCopyWith(BookingOverview value, $Res Function(BookingOverview) _then) = _$BookingOverviewCopyWithImpl;
@useResult
$Res call({
 BookingCounts future, BookingCounts month, List<DailyBookingCounts> days
});


$BookingCountsCopyWith<$Res> get future;$BookingCountsCopyWith<$Res> get month;

}
/// @nodoc
class _$BookingOverviewCopyWithImpl<$Res>
    implements $BookingOverviewCopyWith<$Res> {
  _$BookingOverviewCopyWithImpl(this._self, this._then);

  final BookingOverview _self;
  final $Res Function(BookingOverview) _then;

/// Create a copy of BookingOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? future = null,Object? month = null,Object? days = null,}) {
  return _then(_self.copyWith(
future: null == future ? _self.future : future // ignore: cast_nullable_to_non_nullable
as BookingCounts,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as BookingCounts,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<DailyBookingCounts>,
  ));
}
/// Create a copy of BookingOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingCountsCopyWith<$Res> get future {
  
  return $BookingCountsCopyWith<$Res>(_self.future, (value) {
    return _then(_self.copyWith(future: value));
  });
}/// Create a copy of BookingOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingCountsCopyWith<$Res> get month {
  
  return $BookingCountsCopyWith<$Res>(_self.month, (value) {
    return _then(_self.copyWith(month: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingOverview].
extension BookingOverviewPatterns on BookingOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingOverview value)  $default,){
final _that = this;
switch (_that) {
case _BookingOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingOverview value)?  $default,){
final _that = this;
switch (_that) {
case _BookingOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BookingCounts future,  BookingCounts month,  List<DailyBookingCounts> days)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingOverview() when $default != null:
return $default(_that.future,_that.month,_that.days);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BookingCounts future,  BookingCounts month,  List<DailyBookingCounts> days)  $default,) {final _that = this;
switch (_that) {
case _BookingOverview():
return $default(_that.future,_that.month,_that.days);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BookingCounts future,  BookingCounts month,  List<DailyBookingCounts> days)?  $default,) {final _that = this;
switch (_that) {
case _BookingOverview() when $default != null:
return $default(_that.future,_that.month,_that.days);case _:
  return null;

}
}

}

/// @nodoc


class _BookingOverview implements BookingOverview {
  const _BookingOverview({required this.future, required this.month, required final  List<DailyBookingCounts> days}): _days = days;
  

@override final  BookingCounts future;
@override final  BookingCounts month;
 final  List<DailyBookingCounts> _days;
@override List<DailyBookingCounts> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}


/// Create a copy of BookingOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingOverviewCopyWith<_BookingOverview> get copyWith => __$BookingOverviewCopyWithImpl<_BookingOverview>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingOverview&&(identical(other.future, future) || other.future == future)&&(identical(other.month, month) || other.month == month)&&const DeepCollectionEquality().equals(other._days, _days));
}


@override
int get hashCode => Object.hash(runtimeType,future,month,const DeepCollectionEquality().hash(_days));

@override
String toString() {
  return 'BookingOverview(future: $future, month: $month, days: $days)';
}


}

/// @nodoc
abstract mixin class _$BookingOverviewCopyWith<$Res> implements $BookingOverviewCopyWith<$Res> {
  factory _$BookingOverviewCopyWith(_BookingOverview value, $Res Function(_BookingOverview) _then) = __$BookingOverviewCopyWithImpl;
@override @useResult
$Res call({
 BookingCounts future, BookingCounts month, List<DailyBookingCounts> days
});


@override $BookingCountsCopyWith<$Res> get future;@override $BookingCountsCopyWith<$Res> get month;

}
/// @nodoc
class __$BookingOverviewCopyWithImpl<$Res>
    implements _$BookingOverviewCopyWith<$Res> {
  __$BookingOverviewCopyWithImpl(this._self, this._then);

  final _BookingOverview _self;
  final $Res Function(_BookingOverview) _then;

/// Create a copy of BookingOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? future = null,Object? month = null,Object? days = null,}) {
  return _then(_BookingOverview(
future: null == future ? _self.future : future // ignore: cast_nullable_to_non_nullable
as BookingCounts,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as BookingCounts,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<DailyBookingCounts>,
  ));
}

/// Create a copy of BookingOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingCountsCopyWith<$Res> get future {
  
  return $BookingCountsCopyWith<$Res>(_self.future, (value) {
    return _then(_self.copyWith(future: value));
  });
}/// Create a copy of BookingOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingCountsCopyWith<$Res> get month {
  
  return $BookingCountsCopyWith<$Res>(_self.month, (value) {
    return _then(_self.copyWith(month: value));
  });
}
}

// dart format on
