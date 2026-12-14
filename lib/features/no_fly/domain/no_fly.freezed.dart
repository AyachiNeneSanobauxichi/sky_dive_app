// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'no_fly.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoFlyPerson {

 String get memberId; String get loginNo; String get name; String? get nickname;
/// Create a copy of NoFlyPerson
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoFlyPersonCopyWith<NoFlyPerson> get copyWith => _$NoFlyPersonCopyWithImpl<NoFlyPerson>(this as NoFlyPerson, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoFlyPerson&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.loginNo, loginNo) || other.loginNo == loginNo)&&(identical(other.name, name) || other.name == name)&&(identical(other.nickname, nickname) || other.nickname == nickname));
}


@override
int get hashCode => Object.hash(runtimeType,memberId,loginNo,name,nickname);

@override
String toString() {
  return 'NoFlyPerson(memberId: $memberId, loginNo: $loginNo, name: $name, nickname: $nickname)';
}


}

/// @nodoc
abstract mixin class $NoFlyPersonCopyWith<$Res>  {
  factory $NoFlyPersonCopyWith(NoFlyPerson value, $Res Function(NoFlyPerson) _then) = _$NoFlyPersonCopyWithImpl;
@useResult
$Res call({
 String memberId, String loginNo, String name, String? nickname
});




}
/// @nodoc
class _$NoFlyPersonCopyWithImpl<$Res>
    implements $NoFlyPersonCopyWith<$Res> {
  _$NoFlyPersonCopyWithImpl(this._self, this._then);

  final NoFlyPerson _self;
  final $Res Function(NoFlyPerson) _then;

/// Create a copy of NoFlyPerson
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? memberId = null,Object? loginNo = null,Object? name = null,Object? nickname = freezed,}) {
  return _then(_self.copyWith(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,loginNo: null == loginNo ? _self.loginNo : loginNo // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoFlyPerson].
extension NoFlyPersonPatterns on NoFlyPerson {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoFlyPerson value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoFlyPerson() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoFlyPerson value)  $default,){
final _that = this;
switch (_that) {
case _NoFlyPerson():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoFlyPerson value)?  $default,){
final _that = this;
switch (_that) {
case _NoFlyPerson() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String memberId,  String loginNo,  String name,  String? nickname)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoFlyPerson() when $default != null:
return $default(_that.memberId,_that.loginNo,_that.name,_that.nickname);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String memberId,  String loginNo,  String name,  String? nickname)  $default,) {final _that = this;
switch (_that) {
case _NoFlyPerson():
return $default(_that.memberId,_that.loginNo,_that.name,_that.nickname);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String memberId,  String loginNo,  String name,  String? nickname)?  $default,) {final _that = this;
switch (_that) {
case _NoFlyPerson() when $default != null:
return $default(_that.memberId,_that.loginNo,_that.name,_that.nickname);case _:
  return null;

}
}

}

/// @nodoc


class _NoFlyPerson extends NoFlyPerson {
  const _NoFlyPerson({required this.memberId, required this.loginNo, required this.name, this.nickname}): super._();
  

@override final  String memberId;
@override final  String loginNo;
@override final  String name;
@override final  String? nickname;

/// Create a copy of NoFlyPerson
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoFlyPersonCopyWith<_NoFlyPerson> get copyWith => __$NoFlyPersonCopyWithImpl<_NoFlyPerson>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoFlyPerson&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.loginNo, loginNo) || other.loginNo == loginNo)&&(identical(other.name, name) || other.name == name)&&(identical(other.nickname, nickname) || other.nickname == nickname));
}


@override
int get hashCode => Object.hash(runtimeType,memberId,loginNo,name,nickname);

@override
String toString() {
  return 'NoFlyPerson(memberId: $memberId, loginNo: $loginNo, name: $name, nickname: $nickname)';
}


}

/// @nodoc
abstract mixin class _$NoFlyPersonCopyWith<$Res> implements $NoFlyPersonCopyWith<$Res> {
  factory _$NoFlyPersonCopyWith(_NoFlyPerson value, $Res Function(_NoFlyPerson) _then) = __$NoFlyPersonCopyWithImpl;
@override @useResult
$Res call({
 String memberId, String loginNo, String name, String? nickname
});




}
/// @nodoc
class __$NoFlyPersonCopyWithImpl<$Res>
    implements _$NoFlyPersonCopyWith<$Res> {
  __$NoFlyPersonCopyWithImpl(this._self, this._then);

  final _NoFlyPerson _self;
  final $Res Function(_NoFlyPerson) _then;

/// Create a copy of NoFlyPerson
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? memberId = null,Object? loginNo = null,Object? name = null,Object? nickname = freezed,}) {
  return _then(_NoFlyPerson(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,loginNo: null == loginNo ? _self.loginNo : loginNo // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$NoFlyRule {

 String get effectiveFrom; bool get active; String get note; int get revision;
/// Create a copy of NoFlyRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoFlyRuleCopyWith<NoFlyRule> get copyWith => _$NoFlyRuleCopyWithImpl<NoFlyRule>(this as NoFlyRule, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoFlyRule&&(identical(other.effectiveFrom, effectiveFrom) || other.effectiveFrom == effectiveFrom)&&(identical(other.active, active) || other.active == active)&&(identical(other.note, note) || other.note == note)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,effectiveFrom,active,note,revision);

@override
String toString() {
  return 'NoFlyRule(effectiveFrom: $effectiveFrom, active: $active, note: $note, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $NoFlyRuleCopyWith<$Res>  {
  factory $NoFlyRuleCopyWith(NoFlyRule value, $Res Function(NoFlyRule) _then) = _$NoFlyRuleCopyWithImpl;
@useResult
$Res call({
 String effectiveFrom, bool active, String note, int revision
});




}
/// @nodoc
class _$NoFlyRuleCopyWithImpl<$Res>
    implements $NoFlyRuleCopyWith<$Res> {
  _$NoFlyRuleCopyWithImpl(this._self, this._then);

  final NoFlyRule _self;
  final $Res Function(NoFlyRule) _then;

/// Create a copy of NoFlyRule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? effectiveFrom = null,Object? active = null,Object? note = null,Object? revision = null,}) {
  return _then(_self.copyWith(
effectiveFrom: null == effectiveFrom ? _self.effectiveFrom : effectiveFrom // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NoFlyRule].
extension NoFlyRulePatterns on NoFlyRule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoFlyRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoFlyRule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoFlyRule value)  $default,){
final _that = this;
switch (_that) {
case _NoFlyRule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoFlyRule value)?  $default,){
final _that = this;
switch (_that) {
case _NoFlyRule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String effectiveFrom,  bool active,  String note,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoFlyRule() when $default != null:
return $default(_that.effectiveFrom,_that.active,_that.note,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String effectiveFrom,  bool active,  String note,  int revision)  $default,) {final _that = this;
switch (_that) {
case _NoFlyRule():
return $default(_that.effectiveFrom,_that.active,_that.note,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String effectiveFrom,  bool active,  String note,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _NoFlyRule() when $default != null:
return $default(_that.effectiveFrom,_that.active,_that.note,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _NoFlyRule extends NoFlyRule {
  const _NoFlyRule({required this.effectiveFrom, required this.active, required this.note, required this.revision}): super._();
  

@override final  String effectiveFrom;
@override final  bool active;
@override final  String note;
@override final  int revision;

/// Create a copy of NoFlyRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoFlyRuleCopyWith<_NoFlyRule> get copyWith => __$NoFlyRuleCopyWithImpl<_NoFlyRule>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoFlyRule&&(identical(other.effectiveFrom, effectiveFrom) || other.effectiveFrom == effectiveFrom)&&(identical(other.active, active) || other.active == active)&&(identical(other.note, note) || other.note == note)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,effectiveFrom,active,note,revision);

@override
String toString() {
  return 'NoFlyRule(effectiveFrom: $effectiveFrom, active: $active, note: $note, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$NoFlyRuleCopyWith<$Res> implements $NoFlyRuleCopyWith<$Res> {
  factory _$NoFlyRuleCopyWith(_NoFlyRule value, $Res Function(_NoFlyRule) _then) = __$NoFlyRuleCopyWithImpl;
@override @useResult
$Res call({
 String effectiveFrom, bool active, String note, int revision
});




}
/// @nodoc
class __$NoFlyRuleCopyWithImpl<$Res>
    implements _$NoFlyRuleCopyWith<$Res> {
  __$NoFlyRuleCopyWithImpl(this._self, this._then);

  final _NoFlyRule _self;
  final $Res Function(_NoFlyRule) _then;

/// Create a copy of NoFlyRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? effectiveFrom = null,Object? active = null,Object? note = null,Object? revision = null,}) {
  return _then(_NoFlyRule(
effectiveFrom: null == effectiveFrom ? _self.effectiveFrom : effectiveFrom // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$NoFlyStatus {

 String get memberId;/// 旧系统的会员停用状态（与禁飞无关，需另行处理）。
 bool get legacySuspended; NoFlyRule? get rule;
/// Create a copy of NoFlyStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoFlyStatusCopyWith<NoFlyStatus> get copyWith => _$NoFlyStatusCopyWithImpl<NoFlyStatus>(this as NoFlyStatus, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoFlyStatus&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.legacySuspended, legacySuspended) || other.legacySuspended == legacySuspended)&&(identical(other.rule, rule) || other.rule == rule));
}


@override
int get hashCode => Object.hash(runtimeType,memberId,legacySuspended,rule);

@override
String toString() {
  return 'NoFlyStatus(memberId: $memberId, legacySuspended: $legacySuspended, rule: $rule)';
}


}

/// @nodoc
abstract mixin class $NoFlyStatusCopyWith<$Res>  {
  factory $NoFlyStatusCopyWith(NoFlyStatus value, $Res Function(NoFlyStatus) _then) = _$NoFlyStatusCopyWithImpl;
@useResult
$Res call({
 String memberId, bool legacySuspended, NoFlyRule? rule
});


$NoFlyRuleCopyWith<$Res>? get rule;

}
/// @nodoc
class _$NoFlyStatusCopyWithImpl<$Res>
    implements $NoFlyStatusCopyWith<$Res> {
  _$NoFlyStatusCopyWithImpl(this._self, this._then);

  final NoFlyStatus _self;
  final $Res Function(NoFlyStatus) _then;

/// Create a copy of NoFlyStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? memberId = null,Object? legacySuspended = null,Object? rule = freezed,}) {
  return _then(_self.copyWith(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,legacySuspended: null == legacySuspended ? _self.legacySuspended : legacySuspended // ignore: cast_nullable_to_non_nullable
as bool,rule: freezed == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as NoFlyRule?,
  ));
}
/// Create a copy of NoFlyStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoFlyRuleCopyWith<$Res>? get rule {
    if (_self.rule == null) {
    return null;
  }

  return $NoFlyRuleCopyWith<$Res>(_self.rule!, (value) {
    return _then(_self.copyWith(rule: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoFlyStatus].
extension NoFlyStatusPatterns on NoFlyStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoFlyStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoFlyStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoFlyStatus value)  $default,){
final _that = this;
switch (_that) {
case _NoFlyStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoFlyStatus value)?  $default,){
final _that = this;
switch (_that) {
case _NoFlyStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String memberId,  bool legacySuspended,  NoFlyRule? rule)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoFlyStatus() when $default != null:
return $default(_that.memberId,_that.legacySuspended,_that.rule);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String memberId,  bool legacySuspended,  NoFlyRule? rule)  $default,) {final _that = this;
switch (_that) {
case _NoFlyStatus():
return $default(_that.memberId,_that.legacySuspended,_that.rule);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String memberId,  bool legacySuspended,  NoFlyRule? rule)?  $default,) {final _that = this;
switch (_that) {
case _NoFlyStatus() when $default != null:
return $default(_that.memberId,_that.legacySuspended,_that.rule);case _:
  return null;

}
}

}

/// @nodoc


class _NoFlyStatus implements NoFlyStatus {
  const _NoFlyStatus({required this.memberId, required this.legacySuspended, this.rule});
  

@override final  String memberId;
/// 旧系统的会员停用状态（与禁飞无关，需另行处理）。
@override final  bool legacySuspended;
@override final  NoFlyRule? rule;

/// Create a copy of NoFlyStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoFlyStatusCopyWith<_NoFlyStatus> get copyWith => __$NoFlyStatusCopyWithImpl<_NoFlyStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoFlyStatus&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.legacySuspended, legacySuspended) || other.legacySuspended == legacySuspended)&&(identical(other.rule, rule) || other.rule == rule));
}


@override
int get hashCode => Object.hash(runtimeType,memberId,legacySuspended,rule);

@override
String toString() {
  return 'NoFlyStatus(memberId: $memberId, legacySuspended: $legacySuspended, rule: $rule)';
}


}

/// @nodoc
abstract mixin class _$NoFlyStatusCopyWith<$Res> implements $NoFlyStatusCopyWith<$Res> {
  factory _$NoFlyStatusCopyWith(_NoFlyStatus value, $Res Function(_NoFlyStatus) _then) = __$NoFlyStatusCopyWithImpl;
@override @useResult
$Res call({
 String memberId, bool legacySuspended, NoFlyRule? rule
});


@override $NoFlyRuleCopyWith<$Res>? get rule;

}
/// @nodoc
class __$NoFlyStatusCopyWithImpl<$Res>
    implements _$NoFlyStatusCopyWith<$Res> {
  __$NoFlyStatusCopyWithImpl(this._self, this._then);

  final _NoFlyStatus _self;
  final $Res Function(_NoFlyStatus) _then;

/// Create a copy of NoFlyStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? memberId = null,Object? legacySuspended = null,Object? rule = freezed,}) {
  return _then(_NoFlyStatus(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,legacySuspended: null == legacySuspended ? _self.legacySuspended : legacySuspended // ignore: cast_nullable_to_non_nullable
as bool,rule: freezed == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as NoFlyRule?,
  ));
}

/// Create a copy of NoFlyStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoFlyRuleCopyWith<$Res>? get rule {
    if (_self.rule == null) {
    return null;
  }

  return $NoFlyRuleCopyWith<$Res>(_self.rule!, (value) {
    return _then(_self.copyWith(rule: value));
  });
}
}

// dart format on
