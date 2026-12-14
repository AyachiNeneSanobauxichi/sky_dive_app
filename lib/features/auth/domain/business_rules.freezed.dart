// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'business_rules.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BusinessRules {

 String get version;/// 业务时区。客户端所有"今天 / 日期"的判断都按它算，目前固定 `Asia/Tokyo`。
 String get businessTimezone; List<StaffIdentityRule> get staffIdentities; List<ModuleRule> get modules;/// 服务端是否新增了"功能级权限开关"。客户端尚不支持，出现即视为契约不一致。
 bool get functionLevelPermissionSwitchesAdded;
/// Create a copy of BusinessRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessRulesCopyWith<BusinessRules> get copyWith => _$BusinessRulesCopyWithImpl<BusinessRules>(this as BusinessRules, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessRules&&(identical(other.version, version) || other.version == version)&&(identical(other.businessTimezone, businessTimezone) || other.businessTimezone == businessTimezone)&&const DeepCollectionEquality().equals(other.staffIdentities, staffIdentities)&&const DeepCollectionEquality().equals(other.modules, modules)&&(identical(other.functionLevelPermissionSwitchesAdded, functionLevelPermissionSwitchesAdded) || other.functionLevelPermissionSwitchesAdded == functionLevelPermissionSwitchesAdded));
}


@override
int get hashCode => Object.hash(runtimeType,version,businessTimezone,const DeepCollectionEquality().hash(staffIdentities),const DeepCollectionEquality().hash(modules),functionLevelPermissionSwitchesAdded);

@override
String toString() {
  return 'BusinessRules(version: $version, businessTimezone: $businessTimezone, staffIdentities: $staffIdentities, modules: $modules, functionLevelPermissionSwitchesAdded: $functionLevelPermissionSwitchesAdded)';
}


}

/// @nodoc
abstract mixin class $BusinessRulesCopyWith<$Res>  {
  factory $BusinessRulesCopyWith(BusinessRules value, $Res Function(BusinessRules) _then) = _$BusinessRulesCopyWithImpl;
@useResult
$Res call({
 String version, String businessTimezone, List<StaffIdentityRule> staffIdentities, List<ModuleRule> modules, bool functionLevelPermissionSwitchesAdded
});




}
/// @nodoc
class _$BusinessRulesCopyWithImpl<$Res>
    implements $BusinessRulesCopyWith<$Res> {
  _$BusinessRulesCopyWithImpl(this._self, this._then);

  final BusinessRules _self;
  final $Res Function(BusinessRules) _then;

/// Create a copy of BusinessRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? businessTimezone = null,Object? staffIdentities = null,Object? modules = null,Object? functionLevelPermissionSwitchesAdded = null,}) {
  return _then(_self.copyWith(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,businessTimezone: null == businessTimezone ? _self.businessTimezone : businessTimezone // ignore: cast_nullable_to_non_nullable
as String,staffIdentities: null == staffIdentities ? _self.staffIdentities : staffIdentities // ignore: cast_nullable_to_non_nullable
as List<StaffIdentityRule>,modules: null == modules ? _self.modules : modules // ignore: cast_nullable_to_non_nullable
as List<ModuleRule>,functionLevelPermissionSwitchesAdded: null == functionLevelPermissionSwitchesAdded ? _self.functionLevelPermissionSwitchesAdded : functionLevelPermissionSwitchesAdded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessRules].
extension BusinessRulesPatterns on BusinessRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessRules value)  $default,){
final _that = this;
switch (_that) {
case _BusinessRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessRules value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String version,  String businessTimezone,  List<StaffIdentityRule> staffIdentities,  List<ModuleRule> modules,  bool functionLevelPermissionSwitchesAdded)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessRules() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String version,  String businessTimezone,  List<StaffIdentityRule> staffIdentities,  List<ModuleRule> modules,  bool functionLevelPermissionSwitchesAdded)  $default,) {final _that = this;
switch (_that) {
case _BusinessRules():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String version,  String businessTimezone,  List<StaffIdentityRule> staffIdentities,  List<ModuleRule> modules,  bool functionLevelPermissionSwitchesAdded)?  $default,) {final _that = this;
switch (_that) {
case _BusinessRules() when $default != null:
return $default(_that.version,_that.businessTimezone,_that.staffIdentities,_that.modules,_that.functionLevelPermissionSwitchesAdded);case _:
  return null;

}
}

}

/// @nodoc


class _BusinessRules implements BusinessRules {
  const _BusinessRules({required this.version, required this.businessTimezone, required final  List<StaffIdentityRule> staffIdentities, required final  List<ModuleRule> modules, required this.functionLevelPermissionSwitchesAdded}): _staffIdentities = staffIdentities,_modules = modules;
  

@override final  String version;
/// 业务时区。客户端所有"今天 / 日期"的判断都按它算，目前固定 `Asia/Tokyo`。
@override final  String businessTimezone;
 final  List<StaffIdentityRule> _staffIdentities;
@override List<StaffIdentityRule> get staffIdentities {
  if (_staffIdentities is EqualUnmodifiableListView) return _staffIdentities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_staffIdentities);
}

 final  List<ModuleRule> _modules;
@override List<ModuleRule> get modules {
  if (_modules is EqualUnmodifiableListView) return _modules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_modules);
}

/// 服务端是否新增了"功能级权限开关"。客户端尚不支持，出现即视为契约不一致。
@override final  bool functionLevelPermissionSwitchesAdded;

/// Create a copy of BusinessRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessRulesCopyWith<_BusinessRules> get copyWith => __$BusinessRulesCopyWithImpl<_BusinessRules>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessRules&&(identical(other.version, version) || other.version == version)&&(identical(other.businessTimezone, businessTimezone) || other.businessTimezone == businessTimezone)&&const DeepCollectionEquality().equals(other._staffIdentities, _staffIdentities)&&const DeepCollectionEquality().equals(other._modules, _modules)&&(identical(other.functionLevelPermissionSwitchesAdded, functionLevelPermissionSwitchesAdded) || other.functionLevelPermissionSwitchesAdded == functionLevelPermissionSwitchesAdded));
}


@override
int get hashCode => Object.hash(runtimeType,version,businessTimezone,const DeepCollectionEquality().hash(_staffIdentities),const DeepCollectionEquality().hash(_modules),functionLevelPermissionSwitchesAdded);

@override
String toString() {
  return 'BusinessRules(version: $version, businessTimezone: $businessTimezone, staffIdentities: $staffIdentities, modules: $modules, functionLevelPermissionSwitchesAdded: $functionLevelPermissionSwitchesAdded)';
}


}

/// @nodoc
abstract mixin class _$BusinessRulesCopyWith<$Res> implements $BusinessRulesCopyWith<$Res> {
  factory _$BusinessRulesCopyWith(_BusinessRules value, $Res Function(_BusinessRules) _then) = __$BusinessRulesCopyWithImpl;
@override @useResult
$Res call({
 String version, String businessTimezone, List<StaffIdentityRule> staffIdentities, List<ModuleRule> modules, bool functionLevelPermissionSwitchesAdded
});




}
/// @nodoc
class __$BusinessRulesCopyWithImpl<$Res>
    implements _$BusinessRulesCopyWith<$Res> {
  __$BusinessRulesCopyWithImpl(this._self, this._then);

  final _BusinessRules _self;
  final $Res Function(_BusinessRules) _then;

/// Create a copy of BusinessRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? businessTimezone = null,Object? staffIdentities = null,Object? modules = null,Object? functionLevelPermissionSwitchesAdded = null,}) {
  return _then(_BusinessRules(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,businessTimezone: null == businessTimezone ? _self.businessTimezone : businessTimezone // ignore: cast_nullable_to_non_nullable
as String,staffIdentities: null == staffIdentities ? _self._staffIdentities : staffIdentities // ignore: cast_nullable_to_non_nullable
as List<StaffIdentityRule>,modules: null == modules ? _self._modules : modules // ignore: cast_nullable_to_non_nullable
as List<ModuleRule>,functionLevelPermissionSwitchesAdded: null == functionLevelPermissionSwitchesAdded ? _self.functionLevelPermissionSwitchesAdded : functionLevelPermissionSwitchesAdded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$StaffIdentityRule {

 String get code;/// 三语显示名，键为 `zh-cn` / `en` / `ja`。
 Map<String, String> get labels;/// 是否可登机（教练、摄像、飞行员…）/ 是否地勤。
 bool get boarding; bool get ground;/// 身份设置的版本号（改名 / 删除时回传，防止覆盖他人修改）。
 int get revision;
/// Create a copy of StaffIdentityRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffIdentityRuleCopyWith<StaffIdentityRule> get copyWith => _$StaffIdentityRuleCopyWithImpl<StaffIdentityRule>(this as StaffIdentityRule, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffIdentityRule&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other.labels, labels)&&(identical(other.boarding, boarding) || other.boarding == boarding)&&(identical(other.ground, ground) || other.ground == ground)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,code,const DeepCollectionEquality().hash(labels),boarding,ground,revision);

@override
String toString() {
  return 'StaffIdentityRule(code: $code, labels: $labels, boarding: $boarding, ground: $ground, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $StaffIdentityRuleCopyWith<$Res>  {
  factory $StaffIdentityRuleCopyWith(StaffIdentityRule value, $Res Function(StaffIdentityRule) _then) = _$StaffIdentityRuleCopyWithImpl;
@useResult
$Res call({
 String code, Map<String, String> labels, bool boarding, bool ground, int revision
});




}
/// @nodoc
class _$StaffIdentityRuleCopyWithImpl<$Res>
    implements $StaffIdentityRuleCopyWith<$Res> {
  _$StaffIdentityRuleCopyWithImpl(this._self, this._then);

  final StaffIdentityRule _self;
  final $Res Function(StaffIdentityRule) _then;

/// Create a copy of StaffIdentityRule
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


/// Adds pattern-matching-related methods to [StaffIdentityRule].
extension StaffIdentityRulePatterns on StaffIdentityRule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffIdentityRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffIdentityRule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffIdentityRule value)  $default,){
final _that = this;
switch (_that) {
case _StaffIdentityRule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffIdentityRule value)?  $default,){
final _that = this;
switch (_that) {
case _StaffIdentityRule() when $default != null:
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
case _StaffIdentityRule() when $default != null:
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
case _StaffIdentityRule():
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
case _StaffIdentityRule() when $default != null:
return $default(_that.code,_that.labels,_that.boarding,_that.ground,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _StaffIdentityRule implements StaffIdentityRule {
  const _StaffIdentityRule({required this.code, required final  Map<String, String> labels, required this.boarding, required this.ground, this.revision = 0}): _labels = labels;
  

@override final  String code;
/// 三语显示名，键为 `zh-cn` / `en` / `ja`。
 final  Map<String, String> _labels;
/// 三语显示名，键为 `zh-cn` / `en` / `ja`。
@override Map<String, String> get labels {
  if (_labels is EqualUnmodifiableMapView) return _labels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_labels);
}

/// 是否可登机（教练、摄像、飞行员…）/ 是否地勤。
@override final  bool boarding;
@override final  bool ground;
/// 身份设置的版本号（改名 / 删除时回传，防止覆盖他人修改）。
@override@JsonKey() final  int revision;

/// Create a copy of StaffIdentityRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffIdentityRuleCopyWith<_StaffIdentityRule> get copyWith => __$StaffIdentityRuleCopyWithImpl<_StaffIdentityRule>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffIdentityRule&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other._labels, _labels)&&(identical(other.boarding, boarding) || other.boarding == boarding)&&(identical(other.ground, ground) || other.ground == ground)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,code,const DeepCollectionEquality().hash(_labels),boarding,ground,revision);

@override
String toString() {
  return 'StaffIdentityRule(code: $code, labels: $labels, boarding: $boarding, ground: $ground, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$StaffIdentityRuleCopyWith<$Res> implements $StaffIdentityRuleCopyWith<$Res> {
  factory _$StaffIdentityRuleCopyWith(_StaffIdentityRule value, $Res Function(_StaffIdentityRule) _then) = __$StaffIdentityRuleCopyWithImpl;
@override @useResult
$Res call({
 String code, Map<String, String> labels, bool boarding, bool ground, int revision
});




}
/// @nodoc
class __$StaffIdentityRuleCopyWithImpl<$Res>
    implements _$StaffIdentityRuleCopyWith<$Res> {
  __$StaffIdentityRuleCopyWithImpl(this._self, this._then);

  final _StaffIdentityRule _self;
  final $Res Function(_StaffIdentityRule) _then;

/// Create a copy of StaffIdentityRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? labels = null,Object? boarding = null,Object? ground = null,Object? revision = null,}) {
  return _then(_StaffIdentityRule(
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
mixin _$ModuleRule {

 String get code; List<String> get operations; List<String> get scopes;
/// Create a copy of ModuleRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModuleRuleCopyWith<ModuleRule> get copyWith => _$ModuleRuleCopyWithImpl<ModuleRule>(this as ModuleRule, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModuleRule&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other.operations, operations)&&const DeepCollectionEquality().equals(other.scopes, scopes));
}


@override
int get hashCode => Object.hash(runtimeType,code,const DeepCollectionEquality().hash(operations),const DeepCollectionEquality().hash(scopes));

@override
String toString() {
  return 'ModuleRule(code: $code, operations: $operations, scopes: $scopes)';
}


}

/// @nodoc
abstract mixin class $ModuleRuleCopyWith<$Res>  {
  factory $ModuleRuleCopyWith(ModuleRule value, $Res Function(ModuleRule) _then) = _$ModuleRuleCopyWithImpl;
@useResult
$Res call({
 String code, List<String> operations, List<String> scopes
});




}
/// @nodoc
class _$ModuleRuleCopyWithImpl<$Res>
    implements $ModuleRuleCopyWith<$Res> {
  _$ModuleRuleCopyWithImpl(this._self, this._then);

  final ModuleRule _self;
  final $Res Function(ModuleRule) _then;

/// Create a copy of ModuleRule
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


/// Adds pattern-matching-related methods to [ModuleRule].
extension ModuleRulePatterns on ModuleRule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ModuleRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ModuleRule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ModuleRule value)  $default,){
final _that = this;
switch (_that) {
case _ModuleRule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ModuleRule value)?  $default,){
final _that = this;
switch (_that) {
case _ModuleRule() when $default != null:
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
case _ModuleRule() when $default != null:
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
case _ModuleRule():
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
case _ModuleRule() when $default != null:
return $default(_that.code,_that.operations,_that.scopes);case _:
  return null;

}
}

}

/// @nodoc


class _ModuleRule implements ModuleRule {
  const _ModuleRule({required this.code, required final  List<String> operations, required final  List<String> scopes}): _operations = operations,_scopes = scopes;
  

@override final  String code;
 final  List<String> _operations;
@override List<String> get operations {
  if (_operations is EqualUnmodifiableListView) return _operations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_operations);
}

 final  List<String> _scopes;
@override List<String> get scopes {
  if (_scopes is EqualUnmodifiableListView) return _scopes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scopes);
}


/// Create a copy of ModuleRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ModuleRuleCopyWith<_ModuleRule> get copyWith => __$ModuleRuleCopyWithImpl<_ModuleRule>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ModuleRule&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other._operations, _operations)&&const DeepCollectionEquality().equals(other._scopes, _scopes));
}


@override
int get hashCode => Object.hash(runtimeType,code,const DeepCollectionEquality().hash(_operations),const DeepCollectionEquality().hash(_scopes));

@override
String toString() {
  return 'ModuleRule(code: $code, operations: $operations, scopes: $scopes)';
}


}

/// @nodoc
abstract mixin class _$ModuleRuleCopyWith<$Res> implements $ModuleRuleCopyWith<$Res> {
  factory _$ModuleRuleCopyWith(_ModuleRule value, $Res Function(_ModuleRule) _then) = __$ModuleRuleCopyWithImpl;
@override @useResult
$Res call({
 String code, List<String> operations, List<String> scopes
});




}
/// @nodoc
class __$ModuleRuleCopyWithImpl<$Res>
    implements _$ModuleRuleCopyWith<$Res> {
  __$ModuleRuleCopyWithImpl(this._self, this._then);

  final _ModuleRule _self;
  final $Res Function(_ModuleRule) _then;

/// Create a copy of ModuleRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? operations = null,Object? scopes = null,}) {
  return _then(_ModuleRule(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,operations: null == operations ? _self._operations : operations // ignore: cast_nullable_to_non_nullable
as List<String>,scopes: null == scopes ? _self._scopes : scopes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
