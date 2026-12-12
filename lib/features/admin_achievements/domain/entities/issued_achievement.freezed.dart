// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'issued_achievement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$IssuedAchievement {

/// The log entry's id.
 String get id; String get muid; String get memberName; String get achievementName; bool get issued; DateTime? get issuedAt;/// Who last changed the entry; for an admin award, that admin.
 String? get issuedBy;
/// Create a copy of IssuedAchievement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IssuedAchievementCopyWith<IssuedAchievement> get copyWith => _$IssuedAchievementCopyWithImpl<IssuedAchievement>(this as IssuedAchievement, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as IssuedAchievement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IssuedAchievement&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.muid, _this.muid) || other.muid == _this.muid)&&(identical(other.memberName, _this.memberName) || other.memberName == _this.memberName)&&(identical(other.achievementName, _this.achievementName) || other.achievementName == _this.achievementName)&&(identical(other.issued, _this.issued) || other.issued == _this.issued)&&(identical(other.issuedAt, _this.issuedAt) || other.issuedAt == _this.issuedAt)&&(identical(other.issuedBy, _this.issuedBy) || other.issuedBy == _this.issuedBy));
}


@override
int get hashCode {
  final _this = this as IssuedAchievement;
  return Object.hash(runtimeType,_this.id,_this.muid,_this.memberName,_this.achievementName,_this.issued,_this.issuedAt,_this.issuedBy);
}

@override
String toString() {
  final _this = this as IssuedAchievement;
  return 'IssuedAchievement(id: ${_this.id}, muid: ${_this.muid}, memberName: ${_this.memberName}, achievementName: ${_this.achievementName}, issued: ${_this.issued}, issuedAt: ${_this.issuedAt}, issuedBy: ${_this.issuedBy})';
}


}

/// @nodoc
abstract mixin class $IssuedAchievementCopyWith<$Res>  {
  factory $IssuedAchievementCopyWith(IssuedAchievement value, $Res Function(IssuedAchievement) _then) = _$IssuedAchievementCopyWithImpl;
@useResult
$Res call({
 String id, String muid, String memberName, String achievementName, bool issued, DateTime? issuedAt, String? issuedBy
});




}
/// @nodoc
class _$IssuedAchievementCopyWithImpl<$Res>
    implements $IssuedAchievementCopyWith<$Res> {
  _$IssuedAchievementCopyWithImpl(this._self, this._then);

  final IssuedAchievement _self;
  final $Res Function(IssuedAchievement) _then;

/// Create a copy of IssuedAchievement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? muid = null,Object? memberName = null,Object? achievementName = null,Object? issued = null,Object? issuedAt = freezed,Object? issuedBy = freezed,}) {
  return _then(IssuedAchievement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,memberName: null == memberName ? _self.memberName : memberName // ignore: cast_nullable_to_non_nullable
as String,achievementName: null == achievementName ? _self.achievementName : achievementName // ignore: cast_nullable_to_non_nullable
as String,issued: null == issued ? _self.issued : issued // ignore: cast_nullable_to_non_nullable
as bool,issuedAt: freezed == issuedAt ? _self.issuedAt : issuedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,issuedBy: freezed == issuedBy ? _self.issuedBy : issuedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [IssuedAchievement].
extension IssuedAchievementPatterns on IssuedAchievement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IssuedAchievement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IssuedAchievement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IssuedAchievement value)  $default,){
final _that = this;
switch (_that) {
case _IssuedAchievement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IssuedAchievement value)?  $default,){
final _that = this;
switch (_that) {
case _IssuedAchievement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String muid,  String memberName,  String achievementName,  bool issued,  DateTime? issuedAt,  String? issuedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IssuedAchievement() when $default != null:
return $default(_that.id,_that.muid,_that.memberName,_that.achievementName,_that.issued,_that.issuedAt,_that.issuedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String muid,  String memberName,  String achievementName,  bool issued,  DateTime? issuedAt,  String? issuedBy)  $default,) {final _that = this;
switch (_that) {
case _IssuedAchievement():
return $default(_that.id,_that.muid,_that.memberName,_that.achievementName,_that.issued,_that.issuedAt,_that.issuedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String muid,  String memberName,  String achievementName,  bool issued,  DateTime? issuedAt,  String? issuedBy)?  $default,) {final _that = this;
switch (_that) {
case _IssuedAchievement() when $default != null:
return $default(_that.id,_that.muid,_that.memberName,_that.achievementName,_that.issued,_that.issuedAt,_that.issuedBy);case _:
  return null;

}
}

}

/// @nodoc


class _IssuedAchievement implements IssuedAchievement {
  const _IssuedAchievement({required this.id, required this.muid, required this.memberName, required this.achievementName, required this.issued, this.issuedAt, this.issuedBy});
  

/// The log entry's id.
@override final  String id;
@override final  String muid;
@override final  String memberName;
@override final  String achievementName;
@override final  bool issued;
@override final  DateTime? issuedAt;
/// Who last changed the entry; for an admin award, that admin.
@override final  String? issuedBy;

/// Create a copy of IssuedAchievement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IssuedAchievementCopyWith<_IssuedAchievement> get copyWith => __$IssuedAchievementCopyWithImpl<_IssuedAchievement>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IssuedAchievement&&(identical(other.id, id) || other.id == id)&&(identical(other.muid, muid) || other.muid == muid)&&(identical(other.memberName, memberName) || other.memberName == memberName)&&(identical(other.achievementName, achievementName) || other.achievementName == achievementName)&&(identical(other.issued, issued) || other.issued == issued)&&(identical(other.issuedAt, issuedAt) || other.issuedAt == issuedAt)&&(identical(other.issuedBy, issuedBy) || other.issuedBy == issuedBy));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,muid,memberName,achievementName,issued,issuedAt,issuedBy);
}

@override
String toString() {
    return 'IssuedAchievement(id: $id, muid: $muid, memberName: $memberName, achievementName: $achievementName, issued: $issued, issuedAt: $issuedAt, issuedBy: $issuedBy)';
}


}

/// @nodoc
abstract mixin class _$IssuedAchievementCopyWith<$Res> implements $IssuedAchievementCopyWith<$Res> {
  factory _$IssuedAchievementCopyWith(_IssuedAchievement value, $Res Function(_IssuedAchievement) _then) = __$IssuedAchievementCopyWithImpl;
@override @useResult
$Res call({
 String id, String muid, String memberName, String achievementName, bool issued, DateTime? issuedAt, String? issuedBy
});




}
/// @nodoc
class __$IssuedAchievementCopyWithImpl<$Res>
    implements _$IssuedAchievementCopyWith<$Res> {
  __$IssuedAchievementCopyWithImpl(this._self, this._then);

  final _IssuedAchievement _self;
  final $Res Function(_IssuedAchievement) _then;

/// Create a copy of IssuedAchievement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? muid = null,Object? memberName = null,Object? achievementName = null,Object? issued = null,Object? issuedAt = freezed,Object? issuedBy = freezed,}) {
  return _then(_IssuedAchievement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,muid: null == muid ? _self.muid : muid // ignore: cast_nullable_to_non_nullable
as String,memberName: null == memberName ? _self.memberName : memberName // ignore: cast_nullable_to_non_nullable
as String,achievementName: null == achievementName ? _self.achievementName : achievementName // ignore: cast_nullable_to_non_nullable
as String,issued: null == issued ? _self.issued : issued // ignore: cast_nullable_to_non_nullable
as bool,issuedAt: freezed == issuedAt ? _self.issuedAt : issuedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,issuedBy: freezed == issuedBy ? _self.issuedBy : issuedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
