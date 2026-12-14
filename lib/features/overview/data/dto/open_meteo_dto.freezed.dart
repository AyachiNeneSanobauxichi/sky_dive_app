// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'open_meteo_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OpenMeteoResponseDto {

 OpenMeteoCurrentDto get current;
/// Create a copy of OpenMeteoResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenMeteoResponseDtoCopyWith<OpenMeteoResponseDto> get copyWith => _$OpenMeteoResponseDtoCopyWithImpl<OpenMeteoResponseDto>(this as OpenMeteoResponseDto, _$identity);

  /// Serializes this OpenMeteoResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenMeteoResponseDto&&(identical(other.current, current) || other.current == current));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,current);

@override
String toString() {
  return 'OpenMeteoResponseDto(current: $current)';
}


}

/// @nodoc
abstract mixin class $OpenMeteoResponseDtoCopyWith<$Res>  {
  factory $OpenMeteoResponseDtoCopyWith(OpenMeteoResponseDto value, $Res Function(OpenMeteoResponseDto) _then) = _$OpenMeteoResponseDtoCopyWithImpl;
@useResult
$Res call({
 OpenMeteoCurrentDto current
});


$OpenMeteoCurrentDtoCopyWith<$Res> get current;

}
/// @nodoc
class _$OpenMeteoResponseDtoCopyWithImpl<$Res>
    implements $OpenMeteoResponseDtoCopyWith<$Res> {
  _$OpenMeteoResponseDtoCopyWithImpl(this._self, this._then);

  final OpenMeteoResponseDto _self;
  final $Res Function(OpenMeteoResponseDto) _then;

/// Create a copy of OpenMeteoResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? current = null,}) {
  return _then(_self.copyWith(
current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as OpenMeteoCurrentDto,
  ));
}
/// Create a copy of OpenMeteoResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpenMeteoCurrentDtoCopyWith<$Res> get current {
  
  return $OpenMeteoCurrentDtoCopyWith<$Res>(_self.current, (value) {
    return _then(_self.copyWith(current: value));
  });
}
}


/// Adds pattern-matching-related methods to [OpenMeteoResponseDto].
extension OpenMeteoResponseDtoPatterns on OpenMeteoResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpenMeteoResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpenMeteoResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpenMeteoResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _OpenMeteoResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpenMeteoResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _OpenMeteoResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OpenMeteoCurrentDto current)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpenMeteoResponseDto() when $default != null:
return $default(_that.current);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OpenMeteoCurrentDto current)  $default,) {final _that = this;
switch (_that) {
case _OpenMeteoResponseDto():
return $default(_that.current);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OpenMeteoCurrentDto current)?  $default,) {final _that = this;
switch (_that) {
case _OpenMeteoResponseDto() when $default != null:
return $default(_that.current);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OpenMeteoResponseDto implements OpenMeteoResponseDto {
  const _OpenMeteoResponseDto({required this.current});
  factory _OpenMeteoResponseDto.fromJson(Map<String, dynamic> json) => _$OpenMeteoResponseDtoFromJson(json);

@override final  OpenMeteoCurrentDto current;

/// Create a copy of OpenMeteoResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenMeteoResponseDtoCopyWith<_OpenMeteoResponseDto> get copyWith => __$OpenMeteoResponseDtoCopyWithImpl<_OpenMeteoResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OpenMeteoResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpenMeteoResponseDto&&(identical(other.current, current) || other.current == current));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,current);

@override
String toString() {
  return 'OpenMeteoResponseDto(current: $current)';
}


}

/// @nodoc
abstract mixin class _$OpenMeteoResponseDtoCopyWith<$Res> implements $OpenMeteoResponseDtoCopyWith<$Res> {
  factory _$OpenMeteoResponseDtoCopyWith(_OpenMeteoResponseDto value, $Res Function(_OpenMeteoResponseDto) _then) = __$OpenMeteoResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 OpenMeteoCurrentDto current
});


@override $OpenMeteoCurrentDtoCopyWith<$Res> get current;

}
/// @nodoc
class __$OpenMeteoResponseDtoCopyWithImpl<$Res>
    implements _$OpenMeteoResponseDtoCopyWith<$Res> {
  __$OpenMeteoResponseDtoCopyWithImpl(this._self, this._then);

  final _OpenMeteoResponseDto _self;
  final $Res Function(_OpenMeteoResponseDto) _then;

/// Create a copy of OpenMeteoResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? current = null,}) {
  return _then(_OpenMeteoResponseDto(
current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as OpenMeteoCurrentDto,
  ));
}

/// Create a copy of OpenMeteoResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpenMeteoCurrentDtoCopyWith<$Res> get current {
  
  return $OpenMeteoCurrentDtoCopyWith<$Res>(_self.current, (value) {
    return _then(_self.copyWith(current: value));
  });
}
}


/// @nodoc
mixin _$OpenMeteoCurrentDto {

@JsonKey(name: "temperature_2m") double get temperature;@JsonKey(name: "wind_speed_10m") double get windSpeed;@JsonKey(name: "wind_direction_10m") double get windDirection;@JsonKey(name: "weather_code") int get weatherCode;@JsonKey(name: "is_day") int get isDay;/// Unix 秒（请求时指定了 `timeformat=unixtime`）。
 int get time;
/// Create a copy of OpenMeteoCurrentDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenMeteoCurrentDtoCopyWith<OpenMeteoCurrentDto> get copyWith => _$OpenMeteoCurrentDtoCopyWithImpl<OpenMeteoCurrentDto>(this as OpenMeteoCurrentDto, _$identity);

  /// Serializes this OpenMeteoCurrentDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenMeteoCurrentDto&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.windSpeed, windSpeed) || other.windSpeed == windSpeed)&&(identical(other.windDirection, windDirection) || other.windDirection == windDirection)&&(identical(other.weatherCode, weatherCode) || other.weatherCode == weatherCode)&&(identical(other.isDay, isDay) || other.isDay == isDay)&&(identical(other.time, time) || other.time == time));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,temperature,windSpeed,windDirection,weatherCode,isDay,time);

@override
String toString() {
  return 'OpenMeteoCurrentDto(temperature: $temperature, windSpeed: $windSpeed, windDirection: $windDirection, weatherCode: $weatherCode, isDay: $isDay, time: $time)';
}


}

/// @nodoc
abstract mixin class $OpenMeteoCurrentDtoCopyWith<$Res>  {
  factory $OpenMeteoCurrentDtoCopyWith(OpenMeteoCurrentDto value, $Res Function(OpenMeteoCurrentDto) _then) = _$OpenMeteoCurrentDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "temperature_2m") double temperature,@JsonKey(name: "wind_speed_10m") double windSpeed,@JsonKey(name: "wind_direction_10m") double windDirection,@JsonKey(name: "weather_code") int weatherCode,@JsonKey(name: "is_day") int isDay, int time
});




}
/// @nodoc
class _$OpenMeteoCurrentDtoCopyWithImpl<$Res>
    implements $OpenMeteoCurrentDtoCopyWith<$Res> {
  _$OpenMeteoCurrentDtoCopyWithImpl(this._self, this._then);

  final OpenMeteoCurrentDto _self;
  final $Res Function(OpenMeteoCurrentDto) _then;

/// Create a copy of OpenMeteoCurrentDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? temperature = null,Object? windSpeed = null,Object? windDirection = null,Object? weatherCode = null,Object? isDay = null,Object? time = null,}) {
  return _then(_self.copyWith(
temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,windSpeed: null == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as double,windDirection: null == windDirection ? _self.windDirection : windDirection // ignore: cast_nullable_to_non_nullable
as double,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as int,isDay: null == isDay ? _self.isDay : isDay // ignore: cast_nullable_to_non_nullable
as int,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OpenMeteoCurrentDto].
extension OpenMeteoCurrentDtoPatterns on OpenMeteoCurrentDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpenMeteoCurrentDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpenMeteoCurrentDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpenMeteoCurrentDto value)  $default,){
final _that = this;
switch (_that) {
case _OpenMeteoCurrentDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpenMeteoCurrentDto value)?  $default,){
final _that = this;
switch (_that) {
case _OpenMeteoCurrentDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "temperature_2m")  double temperature, @JsonKey(name: "wind_speed_10m")  double windSpeed, @JsonKey(name: "wind_direction_10m")  double windDirection, @JsonKey(name: "weather_code")  int weatherCode, @JsonKey(name: "is_day")  int isDay,  int time)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpenMeteoCurrentDto() when $default != null:
return $default(_that.temperature,_that.windSpeed,_that.windDirection,_that.weatherCode,_that.isDay,_that.time);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "temperature_2m")  double temperature, @JsonKey(name: "wind_speed_10m")  double windSpeed, @JsonKey(name: "wind_direction_10m")  double windDirection, @JsonKey(name: "weather_code")  int weatherCode, @JsonKey(name: "is_day")  int isDay,  int time)  $default,) {final _that = this;
switch (_that) {
case _OpenMeteoCurrentDto():
return $default(_that.temperature,_that.windSpeed,_that.windDirection,_that.weatherCode,_that.isDay,_that.time);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "temperature_2m")  double temperature, @JsonKey(name: "wind_speed_10m")  double windSpeed, @JsonKey(name: "wind_direction_10m")  double windDirection, @JsonKey(name: "weather_code")  int weatherCode, @JsonKey(name: "is_day")  int isDay,  int time)?  $default,) {final _that = this;
switch (_that) {
case _OpenMeteoCurrentDto() when $default != null:
return $default(_that.temperature,_that.windSpeed,_that.windDirection,_that.weatherCode,_that.isDay,_that.time);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OpenMeteoCurrentDto implements OpenMeteoCurrentDto {
  const _OpenMeteoCurrentDto({@JsonKey(name: "temperature_2m") required this.temperature, @JsonKey(name: "wind_speed_10m") required this.windSpeed, @JsonKey(name: "wind_direction_10m") required this.windDirection, @JsonKey(name: "weather_code") required this.weatherCode, @JsonKey(name: "is_day") required this.isDay, required this.time});
  factory _OpenMeteoCurrentDto.fromJson(Map<String, dynamic> json) => _$OpenMeteoCurrentDtoFromJson(json);

@override@JsonKey(name: "temperature_2m") final  double temperature;
@override@JsonKey(name: "wind_speed_10m") final  double windSpeed;
@override@JsonKey(name: "wind_direction_10m") final  double windDirection;
@override@JsonKey(name: "weather_code") final  int weatherCode;
@override@JsonKey(name: "is_day") final  int isDay;
/// Unix 秒（请求时指定了 `timeformat=unixtime`）。
@override final  int time;

/// Create a copy of OpenMeteoCurrentDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenMeteoCurrentDtoCopyWith<_OpenMeteoCurrentDto> get copyWith => __$OpenMeteoCurrentDtoCopyWithImpl<_OpenMeteoCurrentDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OpenMeteoCurrentDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpenMeteoCurrentDto&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.windSpeed, windSpeed) || other.windSpeed == windSpeed)&&(identical(other.windDirection, windDirection) || other.windDirection == windDirection)&&(identical(other.weatherCode, weatherCode) || other.weatherCode == weatherCode)&&(identical(other.isDay, isDay) || other.isDay == isDay)&&(identical(other.time, time) || other.time == time));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,temperature,windSpeed,windDirection,weatherCode,isDay,time);

@override
String toString() {
  return 'OpenMeteoCurrentDto(temperature: $temperature, windSpeed: $windSpeed, windDirection: $windDirection, weatherCode: $weatherCode, isDay: $isDay, time: $time)';
}


}

/// @nodoc
abstract mixin class _$OpenMeteoCurrentDtoCopyWith<$Res> implements $OpenMeteoCurrentDtoCopyWith<$Res> {
  factory _$OpenMeteoCurrentDtoCopyWith(_OpenMeteoCurrentDto value, $Res Function(_OpenMeteoCurrentDto) _then) = __$OpenMeteoCurrentDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "temperature_2m") double temperature,@JsonKey(name: "wind_speed_10m") double windSpeed,@JsonKey(name: "wind_direction_10m") double windDirection,@JsonKey(name: "weather_code") int weatherCode,@JsonKey(name: "is_day") int isDay, int time
});




}
/// @nodoc
class __$OpenMeteoCurrentDtoCopyWithImpl<$Res>
    implements _$OpenMeteoCurrentDtoCopyWith<$Res> {
  __$OpenMeteoCurrentDtoCopyWithImpl(this._self, this._then);

  final _OpenMeteoCurrentDto _self;
  final $Res Function(_OpenMeteoCurrentDto) _then;

/// Create a copy of OpenMeteoCurrentDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? temperature = null,Object? windSpeed = null,Object? windDirection = null,Object? weatherCode = null,Object? isDay = null,Object? time = null,}) {
  return _then(_OpenMeteoCurrentDto(
temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,windSpeed: null == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as double,windDirection: null == windDirection ? _self.windDirection : windDirection // ignore: cast_nullable_to_non_nullable
as double,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as int,isDay: null == isDay ? _self.isDay : isDay // ignore: cast_nullable_to_non_nullable
as int,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
