// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'short_link.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShortLink {

 String get id; String get title; String get code; String get longUrl; String? get createdBy; String? get updatedBy; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of ShortLink
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShortLinkCopyWith<ShortLink> get copyWith => _$ShortLinkCopyWithImpl<ShortLink>(this as ShortLink, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ShortLink;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShortLink&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.longUrl, _this.longUrl) || other.longUrl == _this.longUrl)&&(identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy)&&(identical(other.updatedBy, _this.updatedBy) || other.updatedBy == _this.updatedBy)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as ShortLink;
  return Object.hash(runtimeType,_this.id,_this.title,_this.code,_this.longUrl,_this.createdBy,_this.updatedBy,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as ShortLink;
  return 'ShortLink(id: ${_this.id}, title: ${_this.title}, code: ${_this.code}, longUrl: ${_this.longUrl}, createdBy: ${_this.createdBy}, updatedBy: ${_this.updatedBy}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ShortLinkCopyWith<$Res>  {
  factory $ShortLinkCopyWith(ShortLink value, $Res Function(ShortLink) _then) = _$ShortLinkCopyWithImpl;
@useResult
$Res call({
 String id, String title, String code, String longUrl, String? createdBy, String? updatedBy, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$ShortLinkCopyWithImpl<$Res>
    implements $ShortLinkCopyWith<$Res> {
  _$ShortLinkCopyWithImpl(this._self, this._then);

  final ShortLink _self;
  final $Res Function(ShortLink) _then;

/// Create a copy of ShortLink
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? code = null,Object? longUrl = null,Object? createdBy = freezed,Object? updatedBy = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(ShortLink(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,longUrl: null == longUrl ? _self.longUrl : longUrl // ignore: cast_nullable_to_non_nullable
as String,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShortLink].
extension ShortLinkPatterns on ShortLink {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShortLink value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShortLink() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShortLink value)  $default,){
final _that = this;
switch (_that) {
case _ShortLink():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShortLink value)?  $default,){
final _that = this;
switch (_that) {
case _ShortLink() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String code,  String longUrl,  String? createdBy,  String? updatedBy,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShortLink() when $default != null:
return $default(_that.id,_that.title,_that.code,_that.longUrl,_that.createdBy,_that.updatedBy,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String code,  String longUrl,  String? createdBy,  String? updatedBy,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ShortLink():
return $default(_that.id,_that.title,_that.code,_that.longUrl,_that.createdBy,_that.updatedBy,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String code,  String longUrl,  String? createdBy,  String? updatedBy,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ShortLink() when $default != null:
return $default(_that.id,_that.title,_that.code,_that.longUrl,_that.createdBy,_that.updatedBy,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _ShortLink extends ShortLink {
  const _ShortLink({required this.id, required this.title, required this.code, required this.longUrl, this.createdBy, this.updatedBy, this.createdAt, this.updatedAt}): super._();
  

@override final  String id;
@override final  String title;
@override final  String code;
@override final  String longUrl;
@override final  String? createdBy;
@override final  String? updatedBy;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of ShortLink
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShortLinkCopyWith<_ShortLink> get copyWith => __$ShortLinkCopyWithImpl<_ShortLink>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShortLink&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.code, code) || other.code == code)&&(identical(other.longUrl, longUrl) || other.longUrl == longUrl)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,code,longUrl,createdBy,updatedBy,createdAt,updatedAt);
}

@override
String toString() {
    return 'ShortLink(id: $id, title: $title, code: $code, longUrl: $longUrl, createdBy: $createdBy, updatedBy: $updatedBy, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ShortLinkCopyWith<$Res> implements $ShortLinkCopyWith<$Res> {
  factory _$ShortLinkCopyWith(_ShortLink value, $Res Function(_ShortLink) _then) = __$ShortLinkCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String code, String longUrl, String? createdBy, String? updatedBy, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$ShortLinkCopyWithImpl<$Res>
    implements _$ShortLinkCopyWith<$Res> {
  __$ShortLinkCopyWithImpl(this._self, this._then);

  final _ShortLink _self;
  final $Res Function(_ShortLink) _then;

/// Create a copy of ShortLink
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? code = null,Object? longUrl = null,Object? createdBy = freezed,Object? updatedBy = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_ShortLink(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,longUrl: null == longUrl ? _self.longUrl : longUrl // ignore: cast_nullable_to_non_nullable
as String,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
