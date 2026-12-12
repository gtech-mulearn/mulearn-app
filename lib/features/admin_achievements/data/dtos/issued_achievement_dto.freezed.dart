// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'issued_achievement_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$IssuedAchievementDto {

 String get id; String get muid; String get userName; String get achievementName; bool get isIssued; String? get createdAt; String? get issuedBy;
/// Create a copy of IssuedAchievementDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IssuedAchievementDtoCopyWith<IssuedAchievementDto> get copyWith => _$IssuedAchievementDtoCopyWithImpl<IssuedAchievementDto>(this as IssuedAchievementDto, _$identity);

  /// Serializes this IssuedAchievementDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IssuedAchievementDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IssuedAchievementDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.muid, _this.muid) || other.muid == _this.muid)&&(identical(other.userName, _this.userName) || other.userName == _this.userName)&&(identical(other.achievementName, _this.achievementName) || other.achievementName == _this.achievementName)&&(identical(other.isIssued, _this.isIssued) || other.isIssued == _this.isIssued)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.issuedBy, _this.issuedBy) || other.issuedBy == _this.issuedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IssuedAchievementDto;
  return Object.hash(runtimeType,_this.id,_this.muid,_this.userName,_this.achievementName,_this.isIssued,_this.createdAt,_this.issuedBy);
}

@override
String toString() {
  final _this = this as IssuedAchievementDto;
  return 'IssuedAchievementDto(id: ${_this.id}, muid: ${_this.muid}, userName: ${_this.userName}, achievementName: ${_this.achievementName}, isIssued: ${_this.isIssued}, createdAt: ${_this.createdAt}, issuedBy: ${_this.issuedBy})';
}


}

/// @nodoc
abstract mixin class $IssuedAchievementDtoCopyWith<$Res>  {
  factory $IssuedAchievementDtoCopyWith(IssuedAchievementDto value, $Res Function(IssuedAchievementDto) _then) = _$IssuedAchievementDtoCopyWithImpl;
@useResult
$Res call({
 String id, String muid, String userName, String achievementName, bool isIssued, String? createdAt, String? issuedBy
});




}
/// @nodoc
class _$IssuedAchievementDtoCopyWithImpl<$Res>
    implements $IssuedAchievementDtoCopyWith<$Res> {
  _$IssuedAchievementDtoCopyWithImpl(this._self, this._then);

  final IssuedAchievementDto _self;
  final $Res Function(IssuedAchievementDto) _then;

/// Create a copy of IssuedAchievementDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? muid = null,Object? userName = null,Object? achievementName = null,Object? isIssued = null,Object? createdAt = freezed,Object? issuedBy = freezed,}) {
  return _then(IssuedAchievementDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,achievementName: null == achievementName ? _self.achievementName : achievementName // ignore: cast_nullable_to_non_nullable
as String,isIssued: null == isIssued ? _self.isIssued : isIssued // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,issuedBy: freezed == issuedBy ? _self.issuedBy : issuedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [IssuedAchievementDto].
extension IssuedAchievementDtoPatterns on IssuedAchievementDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IssuedAchievementDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IssuedAchievementDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IssuedAchievementDto value)  $default,){
final _that = this;
switch (_that) {
case _IssuedAchievementDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IssuedAchievementDto value)?  $default,){
final _that = this;
switch (_that) {
case _IssuedAchievementDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String muid,  String userName,  String achievementName,  bool isIssued,  String? createdAt,  String? issuedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IssuedAchievementDto() when $default != null:
return $default(_that.id,_that.muid,_that.userName,_that.achievementName,_that.isIssued,_that.createdAt,_that.issuedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String muid,  String userName,  String achievementName,  bool isIssued,  String? createdAt,  String? issuedBy)  $default,) {final _that = this;
switch (_that) {
case _IssuedAchievementDto():
return $default(_that.id,_that.muid,_that.userName,_that.achievementName,_that.isIssued,_that.createdAt,_that.issuedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String muid,  String userName,  String achievementName,  bool isIssued,  String? createdAt,  String? issuedBy)?  $default,) {final _that = this;
switch (_that) {
case _IssuedAchievementDto() when $default != null:
return $default(_that.id,_that.muid,_that.userName,_that.achievementName,_that.isIssued,_that.createdAt,_that.issuedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IssuedAchievementDto extends IssuedAchievementDto {
  const _IssuedAchievementDto({required this.id, this.muid = '', this.userName = '', this.achievementName = '', this.isIssued = false, this.createdAt, this.issuedBy}): super._();
  factory _IssuedAchievementDto.fromJson(Map<String, dynamic> json) => _$IssuedAchievementDtoFromJson(json);

@override final  String id;
@override@JsonKey() final  String muid;
@override@JsonKey() final  String userName;
@override@JsonKey() final  String achievementName;
@override@JsonKey() final  bool isIssued;
@override final  String? createdAt;
@override final  String? issuedBy;

/// Create a copy of IssuedAchievementDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IssuedAchievementDtoCopyWith<_IssuedAchievementDto> get copyWith => __$IssuedAchievementDtoCopyWithImpl<_IssuedAchievementDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IssuedAchievementDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IssuedAchievementDto&&(identical(other.id, id) || other.id == id)&&(identical(other.muid, muid) || other.muid == muid)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.achievementName, achievementName) || other.achievementName == achievementName)&&(identical(other.isIssued, isIssued) || other.isIssued == isIssued)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.issuedBy, issuedBy) || other.issuedBy == issuedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,muid,userName,achievementName,isIssued,createdAt,issuedBy);
}

@override
String toString() {
    return 'IssuedAchievementDto(id: $id, muid: $muid, userName: $userName, achievementName: $achievementName, isIssued: $isIssued, createdAt: $createdAt, issuedBy: $issuedBy)';
}


}

/// @nodoc
abstract mixin class _$IssuedAchievementDtoCopyWith<$Res> implements $IssuedAchievementDtoCopyWith<$Res> {
  factory _$IssuedAchievementDtoCopyWith(_IssuedAchievementDto value, $Res Function(_IssuedAchievementDto) _then) = __$IssuedAchievementDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String muid, String userName, String achievementName, bool isIssued, String? createdAt, String? issuedBy
});




}
/// @nodoc
class __$IssuedAchievementDtoCopyWithImpl<$Res>
    implements _$IssuedAchievementDtoCopyWith<$Res> {
  __$IssuedAchievementDtoCopyWithImpl(this._self, this._then);

  final _IssuedAchievementDto _self;
  final $Res Function(_IssuedAchievementDto) _then;

/// Create a copy of IssuedAchievementDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? muid = null,Object? userName = null,Object? achievementName = null,Object? isIssued = null,Object? createdAt = freezed,Object? issuedBy = freezed,}) {
  return _then(_IssuedAchievementDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,achievementName: null == achievementName ? _self.achievementName : achievementName // ignore: cast_nullable_to_non_nullable
as String,isIssued: null == isIssued ? _self.isIssued : isIssued // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,issuedBy: freezed == issuedBy ? _self.issuedBy : issuedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
