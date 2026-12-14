// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dock_layout.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DockLayout {

/// 底栏上的模块，**含**最后的「我的」。
 List<AppModule> get modules;/// 有权限但不在底栏上的模块，出现在「我的 · 其他业务」里。
 List<AppModule> get others;/// 推导出默认布局的角色（底栏定制页展示用）。
 StaffLayoutRole get role;
/// Create a copy of DockLayout
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DockLayoutCopyWith<DockLayout> get copyWith => _$DockLayoutCopyWithImpl<DockLayout>(this as DockLayout, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DockLayout&&const DeepCollectionEquality().equals(other.modules, modules)&&const DeepCollectionEquality().equals(other.others, others)&&(identical(other.role, role) || other.role == role));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(modules),const DeepCollectionEquality().hash(others),role);

@override
String toString() {
  return 'DockLayout(modules: $modules, others: $others, role: $role)';
}


}

/// @nodoc
abstract mixin class $DockLayoutCopyWith<$Res>  {
  factory $DockLayoutCopyWith(DockLayout value, $Res Function(DockLayout) _then) = _$DockLayoutCopyWithImpl;
@useResult
$Res call({
 List<AppModule> modules, List<AppModule> others, StaffLayoutRole role
});




}
/// @nodoc
class _$DockLayoutCopyWithImpl<$Res>
    implements $DockLayoutCopyWith<$Res> {
  _$DockLayoutCopyWithImpl(this._self, this._then);

  final DockLayout _self;
  final $Res Function(DockLayout) _then;

/// Create a copy of DockLayout
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? modules = null,Object? others = null,Object? role = null,}) {
  return _then(_self.copyWith(
modules: null == modules ? _self.modules : modules // ignore: cast_nullable_to_non_nullable
as List<AppModule>,others: null == others ? _self.others : others // ignore: cast_nullable_to_non_nullable
as List<AppModule>,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as StaffLayoutRole,
  ));
}

}


/// Adds pattern-matching-related methods to [DockLayout].
extension DockLayoutPatterns on DockLayout {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DockLayout value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DockLayout() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DockLayout value)  $default,){
final _that = this;
switch (_that) {
case _DockLayout():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DockLayout value)?  $default,){
final _that = this;
switch (_that) {
case _DockLayout() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AppModule> modules,  List<AppModule> others,  StaffLayoutRole role)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DockLayout() when $default != null:
return $default(_that.modules,_that.others,_that.role);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AppModule> modules,  List<AppModule> others,  StaffLayoutRole role)  $default,) {final _that = this;
switch (_that) {
case _DockLayout():
return $default(_that.modules,_that.others,_that.role);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AppModule> modules,  List<AppModule> others,  StaffLayoutRole role)?  $default,) {final _that = this;
switch (_that) {
case _DockLayout() when $default != null:
return $default(_that.modules,_that.others,_that.role);case _:
  return null;

}
}

}

/// @nodoc


class _DockLayout extends DockLayout {
  const _DockLayout({required final  List<AppModule> modules, required final  List<AppModule> others, required this.role}): _modules = modules,_others = others,super._();
  

/// 底栏上的模块，**含**最后的「我的」。
 final  List<AppModule> _modules;
/// 底栏上的模块，**含**最后的「我的」。
@override List<AppModule> get modules {
  if (_modules is EqualUnmodifiableListView) return _modules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_modules);
}

/// 有权限但不在底栏上的模块，出现在「我的 · 其他业务」里。
 final  List<AppModule> _others;
/// 有权限但不在底栏上的模块，出现在「我的 · 其他业务」里。
@override List<AppModule> get others {
  if (_others is EqualUnmodifiableListView) return _others;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_others);
}

/// 推导出默认布局的角色（底栏定制页展示用）。
@override final  StaffLayoutRole role;

/// Create a copy of DockLayout
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DockLayoutCopyWith<_DockLayout> get copyWith => __$DockLayoutCopyWithImpl<_DockLayout>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DockLayout&&const DeepCollectionEquality().equals(other._modules, _modules)&&const DeepCollectionEquality().equals(other._others, _others)&&(identical(other.role, role) || other.role == role));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_modules),const DeepCollectionEquality().hash(_others),role);

@override
String toString() {
  return 'DockLayout(modules: $modules, others: $others, role: $role)';
}


}

/// @nodoc
abstract mixin class _$DockLayoutCopyWith<$Res> implements $DockLayoutCopyWith<$Res> {
  factory _$DockLayoutCopyWith(_DockLayout value, $Res Function(_DockLayout) _then) = __$DockLayoutCopyWithImpl;
@override @useResult
$Res call({
 List<AppModule> modules, List<AppModule> others, StaffLayoutRole role
});




}
/// @nodoc
class __$DockLayoutCopyWithImpl<$Res>
    implements _$DockLayoutCopyWith<$Res> {
  __$DockLayoutCopyWithImpl(this._self, this._then);

  final _DockLayout _self;
  final $Res Function(_DockLayout) _then;

/// Create a copy of DockLayout
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? modules = null,Object? others = null,Object? role = null,}) {
  return _then(_DockLayout(
modules: null == modules ? _self._modules : modules // ignore: cast_nullable_to_non_nullable
as List<AppModule>,others: null == others ? _self._others : others // ignore: cast_nullable_to_non_nullable
as List<AppModule>,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as StaffLayoutRole,
  ));
}


}

// dart format on
