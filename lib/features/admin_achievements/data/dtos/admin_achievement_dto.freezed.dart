// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_achievement_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdminAchievementDto {

 String get id; String get name; String? get description; String? get type;/// A JSON column: a list of strings in practice.
@JsonKey(fromJson: _tagsFromJson) List<String> get tags; bool get hasVc;
/// Create a copy of AdminAchievementDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminAchievementDtoCopyWith<AdminAchievementDto> get copyWith => _$AdminAchievementDtoCopyWithImpl<AdminAchievementDto>(this as AdminAchievementDto, _$identity);

  /// Serializes this AdminAchievementDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdminAchievementDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminAchievementDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.type, _this.type) || other.type == _this.type)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.hasVc, _this.hasVc) || other.hasVc == _this.hasVc));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdminAchievementDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.type,const DeepCollectionEquality().hash(_this.tags),_this.hasVc);
}

@override
String toString() {
  final _this = this as AdminAchievementDto;
  return 'AdminAchievementDto(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, type: ${_this.type}, tags: ${_this.tags}, hasVc: ${_this.hasVc})';
}


}

/// @nodoc
abstract mixin class $AdminAchievementDtoCopyWith<$Res>  {
  factory $AdminAchievementDtoCopyWith(AdminAchievementDto value, $Res Function(AdminAchievementDto) _then) = _$AdminAchievementDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, String? type,@JsonKey(fromJson: _tagsFromJson) List<String> tags, bool hasVc
});




}
/// @nodoc
class _$AdminAchievementDtoCopyWithImpl<$Res>
    implements $AdminAchievementDtoCopyWith<$Res> {
  _$AdminAchievementDtoCopyWithImpl(this._self, this._then);

  final AdminAchievementDto _self;
  final $Res Function(AdminAchievementDto) _then;

/// Create a copy of AdminAchievementDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? type = freezed,Object? tags = null,Object? hasVc = null,}) {
  return _then(AdminAchievementDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,hasVc: null == hasVc ? _self.hasVc : hasVc // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminAchievementDto].
extension AdminAchievementDtoPatterns on AdminAchievementDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminAchievementDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminAchievementDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminAchievementDto value)  $default,){
final _that = this;
switch (_that) {
case _AdminAchievementDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminAchievementDto value)?  $default,){
final _that = this;
switch (_that) {
case _AdminAchievementDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String? type, @JsonKey(fromJson: _tagsFromJson)  List<String> tags,  bool hasVc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminAchievementDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.type,_that.tags,_that.hasVc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String? type, @JsonKey(fromJson: _tagsFromJson)  List<String> tags,  bool hasVc)  $default,) {final _that = this;
switch (_that) {
case _AdminAchievementDto():
return $default(_that.id,_that.name,_that.description,_that.type,_that.tags,_that.hasVc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  String? type, @JsonKey(fromJson: _tagsFromJson)  List<String> tags,  bool hasVc)?  $default,) {final _that = this;
switch (_that) {
case _AdminAchievementDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.type,_that.tags,_that.hasVc);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminAchievementDto extends AdminAchievementDto {
  const _AdminAchievementDto({required this.id, this.name = '', this.description, this.type, @JsonKey(fromJson: _tagsFromJson)  List<String> tags = const <String>[], this.hasVc = false}): _tags = tags,super._();
  factory _AdminAchievementDto.fromJson(Map<String, dynamic> json) => _$AdminAchievementDtoFromJson(json);

@override final  String id;
@override@JsonKey() final  String name;
@override final  String? description;
@override final  String? type;
/// A JSON column: a list of strings in practice.
 final  List<String> _tags;
/// A JSON column: a list of strings in practice.
@override@JsonKey(fromJson: _tagsFromJson) List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey() final  bool hasVc;

/// Create a copy of AdminAchievementDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminAchievementDtoCopyWith<_AdminAchievementDto> get copyWith => __$AdminAchievementDtoCopyWithImpl<_AdminAchievementDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminAchievementDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminAchievementDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.hasVc, hasVc) || other.hasVc == hasVc));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,type,const DeepCollectionEquality().hash(_tags),hasVc);
}

@override
String toString() {
    return 'AdminAchievementDto(id: $id, name: $name, description: $description, type: $type, tags: $tags, hasVc: $hasVc)';
}


}

/// @nodoc
abstract mixin class _$AdminAchievementDtoCopyWith<$Res> implements $AdminAchievementDtoCopyWith<$Res> {
  factory _$AdminAchievementDtoCopyWith(_AdminAchievementDto value, $Res Function(_AdminAchievementDto) _then) = __$AdminAchievementDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, String? type,@JsonKey(fromJson: _tagsFromJson) List<String> tags, bool hasVc
});




}
/// @nodoc
class __$AdminAchievementDtoCopyWithImpl<$Res>
    implements _$AdminAchievementDtoCopyWith<$Res> {
  __$AdminAchievementDtoCopyWithImpl(this._self, this._then);

  final _AdminAchievementDto _self;
  final $Res Function(_AdminAchievementDto) _then;

/// Create a copy of AdminAchievementDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? type = freezed,Object? tags = null,Object? hasVc = null,}) {
  return _then(_AdminAchievementDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,hasVc: null == hasVc ? _self.hasVc : hasVc // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
