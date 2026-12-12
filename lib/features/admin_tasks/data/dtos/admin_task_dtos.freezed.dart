// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_task_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdminTaskRowDto {

 String get id; String? get title; String? get hashtag; bool? get active;@JsonKey(fromJson: _int) int? get karma; bool? get variableKarma;@JsonKey(fromJson: _text) String? get ig;@JsonKey(fromJson: _text) String? get type;@JsonKey(fromJson: _text) String? get level;
/// Create a copy of AdminTaskRowDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminTaskRowDtoCopyWith<AdminTaskRowDto> get copyWith => _$AdminTaskRowDtoCopyWithImpl<AdminTaskRowDto>(this as AdminTaskRowDto, _$identity);

  /// Serializes this AdminTaskRowDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdminTaskRowDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminTaskRowDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.hashtag, _this.hashtag) || other.hashtag == _this.hashtag)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.variableKarma, _this.variableKarma) || other.variableKarma == _this.variableKarma)&&(identical(other.ig, _this.ig) || other.ig == _this.ig)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.level, _this.level) || other.level == _this.level));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdminTaskRowDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.hashtag,_this.active,_this.karma,_this.variableKarma,_this.ig,_this.type,_this.level);
}

@override
String toString() {
  final _this = this as AdminTaskRowDto;
  return 'AdminTaskRowDto(id: ${_this.id}, title: ${_this.title}, hashtag: ${_this.hashtag}, active: ${_this.active}, karma: ${_this.karma}, variableKarma: ${_this.variableKarma}, ig: ${_this.ig}, type: ${_this.type}, level: ${_this.level})';
}


}

/// @nodoc
abstract mixin class $AdminTaskRowDtoCopyWith<$Res>  {
  factory $AdminTaskRowDtoCopyWith(AdminTaskRowDto value, $Res Function(AdminTaskRowDto) _then) = _$AdminTaskRowDtoCopyWithImpl;
@useResult
$Res call({
 String id, String? title, String? hashtag, bool? active,@JsonKey(fromJson: _int) int? karma, bool? variableKarma,@JsonKey(fromJson: _text) String? ig,@JsonKey(fromJson: _text) String? type,@JsonKey(fromJson: _text) String? level
});




}
/// @nodoc
class _$AdminTaskRowDtoCopyWithImpl<$Res>
    implements $AdminTaskRowDtoCopyWith<$Res> {
  _$AdminTaskRowDtoCopyWithImpl(this._self, this._then);

  final AdminTaskRowDto _self;
  final $Res Function(AdminTaskRowDto) _then;

/// Create a copy of AdminTaskRowDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = freezed,Object? hashtag = freezed,Object? active = freezed,Object? karma = freezed,Object? variableKarma = freezed,Object? ig = freezed,Object? type = freezed,Object? level = freezed,}) {
  return _then(AdminTaskRowDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,hashtag: freezed == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,variableKarma: freezed == variableKarma ? _self.variableKarma : variableKarma // ignore: cast_nullable_to_non_nullable
as bool?,ig: freezed == ig ? _self.ig : ig // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminTaskRowDto].
extension AdminTaskRowDtoPatterns on AdminTaskRowDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminTaskRowDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminTaskRowDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminTaskRowDto value)  $default,){
final _that = this;
switch (_that) {
case _AdminTaskRowDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminTaskRowDto value)?  $default,){
final _that = this;
switch (_that) {
case _AdminTaskRowDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? title,  String? hashtag,  bool? active, @JsonKey(fromJson: _int)  int? karma,  bool? variableKarma, @JsonKey(fromJson: _text)  String? ig, @JsonKey(fromJson: _text)  String? type, @JsonKey(fromJson: _text)  String? level)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminTaskRowDto() when $default != null:
return $default(_that.id,_that.title,_that.hashtag,_that.active,_that.karma,_that.variableKarma,_that.ig,_that.type,_that.level);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? title,  String? hashtag,  bool? active, @JsonKey(fromJson: _int)  int? karma,  bool? variableKarma, @JsonKey(fromJson: _text)  String? ig, @JsonKey(fromJson: _text)  String? type, @JsonKey(fromJson: _text)  String? level)  $default,) {final _that = this;
switch (_that) {
case _AdminTaskRowDto():
return $default(_that.id,_that.title,_that.hashtag,_that.active,_that.karma,_that.variableKarma,_that.ig,_that.type,_that.level);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? title,  String? hashtag,  bool? active, @JsonKey(fromJson: _int)  int? karma,  bool? variableKarma, @JsonKey(fromJson: _text)  String? ig, @JsonKey(fromJson: _text)  String? type, @JsonKey(fromJson: _text)  String? level)?  $default,) {final _that = this;
switch (_that) {
case _AdminTaskRowDto() when $default != null:
return $default(_that.id,_that.title,_that.hashtag,_that.active,_that.karma,_that.variableKarma,_that.ig,_that.type,_that.level);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminTaskRowDto extends AdminTaskRowDto {
  const _AdminTaskRowDto({required this.id, this.title, this.hashtag, this.active, @JsonKey(fromJson: _int) this.karma, this.variableKarma, @JsonKey(fromJson: _text) this.ig, @JsonKey(fromJson: _text) this.type, @JsonKey(fromJson: _text) this.level}): super._();
  factory _AdminTaskRowDto.fromJson(Map<String, dynamic> json) => _$AdminTaskRowDtoFromJson(json);

@override final  String id;
@override final  String? title;
@override final  String? hashtag;
@override final  bool? active;
@override@JsonKey(fromJson: _int) final  int? karma;
@override final  bool? variableKarma;
@override@JsonKey(fromJson: _text) final  String? ig;
@override@JsonKey(fromJson: _text) final  String? type;
@override@JsonKey(fromJson: _text) final  String? level;

/// Create a copy of AdminTaskRowDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminTaskRowDtoCopyWith<_AdminTaskRowDto> get copyWith => __$AdminTaskRowDtoCopyWithImpl<_AdminTaskRowDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminTaskRowDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminTaskRowDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.hashtag, hashtag) || other.hashtag == hashtag)&&(identical(other.active, active) || other.active == active)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.variableKarma, variableKarma) || other.variableKarma == variableKarma)&&(identical(other.ig, ig) || other.ig == ig)&&(identical(other.type, type) || other.type == type)&&(identical(other.level, level) || other.level == level));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,hashtag,active,karma,variableKarma,ig,type,level);
}

@override
String toString() {
    return 'AdminTaskRowDto(id: $id, title: $title, hashtag: $hashtag, active: $active, karma: $karma, variableKarma: $variableKarma, ig: $ig, type: $type, level: $level)';
}


}

/// @nodoc
abstract mixin class _$AdminTaskRowDtoCopyWith<$Res> implements $AdminTaskRowDtoCopyWith<$Res> {
  factory _$AdminTaskRowDtoCopyWith(_AdminTaskRowDto value, $Res Function(_AdminTaskRowDto) _then) = __$AdminTaskRowDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String? title, String? hashtag, bool? active,@JsonKey(fromJson: _int) int? karma, bool? variableKarma,@JsonKey(fromJson: _text) String? ig,@JsonKey(fromJson: _text) String? type,@JsonKey(fromJson: _text) String? level
});




}
/// @nodoc
class __$AdminTaskRowDtoCopyWithImpl<$Res>
    implements _$AdminTaskRowDtoCopyWith<$Res> {
  __$AdminTaskRowDtoCopyWithImpl(this._self, this._then);

  final _AdminTaskRowDto _self;
  final $Res Function(_AdminTaskRowDto) _then;

/// Create a copy of AdminTaskRowDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = freezed,Object? hashtag = freezed,Object? active = freezed,Object? karma = freezed,Object? variableKarma = freezed,Object? ig = freezed,Object? type = freezed,Object? level = freezed,}) {
  return _then(_AdminTaskRowDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,hashtag: freezed == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,variableKarma: freezed == variableKarma ? _self.variableKarma : variableKarma // ignore: cast_nullable_to_non_nullable
as bool?,ig: freezed == ig ? _self.ig : ig // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AdminTaskDto {

 String? get title; String? get hashtag; String? get description;@JsonKey(fromJson: _int) int? get karma; bool? get active; bool? get variableKarma;@JsonKey(fromJson: _int) int? get usageCount;@JsonKey(fromJson: _text) String? get ig;@JsonKey(fromJson: _text) String? get type;@JsonKey(fromJson: _text) String? get level;
/// Create a copy of AdminTaskDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminTaskDtoCopyWith<AdminTaskDto> get copyWith => _$AdminTaskDtoCopyWithImpl<AdminTaskDto>(this as AdminTaskDto, _$identity);

  /// Serializes this AdminTaskDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdminTaskDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminTaskDto&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.hashtag, _this.hashtag) || other.hashtag == _this.hashtag)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.variableKarma, _this.variableKarma) || other.variableKarma == _this.variableKarma)&&(identical(other.usageCount, _this.usageCount) || other.usageCount == _this.usageCount)&&(identical(other.ig, _this.ig) || other.ig == _this.ig)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.level, _this.level) || other.level == _this.level));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdminTaskDto;
  return Object.hash(runtimeType,_this.title,_this.hashtag,_this.description,_this.karma,_this.active,_this.variableKarma,_this.usageCount,_this.ig,_this.type,_this.level);
}

@override
String toString() {
  final _this = this as AdminTaskDto;
  return 'AdminTaskDto(title: ${_this.title}, hashtag: ${_this.hashtag}, description: ${_this.description}, karma: ${_this.karma}, active: ${_this.active}, variableKarma: ${_this.variableKarma}, usageCount: ${_this.usageCount}, ig: ${_this.ig}, type: ${_this.type}, level: ${_this.level})';
}


}

/// @nodoc
abstract mixin class $AdminTaskDtoCopyWith<$Res>  {
  factory $AdminTaskDtoCopyWith(AdminTaskDto value, $Res Function(AdminTaskDto) _then) = _$AdminTaskDtoCopyWithImpl;
@useResult
$Res call({
 String? title, String? hashtag, String? description,@JsonKey(fromJson: _int) int? karma, bool? active, bool? variableKarma,@JsonKey(fromJson: _int) int? usageCount,@JsonKey(fromJson: _text) String? ig,@JsonKey(fromJson: _text) String? type,@JsonKey(fromJson: _text) String? level
});




}
/// @nodoc
class _$AdminTaskDtoCopyWithImpl<$Res>
    implements $AdminTaskDtoCopyWith<$Res> {
  _$AdminTaskDtoCopyWithImpl(this._self, this._then);

  final AdminTaskDto _self;
  final $Res Function(AdminTaskDto) _then;

/// Create a copy of AdminTaskDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? hashtag = freezed,Object? description = freezed,Object? karma = freezed,Object? active = freezed,Object? variableKarma = freezed,Object? usageCount = freezed,Object? ig = freezed,Object? type = freezed,Object? level = freezed,}) {
  return _then(AdminTaskDto(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,hashtag: freezed == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,variableKarma: freezed == variableKarma ? _self.variableKarma : variableKarma // ignore: cast_nullable_to_non_nullable
as bool?,usageCount: freezed == usageCount ? _self.usageCount : usageCount // ignore: cast_nullable_to_non_nullable
as int?,ig: freezed == ig ? _self.ig : ig // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminTaskDto].
extension AdminTaskDtoPatterns on AdminTaskDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminTaskDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminTaskDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminTaskDto value)  $default,){
final _that = this;
switch (_that) {
case _AdminTaskDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminTaskDto value)?  $default,){
final _that = this;
switch (_that) {
case _AdminTaskDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  String? hashtag,  String? description, @JsonKey(fromJson: _int)  int? karma,  bool? active,  bool? variableKarma, @JsonKey(fromJson: _int)  int? usageCount, @JsonKey(fromJson: _text)  String? ig, @JsonKey(fromJson: _text)  String? type, @JsonKey(fromJson: _text)  String? level)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminTaskDto() when $default != null:
return $default(_that.title,_that.hashtag,_that.description,_that.karma,_that.active,_that.variableKarma,_that.usageCount,_that.ig,_that.type,_that.level);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  String? hashtag,  String? description, @JsonKey(fromJson: _int)  int? karma,  bool? active,  bool? variableKarma, @JsonKey(fromJson: _int)  int? usageCount, @JsonKey(fromJson: _text)  String? ig, @JsonKey(fromJson: _text)  String? type, @JsonKey(fromJson: _text)  String? level)  $default,) {final _that = this;
switch (_that) {
case _AdminTaskDto():
return $default(_that.title,_that.hashtag,_that.description,_that.karma,_that.active,_that.variableKarma,_that.usageCount,_that.ig,_that.type,_that.level);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  String? hashtag,  String? description, @JsonKey(fromJson: _int)  int? karma,  bool? active,  bool? variableKarma, @JsonKey(fromJson: _int)  int? usageCount, @JsonKey(fromJson: _text)  String? ig, @JsonKey(fromJson: _text)  String? type, @JsonKey(fromJson: _text)  String? level)?  $default,) {final _that = this;
switch (_that) {
case _AdminTaskDto() when $default != null:
return $default(_that.title,_that.hashtag,_that.description,_that.karma,_that.active,_that.variableKarma,_that.usageCount,_that.ig,_that.type,_that.level);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminTaskDto extends AdminTaskDto {
  const _AdminTaskDto({this.title, this.hashtag, this.description, @JsonKey(fromJson: _int) this.karma, this.active, this.variableKarma, @JsonKey(fromJson: _int) this.usageCount, @JsonKey(fromJson: _text) this.ig, @JsonKey(fromJson: _text) this.type, @JsonKey(fromJson: _text) this.level}): super._();
  factory _AdminTaskDto.fromJson(Map<String, dynamic> json) => _$AdminTaskDtoFromJson(json);

@override final  String? title;
@override final  String? hashtag;
@override final  String? description;
@override@JsonKey(fromJson: _int) final  int? karma;
@override final  bool? active;
@override final  bool? variableKarma;
@override@JsonKey(fromJson: _int) final  int? usageCount;
@override@JsonKey(fromJson: _text) final  String? ig;
@override@JsonKey(fromJson: _text) final  String? type;
@override@JsonKey(fromJson: _text) final  String? level;

/// Create a copy of AdminTaskDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminTaskDtoCopyWith<_AdminTaskDto> get copyWith => __$AdminTaskDtoCopyWithImpl<_AdminTaskDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminTaskDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminTaskDto&&(identical(other.title, title) || other.title == title)&&(identical(other.hashtag, hashtag) || other.hashtag == hashtag)&&(identical(other.description, description) || other.description == description)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.active, active) || other.active == active)&&(identical(other.variableKarma, variableKarma) || other.variableKarma == variableKarma)&&(identical(other.usageCount, usageCount) || other.usageCount == usageCount)&&(identical(other.ig, ig) || other.ig == ig)&&(identical(other.type, type) || other.type == type)&&(identical(other.level, level) || other.level == level));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,hashtag,description,karma,active,variableKarma,usageCount,ig,type,level);
}

@override
String toString() {
    return 'AdminTaskDto(title: $title, hashtag: $hashtag, description: $description, karma: $karma, active: $active, variableKarma: $variableKarma, usageCount: $usageCount, ig: $ig, type: $type, level: $level)';
}


}

/// @nodoc
abstract mixin class _$AdminTaskDtoCopyWith<$Res> implements $AdminTaskDtoCopyWith<$Res> {
  factory _$AdminTaskDtoCopyWith(_AdminTaskDto value, $Res Function(_AdminTaskDto) _then) = __$AdminTaskDtoCopyWithImpl;
@override @useResult
$Res call({
 String? title, String? hashtag, String? description,@JsonKey(fromJson: _int) int? karma, bool? active, bool? variableKarma,@JsonKey(fromJson: _int) int? usageCount,@JsonKey(fromJson: _text) String? ig,@JsonKey(fromJson: _text) String? type,@JsonKey(fromJson: _text) String? level
});




}
/// @nodoc
class __$AdminTaskDtoCopyWithImpl<$Res>
    implements _$AdminTaskDtoCopyWith<$Res> {
  __$AdminTaskDtoCopyWithImpl(this._self, this._then);

  final _AdminTaskDto _self;
  final $Res Function(_AdminTaskDto) _then;

/// Create a copy of AdminTaskDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? hashtag = freezed,Object? description = freezed,Object? karma = freezed,Object? active = freezed,Object? variableKarma = freezed,Object? usageCount = freezed,Object? ig = freezed,Object? type = freezed,Object? level = freezed,}) {
  return _then(_AdminTaskDto(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,hashtag: freezed == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,variableKarma: freezed == variableKarma ? _self.variableKarma : variableKarma // ignore: cast_nullable_to_non_nullable
as bool?,usageCount: freezed == usageCount ? _self.usageCount : usageCount // ignore: cast_nullable_to_non_nullable
as int?,ig: freezed == ig ? _self.ig : ig // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
