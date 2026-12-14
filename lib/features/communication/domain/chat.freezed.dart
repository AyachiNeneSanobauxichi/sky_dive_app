// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatFile {

 String get id; String get name; String get contentType; int get byteSize;
/// Create a copy of ChatFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatFileCopyWith<ChatFile> get copyWith => _$ChatFileCopyWithImpl<ChatFile>(this as ChatFile, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatFile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,contentType,byteSize);

@override
String toString() {
  return 'ChatFile(id: $id, name: $name, contentType: $contentType, byteSize: $byteSize)';
}


}

/// @nodoc
abstract mixin class $ChatFileCopyWith<$Res>  {
  factory $ChatFileCopyWith(ChatFile value, $Res Function(ChatFile) _then) = _$ChatFileCopyWithImpl;
@useResult
$Res call({
 String id, String name, String contentType, int byteSize
});




}
/// @nodoc
class _$ChatFileCopyWithImpl<$Res>
    implements $ChatFileCopyWith<$Res> {
  _$ChatFileCopyWithImpl(this._self, this._then);

  final ChatFile _self;
  final $Res Function(ChatFile) _then;

/// Create a copy of ChatFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? contentType = null,Object? byteSize = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,byteSize: null == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatFile].
extension ChatFilePatterns on ChatFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatFile value)  $default,){
final _that = this;
switch (_that) {
case _ChatFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatFile value)?  $default,){
final _that = this;
switch (_that) {
case _ChatFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String contentType,  int byteSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatFile() when $default != null:
return $default(_that.id,_that.name,_that.contentType,_that.byteSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String contentType,  int byteSize)  $default,) {final _that = this;
switch (_that) {
case _ChatFile():
return $default(_that.id,_that.name,_that.contentType,_that.byteSize);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String contentType,  int byteSize)?  $default,) {final _that = this;
switch (_that) {
case _ChatFile() when $default != null:
return $default(_that.id,_that.name,_that.contentType,_that.byteSize);case _:
  return null;

}
}

}

/// @nodoc


class _ChatFile extends ChatFile {
  const _ChatFile({required this.id, required this.name, required this.contentType, required this.byteSize}): super._();
  

@override final  String id;
@override final  String name;
@override final  String contentType;
@override final  int byteSize;

/// Create a copy of ChatFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatFileCopyWith<_ChatFile> get copyWith => __$ChatFileCopyWithImpl<_ChatFile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatFile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.byteSize, byteSize) || other.byteSize == byteSize));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,contentType,byteSize);

@override
String toString() {
  return 'ChatFile(id: $id, name: $name, contentType: $contentType, byteSize: $byteSize)';
}


}

/// @nodoc
abstract mixin class _$ChatFileCopyWith<$Res> implements $ChatFileCopyWith<$Res> {
  factory _$ChatFileCopyWith(_ChatFile value, $Res Function(_ChatFile) _then) = __$ChatFileCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String contentType, int byteSize
});




}
/// @nodoc
class __$ChatFileCopyWithImpl<$Res>
    implements _$ChatFileCopyWith<$Res> {
  __$ChatFileCopyWithImpl(this._self, this._then);

  final _ChatFile _self;
  final $Res Function(_ChatFile) _then;

/// Create a copy of ChatFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? contentType = null,Object? byteSize = null,}) {
  return _then(_ChatFile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,byteSize: null == byteSize ? _self.byteSize : byteSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ChatMessage {

 String get id; String get senderId; String get senderName; String get group; String get content; bool get recalled; int get revision; DateTime? get createdAt; List<ChatFile> get files;
/// Create a copy of ChatMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatMessageCopyWith<ChatMessage> get copyWith => _$ChatMessageCopyWithImpl<ChatMessage>(this as ChatMessage, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatMessage&&(identical(other.id, id) || other.id == id)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.senderName, senderName) || other.senderName == senderName)&&(identical(other.group, group) || other.group == group)&&(identical(other.content, content) || other.content == content)&&(identical(other.recalled, recalled) || other.recalled == recalled)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.files, files));
}


@override
int get hashCode => Object.hash(runtimeType,id,senderId,senderName,group,content,recalled,revision,createdAt,const DeepCollectionEquality().hash(files));

@override
String toString() {
  return 'ChatMessage(id: $id, senderId: $senderId, senderName: $senderName, group: $group, content: $content, recalled: $recalled, revision: $revision, createdAt: $createdAt, files: $files)';
}


}

/// @nodoc
abstract mixin class $ChatMessageCopyWith<$Res>  {
  factory $ChatMessageCopyWith(ChatMessage value, $Res Function(ChatMessage) _then) = _$ChatMessageCopyWithImpl;
@useResult
$Res call({
 String id, String senderId, String senderName, String group, String content, bool recalled, int revision, DateTime? createdAt, List<ChatFile> files
});




}
/// @nodoc
class _$ChatMessageCopyWithImpl<$Res>
    implements $ChatMessageCopyWith<$Res> {
  _$ChatMessageCopyWithImpl(this._self, this._then);

  final ChatMessage _self;
  final $Res Function(ChatMessage) _then;

/// Create a copy of ChatMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? senderId = null,Object? senderName = null,Object? group = null,Object? content = null,Object? recalled = null,Object? revision = null,Object? createdAt = freezed,Object? files = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,senderName: null == senderName ? _self.senderName : senderName // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,recalled: null == recalled ? _self.recalled : recalled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<ChatFile>,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatMessage].
extension ChatMessagePatterns on ChatMessage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatMessage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatMessage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatMessage value)  $default,){
final _that = this;
switch (_that) {
case _ChatMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatMessage value)?  $default,){
final _that = this;
switch (_that) {
case _ChatMessage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String senderId,  String senderName,  String group,  String content,  bool recalled,  int revision,  DateTime? createdAt,  List<ChatFile> files)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatMessage() when $default != null:
return $default(_that.id,_that.senderId,_that.senderName,_that.group,_that.content,_that.recalled,_that.revision,_that.createdAt,_that.files);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String senderId,  String senderName,  String group,  String content,  bool recalled,  int revision,  DateTime? createdAt,  List<ChatFile> files)  $default,) {final _that = this;
switch (_that) {
case _ChatMessage():
return $default(_that.id,_that.senderId,_that.senderName,_that.group,_that.content,_that.recalled,_that.revision,_that.createdAt,_that.files);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String senderId,  String senderName,  String group,  String content,  bool recalled,  int revision,  DateTime? createdAt,  List<ChatFile> files)?  $default,) {final _that = this;
switch (_that) {
case _ChatMessage() when $default != null:
return $default(_that.id,_that.senderId,_that.senderName,_that.group,_that.content,_that.recalled,_that.revision,_that.createdAt,_that.files);case _:
  return null;

}
}

}

/// @nodoc


class _ChatMessage implements ChatMessage {
  const _ChatMessage({required this.id, required this.senderId, required this.senderName, required this.group, required this.content, required this.recalled, required this.revision, this.createdAt, required final  List<ChatFile> files}): _files = files;
  

@override final  String id;
@override final  String senderId;
@override final  String senderName;
@override final  String group;
@override final  String content;
@override final  bool recalled;
@override final  int revision;
@override final  DateTime? createdAt;
 final  List<ChatFile> _files;
@override List<ChatFile> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}


/// Create a copy of ChatMessage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatMessageCopyWith<_ChatMessage> get copyWith => __$ChatMessageCopyWithImpl<_ChatMessage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatMessage&&(identical(other.id, id) || other.id == id)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.senderName, senderName) || other.senderName == senderName)&&(identical(other.group, group) || other.group == group)&&(identical(other.content, content) || other.content == content)&&(identical(other.recalled, recalled) || other.recalled == recalled)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other._files, _files));
}


@override
int get hashCode => Object.hash(runtimeType,id,senderId,senderName,group,content,recalled,revision,createdAt,const DeepCollectionEquality().hash(_files));

@override
String toString() {
  return 'ChatMessage(id: $id, senderId: $senderId, senderName: $senderName, group: $group, content: $content, recalled: $recalled, revision: $revision, createdAt: $createdAt, files: $files)';
}


}

/// @nodoc
abstract mixin class _$ChatMessageCopyWith<$Res> implements $ChatMessageCopyWith<$Res> {
  factory _$ChatMessageCopyWith(_ChatMessage value, $Res Function(_ChatMessage) _then) = __$ChatMessageCopyWithImpl;
@override @useResult
$Res call({
 String id, String senderId, String senderName, String group, String content, bool recalled, int revision, DateTime? createdAt, List<ChatFile> files
});




}
/// @nodoc
class __$ChatMessageCopyWithImpl<$Res>
    implements _$ChatMessageCopyWith<$Res> {
  __$ChatMessageCopyWithImpl(this._self, this._then);

  final _ChatMessage _self;
  final $Res Function(_ChatMessage) _then;

/// Create a copy of ChatMessage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? senderId = null,Object? senderName = null,Object? group = null,Object? content = null,Object? recalled = null,Object? revision = null,Object? createdAt = freezed,Object? files = null,}) {
  return _then(_ChatMessage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,senderName: null == senderName ? _self.senderName : senderName // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,recalled: null == recalled ? _self.recalled : recalled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<ChatFile>,
  ));
}


}

/// @nodoc
mixin _$ChatPerson {

 String get id; String get name;
/// Create a copy of ChatPerson
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatPersonCopyWith<ChatPerson> get copyWith => _$ChatPersonCopyWithImpl<ChatPerson>(this as ChatPerson, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatPerson&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'ChatPerson(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $ChatPersonCopyWith<$Res>  {
  factory $ChatPersonCopyWith(ChatPerson value, $Res Function(ChatPerson) _then) = _$ChatPersonCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$ChatPersonCopyWithImpl<$Res>
    implements $ChatPersonCopyWith<$Res> {
  _$ChatPersonCopyWithImpl(this._self, this._then);

  final ChatPerson _self;
  final $Res Function(ChatPerson) _then;

/// Create a copy of ChatPerson
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatPerson].
extension ChatPersonPatterns on ChatPerson {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatPerson value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatPerson() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatPerson value)  $default,){
final _that = this;
switch (_that) {
case _ChatPerson():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatPerson value)?  $default,){
final _that = this;
switch (_that) {
case _ChatPerson() when $default != null:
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
case _ChatPerson() when $default != null:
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
case _ChatPerson():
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
case _ChatPerson() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _ChatPerson implements ChatPerson {
  const _ChatPerson({required this.id, required this.name});
  

@override final  String id;
@override final  String name;

/// Create a copy of ChatPerson
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatPersonCopyWith<_ChatPerson> get copyWith => __$ChatPersonCopyWithImpl<_ChatPerson>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatPerson&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'ChatPerson(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$ChatPersonCopyWith<$Res> implements $ChatPersonCopyWith<$Res> {
  factory _$ChatPersonCopyWith(_ChatPerson value, $Res Function(_ChatPerson) _then) = __$ChatPersonCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$ChatPersonCopyWithImpl<$Res>
    implements _$ChatPersonCopyWith<$Res> {
  __$ChatPersonCopyWithImpl(this._self, this._then);

  final _ChatPerson _self;
  final $Res Function(_ChatPerson) _then;

/// Create a copy of ChatPerson
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_ChatPerson(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ChatDraft {

 String get requestId; String get content; List<ChatFile> get files; Set<String> get mentions;
/// Create a copy of ChatDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatDraftCopyWith<ChatDraft> get copyWith => _$ChatDraftCopyWithImpl<ChatDraft>(this as ChatDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatDraft&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.content, content) || other.content == content)&&const DeepCollectionEquality().equals(other.files, files)&&const DeepCollectionEquality().equals(other.mentions, mentions));
}


@override
int get hashCode => Object.hash(runtimeType,requestId,content,const DeepCollectionEquality().hash(files),const DeepCollectionEquality().hash(mentions));

@override
String toString() {
  return 'ChatDraft(requestId: $requestId, content: $content, files: $files, mentions: $mentions)';
}


}

/// @nodoc
abstract mixin class $ChatDraftCopyWith<$Res>  {
  factory $ChatDraftCopyWith(ChatDraft value, $Res Function(ChatDraft) _then) = _$ChatDraftCopyWithImpl;
@useResult
$Res call({
 String requestId, String content, List<ChatFile> files, Set<String> mentions
});




}
/// @nodoc
class _$ChatDraftCopyWithImpl<$Res>
    implements $ChatDraftCopyWith<$Res> {
  _$ChatDraftCopyWithImpl(this._self, this._then);

  final ChatDraft _self;
  final $Res Function(ChatDraft) _then;

/// Create a copy of ChatDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requestId = null,Object? content = null,Object? files = null,Object? mentions = null,}) {
  return _then(_self.copyWith(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<ChatFile>,mentions: null == mentions ? _self.mentions : mentions // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatDraft].
extension ChatDraftPatterns on ChatDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatDraft value)  $default,){
final _that = this;
switch (_that) {
case _ChatDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatDraft value)?  $default,){
final _that = this;
switch (_that) {
case _ChatDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String requestId,  String content,  List<ChatFile> files,  Set<String> mentions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatDraft() when $default != null:
return $default(_that.requestId,_that.content,_that.files,_that.mentions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String requestId,  String content,  List<ChatFile> files,  Set<String> mentions)  $default,) {final _that = this;
switch (_that) {
case _ChatDraft():
return $default(_that.requestId,_that.content,_that.files,_that.mentions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String requestId,  String content,  List<ChatFile> files,  Set<String> mentions)?  $default,) {final _that = this;
switch (_that) {
case _ChatDraft() when $default != null:
return $default(_that.requestId,_that.content,_that.files,_that.mentions);case _:
  return null;

}
}

}

/// @nodoc


class _ChatDraft extends ChatDraft {
  const _ChatDraft({required this.requestId, this.content = "", final  List<ChatFile> files = const <ChatFile>[], final  Set<String> mentions = const <String>{}}): _files = files,_mentions = mentions,super._();
  

@override final  String requestId;
@override@JsonKey() final  String content;
 final  List<ChatFile> _files;
@override@JsonKey() List<ChatFile> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}

 final  Set<String> _mentions;
@override@JsonKey() Set<String> get mentions {
  if (_mentions is EqualUnmodifiableSetView) return _mentions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_mentions);
}


/// Create a copy of ChatDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatDraftCopyWith<_ChatDraft> get copyWith => __$ChatDraftCopyWithImpl<_ChatDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatDraft&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.content, content) || other.content == content)&&const DeepCollectionEquality().equals(other._files, _files)&&const DeepCollectionEquality().equals(other._mentions, _mentions));
}


@override
int get hashCode => Object.hash(runtimeType,requestId,content,const DeepCollectionEquality().hash(_files),const DeepCollectionEquality().hash(_mentions));

@override
String toString() {
  return 'ChatDraft(requestId: $requestId, content: $content, files: $files, mentions: $mentions)';
}


}

/// @nodoc
abstract mixin class _$ChatDraftCopyWith<$Res> implements $ChatDraftCopyWith<$Res> {
  factory _$ChatDraftCopyWith(_ChatDraft value, $Res Function(_ChatDraft) _then) = __$ChatDraftCopyWithImpl;
@override @useResult
$Res call({
 String requestId, String content, List<ChatFile> files, Set<String> mentions
});




}
/// @nodoc
class __$ChatDraftCopyWithImpl<$Res>
    implements _$ChatDraftCopyWith<$Res> {
  __$ChatDraftCopyWithImpl(this._self, this._then);

  final _ChatDraft _self;
  final $Res Function(_ChatDraft) _then;

/// Create a copy of ChatDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requestId = null,Object? content = null,Object? files = null,Object? mentions = null,}) {
  return _then(_ChatDraft(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<ChatFile>,mentions: null == mentions ? _self._mentions : mentions // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

// dart format on
