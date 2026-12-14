// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statistics_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StatisticsData {

 StatisticsReport get report; FinanceReport get finance;
/// Create a copy of StatisticsData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatisticsDataCopyWith<StatisticsData> get copyWith => _$StatisticsDataCopyWithImpl<StatisticsData>(this as StatisticsData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatisticsData&&(identical(other.report, report) || other.report == report)&&(identical(other.finance, finance) || other.finance == finance));
}


@override
int get hashCode => Object.hash(runtimeType,report,finance);

@override
String toString() {
  return 'StatisticsData(report: $report, finance: $finance)';
}


}

/// @nodoc
abstract mixin class $StatisticsDataCopyWith<$Res>  {
  factory $StatisticsDataCopyWith(StatisticsData value, $Res Function(StatisticsData) _then) = _$StatisticsDataCopyWithImpl;
@useResult
$Res call({
 StatisticsReport report, FinanceReport finance
});


$StatisticsReportCopyWith<$Res> get report;$FinanceReportCopyWith<$Res> get finance;

}
/// @nodoc
class _$StatisticsDataCopyWithImpl<$Res>
    implements $StatisticsDataCopyWith<$Res> {
  _$StatisticsDataCopyWithImpl(this._self, this._then);

  final StatisticsData _self;
  final $Res Function(StatisticsData) _then;

/// Create a copy of StatisticsData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? report = null,Object? finance = null,}) {
  return _then(_self.copyWith(
report: null == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as StatisticsReport,finance: null == finance ? _self.finance : finance // ignore: cast_nullable_to_non_nullable
as FinanceReport,
  ));
}
/// Create a copy of StatisticsData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatisticsReportCopyWith<$Res> get report {
  
  return $StatisticsReportCopyWith<$Res>(_self.report, (value) {
    return _then(_self.copyWith(report: value));
  });
}/// Create a copy of StatisticsData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FinanceReportCopyWith<$Res> get finance {
  
  return $FinanceReportCopyWith<$Res>(_self.finance, (value) {
    return _then(_self.copyWith(finance: value));
  });
}
}


/// Adds pattern-matching-related methods to [StatisticsData].
extension StatisticsDataPatterns on StatisticsData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatisticsData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatisticsData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatisticsData value)  $default,){
final _that = this;
switch (_that) {
case _StatisticsData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatisticsData value)?  $default,){
final _that = this;
switch (_that) {
case _StatisticsData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StatisticsReport report,  FinanceReport finance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatisticsData() when $default != null:
return $default(_that.report,_that.finance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StatisticsReport report,  FinanceReport finance)  $default,) {final _that = this;
switch (_that) {
case _StatisticsData():
return $default(_that.report,_that.finance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StatisticsReport report,  FinanceReport finance)?  $default,) {final _that = this;
switch (_that) {
case _StatisticsData() when $default != null:
return $default(_that.report,_that.finance);case _:
  return null;

}
}

}

/// @nodoc


class _StatisticsData implements StatisticsData {
  const _StatisticsData({required this.report, required this.finance});
  

@override final  StatisticsReport report;
@override final  FinanceReport finance;

/// Create a copy of StatisticsData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatisticsDataCopyWith<_StatisticsData> get copyWith => __$StatisticsDataCopyWithImpl<_StatisticsData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatisticsData&&(identical(other.report, report) || other.report == report)&&(identical(other.finance, finance) || other.finance == finance));
}


@override
int get hashCode => Object.hash(runtimeType,report,finance);

@override
String toString() {
  return 'StatisticsData(report: $report, finance: $finance)';
}


}

/// @nodoc
abstract mixin class _$StatisticsDataCopyWith<$Res> implements $StatisticsDataCopyWith<$Res> {
  factory _$StatisticsDataCopyWith(_StatisticsData value, $Res Function(_StatisticsData) _then) = __$StatisticsDataCopyWithImpl;
@override @useResult
$Res call({
 StatisticsReport report, FinanceReport finance
});


@override $StatisticsReportCopyWith<$Res> get report;@override $FinanceReportCopyWith<$Res> get finance;

}
/// @nodoc
class __$StatisticsDataCopyWithImpl<$Res>
    implements _$StatisticsDataCopyWith<$Res> {
  __$StatisticsDataCopyWithImpl(this._self, this._then);

  final _StatisticsData _self;
  final $Res Function(_StatisticsData) _then;

/// Create a copy of StatisticsData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? report = null,Object? finance = null,}) {
  return _then(_StatisticsData(
report: null == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as StatisticsReport,finance: null == finance ? _self.finance : finance // ignore: cast_nullable_to_non_nullable
as FinanceReport,
  ));
}

/// Create a copy of StatisticsData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatisticsReportCopyWith<$Res> get report {
  
  return $StatisticsReportCopyWith<$Res>(_self.report, (value) {
    return _then(_self.copyWith(report: value));
  });
}/// Create a copy of StatisticsData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FinanceReportCopyWith<$Res> get finance {
  
  return $FinanceReportCopyWith<$Res>(_self.finance, (value) {
    return _then(_self.copyWith(finance: value));
  });
}
}

// dart format on
