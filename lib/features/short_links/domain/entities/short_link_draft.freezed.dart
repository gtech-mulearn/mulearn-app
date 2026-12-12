// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'short_link_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShortLinkDraft {

 String get title; String get code; String get longUrl;
/// Create a copy of ShortLinkDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShortLinkDraftCopyWith<ShortLinkDraft> get copyWith => _$ShortLinkDraftCopyWithImpl<ShortLinkDraft>(this as ShortLinkDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ShortLinkDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShortLinkDraft&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.longUrl, _this.longUrl) || other.longUrl == _this.longUrl));
}


@override
int get hashCode {
  final _this = this as ShortLinkDraft;
  return Object.hash(runtimeType,_this.title,_this.code,_this.longUrl);
}

@override
String toString() {
  final _this = this as ShortLinkDraft;
  return 'ShortLinkDraft(title: ${_this.title}, code: ${_this.code}, longUrl: ${_this.longUrl})';
}


}

/// @nodoc
abstract mixin class $ShortLinkDraftCopyWith<$Res>  {
  factory $ShortLinkDraftCopyWith(ShortLinkDraft value, $Res Function(ShortLinkDraft) _then) = _$ShortLinkDraftCopyWithImpl;
@useResult
$Res call({
 String title, String code, String longUrl
});




}
/// @nodoc
class _$ShortLinkDraftCopyWithImpl<$Res>
    implements $ShortLinkDraftCopyWith<$Res> {
  _$ShortLinkDraftCopyWithImpl(this._self, this._then);

  final ShortLinkDraft _self;
  final $Res Function(ShortLinkDraft) _then;

/// Create a copy of ShortLinkDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? code = null,Object? longUrl = null,}) {
  return _then(ShortLinkDraft(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,longUrl: null == longUrl ? _self.longUrl : longUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ShortLinkDraft].
extension ShortLinkDraftPatterns on ShortLinkDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShortLinkDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShortLinkDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShortLinkDraft value)  $default,){
final _that = this;
switch (_that) {
case _ShortLinkDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShortLinkDraft value)?  $default,){
final _that = this;
switch (_that) {
case _ShortLinkDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String code,  String longUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShortLinkDraft() when $default != null:
return $default(_that.title,_that.code,_that.longUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String code,  String longUrl)  $default,) {final _that = this;
switch (_that) {
case _ShortLinkDraft():
return $default(_that.title,_that.code,_that.longUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String code,  String longUrl)?  $default,) {final _that = this;
switch (_that) {
case _ShortLinkDraft() when $default != null:
return $default(_that.title,_that.code,_that.longUrl);case _:
  return null;

}
}

}

/// @nodoc


class _ShortLinkDraft extends ShortLinkDraft {
  const _ShortLinkDraft({required this.title, required this.code, required this.longUrl}): super._();
  

@override final  String title;
@override final  String code;
@override final  String longUrl;

/// Create a copy of ShortLinkDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShortLinkDraftCopyWith<_ShortLinkDraft> get copyWith => __$ShortLinkDraftCopyWithImpl<_ShortLinkDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShortLinkDraft&&(identical(other.title, title) || other.title == title)&&(identical(other.code, code) || other.code == code)&&(identical(other.longUrl, longUrl) || other.longUrl == longUrl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,code,longUrl);
}

@override
String toString() {
    return 'ShortLinkDraft(title: $title, code: $code, longUrl: $longUrl)';
}


}

/// @nodoc
abstract mixin class _$ShortLinkDraftCopyWith<$Res> implements $ShortLinkDraftCopyWith<$Res> {
  factory _$ShortLinkDraftCopyWith(_ShortLinkDraft value, $Res Function(_ShortLinkDraft) _then) = __$ShortLinkDraftCopyWithImpl;
@override @useResult
$Res call({
 String title, String code, String longUrl
});




}
/// @nodoc
class __$ShortLinkDraftCopyWithImpl<$Res>
    implements _$ShortLinkDraftCopyWith<$Res> {
  __$ShortLinkDraftCopyWithImpl(this._self, this._then);

  final _ShortLinkDraft _self;
  final $Res Function(_ShortLinkDraft) _then;

/// Create a copy of ShortLinkDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? code = null,Object? longUrl = null,}) {
  return _then(_ShortLinkDraft(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,longUrl: null == longUrl ? _self.longUrl : longUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
