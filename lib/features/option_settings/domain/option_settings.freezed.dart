// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'option_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ManagedOption {

 String get id; String get name; String? get shortCode; bool get enabled; int get revision;/// 地点照片的相对地址（`/calendar/locations/{id}/photo?v=`）；没有照片为 null。
 String? get photoUrl;
/// Create a copy of ManagedOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManagedOptionCopyWith<ManagedOption> get copyWith => _$ManagedOptionCopyWithImpl<ManagedOption>(this as ManagedOption, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManagedOption&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.shortCode, shortCode) || other.shortCode == shortCode)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,shortCode,enabled,revision,photoUrl);

@override
String toString() {
  return 'ManagedOption(id: $id, name: $name, shortCode: $shortCode, enabled: $enabled, revision: $revision, photoUrl: $photoUrl)';
}


}

/// @nodoc
abstract mixin class $ManagedOptionCopyWith<$Res>  {
  factory $ManagedOptionCopyWith(ManagedOption value, $Res Function(ManagedOption) _then) = _$ManagedOptionCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? shortCode, bool enabled, int revision, String? photoUrl
});




}
/// @nodoc
class _$ManagedOptionCopyWithImpl<$Res>
    implements $ManagedOptionCopyWith<$Res> {
  _$ManagedOptionCopyWithImpl(this._self, this._then);

  final ManagedOption _self;
  final $Res Function(ManagedOption) _then;

/// Create a copy of ManagedOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? shortCode = freezed,Object? enabled = null,Object? revision = null,Object? photoUrl = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,shortCode: freezed == shortCode ? _self.shortCode : shortCode // ignore: cast_nullable_to_non_nullable
as String?,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ManagedOption].
extension ManagedOptionPatterns on ManagedOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManagedOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManagedOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManagedOption value)  $default,){
final _that = this;
switch (_that) {
case _ManagedOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManagedOption value)?  $default,){
final _that = this;
switch (_that) {
case _ManagedOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? shortCode,  bool enabled,  int revision,  String? photoUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManagedOption() when $default != null:
return $default(_that.id,_that.name,_that.shortCode,_that.enabled,_that.revision,_that.photoUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? shortCode,  bool enabled,  int revision,  String? photoUrl)  $default,) {final _that = this;
switch (_that) {
case _ManagedOption():
return $default(_that.id,_that.name,_that.shortCode,_that.enabled,_that.revision,_that.photoUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? shortCode,  bool enabled,  int revision,  String? photoUrl)?  $default,) {final _that = this;
switch (_that) {
case _ManagedOption() when $default != null:
return $default(_that.id,_that.name,_that.shortCode,_that.enabled,_that.revision,_that.photoUrl);case _:
  return null;

}
}

}

/// @nodoc


class _ManagedOption implements ManagedOption {
  const _ManagedOption({required this.id, required this.name, this.shortCode, this.enabled = true, this.revision = 0, this.photoUrl});
  

@override final  String id;
@override final  String name;
@override final  String? shortCode;
@override@JsonKey() final  bool enabled;
@override@JsonKey() final  int revision;
/// 地点照片的相对地址（`/calendar/locations/{id}/photo?v=`）；没有照片为 null。
@override final  String? photoUrl;

/// Create a copy of ManagedOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManagedOptionCopyWith<_ManagedOption> get copyWith => __$ManagedOptionCopyWithImpl<_ManagedOption>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManagedOption&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.shortCode, shortCode) || other.shortCode == shortCode)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,shortCode,enabled,revision,photoUrl);

@override
String toString() {
  return 'ManagedOption(id: $id, name: $name, shortCode: $shortCode, enabled: $enabled, revision: $revision, photoUrl: $photoUrl)';
}


}

/// @nodoc
abstract mixin class _$ManagedOptionCopyWith<$Res> implements $ManagedOptionCopyWith<$Res> {
  factory _$ManagedOptionCopyWith(_ManagedOption value, $Res Function(_ManagedOption) _then) = __$ManagedOptionCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? shortCode, bool enabled, int revision, String? photoUrl
});




}
/// @nodoc
class __$ManagedOptionCopyWithImpl<$Res>
    implements _$ManagedOptionCopyWith<$Res> {
  __$ManagedOptionCopyWithImpl(this._self, this._then);

  final _ManagedOption _self;
  final $Res Function(_ManagedOption) _then;

/// Create a copy of ManagedOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? shortCode = freezed,Object? enabled = null,Object? revision = null,Object? photoUrl = freezed,}) {
  return _then(_ManagedOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,shortCode: freezed == shortCode ? _self.shortCode : shortCode // ignore: cast_nullable_to_non_nullable
as String?,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$OptionDraft {

 String get id; String get name; String get shortCode; bool get enabled; int get revision;/// 新选的照片（已压缩的 JPEG base64）；null 表示保留已保存的照片。
 String? get photoBase64;
/// Create a copy of OptionDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OptionDraftCopyWith<OptionDraft> get copyWith => _$OptionDraftCopyWithImpl<OptionDraft>(this as OptionDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OptionDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.shortCode, shortCode) || other.shortCode == shortCode)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.photoBase64, photoBase64) || other.photoBase64 == photoBase64));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,shortCode,enabled,revision,photoBase64);

@override
String toString() {
  return 'OptionDraft(id: $id, name: $name, shortCode: $shortCode, enabled: $enabled, revision: $revision, photoBase64: $photoBase64)';
}


}

/// @nodoc
abstract mixin class $OptionDraftCopyWith<$Res>  {
  factory $OptionDraftCopyWith(OptionDraft value, $Res Function(OptionDraft) _then) = _$OptionDraftCopyWithImpl;
@useResult
$Res call({
 String id, String name, String shortCode, bool enabled, int revision, String? photoBase64
});




}
/// @nodoc
class _$OptionDraftCopyWithImpl<$Res>
    implements $OptionDraftCopyWith<$Res> {
  _$OptionDraftCopyWithImpl(this._self, this._then);

  final OptionDraft _self;
  final $Res Function(OptionDraft) _then;

/// Create a copy of OptionDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? shortCode = null,Object? enabled = null,Object? revision = null,Object? photoBase64 = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,shortCode: null == shortCode ? _self.shortCode : shortCode // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,photoBase64: freezed == photoBase64 ? _self.photoBase64 : photoBase64 // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OptionDraft].
extension OptionDraftPatterns on OptionDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OptionDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OptionDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OptionDraft value)  $default,){
final _that = this;
switch (_that) {
case _OptionDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OptionDraft value)?  $default,){
final _that = this;
switch (_that) {
case _OptionDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String shortCode,  bool enabled,  int revision,  String? photoBase64)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OptionDraft() when $default != null:
return $default(_that.id,_that.name,_that.shortCode,_that.enabled,_that.revision,_that.photoBase64);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String shortCode,  bool enabled,  int revision,  String? photoBase64)  $default,) {final _that = this;
switch (_that) {
case _OptionDraft():
return $default(_that.id,_that.name,_that.shortCode,_that.enabled,_that.revision,_that.photoBase64);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String shortCode,  bool enabled,  int revision,  String? photoBase64)?  $default,) {final _that = this;
switch (_that) {
case _OptionDraft() when $default != null:
return $default(_that.id,_that.name,_that.shortCode,_that.enabled,_that.revision,_that.photoBase64);case _:
  return null;

}
}

}

/// @nodoc


class _OptionDraft extends OptionDraft {
  const _OptionDraft({required this.id, this.name = "", this.shortCode = "", this.enabled = true, this.revision = 0, this.photoBase64}): super._();
  

@override final  String id;
@override@JsonKey() final  String name;
@override@JsonKey() final  String shortCode;
@override@JsonKey() final  bool enabled;
@override@JsonKey() final  int revision;
/// 新选的照片（已压缩的 JPEG base64）；null 表示保留已保存的照片。
@override final  String? photoBase64;

/// Create a copy of OptionDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OptionDraftCopyWith<_OptionDraft> get copyWith => __$OptionDraftCopyWithImpl<_OptionDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OptionDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.shortCode, shortCode) || other.shortCode == shortCode)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.photoBase64, photoBase64) || other.photoBase64 == photoBase64));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,shortCode,enabled,revision,photoBase64);

@override
String toString() {
  return 'OptionDraft(id: $id, name: $name, shortCode: $shortCode, enabled: $enabled, revision: $revision, photoBase64: $photoBase64)';
}


}

/// @nodoc
abstract mixin class _$OptionDraftCopyWith<$Res> implements $OptionDraftCopyWith<$Res> {
  factory _$OptionDraftCopyWith(_OptionDraft value, $Res Function(_OptionDraft) _then) = __$OptionDraftCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String shortCode, bool enabled, int revision, String? photoBase64
});




}
/// @nodoc
class __$OptionDraftCopyWithImpl<$Res>
    implements _$OptionDraftCopyWith<$Res> {
  __$OptionDraftCopyWithImpl(this._self, this._then);

  final _OptionDraft _self;
  final $Res Function(_OptionDraft) _then;

/// Create a copy of OptionDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? shortCode = null,Object? enabled = null,Object? revision = null,Object? photoBase64 = freezed,}) {
  return _then(_OptionDraft(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,shortCode: null == shortCode ? _self.shortCode : shortCode // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,photoBase64: freezed == photoBase64 ? _self.photoBase64 : photoBase64 // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$ManagedProduct {

/// 0 表示新建。
 int get id; int get itemCode; String get itemName;/// 1 游客双人跳伞 / 2 FunJump / 3 School。
 int get itemType;/// 1–5：游客页为日类型，其他页为方案 / 设施期限。
 int get itemVariant;/// 未税价格（日元，最多两位小数）。
 String get priceExclTax;/// 税率百分数（如 `10` 表示 10%，最多两位小数）。
 String get taxPercent; double get priceInclTax; int get revision;
/// Create a copy of ManagedProduct
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManagedProductCopyWith<ManagedProduct> get copyWith => _$ManagedProductCopyWithImpl<ManagedProduct>(this as ManagedProduct, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManagedProduct&&(identical(other.id, id) || other.id == id)&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.itemVariant, itemVariant) || other.itemVariant == itemVariant)&&(identical(other.priceExclTax, priceExclTax) || other.priceExclTax == priceExclTax)&&(identical(other.taxPercent, taxPercent) || other.taxPercent == taxPercent)&&(identical(other.priceInclTax, priceInclTax) || other.priceInclTax == priceInclTax)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,id,itemCode,itemName,itemType,itemVariant,priceExclTax,taxPercent,priceInclTax,revision);

@override
String toString() {
  return 'ManagedProduct(id: $id, itemCode: $itemCode, itemName: $itemName, itemType: $itemType, itemVariant: $itemVariant, priceExclTax: $priceExclTax, taxPercent: $taxPercent, priceInclTax: $priceInclTax, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $ManagedProductCopyWith<$Res>  {
  factory $ManagedProductCopyWith(ManagedProduct value, $Res Function(ManagedProduct) _then) = _$ManagedProductCopyWithImpl;
@useResult
$Res call({
 int id, int itemCode, String itemName, int itemType, int itemVariant, String priceExclTax, String taxPercent, double priceInclTax, int revision
});




}
/// @nodoc
class _$ManagedProductCopyWithImpl<$Res>
    implements $ManagedProductCopyWith<$Res> {
  _$ManagedProductCopyWithImpl(this._self, this._then);

  final ManagedProduct _self;
  final $Res Function(ManagedProduct) _then;

/// Create a copy of ManagedProduct
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemCode = null,Object? itemName = null,Object? itemType = null,Object? itemVariant = null,Object? priceExclTax = null,Object? taxPercent = null,Object? priceInclTax = null,Object? revision = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,itemCode: null == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as int,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,itemType: null == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as int,itemVariant: null == itemVariant ? _self.itemVariant : itemVariant // ignore: cast_nullable_to_non_nullable
as int,priceExclTax: null == priceExclTax ? _self.priceExclTax : priceExclTax // ignore: cast_nullable_to_non_nullable
as String,taxPercent: null == taxPercent ? _self.taxPercent : taxPercent // ignore: cast_nullable_to_non_nullable
as String,priceInclTax: null == priceInclTax ? _self.priceInclTax : priceInclTax // ignore: cast_nullable_to_non_nullable
as double,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ManagedProduct].
extension ManagedProductPatterns on ManagedProduct {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManagedProduct value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManagedProduct() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManagedProduct value)  $default,){
final _that = this;
switch (_that) {
case _ManagedProduct():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManagedProduct value)?  $default,){
final _that = this;
switch (_that) {
case _ManagedProduct() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int itemCode,  String itemName,  int itemType,  int itemVariant,  String priceExclTax,  String taxPercent,  double priceInclTax,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManagedProduct() when $default != null:
return $default(_that.id,_that.itemCode,_that.itemName,_that.itemType,_that.itemVariant,_that.priceExclTax,_that.taxPercent,_that.priceInclTax,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int itemCode,  String itemName,  int itemType,  int itemVariant,  String priceExclTax,  String taxPercent,  double priceInclTax,  int revision)  $default,) {final _that = this;
switch (_that) {
case _ManagedProduct():
return $default(_that.id,_that.itemCode,_that.itemName,_that.itemType,_that.itemVariant,_that.priceExclTax,_that.taxPercent,_that.priceInclTax,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int itemCode,  String itemName,  int itemType,  int itemVariant,  String priceExclTax,  String taxPercent,  double priceInclTax,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _ManagedProduct() when $default != null:
return $default(_that.id,_that.itemCode,_that.itemName,_that.itemType,_that.itemVariant,_that.priceExclTax,_that.taxPercent,_that.priceInclTax,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _ManagedProduct implements ManagedProduct {
  const _ManagedProduct({this.id = 0, this.itemCode = 0, this.itemName = "", this.itemType = 1, this.itemVariant = 1, this.priceExclTax = "0", this.taxPercent = "10", this.priceInclTax = 0, this.revision = 0});
  

/// 0 表示新建。
@override@JsonKey() final  int id;
@override@JsonKey() final  int itemCode;
@override@JsonKey() final  String itemName;
/// 1 游客双人跳伞 / 2 FunJump / 3 School。
@override@JsonKey() final  int itemType;
/// 1–5：游客页为日类型，其他页为方案 / 设施期限。
@override@JsonKey() final  int itemVariant;
/// 未税价格（日元，最多两位小数）。
@override@JsonKey() final  String priceExclTax;
/// 税率百分数（如 `10` 表示 10%，最多两位小数）。
@override@JsonKey() final  String taxPercent;
@override@JsonKey() final  double priceInclTax;
@override@JsonKey() final  int revision;

/// Create a copy of ManagedProduct
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManagedProductCopyWith<_ManagedProduct> get copyWith => __$ManagedProductCopyWithImpl<_ManagedProduct>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManagedProduct&&(identical(other.id, id) || other.id == id)&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.itemVariant, itemVariant) || other.itemVariant == itemVariant)&&(identical(other.priceExclTax, priceExclTax) || other.priceExclTax == priceExclTax)&&(identical(other.taxPercent, taxPercent) || other.taxPercent == taxPercent)&&(identical(other.priceInclTax, priceInclTax) || other.priceInclTax == priceInclTax)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,id,itemCode,itemName,itemType,itemVariant,priceExclTax,taxPercent,priceInclTax,revision);

@override
String toString() {
  return 'ManagedProduct(id: $id, itemCode: $itemCode, itemName: $itemName, itemType: $itemType, itemVariant: $itemVariant, priceExclTax: $priceExclTax, taxPercent: $taxPercent, priceInclTax: $priceInclTax, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$ManagedProductCopyWith<$Res> implements $ManagedProductCopyWith<$Res> {
  factory _$ManagedProductCopyWith(_ManagedProduct value, $Res Function(_ManagedProduct) _then) = __$ManagedProductCopyWithImpl;
@override @useResult
$Res call({
 int id, int itemCode, String itemName, int itemType, int itemVariant, String priceExclTax, String taxPercent, double priceInclTax, int revision
});




}
/// @nodoc
class __$ManagedProductCopyWithImpl<$Res>
    implements _$ManagedProductCopyWith<$Res> {
  __$ManagedProductCopyWithImpl(this._self, this._then);

  final _ManagedProduct _self;
  final $Res Function(_ManagedProduct) _then;

/// Create a copy of ManagedProduct
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemCode = null,Object? itemName = null,Object? itemType = null,Object? itemVariant = null,Object? priceExclTax = null,Object? taxPercent = null,Object? priceInclTax = null,Object? revision = null,}) {
  return _then(_ManagedProduct(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,itemCode: null == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as int,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,itemType: null == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as int,itemVariant: null == itemVariant ? _self.itemVariant : itemVariant // ignore: cast_nullable_to_non_nullable
as int,priceExclTax: null == priceExclTax ? _self.priceExclTax : priceExclTax // ignore: cast_nullable_to_non_nullable
as String,taxPercent: null == taxPercent ? _self.taxPercent : taxPercent // ignore: cast_nullable_to_non_nullable
as String,priceInclTax: null == priceInclTax ? _self.priceInclTax : priceInclTax // ignore: cast_nullable_to_non_nullable
as double,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$DocumentPublication {

 String get version; String get privacy; String get terms; String get pledge; int get revision;
/// Create a copy of DocumentPublication
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocumentPublicationCopyWith<DocumentPublication> get copyWith => _$DocumentPublicationCopyWithImpl<DocumentPublication>(this as DocumentPublication, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentPublication&&(identical(other.version, version) || other.version == version)&&(identical(other.privacy, privacy) || other.privacy == privacy)&&(identical(other.terms, terms) || other.terms == terms)&&(identical(other.pledge, pledge) || other.pledge == pledge)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,version,privacy,terms,pledge,revision);

@override
String toString() {
  return 'DocumentPublication(version: $version, privacy: $privacy, terms: $terms, pledge: $pledge, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $DocumentPublicationCopyWith<$Res>  {
  factory $DocumentPublicationCopyWith(DocumentPublication value, $Res Function(DocumentPublication) _then) = _$DocumentPublicationCopyWithImpl;
@useResult
$Res call({
 String version, String privacy, String terms, String pledge, int revision
});




}
/// @nodoc
class _$DocumentPublicationCopyWithImpl<$Res>
    implements $DocumentPublicationCopyWith<$Res> {
  _$DocumentPublicationCopyWithImpl(this._self, this._then);

  final DocumentPublication _self;
  final $Res Function(DocumentPublication) _then;

/// Create a copy of DocumentPublication
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? privacy = null,Object? terms = null,Object? pledge = null,Object? revision = null,}) {
  return _then(_self.copyWith(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,privacy: null == privacy ? _self.privacy : privacy // ignore: cast_nullable_to_non_nullable
as String,terms: null == terms ? _self.terms : terms // ignore: cast_nullable_to_non_nullable
as String,pledge: null == pledge ? _self.pledge : pledge // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DocumentPublication].
extension DocumentPublicationPatterns on DocumentPublication {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DocumentPublication value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DocumentPublication() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DocumentPublication value)  $default,){
final _that = this;
switch (_that) {
case _DocumentPublication():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DocumentPublication value)?  $default,){
final _that = this;
switch (_that) {
case _DocumentPublication() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String version,  String privacy,  String terms,  String pledge,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DocumentPublication() when $default != null:
return $default(_that.version,_that.privacy,_that.terms,_that.pledge,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String version,  String privacy,  String terms,  String pledge,  int revision)  $default,) {final _that = this;
switch (_that) {
case _DocumentPublication():
return $default(_that.version,_that.privacy,_that.terms,_that.pledge,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String version,  String privacy,  String terms,  String pledge,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _DocumentPublication() when $default != null:
return $default(_that.version,_that.privacy,_that.terms,_that.pledge,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _DocumentPublication extends DocumentPublication {
  const _DocumentPublication({required this.version, this.privacy = "", this.terms = "", this.pledge = "", this.revision = 0}): super._();
  

@override final  String version;
@override@JsonKey() final  String privacy;
@override@JsonKey() final  String terms;
@override@JsonKey() final  String pledge;
@override@JsonKey() final  int revision;

/// Create a copy of DocumentPublication
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DocumentPublicationCopyWith<_DocumentPublication> get copyWith => __$DocumentPublicationCopyWithImpl<_DocumentPublication>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DocumentPublication&&(identical(other.version, version) || other.version == version)&&(identical(other.privacy, privacy) || other.privacy == privacy)&&(identical(other.terms, terms) || other.terms == terms)&&(identical(other.pledge, pledge) || other.pledge == pledge)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,version,privacy,terms,pledge,revision);

@override
String toString() {
  return 'DocumentPublication(version: $version, privacy: $privacy, terms: $terms, pledge: $pledge, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$DocumentPublicationCopyWith<$Res> implements $DocumentPublicationCopyWith<$Res> {
  factory _$DocumentPublicationCopyWith(_DocumentPublication value, $Res Function(_DocumentPublication) _then) = __$DocumentPublicationCopyWithImpl;
@override @useResult
$Res call({
 String version, String privacy, String terms, String pledge, int revision
});




}
/// @nodoc
class __$DocumentPublicationCopyWithImpl<$Res>
    implements _$DocumentPublicationCopyWith<$Res> {
  __$DocumentPublicationCopyWithImpl(this._self, this._then);

  final _DocumentPublication _self;
  final $Res Function(_DocumentPublication) _then;

/// Create a copy of DocumentPublication
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? privacy = null,Object? terms = null,Object? pledge = null,Object? revision = null,}) {
  return _then(_DocumentPublication(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,privacy: null == privacy ? _self.privacy : privacy // ignore: cast_nullable_to_non_nullable
as String,terms: null == terms ? _self.terms : terms // ignore: cast_nullable_to_non_nullable
as String,pledge: null == pledge ? _self.pledge : pledge // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$IdentityDraft {

 String get code; Map<String, String> get labels; int get revision;
/// Create a copy of IdentityDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IdentityDraftCopyWith<IdentityDraft> get copyWith => _$IdentityDraftCopyWithImpl<IdentityDraft>(this as IdentityDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IdentityDraft&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other.labels, labels)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,code,const DeepCollectionEquality().hash(labels),revision);

@override
String toString() {
  return 'IdentityDraft(code: $code, labels: $labels, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $IdentityDraftCopyWith<$Res>  {
  factory $IdentityDraftCopyWith(IdentityDraft value, $Res Function(IdentityDraft) _then) = _$IdentityDraftCopyWithImpl;
@useResult
$Res call({
 String code, Map<String, String> labels, int revision
});




}
/// @nodoc
class _$IdentityDraftCopyWithImpl<$Res>
    implements $IdentityDraftCopyWith<$Res> {
  _$IdentityDraftCopyWithImpl(this._self, this._then);

  final IdentityDraft _self;
  final $Res Function(IdentityDraft) _then;

/// Create a copy of IdentityDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? labels = null,Object? revision = null,}) {
  return _then(_self.copyWith(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,labels: null == labels ? _self.labels : labels // ignore: cast_nullable_to_non_nullable
as Map<String, String>,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [IdentityDraft].
extension IdentityDraftPatterns on IdentityDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IdentityDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IdentityDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IdentityDraft value)  $default,){
final _that = this;
switch (_that) {
case _IdentityDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IdentityDraft value)?  $default,){
final _that = this;
switch (_that) {
case _IdentityDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  Map<String, String> labels,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IdentityDraft() when $default != null:
return $default(_that.code,_that.labels,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  Map<String, String> labels,  int revision)  $default,) {final _that = this;
switch (_that) {
case _IdentityDraft():
return $default(_that.code,_that.labels,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  Map<String, String> labels,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _IdentityDraft() when $default != null:
return $default(_that.code,_that.labels,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _IdentityDraft implements IdentityDraft {
  const _IdentityDraft({required this.code, required final  Map<String, String> labels, this.revision = 0}): _labels = labels;
  

@override final  String code;
 final  Map<String, String> _labels;
@override Map<String, String> get labels {
  if (_labels is EqualUnmodifiableMapView) return _labels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_labels);
}

@override@JsonKey() final  int revision;

/// Create a copy of IdentityDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IdentityDraftCopyWith<_IdentityDraft> get copyWith => __$IdentityDraftCopyWithImpl<_IdentityDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IdentityDraft&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other._labels, _labels)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,code,const DeepCollectionEquality().hash(_labels),revision);

@override
String toString() {
  return 'IdentityDraft(code: $code, labels: $labels, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$IdentityDraftCopyWith<$Res> implements $IdentityDraftCopyWith<$Res> {
  factory _$IdentityDraftCopyWith(_IdentityDraft value, $Res Function(_IdentityDraft) _then) = __$IdentityDraftCopyWithImpl;
@override @useResult
$Res call({
 String code, Map<String, String> labels, int revision
});




}
/// @nodoc
class __$IdentityDraftCopyWithImpl<$Res>
    implements _$IdentityDraftCopyWith<$Res> {
  __$IdentityDraftCopyWithImpl(this._self, this._then);

  final _IdentityDraft _self;
  final $Res Function(_IdentityDraft) _then;

/// Create a copy of IdentityDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? labels = null,Object? revision = null,}) {
  return _then(_IdentityDraft(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,labels: null == labels ? _self._labels : labels // ignore: cast_nullable_to_non_nullable
as Map<String, String>,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
