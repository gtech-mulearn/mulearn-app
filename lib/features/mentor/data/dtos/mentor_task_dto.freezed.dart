// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mentor_task_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MentorTaskDto {

 String get id;@JsonKey(fromJson: _text) String? get title;@JsonKey(fromJson: _text) String? get hashtag;@JsonKey(fromJson: _text) String? get description;@JsonKey(fromJson: _int) int? get karma;@JsonKey(fromJson: _int) int? get bonusKarma;@JsonKey(fromJson: _date) DateTime? get bonusTime; bool? get variableKarma;@JsonKey(fromJson: _int) int? get usageCount;@JsonKey(fromJson: _text) String? get ig;@JsonKey(fromJson: _text) String? get type;@JsonKey(fromJson: _text) String? get level;@JsonKey(fromJson: _text) String? get approvalStatus;@JsonKey(fromJson: _text) String? get rejectionReason;@JsonKey(fromJson: _date) DateTime? get createdAt;@JsonKey(fromJson: _date) DateTime? get reviewedAt; bool? get active;/// `[{id, name, code}]`.
 List<dynamic>? get skills;
/// Create a copy of MentorTaskDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MentorTaskDtoCopyWith<MentorTaskDto> get copyWith => _$MentorTaskDtoCopyWithImpl<MentorTaskDto>(this as MentorTaskDto, _$identity);

  /// Serializes this MentorTaskDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MentorTaskDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MentorTaskDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.hashtag, _this.hashtag) || other.hashtag == _this.hashtag)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&(identical(other.bonusKarma, _this.bonusKarma) || other.bonusKarma == _this.bonusKarma)&&(identical(other.bonusTime, _this.bonusTime) || other.bonusTime == _this.bonusTime)&&(identical(other.variableKarma, _this.variableKarma) || other.variableKarma == _this.variableKarma)&&(identical(other.usageCount, _this.usageCount) || other.usageCount == _this.usageCount)&&(identical(other.ig, _this.ig) || other.ig == _this.ig)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.approvalStatus, _this.approvalStatus) || other.approvalStatus == _this.approvalStatus)&&(identical(other.rejectionReason, _this.rejectionReason) || other.rejectionReason == _this.rejectionReason)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.reviewedAt, _this.reviewedAt) || other.reviewedAt == _this.reviewedAt)&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.skills, _this.skills));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MentorTaskDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.hashtag,_this.description,_this.karma,_this.bonusKarma,_this.bonusTime,_this.variableKarma,_this.usageCount,_this.ig,_this.type,_this.level,_this.approvalStatus,_this.rejectionReason,_this.createdAt,_this.reviewedAt,_this.active,const DeepCollectionEquality().hash(_this.skills));
}

@override
String toString() {
  final _this = this as MentorTaskDto;
  return 'MentorTaskDto(id: ${_this.id}, title: ${_this.title}, hashtag: ${_this.hashtag}, description: ${_this.description}, karma: ${_this.karma}, bonusKarma: ${_this.bonusKarma}, bonusTime: ${_this.bonusTime}, variableKarma: ${_this.variableKarma}, usageCount: ${_this.usageCount}, ig: ${_this.ig}, type: ${_this.type}, level: ${_this.level}, approvalStatus: ${_this.approvalStatus}, rejectionReason: ${_this.rejectionReason}, createdAt: ${_this.createdAt}, reviewedAt: ${_this.reviewedAt}, active: ${_this.active}, skills: ${_this.skills})';
}


}

/// @nodoc
abstract mixin class $MentorTaskDtoCopyWith<$Res>  {
  factory $MentorTaskDtoCopyWith(MentorTaskDto value, $Res Function(MentorTaskDto) _then) = _$MentorTaskDtoCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(fromJson: _text) String? title,@JsonKey(fromJson: _text) String? hashtag,@JsonKey(fromJson: _text) String? description,@JsonKey(fromJson: _int) int? karma,@JsonKey(fromJson: _int) int? bonusKarma,@JsonKey(fromJson: _date) DateTime? bonusTime, bool? variableKarma,@JsonKey(fromJson: _int) int? usageCount,@JsonKey(fromJson: _text) String? ig,@JsonKey(fromJson: _text) String? type,@JsonKey(fromJson: _text) String? level,@JsonKey(fromJson: _text) String? approvalStatus,@JsonKey(fromJson: _text) String? rejectionReason,@JsonKey(fromJson: _date) DateTime? createdAt,@JsonKey(fromJson: _date) DateTime? reviewedAt, bool? active, List<dynamic>? skills
});




}
/// @nodoc
class _$MentorTaskDtoCopyWithImpl<$Res>
    implements $MentorTaskDtoCopyWith<$Res> {
  _$MentorTaskDtoCopyWithImpl(this._self, this._then);

  final MentorTaskDto _self;
  final $Res Function(MentorTaskDto) _then;

/// Create a copy of MentorTaskDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = freezed,Object? hashtag = freezed,Object? description = freezed,Object? karma = freezed,Object? bonusKarma = freezed,Object? bonusTime = freezed,Object? variableKarma = freezed,Object? usageCount = freezed,Object? ig = freezed,Object? type = freezed,Object? level = freezed,Object? approvalStatus = freezed,Object? rejectionReason = freezed,Object? createdAt = freezed,Object? reviewedAt = freezed,Object? active = freezed,Object? skills = freezed,}) {
  return _then(MentorTaskDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,hashtag: freezed == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,bonusKarma: freezed == bonusKarma ? _self.bonusKarma : bonusKarma // ignore: cast_nullable_to_non_nullable
as int?,bonusTime: freezed == bonusTime ? _self.bonusTime : bonusTime // ignore: cast_nullable_to_non_nullable
as DateTime?,variableKarma: freezed == variableKarma ? _self.variableKarma : variableKarma // ignore: cast_nullable_to_non_nullable
as bool?,usageCount: freezed == usageCount ? _self.usageCount : usageCount // ignore: cast_nullable_to_non_nullable
as int?,ig: freezed == ig ? _self.ig : ig // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String?,approvalStatus: freezed == approvalStatus ? _self.approvalStatus : approvalStatus // ignore: cast_nullable_to_non_nullable
as String?,rejectionReason: freezed == rejectionReason ? _self.rejectionReason : rejectionReason // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,skills: freezed == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as List<dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [MentorTaskDto].
extension MentorTaskDtoPatterns on MentorTaskDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MentorTaskDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MentorTaskDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MentorTaskDto value)  $default,){
final _that = this;
switch (_that) {
case _MentorTaskDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MentorTaskDto value)?  $default,){
final _that = this;
switch (_that) {
case _MentorTaskDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _text)  String? title, @JsonKey(fromJson: _text)  String? hashtag, @JsonKey(fromJson: _text)  String? description, @JsonKey(fromJson: _int)  int? karma, @JsonKey(fromJson: _int)  int? bonusKarma, @JsonKey(fromJson: _date)  DateTime? bonusTime,  bool? variableKarma, @JsonKey(fromJson: _int)  int? usageCount, @JsonKey(fromJson: _text)  String? ig, @JsonKey(fromJson: _text)  String? type, @JsonKey(fromJson: _text)  String? level, @JsonKey(fromJson: _text)  String? approvalStatus, @JsonKey(fromJson: _text)  String? rejectionReason, @JsonKey(fromJson: _date)  DateTime? createdAt, @JsonKey(fromJson: _date)  DateTime? reviewedAt,  bool? active,  List<dynamic>? skills)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MentorTaskDto() when $default != null:
return $default(_that.id,_that.title,_that.hashtag,_that.description,_that.karma,_that.bonusKarma,_that.bonusTime,_that.variableKarma,_that.usageCount,_that.ig,_that.type,_that.level,_that.approvalStatus,_that.rejectionReason,_that.createdAt,_that.reviewedAt,_that.active,_that.skills);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _text)  String? title, @JsonKey(fromJson: _text)  String? hashtag, @JsonKey(fromJson: _text)  String? description, @JsonKey(fromJson: _int)  int? karma, @JsonKey(fromJson: _int)  int? bonusKarma, @JsonKey(fromJson: _date)  DateTime? bonusTime,  bool? variableKarma, @JsonKey(fromJson: _int)  int? usageCount, @JsonKey(fromJson: _text)  String? ig, @JsonKey(fromJson: _text)  String? type, @JsonKey(fromJson: _text)  String? level, @JsonKey(fromJson: _text)  String? approvalStatus, @JsonKey(fromJson: _text)  String? rejectionReason, @JsonKey(fromJson: _date)  DateTime? createdAt, @JsonKey(fromJson: _date)  DateTime? reviewedAt,  bool? active,  List<dynamic>? skills)  $default,) {final _that = this;
switch (_that) {
case _MentorTaskDto():
return $default(_that.id,_that.title,_that.hashtag,_that.description,_that.karma,_that.bonusKarma,_that.bonusTime,_that.variableKarma,_that.usageCount,_that.ig,_that.type,_that.level,_that.approvalStatus,_that.rejectionReason,_that.createdAt,_that.reviewedAt,_that.active,_that.skills);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(fromJson: _text)  String? title, @JsonKey(fromJson: _text)  String? hashtag, @JsonKey(fromJson: _text)  String? description, @JsonKey(fromJson: _int)  int? karma, @JsonKey(fromJson: _int)  int? bonusKarma, @JsonKey(fromJson: _date)  DateTime? bonusTime,  bool? variableKarma, @JsonKey(fromJson: _int)  int? usageCount, @JsonKey(fromJson: _text)  String? ig, @JsonKey(fromJson: _text)  String? type, @JsonKey(fromJson: _text)  String? level, @JsonKey(fromJson: _text)  String? approvalStatus, @JsonKey(fromJson: _text)  String? rejectionReason, @JsonKey(fromJson: _date)  DateTime? createdAt, @JsonKey(fromJson: _date)  DateTime? reviewedAt,  bool? active,  List<dynamic>? skills)?  $default,) {final _that = this;
switch (_that) {
case _MentorTaskDto() when $default != null:
return $default(_that.id,_that.title,_that.hashtag,_that.description,_that.karma,_that.bonusKarma,_that.bonusTime,_that.variableKarma,_that.usageCount,_that.ig,_that.type,_that.level,_that.approvalStatus,_that.rejectionReason,_that.createdAt,_that.reviewedAt,_that.active,_that.skills);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MentorTaskDto extends MentorTaskDto {
  const _MentorTaskDto({required this.id, @JsonKey(fromJson: _text) this.title, @JsonKey(fromJson: _text) this.hashtag, @JsonKey(fromJson: _text) this.description, @JsonKey(fromJson: _int) this.karma, @JsonKey(fromJson: _int) this.bonusKarma, @JsonKey(fromJson: _date) this.bonusTime, this.variableKarma, @JsonKey(fromJson: _int) this.usageCount, @JsonKey(fromJson: _text) this.ig, @JsonKey(fromJson: _text) this.type, @JsonKey(fromJson: _text) this.level, @JsonKey(fromJson: _text) this.approvalStatus, @JsonKey(fromJson: _text) this.rejectionReason, @JsonKey(fromJson: _date) this.createdAt, @JsonKey(fromJson: _date) this.reviewedAt, this.active,  List<dynamic>? skills}): _skills = skills,super._();
  factory _MentorTaskDto.fromJson(Map<String, dynamic> json) => _$MentorTaskDtoFromJson(json);

@override final  String id;
@override@JsonKey(fromJson: _text) final  String? title;
@override@JsonKey(fromJson: _text) final  String? hashtag;
@override@JsonKey(fromJson: _text) final  String? description;
@override@JsonKey(fromJson: _int) final  int? karma;
@override@JsonKey(fromJson: _int) final  int? bonusKarma;
@override@JsonKey(fromJson: _date) final  DateTime? bonusTime;
@override final  bool? variableKarma;
@override@JsonKey(fromJson: _int) final  int? usageCount;
@override@JsonKey(fromJson: _text) final  String? ig;
@override@JsonKey(fromJson: _text) final  String? type;
@override@JsonKey(fromJson: _text) final  String? level;
@override@JsonKey(fromJson: _text) final  String? approvalStatus;
@override@JsonKey(fromJson: _text) final  String? rejectionReason;
@override@JsonKey(fromJson: _date) final  DateTime? createdAt;
@override@JsonKey(fromJson: _date) final  DateTime? reviewedAt;
@override final  bool? active;
/// `[{id, name, code}]`.
 final  List<dynamic>? _skills;
/// `[{id, name, code}]`.
@override List<dynamic>? get skills {
  final value = _skills;
  if (value == null) return null;
  if (_skills is EqualUnmodifiableListView) return _skills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of MentorTaskDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MentorTaskDtoCopyWith<_MentorTaskDto> get copyWith => __$MentorTaskDtoCopyWithImpl<_MentorTaskDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MentorTaskDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MentorTaskDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.hashtag, hashtag) || other.hashtag == hashtag)&&(identical(other.description, description) || other.description == description)&&(identical(other.karma, karma) || other.karma == karma)&&(identical(other.bonusKarma, bonusKarma) || other.bonusKarma == bonusKarma)&&(identical(other.bonusTime, bonusTime) || other.bonusTime == bonusTime)&&(identical(other.variableKarma, variableKarma) || other.variableKarma == variableKarma)&&(identical(other.usageCount, usageCount) || other.usageCount == usageCount)&&(identical(other.ig, ig) || other.ig == ig)&&(identical(other.type, type) || other.type == type)&&(identical(other.level, level) || other.level == level)&&(identical(other.approvalStatus, approvalStatus) || other.approvalStatus == approvalStatus)&&(identical(other.rejectionReason, rejectionReason) || other.rejectionReason == rejectionReason)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.skills, _skills));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,hashtag,description,karma,bonusKarma,bonusTime,variableKarma,usageCount,ig,type,level,approvalStatus,rejectionReason,createdAt,reviewedAt,active,const DeepCollectionEquality().hash(_skills));
}

@override
String toString() {
    return 'MentorTaskDto(id: $id, title: $title, hashtag: $hashtag, description: $description, karma: $karma, bonusKarma: $bonusKarma, bonusTime: $bonusTime, variableKarma: $variableKarma, usageCount: $usageCount, ig: $ig, type: $type, level: $level, approvalStatus: $approvalStatus, rejectionReason: $rejectionReason, createdAt: $createdAt, reviewedAt: $reviewedAt, active: $active, skills: $skills)';
}


}

/// @nodoc
abstract mixin class _$MentorTaskDtoCopyWith<$Res> implements $MentorTaskDtoCopyWith<$Res> {
  factory _$MentorTaskDtoCopyWith(_MentorTaskDto value, $Res Function(_MentorTaskDto) _then) = __$MentorTaskDtoCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(fromJson: _text) String? title,@JsonKey(fromJson: _text) String? hashtag,@JsonKey(fromJson: _text) String? description,@JsonKey(fromJson: _int) int? karma,@JsonKey(fromJson: _int) int? bonusKarma,@JsonKey(fromJson: _date) DateTime? bonusTime, bool? variableKarma,@JsonKey(fromJson: _int) int? usageCount,@JsonKey(fromJson: _text) String? ig,@JsonKey(fromJson: _text) String? type,@JsonKey(fromJson: _text) String? level,@JsonKey(fromJson: _text) String? approvalStatus,@JsonKey(fromJson: _text) String? rejectionReason,@JsonKey(fromJson: _date) DateTime? createdAt,@JsonKey(fromJson: _date) DateTime? reviewedAt, bool? active, List<dynamic>? skills
});




}
/// @nodoc
class __$MentorTaskDtoCopyWithImpl<$Res>
    implements _$MentorTaskDtoCopyWith<$Res> {
  __$MentorTaskDtoCopyWithImpl(this._self, this._then);

  final _MentorTaskDto _self;
  final $Res Function(_MentorTaskDto) _then;

/// Create a copy of MentorTaskDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = freezed,Object? hashtag = freezed,Object? description = freezed,Object? karma = freezed,Object? bonusKarma = freezed,Object? bonusTime = freezed,Object? variableKarma = freezed,Object? usageCount = freezed,Object? ig = freezed,Object? type = freezed,Object? level = freezed,Object? approvalStatus = freezed,Object? rejectionReason = freezed,Object? createdAt = freezed,Object? reviewedAt = freezed,Object? active = freezed,Object? skills = freezed,}) {
  return _then(_MentorTaskDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,hashtag: freezed == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,karma: freezed == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as int?,bonusKarma: freezed == bonusKarma ? _self.bonusKarma : bonusKarma // ignore: cast_nullable_to_non_nullable
as int?,bonusTime: freezed == bonusTime ? _self.bonusTime : bonusTime // ignore: cast_nullable_to_non_nullable
as DateTime?,variableKarma: freezed == variableKarma ? _self.variableKarma : variableKarma // ignore: cast_nullable_to_non_nullable
as bool?,usageCount: freezed == usageCount ? _self.usageCount : usageCount // ignore: cast_nullable_to_non_nullable
as int?,ig: freezed == ig ? _self.ig : ig // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String?,approvalStatus: freezed == approvalStatus ? _self.approvalStatus : approvalStatus // ignore: cast_nullable_to_non_nullable
as String?,rejectionReason: freezed == rejectionReason ? _self.rejectionReason : rejectionReason // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,skills: freezed == skills ? _self._skills : skills // ignore: cast_nullable_to_non_nullable
as List<dynamic>?,
  ));
}


}

// dart format on
