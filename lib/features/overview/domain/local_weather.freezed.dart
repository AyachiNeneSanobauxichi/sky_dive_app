// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'local_weather.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocalWeather {

/// 气温（°C）。
 double get temperature;/// 10 米风速（m/s）——跳伞判断起跳条件看的就是它，单位必须是 m/s 而不是 km/h。
 double get windSpeed;/// 风向（度，0 = 北风）。
 double get windDirection; WeatherCondition get condition; bool get isDay;/// 观测时刻。
 DateTime get observedAt;/// 地名（反向地理编码失败时为经纬度文本）。
 String get locationName;
/// Create a copy of LocalWeather
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocalWeatherCopyWith<LocalWeather> get copyWith => _$LocalWeatherCopyWithImpl<LocalWeather>(this as LocalWeather, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalWeather&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.windSpeed, windSpeed) || other.windSpeed == windSpeed)&&(identical(other.windDirection, windDirection) || other.windDirection == windDirection)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.isDay, isDay) || other.isDay == isDay)&&(identical(other.observedAt, observedAt) || other.observedAt == observedAt)&&(identical(other.locationName, locationName) || other.locationName == locationName));
}


@override
int get hashCode => Object.hash(runtimeType,temperature,windSpeed,windDirection,condition,isDay,observedAt,locationName);

@override
String toString() {
  return 'LocalWeather(temperature: $temperature, windSpeed: $windSpeed, windDirection: $windDirection, condition: $condition, isDay: $isDay, observedAt: $observedAt, locationName: $locationName)';
}


}

/// @nodoc
abstract mixin class $LocalWeatherCopyWith<$Res>  {
  factory $LocalWeatherCopyWith(LocalWeather value, $Res Function(LocalWeather) _then) = _$LocalWeatherCopyWithImpl;
@useResult
$Res call({
 double temperature, double windSpeed, double windDirection, WeatherCondition condition, bool isDay, DateTime observedAt, String locationName
});




}
/// @nodoc
class _$LocalWeatherCopyWithImpl<$Res>
    implements $LocalWeatherCopyWith<$Res> {
  _$LocalWeatherCopyWithImpl(this._self, this._then);

  final LocalWeather _self;
  final $Res Function(LocalWeather) _then;

/// Create a copy of LocalWeather
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? temperature = null,Object? windSpeed = null,Object? windDirection = null,Object? condition = null,Object? isDay = null,Object? observedAt = null,Object? locationName = null,}) {
  return _then(_self.copyWith(
temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,windSpeed: null == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as double,windDirection: null == windDirection ? _self.windDirection : windDirection // ignore: cast_nullable_to_non_nullable
as double,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as WeatherCondition,isDay: null == isDay ? _self.isDay : isDay // ignore: cast_nullable_to_non_nullable
as bool,observedAt: null == observedAt ? _self.observedAt : observedAt // ignore: cast_nullable_to_non_nullable
as DateTime,locationName: null == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LocalWeather].
extension LocalWeatherPatterns on LocalWeather {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocalWeather value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocalWeather() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocalWeather value)  $default,){
final _that = this;
switch (_that) {
case _LocalWeather():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocalWeather value)?  $default,){
final _that = this;
switch (_that) {
case _LocalWeather() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double temperature,  double windSpeed,  double windDirection,  WeatherCondition condition,  bool isDay,  DateTime observedAt,  String locationName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocalWeather() when $default != null:
return $default(_that.temperature,_that.windSpeed,_that.windDirection,_that.condition,_that.isDay,_that.observedAt,_that.locationName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double temperature,  double windSpeed,  double windDirection,  WeatherCondition condition,  bool isDay,  DateTime observedAt,  String locationName)  $default,) {final _that = this;
switch (_that) {
case _LocalWeather():
return $default(_that.temperature,_that.windSpeed,_that.windDirection,_that.condition,_that.isDay,_that.observedAt,_that.locationName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double temperature,  double windSpeed,  double windDirection,  WeatherCondition condition,  bool isDay,  DateTime observedAt,  String locationName)?  $default,) {final _that = this;
switch (_that) {
case _LocalWeather() when $default != null:
return $default(_that.temperature,_that.windSpeed,_that.windDirection,_that.condition,_that.isDay,_that.observedAt,_that.locationName);case _:
  return null;

}
}

}

/// @nodoc


class _LocalWeather implements LocalWeather {
  const _LocalWeather({required this.temperature, required this.windSpeed, required this.windDirection, required this.condition, required this.isDay, required this.observedAt, required this.locationName});
  

/// 气温（°C）。
@override final  double temperature;
/// 10 米风速（m/s）——跳伞判断起跳条件看的就是它，单位必须是 m/s 而不是 km/h。
@override final  double windSpeed;
/// 风向（度，0 = 北风）。
@override final  double windDirection;
@override final  WeatherCondition condition;
@override final  bool isDay;
/// 观测时刻。
@override final  DateTime observedAt;
/// 地名（反向地理编码失败时为经纬度文本）。
@override final  String locationName;

/// Create a copy of LocalWeather
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocalWeatherCopyWith<_LocalWeather> get copyWith => __$LocalWeatherCopyWithImpl<_LocalWeather>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocalWeather&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.windSpeed, windSpeed) || other.windSpeed == windSpeed)&&(identical(other.windDirection, windDirection) || other.windDirection == windDirection)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.isDay, isDay) || other.isDay == isDay)&&(identical(other.observedAt, observedAt) || other.observedAt == observedAt)&&(identical(other.locationName, locationName) || other.locationName == locationName));
}


@override
int get hashCode => Object.hash(runtimeType,temperature,windSpeed,windDirection,condition,isDay,observedAt,locationName);

@override
String toString() {
  return 'LocalWeather(temperature: $temperature, windSpeed: $windSpeed, windDirection: $windDirection, condition: $condition, isDay: $isDay, observedAt: $observedAt, locationName: $locationName)';
}


}

/// @nodoc
abstract mixin class _$LocalWeatherCopyWith<$Res> implements $LocalWeatherCopyWith<$Res> {
  factory _$LocalWeatherCopyWith(_LocalWeather value, $Res Function(_LocalWeather) _then) = __$LocalWeatherCopyWithImpl;
@override @useResult
$Res call({
 double temperature, double windSpeed, double windDirection, WeatherCondition condition, bool isDay, DateTime observedAt, String locationName
});




}
/// @nodoc
class __$LocalWeatherCopyWithImpl<$Res>
    implements _$LocalWeatherCopyWith<$Res> {
  __$LocalWeatherCopyWithImpl(this._self, this._then);

  final _LocalWeather _self;
  final $Res Function(_LocalWeather) _then;

/// Create a copy of LocalWeather
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? temperature = null,Object? windSpeed = null,Object? windDirection = null,Object? condition = null,Object? isDay = null,Object? observedAt = null,Object? locationName = null,}) {
  return _then(_LocalWeather(
temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,windSpeed: null == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as double,windDirection: null == windDirection ? _self.windDirection : windDirection // ignore: cast_nullable_to_non_nullable
as double,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as WeatherCondition,isDay: null == isDay ? _self.isDay : isDay // ignore: cast_nullable_to_non_nullable
as bool,observedAt: null == observedAt ? _self.observedAt : observedAt // ignore: cast_nullable_to_non_nullable
as DateTime,locationName: null == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
