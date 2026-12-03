// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'achievement_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AchievementDto {

 String get id; String get achievementName; String? get description; String? get icon; String? get iconUrl; String? get levelId; List<String> get tags; String? get templateId;
/// Create a copy of AchievementDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AchievementDtoCopyWith<AchievementDto> get copyWith => _$AchievementDtoCopyWithImpl<AchievementDto>(this as AchievementDto, _$identity);

  /// Serializes this AchievementDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AchievementDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AchievementDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.achievementName, _this.achievementName) || other.achievementName == _this.achievementName)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.iconUrl, _this.iconUrl) || other.iconUrl == _this.iconUrl)&&(identical(other.levelId, _this.levelId) || other.levelId == _this.levelId)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AchievementDto;
  return Object.hash(runtimeType,_this.id,_this.achievementName,_this.description,_this.icon,_this.iconUrl,_this.levelId,const DeepCollectionEquality().hash(_this.tags),_this.templateId);
}

@override
String toString() {
  final _this = this as AchievementDto;
  return 'AchievementDto(id: ${_this.id}, achievementName: ${_this.achievementName}, description: ${_this.description}, icon: ${_this.icon}, iconUrl: ${_this.iconUrl}, levelId: ${_this.levelId}, tags: ${_this.tags}, templateId: ${_this.templateId})';
}


}

/// @nodoc
abstract mixin class $AchievementDtoCopyWith<$Res>  {
  factory $AchievementDtoCopyWith(AchievementDto value, $Res Function(AchievementDto) _then) = _$AchievementDtoCopyWithImpl;
@useResult
$Res call({
 String id, String achievementName, String? description, String? icon, String? iconUrl, String? levelId, List<String> tags, String? templateId
});




}
/// @nodoc
class _$AchievementDtoCopyWithImpl<$Res>
    implements $AchievementDtoCopyWith<$Res> {
  _$AchievementDtoCopyWithImpl(this._self, this._then);

  final AchievementDto _self;
  final $Res Function(AchievementDto) _then;

/// Create a copy of AchievementDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? achievementName = null,Object? description = freezed,Object? icon = freezed,Object? iconUrl = freezed,Object? levelId = freezed,Object? tags = null,Object? templateId = freezed,}) {
  return _then(AchievementDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,achievementName: null == achievementName ? _self.achievementName : achievementName // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,iconUrl: freezed == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String?,levelId: freezed == levelId ? _self.levelId : levelId // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AchievementDto].
extension AchievementDtoPatterns on AchievementDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AchievementDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AchievementDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AchievementDto value)  $default,){
final _that = this;
switch (_that) {
case _AchievementDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AchievementDto value)?  $default,){
final _that = this;
switch (_that) {
case _AchievementDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String achievementName,  String? description,  String? icon,  String? iconUrl,  String? levelId,  List<String> tags,  String? templateId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AchievementDto() when $default != null:
return $default(_that.id,_that.achievementName,_that.description,_that.icon,_that.iconUrl,_that.levelId,_that.tags,_that.templateId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String achievementName,  String? description,  String? icon,  String? iconUrl,  String? levelId,  List<String> tags,  String? templateId)  $default,) {final _that = this;
switch (_that) {
case _AchievementDto():
return $default(_that.id,_that.achievementName,_that.description,_that.icon,_that.iconUrl,_that.levelId,_that.tags,_that.templateId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String achievementName,  String? description,  String? icon,  String? iconUrl,  String? levelId,  List<String> tags,  String? templateId)?  $default,) {final _that = this;
switch (_that) {
case _AchievementDto() when $default != null:
return $default(_that.id,_that.achievementName,_that.description,_that.icon,_that.iconUrl,_that.levelId,_that.tags,_that.templateId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AchievementDto extends AchievementDto {
  const _AchievementDto({required this.id, required this.achievementName, this.description, this.icon, this.iconUrl, this.levelId,  List<String> tags = const [], this.templateId}): _tags = tags,super._();
  factory _AchievementDto.fromJson(Map<String, dynamic> json) => _$AchievementDtoFromJson(json);

@override final  String id;
@override final  String achievementName;
@override final  String? description;
@override final  String? icon;
@override final  String? iconUrl;
@override final  String? levelId;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  String? templateId;

/// Create a copy of AchievementDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AchievementDtoCopyWith<_AchievementDto> get copyWith => __$AchievementDtoCopyWithImpl<_AchievementDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AchievementDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AchievementDto&&(identical(other.id, id) || other.id == id)&&(identical(other.achievementName, achievementName) || other.achievementName == achievementName)&&(identical(other.description, description) || other.description == description)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl)&&(identical(other.levelId, levelId) || other.levelId == levelId)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.templateId, templateId) || other.templateId == templateId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,achievementName,description,icon,iconUrl,levelId,const DeepCollectionEquality().hash(_tags),templateId);
}

@override
String toString() {
    return 'AchievementDto(id: $id, achievementName: $achievementName, description: $description, icon: $icon, iconUrl: $iconUrl, levelId: $levelId, tags: $tags, templateId: $templateId)';
}


}

/// @nodoc
abstract mixin class _$AchievementDtoCopyWith<$Res> implements $AchievementDtoCopyWith<$Res> {
  factory _$AchievementDtoCopyWith(_AchievementDto value, $Res Function(_AchievementDto) _then) = __$AchievementDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String achievementName, String? description, String? icon, String? iconUrl, String? levelId, List<String> tags, String? templateId
});




}
/// @nodoc
class __$AchievementDtoCopyWithImpl<$Res>
    implements _$AchievementDtoCopyWith<$Res> {
  __$AchievementDtoCopyWithImpl(this._self, this._then);

  final _AchievementDto _self;
  final $Res Function(_AchievementDto) _then;

/// Create a copy of AchievementDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? achievementName = null,Object? description = freezed,Object? icon = freezed,Object? iconUrl = freezed,Object? levelId = freezed,Object? tags = null,Object? templateId = freezed,}) {
  return _then(_AchievementDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,achievementName: null == achievementName ? _self.achievementName : achievementName // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,iconUrl: freezed == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String?,levelId: freezed == levelId ? _self.levelId : levelId // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
