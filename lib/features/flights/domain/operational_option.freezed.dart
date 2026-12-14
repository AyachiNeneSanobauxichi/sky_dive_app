// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'operational_option.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OperationalOption {

 String get id; String get name; String? get shortCode; bool get enabled; int get revision;
/// Create a copy of OperationalOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OperationalOptionCopyWith<OperationalOption> get copyWith => _$OperationalOptionCopyWithImpl<OperationalOption>(this as OperationalOption, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OperationalOption&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.shortCode, shortCode) || other.shortCode == shortCode)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,shortCode,enabled,revision);

@override
String toString() {
  return 'OperationalOption(id: $id, name: $name, shortCode: $shortCode, enabled: $enabled, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $OperationalOptionCopyWith<$Res>  {
  factory $OperationalOptionCopyWith(OperationalOption value, $Res Function(OperationalOption) _then) = _$OperationalOptionCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? shortCode, bool enabled, int revision
});




}
/// @nodoc
class _$OperationalOptionCopyWithImpl<$Res>
    implements $OperationalOptionCopyWith<$Res> {
  _$OperationalOptionCopyWithImpl(this._self, this._then);

  final OperationalOption _self;
  final $Res Function(OperationalOption) _then;

/// Create a copy of OperationalOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? shortCode = freezed,Object? enabled = null,Object? revision = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,shortCode: freezed == shortCode ? _self.shortCode : shortCode // ignore: cast_nullable_to_non_nullable
as String?,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OperationalOption].
extension OperationalOptionPatterns on OperationalOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OperationalOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OperationalOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OperationalOption value)  $default,){
final _that = this;
switch (_that) {
case _OperationalOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OperationalOption value)?  $default,){
final _that = this;
switch (_that) {
case _OperationalOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? shortCode,  bool enabled,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OperationalOption() when $default != null:
return $default(_that.id,_that.name,_that.shortCode,_that.enabled,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? shortCode,  bool enabled,  int revision)  $default,) {final _that = this;
switch (_that) {
case _OperationalOption():
return $default(_that.id,_that.name,_that.shortCode,_that.enabled,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? shortCode,  bool enabled,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _OperationalOption() when $default != null:
return $default(_that.id,_that.name,_that.shortCode,_that.enabled,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _OperationalOption implements OperationalOption {
  const _OperationalOption({required this.id, required this.name, this.shortCode, required this.enabled, required this.revision});
  

@override final  String id;
@override final  String name;
@override final  String? shortCode;
@override final  bool enabled;
@override final  int revision;

/// Create a copy of OperationalOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OperationalOptionCopyWith<_OperationalOption> get copyWith => __$OperationalOptionCopyWithImpl<_OperationalOption>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OperationalOption&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.shortCode, shortCode) || other.shortCode == shortCode)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,shortCode,enabled,revision);

@override
String toString() {
  return 'OperationalOption(id: $id, name: $name, shortCode: $shortCode, enabled: $enabled, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$OperationalOptionCopyWith<$Res> implements $OperationalOptionCopyWith<$Res> {
  factory _$OperationalOptionCopyWith(_OperationalOption value, $Res Function(_OperationalOption) _then) = __$OperationalOptionCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? shortCode, bool enabled, int revision
});




}
/// @nodoc
class __$OperationalOptionCopyWithImpl<$Res>
    implements _$OperationalOptionCopyWith<$Res> {
  __$OperationalOptionCopyWithImpl(this._self, this._then);

  final _OperationalOption _self;
  final $Res Function(_OperationalOption) _then;

/// Create a copy of OperationalOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? shortCode = freezed,Object? enabled = null,Object? revision = null,}) {
  return _then(_OperationalOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,shortCode: freezed == shortCode ? _self.shortCode : shortCode // ignore: cast_nullable_to_non_nullable
as String?,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$MainParachute {

 String get id; String get brand; bool get available; bool get included; String get status;
/// Create a copy of MainParachute
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MainParachuteCopyWith<MainParachute> get copyWith => _$MainParachuteCopyWithImpl<MainParachute>(this as MainParachute, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MainParachute&&(identical(other.id, id) || other.id == id)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.available, available) || other.available == available)&&(identical(other.included, included) || other.included == included)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,id,brand,available,included,status);

@override
String toString() {
  return 'MainParachute(id: $id, brand: $brand, available: $available, included: $included, status: $status)';
}


}

/// @nodoc
abstract mixin class $MainParachuteCopyWith<$Res>  {
  factory $MainParachuteCopyWith(MainParachute value, $Res Function(MainParachute) _then) = _$MainParachuteCopyWithImpl;
@useResult
$Res call({
 String id, String brand, bool available, bool included, String status
});




}
/// @nodoc
class _$MainParachuteCopyWithImpl<$Res>
    implements $MainParachuteCopyWith<$Res> {
  _$MainParachuteCopyWithImpl(this._self, this._then);

  final MainParachute _self;
  final $Res Function(MainParachute) _then;

/// Create a copy of MainParachute
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? brand = null,Object? available = null,Object? included = null,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,included: null == included ? _self.included : included // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MainParachute].
extension MainParachutePatterns on MainParachute {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MainParachute value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MainParachute() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MainParachute value)  $default,){
final _that = this;
switch (_that) {
case _MainParachute():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MainParachute value)?  $default,){
final _that = this;
switch (_that) {
case _MainParachute() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String brand,  bool available,  bool included,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MainParachute() when $default != null:
return $default(_that.id,_that.brand,_that.available,_that.included,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String brand,  bool available,  bool included,  String status)  $default,) {final _that = this;
switch (_that) {
case _MainParachute():
return $default(_that.id,_that.brand,_that.available,_that.included,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String brand,  bool available,  bool included,  String status)?  $default,) {final _that = this;
switch (_that) {
case _MainParachute() when $default != null:
return $default(_that.id,_that.brand,_that.available,_that.included,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _MainParachute extends MainParachute {
  const _MainParachute({required this.id, required this.brand, required this.available, required this.included, required this.status}): super._();
  

@override final  String id;
@override final  String brand;
@override final  bool available;
@override final  bool included;
@override final  String status;

/// Create a copy of MainParachute
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MainParachuteCopyWith<_MainParachute> get copyWith => __$MainParachuteCopyWithImpl<_MainParachute>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MainParachute&&(identical(other.id, id) || other.id == id)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.available, available) || other.available == available)&&(identical(other.included, included) || other.included == included)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,id,brand,available,included,status);

@override
String toString() {
  return 'MainParachute(id: $id, brand: $brand, available: $available, included: $included, status: $status)';
}


}

/// @nodoc
abstract mixin class _$MainParachuteCopyWith<$Res> implements $MainParachuteCopyWith<$Res> {
  factory _$MainParachuteCopyWith(_MainParachute value, $Res Function(_MainParachute) _then) = __$MainParachuteCopyWithImpl;
@override @useResult
$Res call({
 String id, String brand, bool available, bool included, String status
});




}
/// @nodoc
class __$MainParachuteCopyWithImpl<$Res>
    implements _$MainParachuteCopyWith<$Res> {
  __$MainParachuteCopyWithImpl(this._self, this._then);

  final _MainParachute _self;
  final $Res Function(_MainParachute) _then;

/// Create a copy of MainParachute
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? brand = null,Object? available = null,Object? included = null,Object? status = null,}) {
  return _then(_MainParachute(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,included: null == included ? _self.included : included // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
