// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'overview_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OverviewDto {

 OverviewCountsDto get future; OverviewCountsDto get month; List<OverviewDayDto> get days;
/// Create a copy of OverviewDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverviewDtoCopyWith<OverviewDto> get copyWith => _$OverviewDtoCopyWithImpl<OverviewDto>(this as OverviewDto, _$identity);

  /// Serializes this OverviewDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewDto&&(identical(other.future, future) || other.future == future)&&(identical(other.month, month) || other.month == month)&&const DeepCollectionEquality().equals(other.days, days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,future,month,const DeepCollectionEquality().hash(days));

@override
String toString() {
  return 'OverviewDto(future: $future, month: $month, days: $days)';
}


}

/// @nodoc
abstract mixin class $OverviewDtoCopyWith<$Res>  {
  factory $OverviewDtoCopyWith(OverviewDto value, $Res Function(OverviewDto) _then) = _$OverviewDtoCopyWithImpl;
@useResult
$Res call({
 OverviewCountsDto future, OverviewCountsDto month, List<OverviewDayDto> days
});


$OverviewCountsDtoCopyWith<$Res> get future;$OverviewCountsDtoCopyWith<$Res> get month;

}
/// @nodoc
class _$OverviewDtoCopyWithImpl<$Res>
    implements $OverviewDtoCopyWith<$Res> {
  _$OverviewDtoCopyWithImpl(this._self, this._then);

  final OverviewDto _self;
  final $Res Function(OverviewDto) _then;

/// Create a copy of OverviewDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? future = null,Object? month = null,Object? days = null,}) {
  return _then(_self.copyWith(
future: null == future ? _self.future : future // ignore: cast_nullable_to_non_nullable
as OverviewCountsDto,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as OverviewCountsDto,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<OverviewDayDto>,
  ));
}
/// Create a copy of OverviewDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OverviewCountsDtoCopyWith<$Res> get future {
  
  return $OverviewCountsDtoCopyWith<$Res>(_self.future, (value) {
    return _then(_self.copyWith(future: value));
  });
}/// Create a copy of OverviewDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OverviewCountsDtoCopyWith<$Res> get month {
  
  return $OverviewCountsDtoCopyWith<$Res>(_self.month, (value) {
    return _then(_self.copyWith(month: value));
  });
}
}


/// Adds pattern-matching-related methods to [OverviewDto].
extension OverviewDtoPatterns on OverviewDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverviewDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverviewDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverviewDto value)  $default,){
final _that = this;
switch (_that) {
case _OverviewDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverviewDto value)?  $default,){
final _that = this;
switch (_that) {
case _OverviewDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OverviewCountsDto future,  OverviewCountsDto month,  List<OverviewDayDto> days)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverviewDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OverviewCountsDto future,  OverviewCountsDto month,  List<OverviewDayDto> days)  $default,) {final _that = this;
switch (_that) {
case _OverviewDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OverviewCountsDto future,  OverviewCountsDto month,  List<OverviewDayDto> days)?  $default,) {final _that = this;
switch (_that) {
case _OverviewDto() when $default != null:
return $default(_that.future,_that.month,_that.days);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OverviewDto extends OverviewDto {
  const _OverviewDto({required this.future, required this.month, final  List<OverviewDayDto> days = const <OverviewDayDto>[]}): _days = days,super._();
  factory _OverviewDto.fromJson(Map<String, dynamic> json) => _$OverviewDtoFromJson(json);

@override final  OverviewCountsDto future;
@override final  OverviewCountsDto month;
 final  List<OverviewDayDto> _days;
@override@JsonKey() List<OverviewDayDto> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}


/// Create a copy of OverviewDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverviewDtoCopyWith<_OverviewDto> get copyWith => __$OverviewDtoCopyWithImpl<_OverviewDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OverviewDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverviewDto&&(identical(other.future, future) || other.future == future)&&(identical(other.month, month) || other.month == month)&&const DeepCollectionEquality().equals(other._days, _days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,future,month,const DeepCollectionEquality().hash(_days));

@override
String toString() {
  return 'OverviewDto(future: $future, month: $month, days: $days)';
}


}

/// @nodoc
abstract mixin class _$OverviewDtoCopyWith<$Res> implements $OverviewDtoCopyWith<$Res> {
  factory _$OverviewDtoCopyWith(_OverviewDto value, $Res Function(_OverviewDto) _then) = __$OverviewDtoCopyWithImpl;
@override @useResult
$Res call({
 OverviewCountsDto future, OverviewCountsDto month, List<OverviewDayDto> days
});


@override $OverviewCountsDtoCopyWith<$Res> get future;@override $OverviewCountsDtoCopyWith<$Res> get month;

}
/// @nodoc
class __$OverviewDtoCopyWithImpl<$Res>
    implements _$OverviewDtoCopyWith<$Res> {
  __$OverviewDtoCopyWithImpl(this._self, this._then);

  final _OverviewDto _self;
  final $Res Function(_OverviewDto) _then;

/// Create a copy of OverviewDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? future = null,Object? month = null,Object? days = null,}) {
  return _then(_OverviewDto(
future: null == future ? _self.future : future // ignore: cast_nullable_to_non_nullable
as OverviewCountsDto,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as OverviewCountsDto,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<OverviewDayDto>,
  ));
}

/// Create a copy of OverviewDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OverviewCountsDtoCopyWith<$Res> get future {
  
  return $OverviewCountsDtoCopyWith<$Res>(_self.future, (value) {
    return _then(_self.copyWith(future: value));
  });
}/// Create a copy of OverviewDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OverviewCountsDtoCopyWith<$Res> get month {
  
  return $OverviewCountsDtoCopyWith<$Res>(_self.month, (value) {
    return _then(_self.copyWith(month: value));
  });
}
}


/// @nodoc
mixin _$OverviewCountsDto {

 int get people; int get cameras;
/// Create a copy of OverviewCountsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverviewCountsDtoCopyWith<OverviewCountsDto> get copyWith => _$OverviewCountsDtoCopyWithImpl<OverviewCountsDto>(this as OverviewCountsDto, _$identity);

  /// Serializes this OverviewCountsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewCountsDto&&(identical(other.people, people) || other.people == people)&&(identical(other.cameras, cameras) || other.cameras == cameras));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,people,cameras);

@override
String toString() {
  return 'OverviewCountsDto(people: $people, cameras: $cameras)';
}


}

/// @nodoc
abstract mixin class $OverviewCountsDtoCopyWith<$Res>  {
  factory $OverviewCountsDtoCopyWith(OverviewCountsDto value, $Res Function(OverviewCountsDto) _then) = _$OverviewCountsDtoCopyWithImpl;
@useResult
$Res call({
 int people, int cameras
});




}
/// @nodoc
class _$OverviewCountsDtoCopyWithImpl<$Res>
    implements $OverviewCountsDtoCopyWith<$Res> {
  _$OverviewCountsDtoCopyWithImpl(this._self, this._then);

  final OverviewCountsDto _self;
  final $Res Function(OverviewCountsDto) _then;

/// Create a copy of OverviewCountsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? people = null,Object? cameras = null,}) {
  return _then(_self.copyWith(
people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as int,cameras: null == cameras ? _self.cameras : cameras // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OverviewCountsDto].
extension OverviewCountsDtoPatterns on OverviewCountsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverviewCountsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverviewCountsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverviewCountsDto value)  $default,){
final _that = this;
switch (_that) {
case _OverviewCountsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverviewCountsDto value)?  $default,){
final _that = this;
switch (_that) {
case _OverviewCountsDto() when $default != null:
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
case _OverviewCountsDto() when $default != null:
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
case _OverviewCountsDto():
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
case _OverviewCountsDto() when $default != null:
return $default(_that.people,_that.cameras);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OverviewCountsDto extends OverviewCountsDto {
  const _OverviewCountsDto({this.people = 0, this.cameras = 0}): super._();
  factory _OverviewCountsDto.fromJson(Map<String, dynamic> json) => _$OverviewCountsDtoFromJson(json);

@override@JsonKey() final  int people;
@override@JsonKey() final  int cameras;

/// Create a copy of OverviewCountsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverviewCountsDtoCopyWith<_OverviewCountsDto> get copyWith => __$OverviewCountsDtoCopyWithImpl<_OverviewCountsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OverviewCountsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverviewCountsDto&&(identical(other.people, people) || other.people == people)&&(identical(other.cameras, cameras) || other.cameras == cameras));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,people,cameras);

@override
String toString() {
  return 'OverviewCountsDto(people: $people, cameras: $cameras)';
}


}

/// @nodoc
abstract mixin class _$OverviewCountsDtoCopyWith<$Res> implements $OverviewCountsDtoCopyWith<$Res> {
  factory _$OverviewCountsDtoCopyWith(_OverviewCountsDto value, $Res Function(_OverviewCountsDto) _then) = __$OverviewCountsDtoCopyWithImpl;
@override @useResult
$Res call({
 int people, int cameras
});




}
/// @nodoc
class __$OverviewCountsDtoCopyWithImpl<$Res>
    implements _$OverviewCountsDtoCopyWith<$Res> {
  __$OverviewCountsDtoCopyWithImpl(this._self, this._then);

  final _OverviewCountsDto _self;
  final $Res Function(_OverviewCountsDto) _then;

/// Create a copy of OverviewCountsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? people = null,Object? cameras = null,}) {
  return _then(_OverviewCountsDto(
people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as int,cameras: null == cameras ? _self.cameras : cameras // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$OverviewDayDto {

/// 营业日 `yyyy-MM-dd`（东京时区的日历日）。
 String get date; int get people; int get cameras;
/// Create a copy of OverviewDayDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverviewDayDtoCopyWith<OverviewDayDto> get copyWith => _$OverviewDayDtoCopyWithImpl<OverviewDayDto>(this as OverviewDayDto, _$identity);

  /// Serializes this OverviewDayDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewDayDto&&(identical(other.date, date) || other.date == date)&&(identical(other.people, people) || other.people == people)&&(identical(other.cameras, cameras) || other.cameras == cameras));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,people,cameras);

@override
String toString() {
  return 'OverviewDayDto(date: $date, people: $people, cameras: $cameras)';
}


}

/// @nodoc
abstract mixin class $OverviewDayDtoCopyWith<$Res>  {
  factory $OverviewDayDtoCopyWith(OverviewDayDto value, $Res Function(OverviewDayDto) _then) = _$OverviewDayDtoCopyWithImpl;
@useResult
$Res call({
 String date, int people, int cameras
});




}
/// @nodoc
class _$OverviewDayDtoCopyWithImpl<$Res>
    implements $OverviewDayDtoCopyWith<$Res> {
  _$OverviewDayDtoCopyWithImpl(this._self, this._then);

  final OverviewDayDto _self;
  final $Res Function(OverviewDayDto) _then;

/// Create a copy of OverviewDayDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? people = null,Object? cameras = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as int,cameras: null == cameras ? _self.cameras : cameras // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OverviewDayDto].
extension OverviewDayDtoPatterns on OverviewDayDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverviewDayDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverviewDayDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverviewDayDto value)  $default,){
final _that = this;
switch (_that) {
case _OverviewDayDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverviewDayDto value)?  $default,){
final _that = this;
switch (_that) {
case _OverviewDayDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  int people,  int cameras)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverviewDayDto() when $default != null:
return $default(_that.date,_that.people,_that.cameras);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  int people,  int cameras)  $default,) {final _that = this;
switch (_that) {
case _OverviewDayDto():
return $default(_that.date,_that.people,_that.cameras);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  int people,  int cameras)?  $default,) {final _that = this;
switch (_that) {
case _OverviewDayDto() when $default != null:
return $default(_that.date,_that.people,_that.cameras);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OverviewDayDto extends OverviewDayDto {
  const _OverviewDayDto({required this.date, this.people = 0, this.cameras = 0}): super._();
  factory _OverviewDayDto.fromJson(Map<String, dynamic> json) => _$OverviewDayDtoFromJson(json);

/// 营业日 `yyyy-MM-dd`（东京时区的日历日）。
@override final  String date;
@override@JsonKey() final  int people;
@override@JsonKey() final  int cameras;

/// Create a copy of OverviewDayDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverviewDayDtoCopyWith<_OverviewDayDto> get copyWith => __$OverviewDayDtoCopyWithImpl<_OverviewDayDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OverviewDayDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverviewDayDto&&(identical(other.date, date) || other.date == date)&&(identical(other.people, people) || other.people == people)&&(identical(other.cameras, cameras) || other.cameras == cameras));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,people,cameras);

@override
String toString() {
  return 'OverviewDayDto(date: $date, people: $people, cameras: $cameras)';
}


}

/// @nodoc
abstract mixin class _$OverviewDayDtoCopyWith<$Res> implements $OverviewDayDtoCopyWith<$Res> {
  factory _$OverviewDayDtoCopyWith(_OverviewDayDto value, $Res Function(_OverviewDayDto) _then) = __$OverviewDayDtoCopyWithImpl;
@override @useResult
$Res call({
 String date, int people, int cameras
});




}
/// @nodoc
class __$OverviewDayDtoCopyWithImpl<$Res>
    implements _$OverviewDayDtoCopyWith<$Res> {
  __$OverviewDayDtoCopyWithImpl(this._self, this._then);

  final _OverviewDayDto _self;
  final $Res Function(_OverviewDayDto) _then;

/// Create a copy of OverviewDayDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? people = null,Object? cameras = null,}) {
  return _then(_OverviewDayDto(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as int,cameras: null == cameras ? _self.cameras : cameras // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
