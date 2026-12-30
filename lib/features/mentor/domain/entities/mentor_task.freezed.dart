// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mentor_task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MentorTask {

 String get id; String get title; String get hashtag; TaskRequestStatus get status; String? get description; int? get karma;/// How many times one learner can earn it. An Admin can set -1, no
/// limit.
 int get usageCount; String? get interestGroup; String? get type; String? get level; List<MentorChoice> get skills;/// What the reviewer wrote when they rejected it or asked for changes.
 String? get reviewerNote; DateTime? get createdAt; DateTime? get reviewedAt;/// Learners can do it. An approved task can be switched off later.
 bool get active;
/// Create a copy of MentorTask
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MentorTaskCopyWith<MentorTask> get copyWith => _$MentorTaskCopyWithImpl<MentorTask>(this as MentorTask, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MentorTask;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MentorTask&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.hashtag, _this.hashtag) || other.hashtag == _this.hashtag)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.usageCount, _this.usageCount) || other.usageCount == _this.usageCount)&&(identical(other.interestGroup, _this.interestGroup) || other.interestGroup == _this.interestGroup)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.level, _this.level) || other.level == _this.level)&&const DeepCollectionEquality().equals(other.skills, _this.skills)&&(identical(other.reviewerNote, _this.reviewerNote) || other.reviewerNote == _this.reviewerNote)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.reviewedAt, _this.reviewedAt) || other.reviewedAt == _this.reviewedAt)&&(identical(other.active, _this.active) || other.active == _this.active));
}


@override
int get hashCode {
  final _this = this as MentorTask;
  return Object.hash(runtimeType,_this.id,_this.title,_this.hashtag,_this.status,_this.description,_this.karma,_this.usageCount,_this.interestGroup,_this.type,_this.level,const DeepCollectionEquality().hash(_this.skills),_this.reviewerNote,_this.createdAt,_this.reviewedAt,_this.active);
}

@override
String toString() {
  final _this = this as MentorTask;
  return 'MentorTask(id: ${_this.id}, title: ${_this.title}, hashtag: ${_this.hashtag}, status: ${_this.status}, description: ${_this.description}, karma: ${_this.karma}, usageCount: ${_this.usageCount}, interestGroup: ${_this.interestGroup}, type: ${_this.type}, level: ${_this.level}, skills: ${_this.skills}, reviewerNote: ${_this.reviewerNote}, createdAt: ${_this.createdAt}, reviewedAt: ${_this.reviewedAt}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $MentorTaskCopyWith<$Res>  {
  factory $MentorTaskCopyWith(MentorTask value, $Res Function(MentorTask) _then) = _$MentorTaskCopyWithImpl;
@useResult
$Res call({
 String id, String title, String hashtag, TaskRequestStatus status, String? description, int? karma, int usageCount, String? interestGroup, String? type, String? level, List<MentorChoice> skills, String? reviewerNote, DateTime? createdAt, DateTime? reviewedAt, bool active
});




}
/// @nodoc
class _$MentorTaskCopyWithImpl<$Res>
    implements $MentorTaskCopyWith<$Res> {
  _$MentorTaskCopyWithImpl(this._self, this._then);

  final MentorTask _self;
  final $Res Function(MentorTask) _then;

/// Create a copy of MentorTask
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? hashtag = null,Object? status = null,Object? description = freezed,Object? karma = freezed,Object? usageCount = null,Object? interestGroup = freezed,Object? type = freezed,Object? level = freezed,Object? skills = null,Object? reviewerNote = freezed,Object? createdAt = freezed,Object? reviewedAt = freezed,Object? active = null,}) {
  return _then(MentorTask(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,hashtag: null == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TaskRequestStatus,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,usageCount: null == usageCount ? _self.usageCount : usageCount // ignore: cast_nullable_to_non_nullable
as int,interestGroup: freezed == interestGroup ? _self.interestGroup : interestGroup // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String?,skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as List<MentorChoice>,reviewerNote: freezed == reviewerNote ? _self.reviewerNote : reviewerNote // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MentorTask].
extension MentorTaskPatterns on MentorTask {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MentorTask value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MentorTask() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MentorTask value)  $default,){
final _that = this;
switch (_that) {
case _MentorTask():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MentorTask value)?  $default,){
final _that = this;
switch (_that) {
case _MentorTask() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String hashtag,  TaskRequestStatus status,  String? description,  int? karma,  int usageCount,  String? interestGroup,  String? type,  String? level,  List<MentorChoice> skills,  String? reviewerNote,  DateTime? createdAt,  DateTime? reviewedAt,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MentorTask() when $default != null:
return $default(_that.id,_that.title,_that.hashtag,_that.status,_that.description,_that.karma,_that.usageCount,_that.interestGroup,_that.type,_that.level,_that.skills,_that.reviewerNote,_that.createdAt,_that.reviewedAt,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String hashtag,  TaskRequestStatus status,  String? description,  int? karma,  int usageCount,  String? interestGroup,  String? type,  String? level,  List<MentorChoice> skills,  String? reviewerNote,  DateTime? createdAt,  DateTime? reviewedAt,  bool active)  $default,) {final _that = this;
switch (_that) {
case _MentorTask():
return $default(_that.id,_that.title,_that.hashtag,_that.status,_that.description,_that.karma,_that.usageCount,_that.interestGroup,_that.type,_that.level,_that.skills,_that.reviewerNote,_that.createdAt,_that.reviewedAt,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String hashtag,  TaskRequestStatus status,  String? description,  int? karma,  int usageCount,  String? interestGroup,  String? type,  String? level,  List<MentorChoice> skills,  String? reviewerNote,  DateTime? createdAt,  DateTime? reviewedAt,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _MentorTask() when $default != null:
return $default(_that.id,_that.title,_that.hashtag,_that.status,_that.description,_that.karma,_that.usageCount,_that.interestGroup,_that.type,_that.level,_that.skills,_that.reviewerNote,_that.createdAt,_that.reviewedAt,_that.active);case _:
  return null;

}
}

}

/// @nodoc


class _MentorTask implements MentorTask {
  const _MentorTask({required this.id, required this.title, required this.hashtag, required this.status, this.description, this.karma, this.usageCount = 1, this.interestGroup, this.type, this.level,  List<MentorChoice> skills = const <MentorChoice>[], this.reviewerNote, this.createdAt, this.reviewedAt, this.active = false}): _skills = skills;
  

@override final  String id;
@override final  String title;
@override final  String hashtag;
@override final  TaskRequestStatus status;
@override final  String? description;
@override final  int? karma;
/// How many times one learner can earn it. An Admin can set -1, no
/// limit.
@override@JsonKey() final  int usageCount;
@override final  String? interestGroup;
@override final  String? type;
@override final  String? level;
 final  List<MentorChoice> _skills;
@override@JsonKey() List<MentorChoice> get skills {
  if (_skills is EqualUnmodifiableListView) return _skills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skills);
}

/// What the reviewer wrote when they rejected it or asked for changes.
@override final  String? reviewerNote;
@override final  DateTime? createdAt;
@override final  DateTime? reviewedAt;
/// Learners can do it. An approved task can be switched off later.
@override@JsonKey() final  bool active;

/// Create a copy of MentorTask
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MentorTaskCopyWith<_MentorTask> get copyWith => __$MentorTaskCopyWithImpl<_MentorTask>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MentorTask&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.hashtag, hashtag) || other.hashtag == hashtag)&&(identical(other.status, status) || other.status == status)&&(identical(other.description, description) || other.description == description)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.usageCount, usageCount) || other.usageCount == usageCount)&&(identical(other.interestGroup, interestGroup) || other.interestGroup == interestGroup)&&(identical(other.type, type) || other.type == type)&&(identical(other.level, level) || other.level == level)&&const DeepCollectionEquality().equals(other.skills, _skills)&&(identical(other.reviewerNote, reviewerNote) || other.reviewerNote == reviewerNote)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&(identical(other.active, active) || other.active == active));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,hashtag,status,description,karma,usageCount,interestGroup,type,level,const DeepCollectionEquality().hash(_skills),reviewerNote,createdAt,reviewedAt,active);
}

@override
String toString() {
    return 'MentorTask(id: $id, title: $title, hashtag: $hashtag, status: $status, description: $description, karma: $karma, usageCount: $usageCount, interestGroup: $interestGroup, type: $type, level: $level, skills: $skills, reviewerNote: $reviewerNote, createdAt: $createdAt, reviewedAt: $reviewedAt, active: $active)';
}


}

/// @nodoc
abstract mixin class _$MentorTaskCopyWith<$Res> implements $MentorTaskCopyWith<$Res> {
  factory _$MentorTaskCopyWith(_MentorTask value, $Res Function(_MentorTask) _then) = __$MentorTaskCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String hashtag, TaskRequestStatus status, String? description, int? karma, int usageCount, String? interestGroup, String? type, String? level, List<MentorChoice> skills, String? reviewerNote, DateTime? createdAt, DateTime? reviewedAt, bool active
});




}
/// @nodoc
class __$MentorTaskCopyWithImpl<$Res>
    implements _$MentorTaskCopyWith<$Res> {
  __$MentorTaskCopyWithImpl(this._self, this._then);

  final _MentorTask _self;
  final $Res Function(_MentorTask) _then;

/// Create a copy of MentorTask
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? hashtag = null,Object? status = null,Object? description = freezed,Object? karma = freezed,Object? usageCount = null,Object? interestGroup = freezed,Object? type = freezed,Object? level = freezed,Object? skills = null,Object? reviewerNote = freezed,Object? createdAt = freezed,Object? reviewedAt = freezed,Object? active = null,}) {
  return _then(_MentorTask(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,hashtag: null == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TaskRequestStatus,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,usageCount: null == usageCount ? _self.usageCount : usageCount // ignore: cast_nullable_to_non_nullable
as int,interestGroup: freezed == interestGroup ? _self.interestGroup : interestGroup // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String?,skills: null == skills ? _self._skills : skills // ignore: cast_nullable_to_non_nullable
as List<MentorChoice>,reviewerNote: freezed == reviewerNote ? _self.reviewerNote : reviewerNote // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
