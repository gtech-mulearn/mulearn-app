// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'karma_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$KarmaEntry {

 String get id;/// The task's title, or what was done, in the backend's words.
 String get title; int get karma;/// Null for one the app doesn't know.
 KarmaSource? get source;/// The task's. It also tells a task that went to someone else, whose
/// title the intern doesn't get any more.
 String? get hashtag; DateTime? get at;
/// Create a copy of KarmaEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KarmaEntryCopyWith<KarmaEntry> get copyWith => _$KarmaEntryCopyWithImpl<KarmaEntry>(this as KarmaEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as KarmaEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KarmaEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.hashtag, _this.hashtag) || other.hashtag == _this.hashtag)&&(identical(other.at, _this.at) || other.at == _this.at));
}


@override
int get hashCode {
  final _this = this as KarmaEntry;
  return Object.hash(runtimeType,_this.id,_this.title,_this.karma,_this.source,_this.hashtag,_this.at);
}

@override
String toString() {
  final _this = this as KarmaEntry;
  return 'KarmaEntry(id: ${_this.id}, title: ${_this.title}, karma: ${_this.karma}, source: ${_this.source}, hashtag: ${_this.hashtag}, at: ${_this.at})';
}


}

/// @nodoc
abstract mixin class $KarmaEntryCopyWith<$Res>  {
  factory $KarmaEntryCopyWith(KarmaEntry value, $Res Function(KarmaEntry) _then) = _$KarmaEntryCopyWithImpl;
@useResult
$Res call({
 String id, String title, int karma, KarmaSource? source, String? hashtag, DateTime? at
});




}
/// @nodoc
class _$KarmaEntryCopyWithImpl<$Res>
    implements $KarmaEntryCopyWith<$Res> {
  _$KarmaEntryCopyWithImpl(this._self, this._then);

  final KarmaEntry _self;
  final $Res Function(KarmaEntry) _then;

/// Create a copy of KarmaEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? karma = null,Object? source = freezed,Object? hashtag = freezed,Object? at = freezed,}) {
  return _then(KarmaEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as KarmaSource?,hashtag: freezed == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String?,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [KarmaEntry].
extension KarmaEntryPatterns on KarmaEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KarmaEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KarmaEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KarmaEntry value)  $default,){
final _that = this;
switch (_that) {
case _KarmaEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KarmaEntry value)?  $default,){
final _that = this;
switch (_that) {
case _KarmaEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  int karma,  KarmaSource? source,  String? hashtag,  DateTime? at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KarmaEntry() when $default != null:
return $default(_that.id,_that.title,_that.karma,_that.source,_that.hashtag,_that.at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  int karma,  KarmaSource? source,  String? hashtag,  DateTime? at)  $default,) {final _that = this;
switch (_that) {
case _KarmaEntry():
return $default(_that.id,_that.title,_that.karma,_that.source,_that.hashtag,_that.at);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  int karma,  KarmaSource? source,  String? hashtag,  DateTime? at)?  $default,) {final _that = this;
switch (_that) {
case _KarmaEntry() when $default != null:
return $default(_that.id,_that.title,_that.karma,_that.source,_that.hashtag,_that.at);case _:
  return null;

}
}

}

/// @nodoc


class _KarmaEntry implements KarmaEntry {
  const _KarmaEntry({required this.id, required this.title, required this.karma, this.source, this.hashtag, this.at});
  

@override final  String id;
/// The task's title, or what was done, in the backend's words.
@override final  String title;
@override final  int karma;
/// Null for one the app doesn't know.
@override final  KarmaSource? source;
/// The task's. It also tells a task that went to someone else, whose
/// title the intern doesn't get any more.
@override final  String? hashtag;
@override final  DateTime? at;

/// Create a copy of KarmaEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KarmaEntryCopyWith<_KarmaEntry> get copyWith => __$KarmaEntryCopyWithImpl<_KarmaEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KarmaEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.source, source) || other.source == source)&&(identical(other.hashtag, hashtag) || other.hashtag == hashtag)&&(identical(other.at, at) || other.at == at));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,karma,source,hashtag,at);
}

@override
String toString() {
    return 'KarmaEntry(id: $id, title: $title, karma: $karma, source: $source, hashtag: $hashtag, at: $at)';
}


}

/// @nodoc
abstract mixin class _$KarmaEntryCopyWith<$Res> implements $KarmaEntryCopyWith<$Res> {
  factory _$KarmaEntryCopyWith(_KarmaEntry value, $Res Function(_KarmaEntry) _then) = __$KarmaEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, int karma, KarmaSource? source, String? hashtag, DateTime? at
});




}
/// @nodoc
class __$KarmaEntryCopyWithImpl<$Res>
    implements _$KarmaEntryCopyWith<$Res> {
  __$KarmaEntryCopyWithImpl(this._self, this._then);

  final _KarmaEntry _self;
  final $Res Function(_KarmaEntry) _then;

/// Create a copy of KarmaEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? karma = null,Object? source = freezed,Object? hashtag = freezed,Object? at = freezed,}) {
  return _then(_KarmaEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as KarmaSource?,hashtag: freezed == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String?,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
