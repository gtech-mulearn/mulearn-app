// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mentor_task_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MentorTaskDraft {

 String get title;/// As typed, with or without its "#".
 String get hashtag; String get description;/// Null while the field holds no whole number.
 int? get karma;/// How many times one learner can earn the task.
 int? get usageCount; String? get interestGroupId; String? get typeId; String? get levelId; List<String> get skillIds;
/// Create a copy of MentorTaskDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MentorTaskDraftCopyWith<MentorTaskDraft> get copyWith => _$MentorTaskDraftCopyWithImpl<MentorTaskDraft>(this as MentorTaskDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MentorTaskDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MentorTaskDraft&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.hashtag, _this.hashtag) || other.hashtag == _this.hashtag)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.usageCount, _this.usageCount) || other.usageCount == _this.usageCount)&&(identical(other.interestGroupId, _this.interestGroupId) || other.interestGroupId == _this.interestGroupId)&&(identical(other.typeId, _this.typeId) || other.typeId == _this.typeId)&&(identical(other.levelId, _this.levelId) || other.levelId == _this.levelId)&&const DeepCollectionEquality().equals(other.skillIds, _this.skillIds));
}


@override
int get hashCode {
  final _this = this as MentorTaskDraft;
  return Object.hash(runtimeType,_this.title,_this.hashtag,_this.description,_this.karma,_this.usageCount,_this.interestGroupId,_this.typeId,_this.levelId,const DeepCollectionEquality().hash(_this.skillIds));
}

@override
String toString() {
  final _this = this as MentorTaskDraft;
  return 'MentorTaskDraft(title: ${_this.title}, hashtag: ${_this.hashtag}, description: ${_this.description}, karma: ${_this.karma}, usageCount: ${_this.usageCount}, interestGroupId: ${_this.interestGroupId}, typeId: ${_this.typeId}, levelId: ${_this.levelId}, skillIds: ${_this.skillIds})';
}


}

/// @nodoc
abstract mixin class $MentorTaskDraftCopyWith<$Res>  {
  factory $MentorTaskDraftCopyWith(MentorTaskDraft value, $Res Function(MentorTaskDraft) _then) = _$MentorTaskDraftCopyWithImpl;
@useResult
$Res call({
 String title, String hashtag, String description, int? karma, int? usageCount, String? interestGroupId, String? typeId, String? levelId, List<String> skillIds
});




}
/// @nodoc
class _$MentorTaskDraftCopyWithImpl<$Res>
    implements $MentorTaskDraftCopyWith<$Res> {
  _$MentorTaskDraftCopyWithImpl(this._self, this._then);

  final MentorTaskDraft _self;
  final $Res Function(MentorTaskDraft) _then;

/// Create a copy of MentorTaskDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? hashtag = null,Object? description = null,Object? karma = freezed,Object? usageCount = freezed,Object? interestGroupId = freezed,Object? typeId = freezed,Object? levelId = freezed,Object? skillIds = null,}) {
  return _then(MentorTaskDraft(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,hashtag: null == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,usageCount: freezed == usageCount ? _self.usageCount : usageCount // ignore: cast_nullable_to_non_nullable
as int?,interestGroupId: freezed == interestGroupId ? _self.interestGroupId : interestGroupId // ignore: cast_nullable_to_non_nullable
as String?,typeId: freezed == typeId ? _self.typeId : typeId // ignore: cast_nullable_to_non_nullable
as String?,levelId: freezed == levelId ? _self.levelId : levelId // ignore: cast_nullable_to_non_nullable
as String?,skillIds: null == skillIds ? _self.skillIds : skillIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MentorTaskDraft].
extension MentorTaskDraftPatterns on MentorTaskDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MentorTaskDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MentorTaskDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MentorTaskDraft value)  $default,){
final _that = this;
switch (_that) {
case _MentorTaskDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MentorTaskDraft value)?  $default,){
final _that = this;
switch (_that) {
case _MentorTaskDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String hashtag,  String description,  int? karma,  int? usageCount,  String? interestGroupId,  String? typeId,  String? levelId,  List<String> skillIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MentorTaskDraft() when $default != null:
return $default(_that.title,_that.hashtag,_that.description,_that.karma,_that.usageCount,_that.interestGroupId,_that.typeId,_that.levelId,_that.skillIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String hashtag,  String description,  int? karma,  int? usageCount,  String? interestGroupId,  String? typeId,  String? levelId,  List<String> skillIds)  $default,) {final _that = this;
switch (_that) {
case _MentorTaskDraft():
return $default(_that.title,_that.hashtag,_that.description,_that.karma,_that.usageCount,_that.interestGroupId,_that.typeId,_that.levelId,_that.skillIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String hashtag,  String description,  int? karma,  int? usageCount,  String? interestGroupId,  String? typeId,  String? levelId,  List<String> skillIds)?  $default,) {final _that = this;
switch (_that) {
case _MentorTaskDraft() when $default != null:
return $default(_that.title,_that.hashtag,_that.description,_that.karma,_that.usageCount,_that.interestGroupId,_that.typeId,_that.levelId,_that.skillIds);case _:
  return null;

}
}

}

/// @nodoc


class _MentorTaskDraft extends MentorTaskDraft {
  const _MentorTaskDraft({this.title = '', this.hashtag = '', this.description = '', this.karma, this.usageCount, this.interestGroupId, this.typeId, this.levelId,  List<String> skillIds = const <String>[]}): _skillIds = skillIds,super._();
  

@override@JsonKey() final  String title;
/// As typed, with or without its "#".
@override@JsonKey() final  String hashtag;
@override@JsonKey() final  String description;
/// Null while the field holds no whole number.
@override final  int? karma;
/// How many times one learner can earn the task.
@override final  int? usageCount;
@override final  String? interestGroupId;
@override final  String? typeId;
@override final  String? levelId;
 final  List<String> _skillIds;
@override@JsonKey() List<String> get skillIds {
  if (_skillIds is EqualUnmodifiableListView) return _skillIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skillIds);
}


/// Create a copy of MentorTaskDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MentorTaskDraftCopyWith<_MentorTaskDraft> get copyWith => __$MentorTaskDraftCopyWithImpl<_MentorTaskDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MentorTaskDraft&&(identical(other.title, title) || other.title == title)&&(identical(other.hashtag, hashtag) || other.hashtag == hashtag)&&(identical(other.description, description) || other.description == description)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.usageCount, usageCount) || other.usageCount == usageCount)&&(identical(other.interestGroupId, interestGroupId) || other.interestGroupId == interestGroupId)&&(identical(other.typeId, typeId) || other.typeId == typeId)&&(identical(other.levelId, levelId) || other.levelId == levelId)&&const DeepCollectionEquality().equals(other.skillIds, _skillIds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,hashtag,description,karma,usageCount,interestGroupId,typeId,levelId,const DeepCollectionEquality().hash(_skillIds));
}

@override
String toString() {
    return 'MentorTaskDraft(title: $title, hashtag: $hashtag, description: $description, karma: $karma, usageCount: $usageCount, interestGroupId: $interestGroupId, typeId: $typeId, levelId: $levelId, skillIds: $skillIds)';
}


}

/// @nodoc
abstract mixin class _$MentorTaskDraftCopyWith<$Res> implements $MentorTaskDraftCopyWith<$Res> {
  factory _$MentorTaskDraftCopyWith(_MentorTaskDraft value, $Res Function(_MentorTaskDraft) _then) = __$MentorTaskDraftCopyWithImpl;
@override @useResult
$Res call({
 String title, String hashtag, String description, int? karma, int? usageCount, String? interestGroupId, String? typeId, String? levelId, List<String> skillIds
});




}
/// @nodoc
class __$MentorTaskDraftCopyWithImpl<$Res>
    implements _$MentorTaskDraftCopyWith<$Res> {
  __$MentorTaskDraftCopyWithImpl(this._self, this._then);

  final _MentorTaskDraft _self;
  final $Res Function(_MentorTaskDraft) _then;

/// Create a copy of MentorTaskDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? hashtag = null,Object? description = null,Object? karma = freezed,Object? usageCount = freezed,Object? interestGroupId = freezed,Object? typeId = freezed,Object? levelId = freezed,Object? skillIds = null,}) {
  return _then(_MentorTaskDraft(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,hashtag: null == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,usageCount: freezed == usageCount ? _self.usageCount : usageCount // ignore: cast_nullable_to_non_nullable
as int?,interestGroupId: freezed == interestGroupId ? _self.interestGroupId : interestGroupId // ignore: cast_nullable_to_non_nullable
as String?,typeId: freezed == typeId ? _self.typeId : typeId // ignore: cast_nullable_to_non_nullable
as String?,levelId: freezed == levelId ? _self.levelId : levelId // ignore: cast_nullable_to_non_nullable
as String?,skillIds: null == skillIds ? _self._skillIds : skillIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
