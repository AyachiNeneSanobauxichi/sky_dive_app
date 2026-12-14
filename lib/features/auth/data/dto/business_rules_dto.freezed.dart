// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'business_rules_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BusinessRulesDto {

 String get version; String get businessTimezone; List<StaffIdentityRuleDto> get staffIdentities; List<ModuleRuleDto> get modules; bool get functionLevelPermissionSwitchesAdded;
/// Create a copy of BusinessRulesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessRulesDtoCopyWith<BusinessRulesDto> get copyWith => _$BusinessRulesDtoCopyWithImpl<BusinessRulesDto>(this as BusinessRulesDto, _$identity);

  /// Serializes this BusinessRulesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessRulesDto&&(identical(other.version, version) || other.version == version)&&(identical(other.businessTimezone, businessTimezone) || other.businessTimezone == businessTimezone)&&const DeepCollectionEquality().equals(other.staffIdentities, staffIdentities)&&const DeepCollectionEquality().equals(other.modules, modules)&&(identical(other.functionLevelPermissionSwitchesAdded, functionLevelPermissionSwitchesAdded) || other.functionLevelPermissionSwitchesAdded == functionLevelPermissionSwitchesAdded));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,businessTimezone,const DeepCollectionEquality().hash(staffIdentities),const DeepCollectionEquality().hash(modules),functionLevelPermissionSwitchesAdded);

@override
String toString() {
  return 'BusinessRulesDto(version: $version, businessTimezone: $businessTimezone, staffIdentities: $staffIdentities, modules: $modules, functionLevelPermissionSwitchesAdded: $functionLevelPermissionSwitchesAdded)';
}


}

/// @nodoc
abstract mixin class $BusinessRulesDtoCopyWith<$Res>  {
  factory $BusinessRulesDtoCopyWith(BusinessRulesDto value, $Res Function(BusinessRulesDto) _then) = _$BusinessRulesDtoCopyWithImpl;
@useResult
$Res call({
 String version, String businessTimezone, List<StaffIdentityRuleDto> staffIdentities, List<ModuleRuleDto> modules, bool functionLevelPermissionSwitchesAdded
});




}
/// @nodoc
class _$BusinessRulesDtoCopyWithImpl<$Res>
    implements $BusinessRulesDtoCopyWith<$Res> {
  _$BusinessRulesDtoCopyWithImpl(this._self, this._then);

  final BusinessRulesDto _self;
  final $Res Function(BusinessRulesDto) _then;

/// Create a copy of BusinessRulesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? businessTimezone = null,Object? staffIdentities = null,Object? modules = null,Object? functionLevelPermissionSwitchesAdded = null,}) {
  return _then(_self.copyWith(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,businessTimezone: null == businessTimezone ? _self.businessTimezone : businessTimezone // ignore: cast_nullable_to_non_nullable
as String,staffIdentities: null == staffIdentities ? _self.staffIdentities : staffIdentities // ignore: cast_nullable_to_non_nullable
as List<StaffIdentityRuleDto>,modules: null == modules ? _self.modules : modules // ignore: cast_nullable_to_non_nullable
as List<ModuleRuleDto>,functionLevelPermissionSwitchesAdded: null == functionLevelPermissionSwitchesAdded ? _self.functionLevelPermissionSwitchesAdded : functionLevelPermissionSwitchesAdded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessRulesDto].
extension BusinessRulesDtoPatterns on BusinessRulesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessRulesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessRulesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessRulesDto value)  $default,){
final _that = this;
switch (_that) {
case _BusinessRulesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessRulesDto value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessRulesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String version,  String businessTimezone,  List<StaffIdentityRuleDto> staffIdentities,  List<ModuleRuleDto> modules,  bool functionLevelPermissionSwitchesAdded)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessRulesDto() when $default != null:
return $default(_that.version,_that.businessTimezone,_that.staffIdentities,_that.modules,_that.functionLevelPermissionSwitchesAdded);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String version,  String businessTimezone,  List<StaffIdentityRuleDto> staffIdentities,  List<ModuleRuleDto> modules,  bool functionLevelPermissionSwitchesAdded)  $default,) {final _that = this;
switch (_that) {
case _BusinessRulesDto():
return $default(_that.version,_that.businessTimezone,_that.staffIdentities,_that.modules,_that.functionLevelPermissionSwitchesAdded);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String version,  String businessTimezone,  List<StaffIdentityRuleDto> staffIdentities,  List<ModuleRuleDto> modules,  bool functionLevelPermissionSwitchesAdded)?  $default,) {final _that = this;
switch (_that) {
case _BusinessRulesDto() when $default != null:
return $default(_that.version,_that.businessTimezone,_that.staffIdentities,_that.modules,_that.functionLevelPermissionSwitchesAdded);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BusinessRulesDto extends BusinessRulesDto {
  const _BusinessRulesDto({required this.version, required this.businessTimezone, final  List<StaffIdentityRuleDto> staffIdentities = const <StaffIdentityRuleDto>[], final  List<ModuleRuleDto> modules = const <ModuleRuleDto>[], this.functionLevelPermissionSwitchesAdded = false}): _staffIdentities = staffIdentities,_modules = modules,super._();
  factory _BusinessRulesDto.fromJson(Map<String, dynamic> json) => _$BusinessRulesDtoFromJson(json);

@override final  String version;
@override final  String businessTimezone;
 final  List<StaffIdentityRuleDto> _staffIdentities;
@override@JsonKey() List<StaffIdentityRuleDto> get staffIdentities {
  if (_staffIdentities is EqualUnmodifiableListView) return _staffIdentities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_staffIdentities);
}

 final  List<ModuleRuleDto> _modules;
@override@JsonKey() List<ModuleRuleDto> get modules {
  if (_modules is EqualUnmodifiableListView) return _modules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_modules);
}

@override@JsonKey() final  bool functionLevelPermissionSwitchesAdded;

/// Create a copy of BusinessRulesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessRulesDtoCopyWith<_BusinessRulesDto> get copyWith => __$BusinessRulesDtoCopyWithImpl<_BusinessRulesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BusinessRulesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessRulesDto&&(identical(other.version, version) || other.version == version)&&(identical(other.businessTimezone, businessTimezone) || other.businessTimezone == businessTimezone)&&const DeepCollectionEquality().equals(other._staffIdentities, _staffIdentities)&&const DeepCollectionEquality().equals(other._modules, _modules)&&(identical(other.functionLevelPermissionSwitchesAdded, functionLevelPermissionSwitchesAdded) || other.functionLevelPermissionSwitchesAdded == functionLevelPermissionSwitchesAdded));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,businessTimezone,const DeepCollectionEquality().hash(_staffIdentities),const DeepCollectionEquality().hash(_modules),functionLevelPermissionSwitchesAdded);

@override
String toString() {
  return 'BusinessRulesDto(version: $version, businessTimezone: $businessTimezone, staffIdentities: $staffIdentities, modules: $modules, functionLevelPermissionSwitchesAdded: $functionLevelPermissionSwitchesAdded)';
}


}

/// @nodoc
abstract mixin class _$BusinessRulesDtoCopyWith<$Res> implements $BusinessRulesDtoCopyWith<$Res> {
  factory _$BusinessRulesDtoCopyWith(_BusinessRulesDto value, $Res Function(_BusinessRulesDto) _then) = __$BusinessRulesDtoCopyWithImpl;
@override @useResult
$Res call({
 String version, String businessTimezone, List<StaffIdentityRuleDto> staffIdentities, List<ModuleRuleDto> modules, bool functionLevelPermissionSwitchesAdded
});




}
/// @nodoc
class __$BusinessRulesDtoCopyWithImpl<$Res>
    implements _$BusinessRulesDtoCopyWith<$Res> {
  __$BusinessRulesDtoCopyWithImpl(this._self, this._then);

  final _BusinessRulesDto _self;
  final $Res Function(_BusinessRulesDto) _then;

/// Create a copy of BusinessRulesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? businessTimezone = null,Object? staffIdentities = null,Object? modules = null,Object? functionLevelPermissionSwitchesAdded = null,}) {
  return _then(_BusinessRulesDto(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,businessTimezone: null == businessTimezone ? _self.businessTimezone : businessTimezone // ignore: cast_nullable_to_non_nullable
as String,staffIdentities: null == staffIdentities ? _self._staffIdentities : staffIdentities // ignore: cast_nullable_to_non_nullable
as List<StaffIdentityRuleDto>,modules: null == modules ? _self._modules : modules // ignore: cast_nullable_to_non_nullable
as List<ModuleRuleDto>,functionLevelPermissionSwitchesAdded: null == functionLevelPermissionSwitchesAdded ? _self.functionLevelPermissionSwitchesAdded : functionLevelPermissionSwitchesAdded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$StaffIdentityRuleDto {

 String get code; Map<String, String> get labels; bool get boarding; bool get ground; int get revision;
/// Create a copy of StaffIdentityRuleDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffIdentityRuleDtoCopyWith<StaffIdentityRuleDto> get copyWith => _$StaffIdentityRuleDtoCopyWithImpl<StaffIdentityRuleDto>(this as StaffIdentityRuleDto, _$identity);

  /// Serializes this StaffIdentityRuleDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffIdentityRuleDto&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other.labels, labels)&&(identical(other.boarding, boarding) || other.boarding == boarding)&&(identical(other.ground, ground) || other.ground == ground)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,const DeepCollectionEquality().hash(labels),boarding,ground,revision);

@override
String toString() {
  return 'StaffIdentityRuleDto(code: $code, labels: $labels, boarding: $boarding, ground: $ground, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $StaffIdentityRuleDtoCopyWith<$Res>  {
  factory $StaffIdentityRuleDtoCopyWith(StaffIdentityRuleDto value, $Res Function(StaffIdentityRuleDto) _then) = _$StaffIdentityRuleDtoCopyWithImpl;
@useResult
$Res call({
 String code, Map<String, String> labels, bool boarding, bool ground, int revision
});




}
/// @nodoc
class _$StaffIdentityRuleDtoCopyWithImpl<$Res>
    implements $StaffIdentityRuleDtoCopyWith<$Res> {
  _$StaffIdentityRuleDtoCopyWithImpl(this._self, this._then);

  final StaffIdentityRuleDto _self;
  final $Res Function(StaffIdentityRuleDto) _then;

/// Create a copy of StaffIdentityRuleDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? labels = null,Object? boarding = null,Object? ground = null,Object? revision = null,}) {
  return _then(_self.copyWith(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,labels: null == labels ? _self.labels : labels // ignore: cast_nullable_to_non_nullable
as Map<String, String>,boarding: null == boarding ? _self.boarding : boarding // ignore: cast_nullable_to_non_nullable
as bool,ground: null == ground ? _self.ground : ground // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffIdentityRuleDto].
extension StaffIdentityRuleDtoPatterns on StaffIdentityRuleDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffIdentityRuleDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffIdentityRuleDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffIdentityRuleDto value)  $default,){
final _that = this;
switch (_that) {
case _StaffIdentityRuleDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffIdentityRuleDto value)?  $default,){
final _that = this;
switch (_that) {
case _StaffIdentityRuleDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  Map<String, String> labels,  bool boarding,  bool ground,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffIdentityRuleDto() when $default != null:
return $default(_that.code,_that.labels,_that.boarding,_that.ground,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  Map<String, String> labels,  bool boarding,  bool ground,  int revision)  $default,) {final _that = this;
switch (_that) {
case _StaffIdentityRuleDto():
return $default(_that.code,_that.labels,_that.boarding,_that.ground,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  Map<String, String> labels,  bool boarding,  bool ground,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _StaffIdentityRuleDto() when $default != null:
return $default(_that.code,_that.labels,_that.boarding,_that.ground,_that.revision);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffIdentityRuleDto extends StaffIdentityRuleDto {
  const _StaffIdentityRuleDto({required this.code, final  Map<String, String> labels = const <String, String>{}, this.boarding = false, this.ground = false, this.revision = 0}): _labels = labels,super._();
  factory _StaffIdentityRuleDto.fromJson(Map<String, dynamic> json) => _$StaffIdentityRuleDtoFromJson(json);

@override final  String code;
 final  Map<String, String> _labels;
@override@JsonKey() Map<String, String> get labels {
  if (_labels is EqualUnmodifiableMapView) return _labels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_labels);
}

@override@JsonKey() final  bool boarding;
@override@JsonKey() final  bool ground;
@override@JsonKey() final  int revision;

/// Create a copy of StaffIdentityRuleDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffIdentityRuleDtoCopyWith<_StaffIdentityRuleDto> get copyWith => __$StaffIdentityRuleDtoCopyWithImpl<_StaffIdentityRuleDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffIdentityRuleDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffIdentityRuleDto&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other._labels, _labels)&&(identical(other.boarding, boarding) || other.boarding == boarding)&&(identical(other.ground, ground) || other.ground == ground)&&(identical(other.revision, revision) || other.revision == revision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,const DeepCollectionEquality().hash(_labels),boarding,ground,revision);

@override
String toString() {
  return 'StaffIdentityRuleDto(code: $code, labels: $labels, boarding: $boarding, ground: $ground, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$StaffIdentityRuleDtoCopyWith<$Res> implements $StaffIdentityRuleDtoCopyWith<$Res> {
  factory _$StaffIdentityRuleDtoCopyWith(_StaffIdentityRuleDto value, $Res Function(_StaffIdentityRuleDto) _then) = __$StaffIdentityRuleDtoCopyWithImpl;
@override @useResult
$Res call({
 String code, Map<String, String> labels, bool boarding, bool ground, int revision
});




}
/// @nodoc
class __$StaffIdentityRuleDtoCopyWithImpl<$Res>
    implements _$StaffIdentityRuleDtoCopyWith<$Res> {
  __$StaffIdentityRuleDtoCopyWithImpl(this._self, this._then);

  final _StaffIdentityRuleDto _self;
  final $Res Function(_StaffIdentityRuleDto) _then;

/// Create a copy of StaffIdentityRuleDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? labels = null,Object? boarding = null,Object? ground = null,Object? revision = null,}) {
  return _then(_StaffIdentityRuleDto(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,labels: null == labels ? _self._labels : labels // ignore: cast_nullable_to_non_nullable
as Map<String, String>,boarding: null == boarding ? _self.boarding : boarding // ignore: cast_nullable_to_non_nullable
as bool,ground: null == ground ? _self.ground : ground // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ModuleRuleDto {

 String get code; List<String> get operations; List<String> get scopes;
/// Create a copy of ModuleRuleDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModuleRuleDtoCopyWith<ModuleRuleDto> get copyWith => _$ModuleRuleDtoCopyWithImpl<ModuleRuleDto>(this as ModuleRuleDto, _$identity);

  /// Serializes this ModuleRuleDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModuleRuleDto&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other.operations, operations)&&const DeepCollectionEquality().equals(other.scopes, scopes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,const DeepCollectionEquality().hash(operations),const DeepCollectionEquality().hash(scopes));

@override
String toString() {
  return 'ModuleRuleDto(code: $code, operations: $operations, scopes: $scopes)';
}


}

/// @nodoc
abstract mixin class $ModuleRuleDtoCopyWith<$Res>  {
  factory $ModuleRuleDtoCopyWith(ModuleRuleDto value, $Res Function(ModuleRuleDto) _then) = _$ModuleRuleDtoCopyWithImpl;
@useResult
$Res call({
 String code, List<String> operations, List<String> scopes
});




}
/// @nodoc
class _$ModuleRuleDtoCopyWithImpl<$Res>
    implements $ModuleRuleDtoCopyWith<$Res> {
  _$ModuleRuleDtoCopyWithImpl(this._self, this._then);

  final ModuleRuleDto _self;
  final $Res Function(ModuleRuleDto) _then;

/// Create a copy of ModuleRuleDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? operations = null,Object? scopes = null,}) {
  return _then(_self.copyWith(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,operations: null == operations ? _self.operations : operations // ignore: cast_nullable_to_non_nullable
as List<String>,scopes: null == scopes ? _self.scopes : scopes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ModuleRuleDto].
extension ModuleRuleDtoPatterns on ModuleRuleDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ModuleRuleDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ModuleRuleDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ModuleRuleDto value)  $default,){
final _that = this;
switch (_that) {
case _ModuleRuleDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ModuleRuleDto value)?  $default,){
final _that = this;
switch (_that) {
case _ModuleRuleDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  List<String> operations,  List<String> scopes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ModuleRuleDto() when $default != null:
return $default(_that.code,_that.operations,_that.scopes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  List<String> operations,  List<String> scopes)  $default,) {final _that = this;
switch (_that) {
case _ModuleRuleDto():
return $default(_that.code,_that.operations,_that.scopes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  List<String> operations,  List<String> scopes)?  $default,) {final _that = this;
switch (_that) {
case _ModuleRuleDto() when $default != null:
return $default(_that.code,_that.operations,_that.scopes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ModuleRuleDto extends ModuleRuleDto {
  const _ModuleRuleDto({required this.code, final  List<String> operations = const <String>[], final  List<String> scopes = const <String>[]}): _operations = operations,_scopes = scopes,super._();
  factory _ModuleRuleDto.fromJson(Map<String, dynamic> json) => _$ModuleRuleDtoFromJson(json);

@override final  String code;
 final  List<String> _operations;
@override@JsonKey() List<String> get operations {
  if (_operations is EqualUnmodifiableListView) return _operations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_operations);
}

 final  List<String> _scopes;
@override@JsonKey() List<String> get scopes {
  if (_scopes is EqualUnmodifiableListView) return _scopes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scopes);
}


/// Create a copy of ModuleRuleDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ModuleRuleDtoCopyWith<_ModuleRuleDto> get copyWith => __$ModuleRuleDtoCopyWithImpl<_ModuleRuleDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ModuleRuleDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ModuleRuleDto&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other._operations, _operations)&&const DeepCollectionEquality().equals(other._scopes, _scopes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,const DeepCollectionEquality().hash(_operations),const DeepCollectionEquality().hash(_scopes));

@override
String toString() {
  return 'ModuleRuleDto(code: $code, operations: $operations, scopes: $scopes)';
}


}

/// @nodoc
abstract mixin class _$ModuleRuleDtoCopyWith<$Res> implements $ModuleRuleDtoCopyWith<$Res> {
  factory _$ModuleRuleDtoCopyWith(_ModuleRuleDto value, $Res Function(_ModuleRuleDto) _then) = __$ModuleRuleDtoCopyWithImpl;
@override @useResult
$Res call({
 String code, List<String> operations, List<String> scopes
});




}
/// @nodoc
class __$ModuleRuleDtoCopyWithImpl<$Res>
    implements _$ModuleRuleDtoCopyWith<$Res> {
  __$ModuleRuleDtoCopyWithImpl(this._self, this._then);

  final _ModuleRuleDto _self;
  final $Res Function(_ModuleRuleDto) _then;

/// Create a copy of ModuleRuleDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? operations = null,Object? scopes = null,}) {
  return _then(_ModuleRuleDto(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,operations: null == operations ? _self._operations : operations // ignore: cast_nullable_to_non_nullable
as List<String>,scopes: null == scopes ? _self._scopes : scopes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
