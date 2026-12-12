// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'short_link_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShortLinkDto {

 String get id; String get title; String get longUrl; String get shortUrl; String? get createdBy; String? get updatedBy; String? get createdAt; String? get updatedAt;
/// Create a copy of ShortLinkDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShortLinkDtoCopyWith<ShortLinkDto> get copyWith => _$ShortLinkDtoCopyWithImpl<ShortLinkDto>(this as ShortLinkDto, _$identity);

  /// Serializes this ShortLinkDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShortLinkDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShortLinkDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.longUrl, _this.longUrl) || other.longUrl == _this.longUrl)&&(identical(other.shortUrl, _this.shortUrl) || other.shortUrl == _this.shortUrl)&&(identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy)&&(identical(other.updatedBy, _this.updatedBy) || other.updatedBy == _this.updatedBy)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShortLinkDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.longUrl,_this.shortUrl,_this.createdBy,_this.updatedBy,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as ShortLinkDto;
  return 'ShortLinkDto(id: ${_this.id}, title: ${_this.title}, longUrl: ${_this.longUrl}, shortUrl: ${_this.shortUrl}, createdBy: ${_this.createdBy}, updatedBy: ${_this.updatedBy}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ShortLinkDtoCopyWith<$Res>  {
  factory $ShortLinkDtoCopyWith(ShortLinkDto value, $Res Function(ShortLinkDto) _then) = _$ShortLinkDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String longUrl, String shortUrl, String? createdBy, String? updatedBy, String? createdAt, String? updatedAt
});




}
/// @nodoc
class _$ShortLinkDtoCopyWithImpl<$Res>
    implements $ShortLinkDtoCopyWith<$Res> {
  _$ShortLinkDtoCopyWithImpl(this._self, this._then);

  final ShortLinkDto _self;
  final $Res Function(ShortLinkDto) _then;

/// Create a copy of ShortLinkDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? longUrl = null,Object? shortUrl = null,Object? createdBy = freezed,Object? updatedBy = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(ShortLinkDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,longUrl: null == longUrl ? _self.longUrl : longUrl // ignore: cast_nullable_to_non_nullable
as String,shortUrl: null == shortUrl ? _self.shortUrl : shortUrl // ignore: cast_nullable_to_non_nullable
as String,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShortLinkDto].
extension ShortLinkDtoPatterns on ShortLinkDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShortLinkDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShortLinkDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShortLinkDto value)  $default,){
final _that = this;
switch (_that) {
case _ShortLinkDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShortLinkDto value)?  $default,){
final _that = this;
switch (_that) {
case _ShortLinkDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String longUrl,  String shortUrl,  String? createdBy,  String? updatedBy,  String? createdAt,  String? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShortLinkDto() when $default != null:
return $default(_that.id,_that.title,_that.longUrl,_that.shortUrl,_that.createdBy,_that.updatedBy,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String longUrl,  String shortUrl,  String? createdBy,  String? updatedBy,  String? createdAt,  String? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ShortLinkDto():
return $default(_that.id,_that.title,_that.longUrl,_that.shortUrl,_that.createdBy,_that.updatedBy,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String longUrl,  String shortUrl,  String? createdBy,  String? updatedBy,  String? createdAt,  String? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ShortLinkDto() when $default != null:
return $default(_that.id,_that.title,_that.longUrl,_that.shortUrl,_that.createdBy,_that.updatedBy,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShortLinkDto extends ShortLinkDto {
  const _ShortLinkDto({required this.id, this.title = '', this.longUrl = '', this.shortUrl = '', this.createdBy, this.updatedBy, this.createdAt, this.updatedAt}): super._();
  factory _ShortLinkDto.fromJson(Map<String, dynamic> json) => _$ShortLinkDtoFromJson(json);

@override final  String id;
@override@JsonKey() final  String title;
@override@JsonKey() final  String longUrl;
@override@JsonKey() final  String shortUrl;
@override final  String? createdBy;
@override final  String? updatedBy;
@override final  String? createdAt;
@override final  String? updatedAt;

/// Create a copy of ShortLinkDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShortLinkDtoCopyWith<_ShortLinkDto> get copyWith => __$ShortLinkDtoCopyWithImpl<_ShortLinkDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShortLinkDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShortLinkDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.longUrl, longUrl) || other.longUrl == longUrl)&&(identical(other.shortUrl, shortUrl) || other.shortUrl == shortUrl)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,longUrl,shortUrl,createdBy,updatedBy,createdAt,updatedAt);
}

@override
String toString() {
    return 'ShortLinkDto(id: $id, title: $title, longUrl: $longUrl, shortUrl: $shortUrl, createdBy: $createdBy, updatedBy: $updatedBy, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ShortLinkDtoCopyWith<$Res> implements $ShortLinkDtoCopyWith<$Res> {
  factory _$ShortLinkDtoCopyWith(_ShortLinkDto value, $Res Function(_ShortLinkDto) _then) = __$ShortLinkDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String longUrl, String shortUrl, String? createdBy, String? updatedBy, String? createdAt, String? updatedAt
});




}
/// @nodoc
class __$ShortLinkDtoCopyWithImpl<$Res>
    implements _$ShortLinkDtoCopyWith<$Res> {
  __$ShortLinkDtoCopyWithImpl(this._self, this._then);

  final _ShortLinkDto _self;
  final $Res Function(_ShortLinkDto) _then;

/// Create a copy of ShortLinkDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? longUrl = null,Object? shortUrl = null,Object? createdBy = freezed,Object? updatedBy = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_ShortLinkDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,longUrl: null == longUrl ? _self.longUrl : longUrl // ignore: cast_nullable_to_non_nullable
as String,shortUrl: null == shortUrl ? _self.shortUrl : shortUrl // ignore: cast_nullable_to_non_nullable
as String,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
