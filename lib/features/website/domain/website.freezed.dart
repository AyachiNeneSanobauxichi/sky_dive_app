// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'website.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeText {

 String get category; String get content; String get linkText;
/// Create a copy of NoticeText
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeTextCopyWith<NoticeText> get copyWith => _$NoticeTextCopyWithImpl<NoticeText>(this as NoticeText, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeText&&(identical(other.category, category) || other.category == category)&&(identical(other.content, content) || other.content == content)&&(identical(other.linkText, linkText) || other.linkText == linkText));
}


@override
int get hashCode => Object.hash(runtimeType,category,content,linkText);

@override
String toString() {
  return 'NoticeText(category: $category, content: $content, linkText: $linkText)';
}


}

/// @nodoc
abstract mixin class $NoticeTextCopyWith<$Res>  {
  factory $NoticeTextCopyWith(NoticeText value, $Res Function(NoticeText) _then) = _$NoticeTextCopyWithImpl;
@useResult
$Res call({
 String category, String content, String linkText
});




}
/// @nodoc
class _$NoticeTextCopyWithImpl<$Res>
    implements $NoticeTextCopyWith<$Res> {
  _$NoticeTextCopyWithImpl(this._self, this._then);

  final NoticeText _self;
  final $Res Function(NoticeText) _then;

/// Create a copy of NoticeText
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = null,Object? content = null,Object? linkText = null,}) {
  return _then(_self.copyWith(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,linkText: null == linkText ? _self.linkText : linkText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeText].
extension NoticeTextPatterns on NoticeText {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeText value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeText() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeText value)  $default,){
final _that = this;
switch (_that) {
case _NoticeText():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeText value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeText() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String category,  String content,  String linkText)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeText() when $default != null:
return $default(_that.category,_that.content,_that.linkText);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String category,  String content,  String linkText)  $default,) {final _that = this;
switch (_that) {
case _NoticeText():
return $default(_that.category,_that.content,_that.linkText);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String category,  String content,  String linkText)?  $default,) {final _that = this;
switch (_that) {
case _NoticeText() when $default != null:
return $default(_that.category,_that.content,_that.linkText);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeText implements NoticeText {
  const _NoticeText({this.category = "", this.content = "", this.linkText = ""});
  

@override@JsonKey() final  String category;
@override@JsonKey() final  String content;
@override@JsonKey() final  String linkText;

/// Create a copy of NoticeText
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeTextCopyWith<_NoticeText> get copyWith => __$NoticeTextCopyWithImpl<_NoticeText>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeText&&(identical(other.category, category) || other.category == category)&&(identical(other.content, content) || other.content == content)&&(identical(other.linkText, linkText) || other.linkText == linkText));
}


@override
int get hashCode => Object.hash(runtimeType,category,content,linkText);

@override
String toString() {
  return 'NoticeText(category: $category, content: $content, linkText: $linkText)';
}


}

/// @nodoc
abstract mixin class _$NoticeTextCopyWith<$Res> implements $NoticeTextCopyWith<$Res> {
  factory _$NoticeTextCopyWith(_NoticeText value, $Res Function(_NoticeText) _then) = __$NoticeTextCopyWithImpl;
@override @useResult
$Res call({
 String category, String content, String linkText
});




}
/// @nodoc
class __$NoticeTextCopyWithImpl<$Res>
    implements _$NoticeTextCopyWith<$Res> {
  __$NoticeTextCopyWithImpl(this._self, this._then);

  final _NoticeText _self;
  final $Res Function(_NoticeText) _then;

/// Create a copy of NoticeText
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = null,Object? content = null,Object? linkText = null,}) {
  return _then(_NoticeText(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,linkText: null == linkText ? _self.linkText : linkText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$HomeNotice {

 int get id; String get date; bool get visible; String get linkUrl; Map<WebsiteLanguage, NoticeText> get texts; int get revision; bool get exists;
/// Create a copy of HomeNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeNoticeCopyWith<HomeNotice> get copyWith => _$HomeNoticeCopyWithImpl<HomeNotice>(this as HomeNotice, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeNotice&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.visible, visible) || other.visible == visible)&&(identical(other.linkUrl, linkUrl) || other.linkUrl == linkUrl)&&const DeepCollectionEquality().equals(other.texts, texts)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.exists, exists) || other.exists == exists));
}


@override
int get hashCode => Object.hash(runtimeType,id,date,visible,linkUrl,const DeepCollectionEquality().hash(texts),revision,exists);

@override
String toString() {
  return 'HomeNotice(id: $id, date: $date, visible: $visible, linkUrl: $linkUrl, texts: $texts, revision: $revision, exists: $exists)';
}


}

/// @nodoc
abstract mixin class $HomeNoticeCopyWith<$Res>  {
  factory $HomeNoticeCopyWith(HomeNotice value, $Res Function(HomeNotice) _then) = _$HomeNoticeCopyWithImpl;
@useResult
$Res call({
 int id, String date, bool visible, String linkUrl, Map<WebsiteLanguage, NoticeText> texts, int revision, bool exists
});




}
/// @nodoc
class _$HomeNoticeCopyWithImpl<$Res>
    implements $HomeNoticeCopyWith<$Res> {
  _$HomeNoticeCopyWithImpl(this._self, this._then);

  final HomeNotice _self;
  final $Res Function(HomeNotice) _then;

/// Create a copy of HomeNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? date = null,Object? visible = null,Object? linkUrl = null,Object? texts = null,Object? revision = null,Object? exists = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,visible: null == visible ? _self.visible : visible // ignore: cast_nullable_to_non_nullable
as bool,linkUrl: null == linkUrl ? _self.linkUrl : linkUrl // ignore: cast_nullable_to_non_nullable
as String,texts: null == texts ? _self.texts : texts // ignore: cast_nullable_to_non_nullable
as Map<WebsiteLanguage, NoticeText>,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,exists: null == exists ? _self.exists : exists // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeNotice].
extension HomeNoticePatterns on HomeNotice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeNotice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeNotice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeNotice value)  $default,){
final _that = this;
switch (_that) {
case _HomeNotice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeNotice value)?  $default,){
final _that = this;
switch (_that) {
case _HomeNotice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String date,  bool visible,  String linkUrl,  Map<WebsiteLanguage, NoticeText> texts,  int revision,  bool exists)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeNotice() when $default != null:
return $default(_that.id,_that.date,_that.visible,_that.linkUrl,_that.texts,_that.revision,_that.exists);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String date,  bool visible,  String linkUrl,  Map<WebsiteLanguage, NoticeText> texts,  int revision,  bool exists)  $default,) {final _that = this;
switch (_that) {
case _HomeNotice():
return $default(_that.id,_that.date,_that.visible,_that.linkUrl,_that.texts,_that.revision,_that.exists);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String date,  bool visible,  String linkUrl,  Map<WebsiteLanguage, NoticeText> texts,  int revision,  bool exists)?  $default,) {final _that = this;
switch (_that) {
case _HomeNotice() when $default != null:
return $default(_that.id,_that.date,_that.visible,_that.linkUrl,_that.texts,_that.revision,_that.exists);case _:
  return null;

}
}

}

/// @nodoc


class _HomeNotice extends HomeNotice {
  const _HomeNotice({required this.id, this.date = "", this.visible = false, this.linkUrl = "", final  Map<WebsiteLanguage, NoticeText> texts = const <WebsiteLanguage, NoticeText>{}, this.revision = 0, this.exists = false}): _texts = texts,super._();
  

@override final  int id;
@override@JsonKey() final  String date;
@override@JsonKey() final  bool visible;
@override@JsonKey() final  String linkUrl;
 final  Map<WebsiteLanguage, NoticeText> _texts;
@override@JsonKey() Map<WebsiteLanguage, NoticeText> get texts {
  if (_texts is EqualUnmodifiableMapView) return _texts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_texts);
}

@override@JsonKey() final  int revision;
@override@JsonKey() final  bool exists;

/// Create a copy of HomeNotice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeNoticeCopyWith<_HomeNotice> get copyWith => __$HomeNoticeCopyWithImpl<_HomeNotice>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeNotice&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.visible, visible) || other.visible == visible)&&(identical(other.linkUrl, linkUrl) || other.linkUrl == linkUrl)&&const DeepCollectionEquality().equals(other._texts, _texts)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.exists, exists) || other.exists == exists));
}


@override
int get hashCode => Object.hash(runtimeType,id,date,visible,linkUrl,const DeepCollectionEquality().hash(_texts),revision,exists);

@override
String toString() {
  return 'HomeNotice(id: $id, date: $date, visible: $visible, linkUrl: $linkUrl, texts: $texts, revision: $revision, exists: $exists)';
}


}

/// @nodoc
abstract mixin class _$HomeNoticeCopyWith<$Res> implements $HomeNoticeCopyWith<$Res> {
  factory _$HomeNoticeCopyWith(_HomeNotice value, $Res Function(_HomeNotice) _then) = __$HomeNoticeCopyWithImpl;
@override @useResult
$Res call({
 int id, String date, bool visible, String linkUrl, Map<WebsiteLanguage, NoticeText> texts, int revision, bool exists
});




}
/// @nodoc
class __$HomeNoticeCopyWithImpl<$Res>
    implements _$HomeNoticeCopyWith<$Res> {
  __$HomeNoticeCopyWithImpl(this._self, this._then);

  final _HomeNotice _self;
  final $Res Function(_HomeNotice) _then;

/// Create a copy of HomeNotice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? date = null,Object? visible = null,Object? linkUrl = null,Object? texts = null,Object? revision = null,Object? exists = null,}) {
  return _then(_HomeNotice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,visible: null == visible ? _self.visible : visible // ignore: cast_nullable_to_non_nullable
as bool,linkUrl: null == linkUrl ? _self.linkUrl : linkUrl // ignore: cast_nullable_to_non_nullable
as String,texts: null == texts ? _self._texts : texts // ignore: cast_nullable_to_non_nullable
as Map<WebsiteLanguage, NoticeText>,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,exists: null == exists ? _self.exists : exists // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$EventPrice {

 String get id; String get category; String get item; String get price; String get note;
/// Create a copy of EventPrice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventPriceCopyWith<EventPrice> get copyWith => _$EventPriceCopyWithImpl<EventPrice>(this as EventPrice, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventPrice&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.item, item) || other.item == item)&&(identical(other.price, price) || other.price == price)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode => Object.hash(runtimeType,id,category,item,price,note);

@override
String toString() {
  return 'EventPrice(id: $id, category: $category, item: $item, price: $price, note: $note)';
}


}

/// @nodoc
abstract mixin class $EventPriceCopyWith<$Res>  {
  factory $EventPriceCopyWith(EventPrice value, $Res Function(EventPrice) _then) = _$EventPriceCopyWithImpl;
@useResult
$Res call({
 String id, String category, String item, String price, String note
});




}
/// @nodoc
class _$EventPriceCopyWithImpl<$Res>
    implements $EventPriceCopyWith<$Res> {
  _$EventPriceCopyWithImpl(this._self, this._then);

  final EventPrice _self;
  final $Res Function(EventPrice) _then;

/// Create a copy of EventPrice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? category = null,Object? item = null,Object? price = null,Object? note = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EventPrice].
extension EventPricePatterns on EventPrice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventPrice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventPrice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventPrice value)  $default,){
final _that = this;
switch (_that) {
case _EventPrice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventPrice value)?  $default,){
final _that = this;
switch (_that) {
case _EventPrice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String category,  String item,  String price,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventPrice() when $default != null:
return $default(_that.id,_that.category,_that.item,_that.price,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String category,  String item,  String price,  String note)  $default,) {final _that = this;
switch (_that) {
case _EventPrice():
return $default(_that.id,_that.category,_that.item,_that.price,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String category,  String item,  String price,  String note)?  $default,) {final _that = this;
switch (_that) {
case _EventPrice() when $default != null:
return $default(_that.id,_that.category,_that.item,_that.price,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _EventPrice implements EventPrice {
  const _EventPrice({required this.id, this.category = "", this.item = "", this.price = "", this.note = ""});
  

@override final  String id;
@override@JsonKey() final  String category;
@override@JsonKey() final  String item;
@override@JsonKey() final  String price;
@override@JsonKey() final  String note;

/// Create a copy of EventPrice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventPriceCopyWith<_EventPrice> get copyWith => __$EventPriceCopyWithImpl<_EventPrice>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventPrice&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.item, item) || other.item == item)&&(identical(other.price, price) || other.price == price)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode => Object.hash(runtimeType,id,category,item,price,note);

@override
String toString() {
  return 'EventPrice(id: $id, category: $category, item: $item, price: $price, note: $note)';
}


}

/// @nodoc
abstract mixin class _$EventPriceCopyWith<$Res> implements $EventPriceCopyWith<$Res> {
  factory _$EventPriceCopyWith(_EventPrice value, $Res Function(_EventPrice) _then) = __$EventPriceCopyWithImpl;
@override @useResult
$Res call({
 String id, String category, String item, String price, String note
});




}
/// @nodoc
class __$EventPriceCopyWithImpl<$Res>
    implements _$EventPriceCopyWith<$Res> {
  __$EventPriceCopyWithImpl(this._self, this._then);

  final _EventPrice _self;
  final $Res Function(_EventPrice) _then;

/// Create a copy of EventPrice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? category = null,Object? item = null,Object? price = null,Object? note = null,}) {
  return _then(_EventPrice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$EventText {

 String get title; String? get posterId; List<EventPrice> get prices; String get terms;
/// Create a copy of EventText
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventTextCopyWith<EventText> get copyWith => _$EventTextCopyWithImpl<EventText>(this as EventText, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventText&&(identical(other.title, title) || other.title == title)&&(identical(other.posterId, posterId) || other.posterId == posterId)&&const DeepCollectionEquality().equals(other.prices, prices)&&(identical(other.terms, terms) || other.terms == terms));
}


@override
int get hashCode => Object.hash(runtimeType,title,posterId,const DeepCollectionEquality().hash(prices),terms);

@override
String toString() {
  return 'EventText(title: $title, posterId: $posterId, prices: $prices, terms: $terms)';
}


}

/// @nodoc
abstract mixin class $EventTextCopyWith<$Res>  {
  factory $EventTextCopyWith(EventText value, $Res Function(EventText) _then) = _$EventTextCopyWithImpl;
@useResult
$Res call({
 String title, String? posterId, List<EventPrice> prices, String terms
});




}
/// @nodoc
class _$EventTextCopyWithImpl<$Res>
    implements $EventTextCopyWith<$Res> {
  _$EventTextCopyWithImpl(this._self, this._then);

  final EventText _self;
  final $Res Function(EventText) _then;

/// Create a copy of EventText
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? posterId = freezed,Object? prices = null,Object? terms = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,posterId: freezed == posterId ? _self.posterId : posterId // ignore: cast_nullable_to_non_nullable
as String?,prices: null == prices ? _self.prices : prices // ignore: cast_nullable_to_non_nullable
as List<EventPrice>,terms: null == terms ? _self.terms : terms // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EventText].
extension EventTextPatterns on EventText {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventText value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventText() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventText value)  $default,){
final _that = this;
switch (_that) {
case _EventText():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventText value)?  $default,){
final _that = this;
switch (_that) {
case _EventText() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String? posterId,  List<EventPrice> prices,  String terms)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventText() when $default != null:
return $default(_that.title,_that.posterId,_that.prices,_that.terms);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String? posterId,  List<EventPrice> prices,  String terms)  $default,) {final _that = this;
switch (_that) {
case _EventText():
return $default(_that.title,_that.posterId,_that.prices,_that.terms);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String? posterId,  List<EventPrice> prices,  String terms)?  $default,) {final _that = this;
switch (_that) {
case _EventText() when $default != null:
return $default(_that.title,_that.posterId,_that.prices,_that.terms);case _:
  return null;

}
}

}

/// @nodoc


class _EventText implements EventText {
  const _EventText({this.title = "", this.posterId, final  List<EventPrice> prices = const <EventPrice>[], this.terms = ""}): _prices = prices;
  

@override@JsonKey() final  String title;
@override final  String? posterId;
 final  List<EventPrice> _prices;
@override@JsonKey() List<EventPrice> get prices {
  if (_prices is EqualUnmodifiableListView) return _prices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_prices);
}

@override@JsonKey() final  String terms;

/// Create a copy of EventText
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventTextCopyWith<_EventText> get copyWith => __$EventTextCopyWithImpl<_EventText>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventText&&(identical(other.title, title) || other.title == title)&&(identical(other.posterId, posterId) || other.posterId == posterId)&&const DeepCollectionEquality().equals(other._prices, _prices)&&(identical(other.terms, terms) || other.terms == terms));
}


@override
int get hashCode => Object.hash(runtimeType,title,posterId,const DeepCollectionEquality().hash(_prices),terms);

@override
String toString() {
  return 'EventText(title: $title, posterId: $posterId, prices: $prices, terms: $terms)';
}


}

/// @nodoc
abstract mixin class _$EventTextCopyWith<$Res> implements $EventTextCopyWith<$Res> {
  factory _$EventTextCopyWith(_EventText value, $Res Function(_EventText) _then) = __$EventTextCopyWithImpl;
@override @useResult
$Res call({
 String title, String? posterId, List<EventPrice> prices, String terms
});




}
/// @nodoc
class __$EventTextCopyWithImpl<$Res>
    implements _$EventTextCopyWith<$Res> {
  __$EventTextCopyWithImpl(this._self, this._then);

  final _EventText _self;
  final $Res Function(_EventText) _then;

/// Create a copy of EventText
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? posterId = freezed,Object? prices = null,Object? terms = null,}) {
  return _then(_EventText(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,posterId: freezed == posterId ? _self.posterId : posterId // ignore: cast_nullable_to_non_nullable
as String?,prices: null == prices ? _self._prices : prices // ignore: cast_nullable_to_non_nullable
as List<EventPrice>,terms: null == terms ? _self.terms : terms // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$WebsiteEvent {

 int get id; bool get visible; Map<WebsiteLanguage, EventText> get texts; int get revision; bool get exists;
/// Create a copy of WebsiteEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WebsiteEventCopyWith<WebsiteEvent> get copyWith => _$WebsiteEventCopyWithImpl<WebsiteEvent>(this as WebsiteEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WebsiteEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.visible, visible) || other.visible == visible)&&const DeepCollectionEquality().equals(other.texts, texts)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.exists, exists) || other.exists == exists));
}


@override
int get hashCode => Object.hash(runtimeType,id,visible,const DeepCollectionEquality().hash(texts),revision,exists);

@override
String toString() {
  return 'WebsiteEvent(id: $id, visible: $visible, texts: $texts, revision: $revision, exists: $exists)';
}


}

/// @nodoc
abstract mixin class $WebsiteEventCopyWith<$Res>  {
  factory $WebsiteEventCopyWith(WebsiteEvent value, $Res Function(WebsiteEvent) _then) = _$WebsiteEventCopyWithImpl;
@useResult
$Res call({
 int id, bool visible, Map<WebsiteLanguage, EventText> texts, int revision, bool exists
});




}
/// @nodoc
class _$WebsiteEventCopyWithImpl<$Res>
    implements $WebsiteEventCopyWith<$Res> {
  _$WebsiteEventCopyWithImpl(this._self, this._then);

  final WebsiteEvent _self;
  final $Res Function(WebsiteEvent) _then;

/// Create a copy of WebsiteEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? visible = null,Object? texts = null,Object? revision = null,Object? exists = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,visible: null == visible ? _self.visible : visible // ignore: cast_nullable_to_non_nullable
as bool,texts: null == texts ? _self.texts : texts // ignore: cast_nullable_to_non_nullable
as Map<WebsiteLanguage, EventText>,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,exists: null == exists ? _self.exists : exists // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WebsiteEvent].
extension WebsiteEventPatterns on WebsiteEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WebsiteEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WebsiteEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WebsiteEvent value)  $default,){
final _that = this;
switch (_that) {
case _WebsiteEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WebsiteEvent value)?  $default,){
final _that = this;
switch (_that) {
case _WebsiteEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  bool visible,  Map<WebsiteLanguage, EventText> texts,  int revision,  bool exists)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WebsiteEvent() when $default != null:
return $default(_that.id,_that.visible,_that.texts,_that.revision,_that.exists);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  bool visible,  Map<WebsiteLanguage, EventText> texts,  int revision,  bool exists)  $default,) {final _that = this;
switch (_that) {
case _WebsiteEvent():
return $default(_that.id,_that.visible,_that.texts,_that.revision,_that.exists);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  bool visible,  Map<WebsiteLanguage, EventText> texts,  int revision,  bool exists)?  $default,) {final _that = this;
switch (_that) {
case _WebsiteEvent() when $default != null:
return $default(_that.id,_that.visible,_that.texts,_that.revision,_that.exists);case _:
  return null;

}
}

}

/// @nodoc


class _WebsiteEvent extends WebsiteEvent {
  const _WebsiteEvent({required this.id, this.visible = false, final  Map<WebsiteLanguage, EventText> texts = const <WebsiteLanguage, EventText>{}, this.revision = 0, this.exists = false}): _texts = texts,super._();
  

@override final  int id;
@override@JsonKey() final  bool visible;
 final  Map<WebsiteLanguage, EventText> _texts;
@override@JsonKey() Map<WebsiteLanguage, EventText> get texts {
  if (_texts is EqualUnmodifiableMapView) return _texts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_texts);
}

@override@JsonKey() final  int revision;
@override@JsonKey() final  bool exists;

/// Create a copy of WebsiteEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WebsiteEventCopyWith<_WebsiteEvent> get copyWith => __$WebsiteEventCopyWithImpl<_WebsiteEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WebsiteEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.visible, visible) || other.visible == visible)&&const DeepCollectionEquality().equals(other._texts, _texts)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.exists, exists) || other.exists == exists));
}


@override
int get hashCode => Object.hash(runtimeType,id,visible,const DeepCollectionEquality().hash(_texts),revision,exists);

@override
String toString() {
  return 'WebsiteEvent(id: $id, visible: $visible, texts: $texts, revision: $revision, exists: $exists)';
}


}

/// @nodoc
abstract mixin class _$WebsiteEventCopyWith<$Res> implements $WebsiteEventCopyWith<$Res> {
  factory _$WebsiteEventCopyWith(_WebsiteEvent value, $Res Function(_WebsiteEvent) _then) = __$WebsiteEventCopyWithImpl;
@override @useResult
$Res call({
 int id, bool visible, Map<WebsiteLanguage, EventText> texts, int revision, bool exists
});




}
/// @nodoc
class __$WebsiteEventCopyWithImpl<$Res>
    implements _$WebsiteEventCopyWith<$Res> {
  __$WebsiteEventCopyWithImpl(this._self, this._then);

  final _WebsiteEvent _self;
  final $Res Function(_WebsiteEvent) _then;

/// Create a copy of WebsiteEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? visible = null,Object? texts = null,Object? revision = null,Object? exists = null,}) {
  return _then(_WebsiteEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,visible: null == visible ? _self.visible : visible // ignore: cast_nullable_to_non_nullable
as bool,texts: null == texts ? _self._texts : texts // ignore: cast_nullable_to_non_nullable
as Map<WebsiteLanguage, EventText>,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,exists: null == exists ? _self.exists : exists // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$PageMaintenance {

 String get id; String get pageUrl; String get pagePath; DateTime get startsAt; DateTime get endsAt; bool get enabled; int get revision;
/// Create a copy of PageMaintenance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PageMaintenanceCopyWith<PageMaintenance> get copyWith => _$PageMaintenanceCopyWithImpl<PageMaintenance>(this as PageMaintenance, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PageMaintenance&&(identical(other.id, id) || other.id == id)&&(identical(other.pageUrl, pageUrl) || other.pageUrl == pageUrl)&&(identical(other.pagePath, pagePath) || other.pagePath == pagePath)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,id,pageUrl,pagePath,startsAt,endsAt,enabled,revision);

@override
String toString() {
  return 'PageMaintenance(id: $id, pageUrl: $pageUrl, pagePath: $pagePath, startsAt: $startsAt, endsAt: $endsAt, enabled: $enabled, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $PageMaintenanceCopyWith<$Res>  {
  factory $PageMaintenanceCopyWith(PageMaintenance value, $Res Function(PageMaintenance) _then) = _$PageMaintenanceCopyWithImpl;
@useResult
$Res call({
 String id, String pageUrl, String pagePath, DateTime startsAt, DateTime endsAt, bool enabled, int revision
});




}
/// @nodoc
class _$PageMaintenanceCopyWithImpl<$Res>
    implements $PageMaintenanceCopyWith<$Res> {
  _$PageMaintenanceCopyWithImpl(this._self, this._then);

  final PageMaintenance _self;
  final $Res Function(PageMaintenance) _then;

/// Create a copy of PageMaintenance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? pageUrl = null,Object? pagePath = null,Object? startsAt = null,Object? endsAt = null,Object? enabled = null,Object? revision = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,pageUrl: null == pageUrl ? _self.pageUrl : pageUrl // ignore: cast_nullable_to_non_nullable
as String,pagePath: null == pagePath ? _self.pagePath : pagePath // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PageMaintenance].
extension PageMaintenancePatterns on PageMaintenance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PageMaintenance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PageMaintenance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PageMaintenance value)  $default,){
final _that = this;
switch (_that) {
case _PageMaintenance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PageMaintenance value)?  $default,){
final _that = this;
switch (_that) {
case _PageMaintenance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String pageUrl,  String pagePath,  DateTime startsAt,  DateTime endsAt,  bool enabled,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PageMaintenance() when $default != null:
return $default(_that.id,_that.pageUrl,_that.pagePath,_that.startsAt,_that.endsAt,_that.enabled,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String pageUrl,  String pagePath,  DateTime startsAt,  DateTime endsAt,  bool enabled,  int revision)  $default,) {final _that = this;
switch (_that) {
case _PageMaintenance():
return $default(_that.id,_that.pageUrl,_that.pagePath,_that.startsAt,_that.endsAt,_that.enabled,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String pageUrl,  String pagePath,  DateTime startsAt,  DateTime endsAt,  bool enabled,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _PageMaintenance() when $default != null:
return $default(_that.id,_that.pageUrl,_that.pagePath,_that.startsAt,_that.endsAt,_that.enabled,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _PageMaintenance extends PageMaintenance {
  const _PageMaintenance({required this.id, required this.pageUrl, this.pagePath = "", required this.startsAt, required this.endsAt, required this.enabled, this.revision = 0}): super._();
  

@override final  String id;
@override final  String pageUrl;
@override@JsonKey() final  String pagePath;
@override final  DateTime startsAt;
@override final  DateTime endsAt;
@override final  bool enabled;
@override@JsonKey() final  int revision;

/// Create a copy of PageMaintenance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PageMaintenanceCopyWith<_PageMaintenance> get copyWith => __$PageMaintenanceCopyWithImpl<_PageMaintenance>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PageMaintenance&&(identical(other.id, id) || other.id == id)&&(identical(other.pageUrl, pageUrl) || other.pageUrl == pageUrl)&&(identical(other.pagePath, pagePath) || other.pagePath == pagePath)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,id,pageUrl,pagePath,startsAt,endsAt,enabled,revision);

@override
String toString() {
  return 'PageMaintenance(id: $id, pageUrl: $pageUrl, pagePath: $pagePath, startsAt: $startsAt, endsAt: $endsAt, enabled: $enabled, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$PageMaintenanceCopyWith<$Res> implements $PageMaintenanceCopyWith<$Res> {
  factory _$PageMaintenanceCopyWith(_PageMaintenance value, $Res Function(_PageMaintenance) _then) = __$PageMaintenanceCopyWithImpl;
@override @useResult
$Res call({
 String id, String pageUrl, String pagePath, DateTime startsAt, DateTime endsAt, bool enabled, int revision
});




}
/// @nodoc
class __$PageMaintenanceCopyWithImpl<$Res>
    implements _$PageMaintenanceCopyWith<$Res> {
  __$PageMaintenanceCopyWithImpl(this._self, this._then);

  final _PageMaintenance _self;
  final $Res Function(_PageMaintenance) _then;

/// Create a copy of PageMaintenance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? pageUrl = null,Object? pagePath = null,Object? startsAt = null,Object? endsAt = null,Object? enabled = null,Object? revision = null,}) {
  return _then(_PageMaintenance(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,pageUrl: null == pageUrl ? _self.pageUrl : pageUrl // ignore: cast_nullable_to_non_nullable
as String,pagePath: null == pagePath ? _self.pagePath : pagePath // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
