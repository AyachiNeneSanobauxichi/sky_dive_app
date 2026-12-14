// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workspace.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WorkspacePerson {

 String get id; String get name;
/// Create a copy of WorkspacePerson
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspacePersonCopyWith<WorkspacePerson> get copyWith => _$WorkspacePersonCopyWithImpl<WorkspacePerson>(this as WorkspacePerson, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspacePerson&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'WorkspacePerson(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $WorkspacePersonCopyWith<$Res>  {
  factory $WorkspacePersonCopyWith(WorkspacePerson value, $Res Function(WorkspacePerson) _then) = _$WorkspacePersonCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$WorkspacePersonCopyWithImpl<$Res>
    implements $WorkspacePersonCopyWith<$Res> {
  _$WorkspacePersonCopyWithImpl(this._self, this._then);

  final WorkspacePerson _self;
  final $Res Function(WorkspacePerson) _then;

/// Create a copy of WorkspacePerson
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspacePerson].
extension WorkspacePersonPatterns on WorkspacePerson {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspacePerson value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspacePerson() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspacePerson value)  $default,){
final _that = this;
switch (_that) {
case _WorkspacePerson():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspacePerson value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspacePerson() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspacePerson() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name)  $default,) {final _that = this;
switch (_that) {
case _WorkspacePerson():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _WorkspacePerson() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspacePerson implements WorkspacePerson {
  const _WorkspacePerson({required this.id, required this.name});
  

@override final  String id;
@override final  String name;

/// Create a copy of WorkspacePerson
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspacePersonCopyWith<_WorkspacePerson> get copyWith => __$WorkspacePersonCopyWithImpl<_WorkspacePerson>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspacePerson&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'WorkspacePerson(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$WorkspacePersonCopyWith<$Res> implements $WorkspacePersonCopyWith<$Res> {
  factory _$WorkspacePersonCopyWith(_WorkspacePerson value, $Res Function(_WorkspacePerson) _then) = __$WorkspacePersonCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$WorkspacePersonCopyWithImpl<$Res>
    implements _$WorkspacePersonCopyWith<$Res> {
  __$WorkspacePersonCopyWithImpl(this._self, this._then);

  final _WorkspacePerson _self;
  final $Res Function(_WorkspacePerson) _then;

/// Create a copy of WorkspacePerson
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_WorkspacePerson(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$WorkspaceMemo {

 String get id; String get title; String get content; int get revision; DateTime? get updatedAt;
/// Create a copy of WorkspaceMemo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceMemoCopyWith<WorkspaceMemo> get copyWith => _$WorkspaceMemoCopyWithImpl<WorkspaceMemo>(this as WorkspaceMemo, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceMemo&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,content,revision,updatedAt);

@override
String toString() {
  return 'WorkspaceMemo(id: $id, title: $title, content: $content, revision: $revision, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $WorkspaceMemoCopyWith<$Res>  {
  factory $WorkspaceMemoCopyWith(WorkspaceMemo value, $Res Function(WorkspaceMemo) _then) = _$WorkspaceMemoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String content, int revision, DateTime? updatedAt
});




}
/// @nodoc
class _$WorkspaceMemoCopyWithImpl<$Res>
    implements $WorkspaceMemoCopyWith<$Res> {
  _$WorkspaceMemoCopyWithImpl(this._self, this._then);

  final WorkspaceMemo _self;
  final $Res Function(WorkspaceMemo) _then;

/// Create a copy of WorkspaceMemo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? content = null,Object? revision = null,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceMemo].
extension WorkspaceMemoPatterns on WorkspaceMemo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceMemo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceMemo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceMemo value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceMemo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceMemo value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceMemo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String content,  int revision,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceMemo() when $default != null:
return $default(_that.id,_that.title,_that.content,_that.revision,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String content,  int revision,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceMemo():
return $default(_that.id,_that.title,_that.content,_that.revision,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String content,  int revision,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceMemo() when $default != null:
return $default(_that.id,_that.title,_that.content,_that.revision,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceMemo implements WorkspaceMemo {
  const _WorkspaceMemo({required this.id, required this.title, required this.content, required this.revision, this.updatedAt});
  

@override final  String id;
@override final  String title;
@override final  String content;
@override final  int revision;
@override final  DateTime? updatedAt;

/// Create a copy of WorkspaceMemo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceMemoCopyWith<_WorkspaceMemo> get copyWith => __$WorkspaceMemoCopyWithImpl<_WorkspaceMemo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceMemo&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,content,revision,updatedAt);

@override
String toString() {
  return 'WorkspaceMemo(id: $id, title: $title, content: $content, revision: $revision, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceMemoCopyWith<$Res> implements $WorkspaceMemoCopyWith<$Res> {
  factory _$WorkspaceMemoCopyWith(_WorkspaceMemo value, $Res Function(_WorkspaceMemo) _then) = __$WorkspaceMemoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String content, int revision, DateTime? updatedAt
});




}
/// @nodoc
class __$WorkspaceMemoCopyWithImpl<$Res>
    implements _$WorkspaceMemoCopyWith<$Res> {
  __$WorkspaceMemoCopyWithImpl(this._self, this._then);

  final _WorkspaceMemo _self;
  final $Res Function(_WorkspaceMemo) _then;

/// Create a copy of WorkspaceMemo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? content = null,Object? revision = null,Object? updatedAt = freezed,}) {
  return _then(_WorkspaceMemo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$WorkspaceRecipient {

 String get id; String get name; bool get completed;
/// Create a copy of WorkspaceRecipient
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceRecipientCopyWith<WorkspaceRecipient> get copyWith => _$WorkspaceRecipientCopyWithImpl<WorkspaceRecipient>(this as WorkspaceRecipient, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceRecipient&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.completed, completed) || other.completed == completed));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,completed);

@override
String toString() {
  return 'WorkspaceRecipient(id: $id, name: $name, completed: $completed)';
}


}

/// @nodoc
abstract mixin class $WorkspaceRecipientCopyWith<$Res>  {
  factory $WorkspaceRecipientCopyWith(WorkspaceRecipient value, $Res Function(WorkspaceRecipient) _then) = _$WorkspaceRecipientCopyWithImpl;
@useResult
$Res call({
 String id, String name, bool completed
});




}
/// @nodoc
class _$WorkspaceRecipientCopyWithImpl<$Res>
    implements $WorkspaceRecipientCopyWith<$Res> {
  _$WorkspaceRecipientCopyWithImpl(this._self, this._then);

  final WorkspaceRecipient _self;
  final $Res Function(WorkspaceRecipient) _then;

/// Create a copy of WorkspaceRecipient
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? completed = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceRecipient].
extension WorkspaceRecipientPatterns on WorkspaceRecipient {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceRecipient value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceRecipient() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceRecipient value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceRecipient():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceRecipient value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceRecipient() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  bool completed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceRecipient() when $default != null:
return $default(_that.id,_that.name,_that.completed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  bool completed)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceRecipient():
return $default(_that.id,_that.name,_that.completed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  bool completed)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceRecipient() when $default != null:
return $default(_that.id,_that.name,_that.completed);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceRecipient implements WorkspaceRecipient {
  const _WorkspaceRecipient({required this.id, required this.name, required this.completed});
  

@override final  String id;
@override final  String name;
@override final  bool completed;

/// Create a copy of WorkspaceRecipient
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceRecipientCopyWith<_WorkspaceRecipient> get copyWith => __$WorkspaceRecipientCopyWithImpl<_WorkspaceRecipient>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceRecipient&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.completed, completed) || other.completed == completed));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,completed);

@override
String toString() {
  return 'WorkspaceRecipient(id: $id, name: $name, completed: $completed)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceRecipientCopyWith<$Res> implements $WorkspaceRecipientCopyWith<$Res> {
  factory _$WorkspaceRecipientCopyWith(_WorkspaceRecipient value, $Res Function(_WorkspaceRecipient) _then) = __$WorkspaceRecipientCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, bool completed
});




}
/// @nodoc
class __$WorkspaceRecipientCopyWithImpl<$Res>
    implements _$WorkspaceRecipientCopyWith<$Res> {
  __$WorkspaceRecipientCopyWithImpl(this._self, this._then);

  final _WorkspaceRecipient _self;
  final $Res Function(_WorkspaceRecipient) _then;

/// Create a copy of WorkspaceRecipient
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? completed = null,}) {
  return _then(_WorkspaceRecipient(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$WorkspaceDependency {

 String get id; String get senderId; String get senderName; String get title; String get content; int get revision; List<WorkspaceRecipient> get recipients; DateTime? get updatedAt;
/// Create a copy of WorkspaceDependency
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceDependencyCopyWith<WorkspaceDependency> get copyWith => _$WorkspaceDependencyCopyWithImpl<WorkspaceDependency>(this as WorkspaceDependency, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceDependency&&(identical(other.id, id) || other.id == id)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.senderName, senderName) || other.senderName == senderName)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.revision, revision) || other.revision == revision)&&const DeepCollectionEquality().equals(other.recipients, recipients)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,senderId,senderName,title,content,revision,const DeepCollectionEquality().hash(recipients),updatedAt);

@override
String toString() {
  return 'WorkspaceDependency(id: $id, senderId: $senderId, senderName: $senderName, title: $title, content: $content, revision: $revision, recipients: $recipients, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $WorkspaceDependencyCopyWith<$Res>  {
  factory $WorkspaceDependencyCopyWith(WorkspaceDependency value, $Res Function(WorkspaceDependency) _then) = _$WorkspaceDependencyCopyWithImpl;
@useResult
$Res call({
 String id, String senderId, String senderName, String title, String content, int revision, List<WorkspaceRecipient> recipients, DateTime? updatedAt
});




}
/// @nodoc
class _$WorkspaceDependencyCopyWithImpl<$Res>
    implements $WorkspaceDependencyCopyWith<$Res> {
  _$WorkspaceDependencyCopyWithImpl(this._self, this._then);

  final WorkspaceDependency _self;
  final $Res Function(WorkspaceDependency) _then;

/// Create a copy of WorkspaceDependency
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? senderId = null,Object? senderName = null,Object? title = null,Object? content = null,Object? revision = null,Object? recipients = null,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,senderName: null == senderName ? _self.senderName : senderName // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,recipients: null == recipients ? _self.recipients : recipients // ignore: cast_nullable_to_non_nullable
as List<WorkspaceRecipient>,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceDependency].
extension WorkspaceDependencyPatterns on WorkspaceDependency {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceDependency value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceDependency() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceDependency value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceDependency():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceDependency value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceDependency() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String senderId,  String senderName,  String title,  String content,  int revision,  List<WorkspaceRecipient> recipients,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceDependency() when $default != null:
return $default(_that.id,_that.senderId,_that.senderName,_that.title,_that.content,_that.revision,_that.recipients,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String senderId,  String senderName,  String title,  String content,  int revision,  List<WorkspaceRecipient> recipients,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceDependency():
return $default(_that.id,_that.senderId,_that.senderName,_that.title,_that.content,_that.revision,_that.recipients,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String senderId,  String senderName,  String title,  String content,  int revision,  List<WorkspaceRecipient> recipients,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceDependency() when $default != null:
return $default(_that.id,_that.senderId,_that.senderName,_that.title,_that.content,_that.revision,_that.recipients,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceDependency implements WorkspaceDependency {
  const _WorkspaceDependency({required this.id, required this.senderId, required this.senderName, required this.title, required this.content, required this.revision, required final  List<WorkspaceRecipient> recipients, this.updatedAt}): _recipients = recipients;
  

@override final  String id;
@override final  String senderId;
@override final  String senderName;
@override final  String title;
@override final  String content;
@override final  int revision;
 final  List<WorkspaceRecipient> _recipients;
@override List<WorkspaceRecipient> get recipients {
  if (_recipients is EqualUnmodifiableListView) return _recipients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recipients);
}

@override final  DateTime? updatedAt;

/// Create a copy of WorkspaceDependency
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceDependencyCopyWith<_WorkspaceDependency> get copyWith => __$WorkspaceDependencyCopyWithImpl<_WorkspaceDependency>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceDependency&&(identical(other.id, id) || other.id == id)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.senderName, senderName) || other.senderName == senderName)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.revision, revision) || other.revision == revision)&&const DeepCollectionEquality().equals(other._recipients, _recipients)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,senderId,senderName,title,content,revision,const DeepCollectionEquality().hash(_recipients),updatedAt);

@override
String toString() {
  return 'WorkspaceDependency(id: $id, senderId: $senderId, senderName: $senderName, title: $title, content: $content, revision: $revision, recipients: $recipients, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceDependencyCopyWith<$Res> implements $WorkspaceDependencyCopyWith<$Res> {
  factory _$WorkspaceDependencyCopyWith(_WorkspaceDependency value, $Res Function(_WorkspaceDependency) _then) = __$WorkspaceDependencyCopyWithImpl;
@override @useResult
$Res call({
 String id, String senderId, String senderName, String title, String content, int revision, List<WorkspaceRecipient> recipients, DateTime? updatedAt
});




}
/// @nodoc
class __$WorkspaceDependencyCopyWithImpl<$Res>
    implements _$WorkspaceDependencyCopyWith<$Res> {
  __$WorkspaceDependencyCopyWithImpl(this._self, this._then);

  final _WorkspaceDependency _self;
  final $Res Function(_WorkspaceDependency) _then;

/// Create a copy of WorkspaceDependency
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? senderId = null,Object? senderName = null,Object? title = null,Object? content = null,Object? revision = null,Object? recipients = null,Object? updatedAt = freezed,}) {
  return _then(_WorkspaceDependency(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,senderName: null == senderName ? _self.senderName : senderName // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,recipients: null == recipients ? _self._recipients : recipients // ignore: cast_nullable_to_non_nullable
as List<WorkspaceRecipient>,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$WorkspaceNotice {

 String get id; String get title; String get content; bool get read; DateTime? get createdAt; String? get flightId;
/// Create a copy of WorkspaceNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceNoticeCopyWith<WorkspaceNotice> get copyWith => _$WorkspaceNoticeCopyWithImpl<WorkspaceNotice>(this as WorkspaceNotice, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceNotice&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.read, read) || other.read == read)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.flightId, flightId) || other.flightId == flightId));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,content,read,createdAt,flightId);

@override
String toString() {
  return 'WorkspaceNotice(id: $id, title: $title, content: $content, read: $read, createdAt: $createdAt, flightId: $flightId)';
}


}

/// @nodoc
abstract mixin class $WorkspaceNoticeCopyWith<$Res>  {
  factory $WorkspaceNoticeCopyWith(WorkspaceNotice value, $Res Function(WorkspaceNotice) _then) = _$WorkspaceNoticeCopyWithImpl;
@useResult
$Res call({
 String id, String title, String content, bool read, DateTime? createdAt, String? flightId
});




}
/// @nodoc
class _$WorkspaceNoticeCopyWithImpl<$Res>
    implements $WorkspaceNoticeCopyWith<$Res> {
  _$WorkspaceNoticeCopyWithImpl(this._self, this._then);

  final WorkspaceNotice _self;
  final $Res Function(WorkspaceNotice) _then;

/// Create a copy of WorkspaceNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? content = null,Object? read = null,Object? createdAt = freezed,Object? flightId = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,flightId: freezed == flightId ? _self.flightId : flightId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceNotice].
extension WorkspaceNoticePatterns on WorkspaceNotice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceNotice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceNotice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceNotice value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceNotice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceNotice value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceNotice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String content,  bool read,  DateTime? createdAt,  String? flightId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceNotice() when $default != null:
return $default(_that.id,_that.title,_that.content,_that.read,_that.createdAt,_that.flightId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String content,  bool read,  DateTime? createdAt,  String? flightId)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceNotice():
return $default(_that.id,_that.title,_that.content,_that.read,_that.createdAt,_that.flightId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String content,  bool read,  DateTime? createdAt,  String? flightId)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceNotice() when $default != null:
return $default(_that.id,_that.title,_that.content,_that.read,_that.createdAt,_that.flightId);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceNotice extends WorkspaceNotice {
  const _WorkspaceNotice({required this.id, required this.title, required this.content, required this.read, this.createdAt, this.flightId}): super._();
  

@override final  String id;
@override final  String title;
@override final  String content;
@override final  bool read;
@override final  DateTime? createdAt;
@override final  String? flightId;

/// Create a copy of WorkspaceNotice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceNoticeCopyWith<_WorkspaceNotice> get copyWith => __$WorkspaceNoticeCopyWithImpl<_WorkspaceNotice>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceNotice&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.read, read) || other.read == read)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.flightId, flightId) || other.flightId == flightId));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,content,read,createdAt,flightId);

@override
String toString() {
  return 'WorkspaceNotice(id: $id, title: $title, content: $content, read: $read, createdAt: $createdAt, flightId: $flightId)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceNoticeCopyWith<$Res> implements $WorkspaceNoticeCopyWith<$Res> {
  factory _$WorkspaceNoticeCopyWith(_WorkspaceNotice value, $Res Function(_WorkspaceNotice) _then) = __$WorkspaceNoticeCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String content, bool read, DateTime? createdAt, String? flightId
});




}
/// @nodoc
class __$WorkspaceNoticeCopyWithImpl<$Res>
    implements _$WorkspaceNoticeCopyWith<$Res> {
  __$WorkspaceNoticeCopyWithImpl(this._self, this._then);

  final _WorkspaceNotice _self;
  final $Res Function(_WorkspaceNotice) _then;

/// Create a copy of WorkspaceNotice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? content = null,Object? read = null,Object? createdAt = freezed,Object? flightId = freezed,}) {
  return _then(_WorkspaceNotice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,flightId: freezed == flightId ? _self.flightId : flightId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$WorkspaceApplication {

 String get id; String get name; String get domain; String? get memberId; String? get registrationType; String? get equipmentId; DateTime? get updatedAt;
/// Create a copy of WorkspaceApplication
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceApplicationCopyWith<WorkspaceApplication> get copyWith => _$WorkspaceApplicationCopyWithImpl<WorkspaceApplication>(this as WorkspaceApplication, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceApplication&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.domain, domain) || other.domain == domain)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.registrationType, registrationType) || other.registrationType == registrationType)&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,domain,memberId,registrationType,equipmentId,updatedAt);

@override
String toString() {
  return 'WorkspaceApplication(id: $id, name: $name, domain: $domain, memberId: $memberId, registrationType: $registrationType, equipmentId: $equipmentId, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $WorkspaceApplicationCopyWith<$Res>  {
  factory $WorkspaceApplicationCopyWith(WorkspaceApplication value, $Res Function(WorkspaceApplication) _then) = _$WorkspaceApplicationCopyWithImpl;
@useResult
$Res call({
 String id, String name, String domain, String? memberId, String? registrationType, String? equipmentId, DateTime? updatedAt
});




}
/// @nodoc
class _$WorkspaceApplicationCopyWithImpl<$Res>
    implements $WorkspaceApplicationCopyWith<$Res> {
  _$WorkspaceApplicationCopyWithImpl(this._self, this._then);

  final WorkspaceApplication _self;
  final $Res Function(WorkspaceApplication) _then;

/// Create a copy of WorkspaceApplication
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? domain = null,Object? memberId = freezed,Object? registrationType = freezed,Object? equipmentId = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,domain: null == domain ? _self.domain : domain // ignore: cast_nullable_to_non_nullable
as String,memberId: freezed == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String?,registrationType: freezed == registrationType ? _self.registrationType : registrationType // ignore: cast_nullable_to_non_nullable
as String?,equipmentId: freezed == equipmentId ? _self.equipmentId : equipmentId // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceApplication].
extension WorkspaceApplicationPatterns on WorkspaceApplication {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceApplication value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceApplication() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceApplication value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceApplication():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceApplication value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceApplication() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String domain,  String? memberId,  String? registrationType,  String? equipmentId,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceApplication() when $default != null:
return $default(_that.id,_that.name,_that.domain,_that.memberId,_that.registrationType,_that.equipmentId,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String domain,  String? memberId,  String? registrationType,  String? equipmentId,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceApplication():
return $default(_that.id,_that.name,_that.domain,_that.memberId,_that.registrationType,_that.equipmentId,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String domain,  String? memberId,  String? registrationType,  String? equipmentId,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceApplication() when $default != null:
return $default(_that.id,_that.name,_that.domain,_that.memberId,_that.registrationType,_that.equipmentId,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceApplication extends WorkspaceApplication {
  const _WorkspaceApplication({required this.id, required this.name, required this.domain, this.memberId, this.registrationType, this.equipmentId, this.updatedAt}): super._();
  

@override final  String id;
@override final  String name;
@override final  String domain;
@override final  String? memberId;
@override final  String? registrationType;
@override final  String? equipmentId;
@override final  DateTime? updatedAt;

/// Create a copy of WorkspaceApplication
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceApplicationCopyWith<_WorkspaceApplication> get copyWith => __$WorkspaceApplicationCopyWithImpl<_WorkspaceApplication>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceApplication&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.domain, domain) || other.domain == domain)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.registrationType, registrationType) || other.registrationType == registrationType)&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,domain,memberId,registrationType,equipmentId,updatedAt);

@override
String toString() {
  return 'WorkspaceApplication(id: $id, name: $name, domain: $domain, memberId: $memberId, registrationType: $registrationType, equipmentId: $equipmentId, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceApplicationCopyWith<$Res> implements $WorkspaceApplicationCopyWith<$Res> {
  factory _$WorkspaceApplicationCopyWith(_WorkspaceApplication value, $Res Function(_WorkspaceApplication) _then) = __$WorkspaceApplicationCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String domain, String? memberId, String? registrationType, String? equipmentId, DateTime? updatedAt
});




}
/// @nodoc
class __$WorkspaceApplicationCopyWithImpl<$Res>
    implements _$WorkspaceApplicationCopyWith<$Res> {
  __$WorkspaceApplicationCopyWithImpl(this._self, this._then);

  final _WorkspaceApplication _self;
  final $Res Function(_WorkspaceApplication) _then;

/// Create a copy of WorkspaceApplication
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? domain = null,Object? memberId = freezed,Object? registrationType = freezed,Object? equipmentId = freezed,Object? updatedAt = freezed,}) {
  return _then(_WorkspaceApplication(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,domain: null == domain ? _self.domain : domain // ignore: cast_nullable_to_non_nullable
as String,memberId: freezed == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String?,registrationType: freezed == registrationType ? _self.registrationType : registrationType // ignore: cast_nullable_to_non_nullable
as String?,equipmentId: freezed == equipmentId ? _self.equipmentId : equipmentId // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$Workspace {

 List<WorkspaceMemo> get memos; List<WorkspaceDependency> get dependencies; List<WorkspaceNotice> get notices; Set<String> get pins; List<WorkspaceApplication> get applications;
/// Create a copy of Workspace
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceCopyWith<Workspace> get copyWith => _$WorkspaceCopyWithImpl<Workspace>(this as Workspace, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Workspace&&const DeepCollectionEquality().equals(other.memos, memos)&&const DeepCollectionEquality().equals(other.dependencies, dependencies)&&const DeepCollectionEquality().equals(other.notices, notices)&&const DeepCollectionEquality().equals(other.pins, pins)&&const DeepCollectionEquality().equals(other.applications, applications));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(memos),const DeepCollectionEquality().hash(dependencies),const DeepCollectionEquality().hash(notices),const DeepCollectionEquality().hash(pins),const DeepCollectionEquality().hash(applications));

@override
String toString() {
  return 'Workspace(memos: $memos, dependencies: $dependencies, notices: $notices, pins: $pins, applications: $applications)';
}


}

/// @nodoc
abstract mixin class $WorkspaceCopyWith<$Res>  {
  factory $WorkspaceCopyWith(Workspace value, $Res Function(Workspace) _then) = _$WorkspaceCopyWithImpl;
@useResult
$Res call({
 List<WorkspaceMemo> memos, List<WorkspaceDependency> dependencies, List<WorkspaceNotice> notices, Set<String> pins, List<WorkspaceApplication> applications
});




}
/// @nodoc
class _$WorkspaceCopyWithImpl<$Res>
    implements $WorkspaceCopyWith<$Res> {
  _$WorkspaceCopyWithImpl(this._self, this._then);

  final Workspace _self;
  final $Res Function(Workspace) _then;

/// Create a copy of Workspace
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? memos = null,Object? dependencies = null,Object? notices = null,Object? pins = null,Object? applications = null,}) {
  return _then(_self.copyWith(
memos: null == memos ? _self.memos : memos // ignore: cast_nullable_to_non_nullable
as List<WorkspaceMemo>,dependencies: null == dependencies ? _self.dependencies : dependencies // ignore: cast_nullable_to_non_nullable
as List<WorkspaceDependency>,notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<WorkspaceNotice>,pins: null == pins ? _self.pins : pins // ignore: cast_nullable_to_non_nullable
as Set<String>,applications: null == applications ? _self.applications : applications // ignore: cast_nullable_to_non_nullable
as List<WorkspaceApplication>,
  ));
}

}


/// Adds pattern-matching-related methods to [Workspace].
extension WorkspacePatterns on Workspace {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Workspace value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Workspace() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Workspace value)  $default,){
final _that = this;
switch (_that) {
case _Workspace():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Workspace value)?  $default,){
final _that = this;
switch (_that) {
case _Workspace() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WorkspaceMemo> memos,  List<WorkspaceDependency> dependencies,  List<WorkspaceNotice> notices,  Set<String> pins,  List<WorkspaceApplication> applications)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Workspace() when $default != null:
return $default(_that.memos,_that.dependencies,_that.notices,_that.pins,_that.applications);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WorkspaceMemo> memos,  List<WorkspaceDependency> dependencies,  List<WorkspaceNotice> notices,  Set<String> pins,  List<WorkspaceApplication> applications)  $default,) {final _that = this;
switch (_that) {
case _Workspace():
return $default(_that.memos,_that.dependencies,_that.notices,_that.pins,_that.applications);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WorkspaceMemo> memos,  List<WorkspaceDependency> dependencies,  List<WorkspaceNotice> notices,  Set<String> pins,  List<WorkspaceApplication> applications)?  $default,) {final _that = this;
switch (_that) {
case _Workspace() when $default != null:
return $default(_that.memos,_that.dependencies,_that.notices,_that.pins,_that.applications);case _:
  return null;

}
}

}

/// @nodoc


class _Workspace implements Workspace {
  const _Workspace({required final  List<WorkspaceMemo> memos, required final  List<WorkspaceDependency> dependencies, required final  List<WorkspaceNotice> notices, required final  Set<String> pins, required final  List<WorkspaceApplication> applications}): _memos = memos,_dependencies = dependencies,_notices = notices,_pins = pins,_applications = applications;
  

 final  List<WorkspaceMemo> _memos;
@override List<WorkspaceMemo> get memos {
  if (_memos is EqualUnmodifiableListView) return _memos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_memos);
}

 final  List<WorkspaceDependency> _dependencies;
@override List<WorkspaceDependency> get dependencies {
  if (_dependencies is EqualUnmodifiableListView) return _dependencies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dependencies);
}

 final  List<WorkspaceNotice> _notices;
@override List<WorkspaceNotice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

 final  Set<String> _pins;
@override Set<String> get pins {
  if (_pins is EqualUnmodifiableSetView) return _pins;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pins);
}

 final  List<WorkspaceApplication> _applications;
@override List<WorkspaceApplication> get applications {
  if (_applications is EqualUnmodifiableListView) return _applications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_applications);
}


/// Create a copy of Workspace
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceCopyWith<_Workspace> get copyWith => __$WorkspaceCopyWithImpl<_Workspace>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Workspace&&const DeepCollectionEquality().equals(other._memos, _memos)&&const DeepCollectionEquality().equals(other._dependencies, _dependencies)&&const DeepCollectionEquality().equals(other._notices, _notices)&&const DeepCollectionEquality().equals(other._pins, _pins)&&const DeepCollectionEquality().equals(other._applications, _applications));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_memos),const DeepCollectionEquality().hash(_dependencies),const DeepCollectionEquality().hash(_notices),const DeepCollectionEquality().hash(_pins),const DeepCollectionEquality().hash(_applications));

@override
String toString() {
  return 'Workspace(memos: $memos, dependencies: $dependencies, notices: $notices, pins: $pins, applications: $applications)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceCopyWith<$Res> implements $WorkspaceCopyWith<$Res> {
  factory _$WorkspaceCopyWith(_Workspace value, $Res Function(_Workspace) _then) = __$WorkspaceCopyWithImpl;
@override @useResult
$Res call({
 List<WorkspaceMemo> memos, List<WorkspaceDependency> dependencies, List<WorkspaceNotice> notices, Set<String> pins, List<WorkspaceApplication> applications
});




}
/// @nodoc
class __$WorkspaceCopyWithImpl<$Res>
    implements _$WorkspaceCopyWith<$Res> {
  __$WorkspaceCopyWithImpl(this._self, this._then);

  final _Workspace _self;
  final $Res Function(_Workspace) _then;

/// Create a copy of Workspace
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? memos = null,Object? dependencies = null,Object? notices = null,Object? pins = null,Object? applications = null,}) {
  return _then(_Workspace(
memos: null == memos ? _self._memos : memos // ignore: cast_nullable_to_non_nullable
as List<WorkspaceMemo>,dependencies: null == dependencies ? _self._dependencies : dependencies // ignore: cast_nullable_to_non_nullable
as List<WorkspaceDependency>,notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<WorkspaceNotice>,pins: null == pins ? _self._pins : pins // ignore: cast_nullable_to_non_nullable
as Set<String>,applications: null == applications ? _self._applications : applications // ignore: cast_nullable_to_non_nullable
as List<WorkspaceApplication>,
  ));
}


}

/// @nodoc
mixin _$PendingDraft {

 String get id; bool get dependency; String get title; String get content; int get revision; Set<String> get recipients;
/// Create a copy of PendingDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingDraftCopyWith<PendingDraft> get copyWith => _$PendingDraftCopyWithImpl<PendingDraft>(this as PendingDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.dependency, dependency) || other.dependency == dependency)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.revision, revision) || other.revision == revision)&&const DeepCollectionEquality().equals(other.recipients, recipients));
}


@override
int get hashCode => Object.hash(runtimeType,id,dependency,title,content,revision,const DeepCollectionEquality().hash(recipients));

@override
String toString() {
  return 'PendingDraft(id: $id, dependency: $dependency, title: $title, content: $content, revision: $revision, recipients: $recipients)';
}


}

/// @nodoc
abstract mixin class $PendingDraftCopyWith<$Res>  {
  factory $PendingDraftCopyWith(PendingDraft value, $Res Function(PendingDraft) _then) = _$PendingDraftCopyWithImpl;
@useResult
$Res call({
 String id, bool dependency, String title, String content, int revision, Set<String> recipients
});




}
/// @nodoc
class _$PendingDraftCopyWithImpl<$Res>
    implements $PendingDraftCopyWith<$Res> {
  _$PendingDraftCopyWithImpl(this._self, this._then);

  final PendingDraft _self;
  final $Res Function(PendingDraft) _then;

/// Create a copy of PendingDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? dependency = null,Object? title = null,Object? content = null,Object? revision = null,Object? recipients = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dependency: null == dependency ? _self.dependency : dependency // ignore: cast_nullable_to_non_nullable
as bool,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,recipients: null == recipients ? _self.recipients : recipients // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingDraft].
extension PendingDraftPatterns on PendingDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingDraft value)  $default,){
final _that = this;
switch (_that) {
case _PendingDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingDraft value)?  $default,){
final _that = this;
switch (_that) {
case _PendingDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  bool dependency,  String title,  String content,  int revision,  Set<String> recipients)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingDraft() when $default != null:
return $default(_that.id,_that.dependency,_that.title,_that.content,_that.revision,_that.recipients);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  bool dependency,  String title,  String content,  int revision,  Set<String> recipients)  $default,) {final _that = this;
switch (_that) {
case _PendingDraft():
return $default(_that.id,_that.dependency,_that.title,_that.content,_that.revision,_that.recipients);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  bool dependency,  String title,  String content,  int revision,  Set<String> recipients)?  $default,) {final _that = this;
switch (_that) {
case _PendingDraft() when $default != null:
return $default(_that.id,_that.dependency,_that.title,_that.content,_that.revision,_that.recipients);case _:
  return null;

}
}

}

/// @nodoc


class _PendingDraft extends PendingDraft {
  const _PendingDraft({required this.id, required this.dependency, this.title = "", this.content = "", this.revision = 0, final  Set<String> recipients = const <String>{}}): _recipients = recipients,super._();
  

@override final  String id;
@override final  bool dependency;
@override@JsonKey() final  String title;
@override@JsonKey() final  String content;
@override@JsonKey() final  int revision;
 final  Set<String> _recipients;
@override@JsonKey() Set<String> get recipients {
  if (_recipients is EqualUnmodifiableSetView) return _recipients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_recipients);
}


/// Create a copy of PendingDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingDraftCopyWith<_PendingDraft> get copyWith => __$PendingDraftCopyWithImpl<_PendingDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.dependency, dependency) || other.dependency == dependency)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.revision, revision) || other.revision == revision)&&const DeepCollectionEquality().equals(other._recipients, _recipients));
}


@override
int get hashCode => Object.hash(runtimeType,id,dependency,title,content,revision,const DeepCollectionEquality().hash(_recipients));

@override
String toString() {
  return 'PendingDraft(id: $id, dependency: $dependency, title: $title, content: $content, revision: $revision, recipients: $recipients)';
}


}

/// @nodoc
abstract mixin class _$PendingDraftCopyWith<$Res> implements $PendingDraftCopyWith<$Res> {
  factory _$PendingDraftCopyWith(_PendingDraft value, $Res Function(_PendingDraft) _then) = __$PendingDraftCopyWithImpl;
@override @useResult
$Res call({
 String id, bool dependency, String title, String content, int revision, Set<String> recipients
});




}
/// @nodoc
class __$PendingDraftCopyWithImpl<$Res>
    implements _$PendingDraftCopyWith<$Res> {
  __$PendingDraftCopyWithImpl(this._self, this._then);

  final _PendingDraft _self;
  final $Res Function(_PendingDraft) _then;

/// Create a copy of PendingDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? dependency = null,Object? title = null,Object? content = null,Object? revision = null,Object? recipients = null,}) {
  return _then(_PendingDraft(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dependency: null == dependency ? _self.dependency : dependency // ignore: cast_nullable_to_non_nullable
as bool,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,recipients: null == recipients ? _self._recipients : recipients // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

/// @nodoc
mixin _$ContactMail {

 String get id; String get mailboxId; String get sender; String get subject; String get content; String get domain; bool get read; bool get handled; int get revision; DateTime? get receivedAt; bool get externalSendEnabled; String? get customerName; String? get locale;
/// Create a copy of ContactMail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactMailCopyWith<ContactMail> get copyWith => _$ContactMailCopyWithImpl<ContactMail>(this as ContactMail, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactMail&&(identical(other.id, id) || other.id == id)&&(identical(other.mailboxId, mailboxId) || other.mailboxId == mailboxId)&&(identical(other.sender, sender) || other.sender == sender)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.content, content) || other.content == content)&&(identical(other.domain, domain) || other.domain == domain)&&(identical(other.read, read) || other.read == read)&&(identical(other.handled, handled) || other.handled == handled)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.receivedAt, receivedAt) || other.receivedAt == receivedAt)&&(identical(other.externalSendEnabled, externalSendEnabled) || other.externalSendEnabled == externalSendEnabled)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.locale, locale) || other.locale == locale));
}


@override
int get hashCode => Object.hash(runtimeType,id,mailboxId,sender,subject,content,domain,read,handled,revision,receivedAt,externalSendEnabled,customerName,locale);

@override
String toString() {
  return 'ContactMail(id: $id, mailboxId: $mailboxId, sender: $sender, subject: $subject, content: $content, domain: $domain, read: $read, handled: $handled, revision: $revision, receivedAt: $receivedAt, externalSendEnabled: $externalSendEnabled, customerName: $customerName, locale: $locale)';
}


}

/// @nodoc
abstract mixin class $ContactMailCopyWith<$Res>  {
  factory $ContactMailCopyWith(ContactMail value, $Res Function(ContactMail) _then) = _$ContactMailCopyWithImpl;
@useResult
$Res call({
 String id, String mailboxId, String sender, String subject, String content, String domain, bool read, bool handled, int revision, DateTime? receivedAt, bool externalSendEnabled, String? customerName, String? locale
});




}
/// @nodoc
class _$ContactMailCopyWithImpl<$Res>
    implements $ContactMailCopyWith<$Res> {
  _$ContactMailCopyWithImpl(this._self, this._then);

  final ContactMail _self;
  final $Res Function(ContactMail) _then;

/// Create a copy of ContactMail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? mailboxId = null,Object? sender = null,Object? subject = null,Object? content = null,Object? domain = null,Object? read = null,Object? handled = null,Object? revision = null,Object? receivedAt = freezed,Object? externalSendEnabled = null,Object? customerName = freezed,Object? locale = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,mailboxId: null == mailboxId ? _self.mailboxId : mailboxId // ignore: cast_nullable_to_non_nullable
as String,sender: null == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,domain: null == domain ? _self.domain : domain // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,handled: null == handled ? _self.handled : handled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,receivedAt: freezed == receivedAt ? _self.receivedAt : receivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,externalSendEnabled: null == externalSendEnabled ? _self.externalSendEnabled : externalSendEnabled // ignore: cast_nullable_to_non_nullable
as bool,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,locale: freezed == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactMail].
extension ContactMailPatterns on ContactMail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactMail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactMail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactMail value)  $default,){
final _that = this;
switch (_that) {
case _ContactMail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactMail value)?  $default,){
final _that = this;
switch (_that) {
case _ContactMail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String mailboxId,  String sender,  String subject,  String content,  String domain,  bool read,  bool handled,  int revision,  DateTime? receivedAt,  bool externalSendEnabled,  String? customerName,  String? locale)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactMail() when $default != null:
return $default(_that.id,_that.mailboxId,_that.sender,_that.subject,_that.content,_that.domain,_that.read,_that.handled,_that.revision,_that.receivedAt,_that.externalSendEnabled,_that.customerName,_that.locale);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String mailboxId,  String sender,  String subject,  String content,  String domain,  bool read,  bool handled,  int revision,  DateTime? receivedAt,  bool externalSendEnabled,  String? customerName,  String? locale)  $default,) {final _that = this;
switch (_that) {
case _ContactMail():
return $default(_that.id,_that.mailboxId,_that.sender,_that.subject,_that.content,_that.domain,_that.read,_that.handled,_that.revision,_that.receivedAt,_that.externalSendEnabled,_that.customerName,_that.locale);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String mailboxId,  String sender,  String subject,  String content,  String domain,  bool read,  bool handled,  int revision,  DateTime? receivedAt,  bool externalSendEnabled,  String? customerName,  String? locale)?  $default,) {final _that = this;
switch (_that) {
case _ContactMail() when $default != null:
return $default(_that.id,_that.mailboxId,_that.sender,_that.subject,_that.content,_that.domain,_that.read,_that.handled,_that.revision,_that.receivedAt,_that.externalSendEnabled,_that.customerName,_that.locale);case _:
  return null;

}
}

}

/// @nodoc


class _ContactMail extends ContactMail {
  const _ContactMail({required this.id, required this.mailboxId, required this.sender, required this.subject, required this.content, required this.domain, required this.read, required this.handled, required this.revision, this.receivedAt, required this.externalSendEnabled, this.customerName, this.locale}): super._();
  

@override final  String id;
@override final  String mailboxId;
@override final  String sender;
@override final  String subject;
@override final  String content;
@override final  String domain;
@override final  bool read;
@override final  bool handled;
@override final  int revision;
@override final  DateTime? receivedAt;
@override final  bool externalSendEnabled;
@override final  String? customerName;
@override final  String? locale;

/// Create a copy of ContactMail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactMailCopyWith<_ContactMail> get copyWith => __$ContactMailCopyWithImpl<_ContactMail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactMail&&(identical(other.id, id) || other.id == id)&&(identical(other.mailboxId, mailboxId) || other.mailboxId == mailboxId)&&(identical(other.sender, sender) || other.sender == sender)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.content, content) || other.content == content)&&(identical(other.domain, domain) || other.domain == domain)&&(identical(other.read, read) || other.read == read)&&(identical(other.handled, handled) || other.handled == handled)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.receivedAt, receivedAt) || other.receivedAt == receivedAt)&&(identical(other.externalSendEnabled, externalSendEnabled) || other.externalSendEnabled == externalSendEnabled)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.locale, locale) || other.locale == locale));
}


@override
int get hashCode => Object.hash(runtimeType,id,mailboxId,sender,subject,content,domain,read,handled,revision,receivedAt,externalSendEnabled,customerName,locale);

@override
String toString() {
  return 'ContactMail(id: $id, mailboxId: $mailboxId, sender: $sender, subject: $subject, content: $content, domain: $domain, read: $read, handled: $handled, revision: $revision, receivedAt: $receivedAt, externalSendEnabled: $externalSendEnabled, customerName: $customerName, locale: $locale)';
}


}

/// @nodoc
abstract mixin class _$ContactMailCopyWith<$Res> implements $ContactMailCopyWith<$Res> {
  factory _$ContactMailCopyWith(_ContactMail value, $Res Function(_ContactMail) _then) = __$ContactMailCopyWithImpl;
@override @useResult
$Res call({
 String id, String mailboxId, String sender, String subject, String content, String domain, bool read, bool handled, int revision, DateTime? receivedAt, bool externalSendEnabled, String? customerName, String? locale
});




}
/// @nodoc
class __$ContactMailCopyWithImpl<$Res>
    implements _$ContactMailCopyWith<$Res> {
  __$ContactMailCopyWithImpl(this._self, this._then);

  final _ContactMail _self;
  final $Res Function(_ContactMail) _then;

/// Create a copy of ContactMail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? mailboxId = null,Object? sender = null,Object? subject = null,Object? content = null,Object? domain = null,Object? read = null,Object? handled = null,Object? revision = null,Object? receivedAt = freezed,Object? externalSendEnabled = null,Object? customerName = freezed,Object? locale = freezed,}) {
  return _then(_ContactMail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,mailboxId: null == mailboxId ? _self.mailboxId : mailboxId // ignore: cast_nullable_to_non_nullable
as String,sender: null == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,domain: null == domain ? _self.domain : domain // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,handled: null == handled ? _self.handled : handled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,receivedAt: freezed == receivedAt ? _self.receivedAt : receivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,externalSendEnabled: null == externalSendEnabled ? _self.externalSendEnabled : externalSendEnabled // ignore: cast_nullable_to_non_nullable
as bool,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,locale: freezed == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$MailReply {

 String get id; String get status;
/// Create a copy of MailReply
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MailReplyCopyWith<MailReply> get copyWith => _$MailReplyCopyWithImpl<MailReply>(this as MailReply, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MailReply&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,id,status);

@override
String toString() {
  return 'MailReply(id: $id, status: $status)';
}


}

/// @nodoc
abstract mixin class $MailReplyCopyWith<$Res>  {
  factory $MailReplyCopyWith(MailReply value, $Res Function(MailReply) _then) = _$MailReplyCopyWithImpl;
@useResult
$Res call({
 String id, String status
});




}
/// @nodoc
class _$MailReplyCopyWithImpl<$Res>
    implements $MailReplyCopyWith<$Res> {
  _$MailReplyCopyWithImpl(this._self, this._then);

  final MailReply _self;
  final $Res Function(MailReply) _then;

/// Create a copy of MailReply
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MailReply].
extension MailReplyPatterns on MailReply {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MailReply value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MailReply() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MailReply value)  $default,){
final _that = this;
switch (_that) {
case _MailReply():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MailReply value)?  $default,){
final _that = this;
switch (_that) {
case _MailReply() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MailReply() when $default != null:
return $default(_that.id,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String status)  $default,) {final _that = this;
switch (_that) {
case _MailReply():
return $default(_that.id,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String status)?  $default,) {final _that = this;
switch (_that) {
case _MailReply() when $default != null:
return $default(_that.id,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _MailReply extends MailReply {
  const _MailReply({required this.id, required this.status}): super._();
  

@override final  String id;
@override final  String status;

/// Create a copy of MailReply
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MailReplyCopyWith<_MailReply> get copyWith => __$MailReplyCopyWithImpl<_MailReply>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MailReply&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,id,status);

@override
String toString() {
  return 'MailReply(id: $id, status: $status)';
}


}

/// @nodoc
abstract mixin class _$MailReplyCopyWith<$Res> implements $MailReplyCopyWith<$Res> {
  factory _$MailReplyCopyWith(_MailReply value, $Res Function(_MailReply) _then) = __$MailReplyCopyWithImpl;
@override @useResult
$Res call({
 String id, String status
});




}
/// @nodoc
class __$MailReplyCopyWithImpl<$Res>
    implements _$MailReplyCopyWith<$Res> {
  __$MailReplyCopyWithImpl(this._self, this._then);

  final _MailReply _self;
  final $Res Function(_MailReply) _then;

/// Create a copy of MailReply
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,}) {
  return _then(_MailReply(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
