// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'karma_entry_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$KarmaEntryDto {

 String get id; String get taskTitle;@JsonKey(fromJson: textOrNull) String? get hashtag;@JsonKey(fromJson: textOrNull) String? get source;@JsonKey(fromJson: intOrNull) int? get karma;@JsonKey(fromJson: instantOrNull) DateTime? get createdAt;
/// Create a copy of KarmaEntryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KarmaEntryDtoCopyWith<KarmaEntryDto> get copyWith => _$KarmaEntryDtoCopyWithImpl<KarmaEntryDto>(this as KarmaEntryDto, _$identity);

  /// Serializes this KarmaEntryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as KarmaEntryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KarmaEntryDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.taskTitle, _this.taskTitle) || other.taskTitle == _this.taskTitle)&&(identical(other.hashtag, _this.hashtag) || other.hashtag == _this.hashtag)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as KarmaEntryDto;
  return Object.hash(runtimeType,_this.id,_this.taskTitle,_this.hashtag,_this.source,_this.karma,_this.createdAt);
}

@override
String toString() {
  final _this = this as KarmaEntryDto;
  return 'KarmaEntryDto(id: ${_this.id}, taskTitle: ${_this.taskTitle}, hashtag: ${_this.hashtag}, source: ${_this.source}, karma: ${_this.karma}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $KarmaEntryDtoCopyWith<$Res>  {
  factory $KarmaEntryDtoCopyWith(KarmaEntryDto value, $Res Function(KarmaEntryDto) _then) = _$KarmaEntryDtoCopyWithImpl;
@useResult
$Res call({
 String id, String taskTitle,@JsonKey(fromJson: textOrNull) String? hashtag,@JsonKey(fromJson: textOrNull) String? source,@JsonKey(fromJson: intOrNull) int? karma,@JsonKey(fromJson: instantOrNull) DateTime? createdAt
});




}
/// @nodoc
class _$KarmaEntryDtoCopyWithImpl<$Res>
    implements $KarmaEntryDtoCopyWith<$Res> {
  _$KarmaEntryDtoCopyWithImpl(this._self, this._then);

  final KarmaEntryDto _self;
  final $Res Function(KarmaEntryDto) _then;

/// Create a copy of KarmaEntryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? taskTitle = null,Object? hashtag = freezed,Object? source = freezed,Object? karma = freezed,Object? createdAt = freezed,}) {
  return _then(KarmaEntryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,taskTitle: null == taskTitle ? _self.taskTitle : taskTitle // ignore: cast_nullable_to_non_nullable
as String,hashtag: freezed == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [KarmaEntryDto].
extension KarmaEntryDtoPatterns on KarmaEntryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KarmaEntryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KarmaEntryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KarmaEntryDto value)  $default,){
final _that = this;
switch (_that) {
case _KarmaEntryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KarmaEntryDto value)?  $default,){
final _that = this;
switch (_that) {
case _KarmaEntryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String taskTitle, @JsonKey(fromJson: textOrNull)  String? hashtag, @JsonKey(fromJson: textOrNull)  String? source, @JsonKey(fromJson: intOrNull)  int? karma, @JsonKey(fromJson: instantOrNull)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KarmaEntryDto() when $default != null:
return $default(_that.id,_that.taskTitle,_that.hashtag,_that.source,_that.karma,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String taskTitle, @JsonKey(fromJson: textOrNull)  String? hashtag, @JsonKey(fromJson: textOrNull)  String? source, @JsonKey(fromJson: intOrNull)  int? karma, @JsonKey(fromJson: instantOrNull)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _KarmaEntryDto():
return $default(_that.id,_that.taskTitle,_that.hashtag,_that.source,_that.karma,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String taskTitle, @JsonKey(fromJson: textOrNull)  String? hashtag, @JsonKey(fromJson: textOrNull)  String? source, @JsonKey(fromJson: intOrNull)  int? karma, @JsonKey(fromJson: instantOrNull)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _KarmaEntryDto() when $default != null:
return $default(_that.id,_that.taskTitle,_that.hashtag,_that.source,_that.karma,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KarmaEntryDto extends KarmaEntryDto {
  const _KarmaEntryDto({required this.id, required this.taskTitle, @JsonKey(fromJson: textOrNull) this.hashtag, @JsonKey(fromJson: textOrNull) this.source, @JsonKey(fromJson: intOrNull) this.karma, @JsonKey(fromJson: instantOrNull) this.createdAt}): super._();
  factory _KarmaEntryDto.fromJson(Map<String, dynamic> json) => _$KarmaEntryDtoFromJson(json);

@override final  String id;
@override final  String taskTitle;
@override@JsonKey(fromJson: textOrNull) final  String? hashtag;
@override@JsonKey(fromJson: textOrNull) final  String? source;
@override@JsonKey(fromJson: intOrNull) final  int? karma;
@override@JsonKey(fromJson: instantOrNull) final  DateTime? createdAt;

/// Create a copy of KarmaEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KarmaEntryDtoCopyWith<_KarmaEntryDto> get copyWith => __$KarmaEntryDtoCopyWithImpl<_KarmaEntryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KarmaEntryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KarmaEntryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.taskTitle, taskTitle) || other.taskTitle == taskTitle)&&(identical(other.hashtag, hashtag) || other.hashtag == hashtag)&&(identical(other.source, source) || other.source == source)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,taskTitle,hashtag,source,karma,createdAt);
}

@override
String toString() {
    return 'KarmaEntryDto(id: $id, taskTitle: $taskTitle, hashtag: $hashtag, source: $source, karma: $karma, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$KarmaEntryDtoCopyWith<$Res> implements $KarmaEntryDtoCopyWith<$Res> {
  factory _$KarmaEntryDtoCopyWith(_KarmaEntryDto value, $Res Function(_KarmaEntryDto) _then) = __$KarmaEntryDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String taskTitle,@JsonKey(fromJson: textOrNull) String? hashtag,@JsonKey(fromJson: textOrNull) String? source,@JsonKey(fromJson: intOrNull) int? karma,@JsonKey(fromJson: instantOrNull) DateTime? createdAt
});




}
/// @nodoc
class __$KarmaEntryDtoCopyWithImpl<$Res>
    implements _$KarmaEntryDtoCopyWith<$Res> {
  __$KarmaEntryDtoCopyWithImpl(this._self, this._then);

  final _KarmaEntryDto _self;
  final $Res Function(_KarmaEntryDto) _then;

/// Create a copy of KarmaEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? taskTitle = null,Object? hashtag = freezed,Object? source = freezed,Object? karma = freezed,Object? createdAt = freezed,}) {
  return _then(_KarmaEntryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,taskTitle: null == taskTitle ? _self.taskTitle : taskTitle // ignore: cast_nullable_to_non_nullable
as String,hashtag: freezed == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
