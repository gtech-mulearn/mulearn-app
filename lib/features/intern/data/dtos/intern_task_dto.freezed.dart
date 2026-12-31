// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intern_task_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InternTaskDto {

 String get id;@JsonKey(fromJson: textOrNull) String? get title;@JsonKey(fromJson: textOrNull) String? get description;@JsonKey(fromJson: textOrNull) String? get acceptanceCriteria;@JsonKey(fromJson: textOrNull) String? get hashtag;@JsonKey(fromJson: textOrNull) String? get category;@JsonKey(fromJson: textOrNull) String? get complexity;@JsonKey(fromJson: textOrNull) String? get status;@JsonKey(fromJson: tryParseDay) DateTime? get deadline; InternTeamDto? get team;@JsonKey(fromJson: textOrNull) String? get remark;@JsonKey(fromJson: textOrNull) String? get createdByName;@JsonKey(fromJson: instantOrNull) DateTime? get createdAt;@JsonKey(fromJson: instantOrNull) DateTime? get updatedAt;@JsonKey(fromJson: textOrNull) String? get outputLink;@JsonKey(fromJson: instantOrNull) DateTime? get submittedAt;@JsonKey(fromJson: intOrNull) int? get daysLate;@JsonKey(fromJson: textOrNull) String? get lateReason;/// ACCEPTED or NOT_ACCEPTED.
@JsonKey(fromJson: textOrNull) String? get lateReasonStatus;@JsonKey(fromJson: isTrue) bool get lateReasonRequired;@JsonKey(fromJson: isTrue) bool get isVerified;@JsonKey(fromJson: textOrNull) String? get appraisalStatus;@JsonKey(fromJson: intOrNull) int? get pendingKarma;@JsonKey(fromJson: intOrNull) int? get karmaAwarded; TaskAppraisalDto? get appraisal;
/// Create a copy of InternTaskDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InternTaskDtoCopyWith<InternTaskDto> get copyWith => _$InternTaskDtoCopyWithImpl<InternTaskDto>(this as InternTaskDto, _$identity);

  /// Serializes this InternTaskDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InternTaskDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InternTaskDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.acceptanceCriteria, _this.acceptanceCriteria) || other.acceptanceCriteria == _this.acceptanceCriteria)&&(identical(other.hashtag, _this.hashtag) || other.hashtag == _this.hashtag)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.complexity, _this.complexity) || other.complexity == _this.complexity)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.deadline, _this.deadline) || other.deadline == _this.deadline)&&(identical(other.team, _this.team) || other.team == _this.team)&&(identical(other.remark, _this.remark) || other.remark == _this.remark)&&(identical(other.createdByName, _this.createdByName) || other.createdByName == _this.createdByName)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.outputLink, _this.outputLink) || other.outputLink == _this.outputLink)&&(identical(other.submittedAt, _this.submittedAt) || other.submittedAt == _this.submittedAt)&&(identical(other.daysLate, _this.daysLate) || other.daysLate == _this.daysLate)&&(identical(other.lateReason, _this.lateReason) || other.lateReason == _this.lateReason)&&(identical(other.lateReasonStatus, _this.lateReasonStatus) || other.lateReasonStatus == _this.lateReasonStatus)&&(identical(other.lateReasonRequired, _this.lateReasonRequired) || other.lateReasonRequired == _this.lateReasonRequired)&&(identical(other.isVerified, _this.isVerified) || other.isVerified == _this.isVerified)&&(identical(other.appraisalStatus, _this.appraisalStatus) || other.appraisalStatus == _this.appraisalStatus)&&(identical(other.pendingKarma, _this.pendingKarma) || other.pendingKarma == _this.pendingKarma)&&(identical(other.karmaAwarded, _this.karmaAwarded) || other.karmaAwarded == _this.karmaAwarded)&&(identical(other.appraisal, _this.appraisal) || other.appraisal == _this.appraisal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InternTaskDto;
  return Object.hashAll([runtimeType,_this.id,_this.title,_this.description,_this.acceptanceCriteria,_this.hashtag,_this.category,_this.complexity,_this.status,_this.deadline,_this.team,_this.remark,_this.createdByName,_this.createdAt,_this.updatedAt,_this.outputLink,_this.submittedAt,_this.daysLate,_this.lateReason,_this.lateReasonStatus,_this.lateReasonRequired,_this.isVerified,_this.appraisalStatus,_this.pendingKarma,_this.karmaAwarded,_this.appraisal]);
}

@override
String toString() {
  final _this = this as InternTaskDto;
  return 'InternTaskDto(id: ${_this.id}, title: ${_this.title}, description: ${_this.description}, acceptanceCriteria: ${_this.acceptanceCriteria}, hashtag: ${_this.hashtag}, category: ${_this.category}, complexity: ${_this.complexity}, status: ${_this.status}, deadline: ${_this.deadline}, team: ${_this.team}, remark: ${_this.remark}, createdByName: ${_this.createdByName}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, outputLink: ${_this.outputLink}, submittedAt: ${_this.submittedAt}, daysLate: ${_this.daysLate}, lateReason: ${_this.lateReason}, lateReasonStatus: ${_this.lateReasonStatus}, lateReasonRequired: ${_this.lateReasonRequired}, isVerified: ${_this.isVerified}, appraisalStatus: ${_this.appraisalStatus}, pendingKarma: ${_this.pendingKarma}, karmaAwarded: ${_this.karmaAwarded}, appraisal: ${_this.appraisal})';
}


}

/// @nodoc
abstract mixin class $InternTaskDtoCopyWith<$Res>  {
  factory $InternTaskDtoCopyWith(InternTaskDto value, $Res Function(InternTaskDto) _then) = _$InternTaskDtoCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(fromJson: textOrNull) String? title,@JsonKey(fromJson: textOrNull) String? description,@JsonKey(fromJson: textOrNull) String? acceptanceCriteria,@JsonKey(fromJson: textOrNull) String? hashtag,@JsonKey(fromJson: textOrNull) String? category,@JsonKey(fromJson: textOrNull) String? complexity,@JsonKey(fromJson: textOrNull) String? status,@JsonKey(fromJson: tryParseDay) DateTime? deadline, InternTeamDto? team,@JsonKey(fromJson: textOrNull) String? remark,@JsonKey(fromJson: textOrNull) String? createdByName,@JsonKey(fromJson: instantOrNull) DateTime? createdAt,@JsonKey(fromJson: instantOrNull) DateTime? updatedAt,@JsonKey(fromJson: textOrNull) String? outputLink,@JsonKey(fromJson: instantOrNull) DateTime? submittedAt,@JsonKey(fromJson: intOrNull) int? daysLate,@JsonKey(fromJson: textOrNull) String? lateReason,@JsonKey(fromJson: textOrNull) String? lateReasonStatus,@JsonKey(fromJson: isTrue) bool lateReasonRequired,@JsonKey(fromJson: isTrue) bool isVerified,@JsonKey(fromJson: textOrNull) String? appraisalStatus,@JsonKey(fromJson: intOrNull) int? pendingKarma,@JsonKey(fromJson: intOrNull) int? karmaAwarded, TaskAppraisalDto? appraisal
});


$InternTeamDtoCopyWith<$Res>? get team;$TaskAppraisalDtoCopyWith<$Res>? get appraisal;

}
/// @nodoc
class _$InternTaskDtoCopyWithImpl<$Res>
    implements $InternTaskDtoCopyWith<$Res> {
  _$InternTaskDtoCopyWithImpl(this._self, this._then);

  final InternTaskDto _self;
  final $Res Function(InternTaskDto) _then;

/// Create a copy of InternTaskDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = freezed,Object? description = freezed,Object? acceptanceCriteria = freezed,Object? hashtag = freezed,Object? category = freezed,Object? complexity = freezed,Object? status = freezed,Object? deadline = freezed,Object? team = freezed,Object? remark = freezed,Object? createdByName = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? outputLink = freezed,Object? submittedAt = freezed,Object? daysLate = freezed,Object? lateReason = freezed,Object? lateReasonStatus = freezed,Object? lateReasonRequired = null,Object? isVerified = null,Object? appraisalStatus = freezed,Object? pendingKarma = freezed,Object? karmaAwarded = freezed,Object? appraisal = freezed,}) {
  return _then(InternTaskDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,acceptanceCriteria: freezed == acceptanceCriteria ? _self.acceptanceCriteria : acceptanceCriteria // ignore: cast_nullable_to_non_nullable
as String?,hashtag: freezed == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,complexity: freezed == complexity ? _self.complexity : complexity // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeamDto?,remark: freezed == remark ? _self.remark : remark // ignore: cast_nullable_to_non_nullable
as String?,createdByName: freezed == createdByName ? _self.createdByName : createdByName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,outputLink: freezed == outputLink ? _self.outputLink : outputLink // ignore: cast_nullable_to_non_nullable
as String?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,daysLate: freezed == daysLate ? _self.daysLate : daysLate // ignore: cast_nullable_to_non_nullable
as int?,lateReason: freezed == lateReason ? _self.lateReason : lateReason // ignore: cast_nullable_to_non_nullable
as String?,lateReasonStatus: freezed == lateReasonStatus ? _self.lateReasonStatus : lateReasonStatus // ignore: cast_nullable_to_non_nullable
as String?,lateReasonRequired: null == lateReasonRequired ? _self.lateReasonRequired : lateReasonRequired // ignore: cast_nullable_to_non_nullable
as bool,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,appraisalStatus: freezed == appraisalStatus ? _self.appraisalStatus : appraisalStatus // ignore: cast_nullable_to_non_nullable
as String?,pendingKarma: freezed == pendingKarma ? _self.pendingKarma : pendingKarma // ignore: cast_nullable_to_non_nullable
as int?,karmaAwarded: freezed == karmaAwarded ? _self.karmaAwarded : karmaAwarded // ignore: cast_nullable_to_non_nullable
as int?,appraisal: freezed == appraisal ? _self.appraisal : appraisal // ignore: cast_nullable_to_non_nullable
as TaskAppraisalDto?,
  ));
}
/// Create a copy of InternTaskDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InternTeamDtoCopyWith<$Res>? get team {
    if (_self.team == null) {
    return null;
  }

  return $InternTeamDtoCopyWith<$Res>(_self.team!, (value) {
    return _then(_self.copyWith(team: value));
  });
}/// Create a copy of InternTaskDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TaskAppraisalDtoCopyWith<$Res>? get appraisal {
    if (_self.appraisal == null) {
    return null;
  }

  return $TaskAppraisalDtoCopyWith<$Res>(_self.appraisal!, (value) {
    return _then(_self.copyWith(appraisal: value));
  });
}
}


/// Adds pattern-matching-related methods to [InternTaskDto].
extension InternTaskDtoPatterns on InternTaskDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InternTaskDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InternTaskDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InternTaskDto value)  $default,){
final _that = this;
switch (_that) {
case _InternTaskDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InternTaskDto value)?  $default,){
final _that = this;
switch (_that) {
case _InternTaskDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: textOrNull)  String? title, @JsonKey(fromJson: textOrNull)  String? description, @JsonKey(fromJson: textOrNull)  String? acceptanceCriteria, @JsonKey(fromJson: textOrNull)  String? hashtag, @JsonKey(fromJson: textOrNull)  String? category, @JsonKey(fromJson: textOrNull)  String? complexity, @JsonKey(fromJson: textOrNull)  String? status, @JsonKey(fromJson: tryParseDay)  DateTime? deadline,  InternTeamDto? team, @JsonKey(fromJson: textOrNull)  String? remark, @JsonKey(fromJson: textOrNull)  String? createdByName, @JsonKey(fromJson: instantOrNull)  DateTime? createdAt, @JsonKey(fromJson: instantOrNull)  DateTime? updatedAt, @JsonKey(fromJson: textOrNull)  String? outputLink, @JsonKey(fromJson: instantOrNull)  DateTime? submittedAt, @JsonKey(fromJson: intOrNull)  int? daysLate, @JsonKey(fromJson: textOrNull)  String? lateReason, @JsonKey(fromJson: textOrNull)  String? lateReasonStatus, @JsonKey(fromJson: isTrue)  bool lateReasonRequired, @JsonKey(fromJson: isTrue)  bool isVerified, @JsonKey(fromJson: textOrNull)  String? appraisalStatus, @JsonKey(fromJson: intOrNull)  int? pendingKarma, @JsonKey(fromJson: intOrNull)  int? karmaAwarded,  TaskAppraisalDto? appraisal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InternTaskDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.acceptanceCriteria,_that.hashtag,_that.category,_that.complexity,_that.status,_that.deadline,_that.team,_that.remark,_that.createdByName,_that.createdAt,_that.updatedAt,_that.outputLink,_that.submittedAt,_that.daysLate,_that.lateReason,_that.lateReasonStatus,_that.lateReasonRequired,_that.isVerified,_that.appraisalStatus,_that.pendingKarma,_that.karmaAwarded,_that.appraisal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: textOrNull)  String? title, @JsonKey(fromJson: textOrNull)  String? description, @JsonKey(fromJson: textOrNull)  String? acceptanceCriteria, @JsonKey(fromJson: textOrNull)  String? hashtag, @JsonKey(fromJson: textOrNull)  String? category, @JsonKey(fromJson: textOrNull)  String? complexity, @JsonKey(fromJson: textOrNull)  String? status, @JsonKey(fromJson: tryParseDay)  DateTime? deadline,  InternTeamDto? team, @JsonKey(fromJson: textOrNull)  String? remark, @JsonKey(fromJson: textOrNull)  String? createdByName, @JsonKey(fromJson: instantOrNull)  DateTime? createdAt, @JsonKey(fromJson: instantOrNull)  DateTime? updatedAt, @JsonKey(fromJson: textOrNull)  String? outputLink, @JsonKey(fromJson: instantOrNull)  DateTime? submittedAt, @JsonKey(fromJson: intOrNull)  int? daysLate, @JsonKey(fromJson: textOrNull)  String? lateReason, @JsonKey(fromJson: textOrNull)  String? lateReasonStatus, @JsonKey(fromJson: isTrue)  bool lateReasonRequired, @JsonKey(fromJson: isTrue)  bool isVerified, @JsonKey(fromJson: textOrNull)  String? appraisalStatus, @JsonKey(fromJson: intOrNull)  int? pendingKarma, @JsonKey(fromJson: intOrNull)  int? karmaAwarded,  TaskAppraisalDto? appraisal)  $default,) {final _that = this;
switch (_that) {
case _InternTaskDto():
return $default(_that.id,_that.title,_that.description,_that.acceptanceCriteria,_that.hashtag,_that.category,_that.complexity,_that.status,_that.deadline,_that.team,_that.remark,_that.createdByName,_that.createdAt,_that.updatedAt,_that.outputLink,_that.submittedAt,_that.daysLate,_that.lateReason,_that.lateReasonStatus,_that.lateReasonRequired,_that.isVerified,_that.appraisalStatus,_that.pendingKarma,_that.karmaAwarded,_that.appraisal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(fromJson: textOrNull)  String? title, @JsonKey(fromJson: textOrNull)  String? description, @JsonKey(fromJson: textOrNull)  String? acceptanceCriteria, @JsonKey(fromJson: textOrNull)  String? hashtag, @JsonKey(fromJson: textOrNull)  String? category, @JsonKey(fromJson: textOrNull)  String? complexity, @JsonKey(fromJson: textOrNull)  String? status, @JsonKey(fromJson: tryParseDay)  DateTime? deadline,  InternTeamDto? team, @JsonKey(fromJson: textOrNull)  String? remark, @JsonKey(fromJson: textOrNull)  String? createdByName, @JsonKey(fromJson: instantOrNull)  DateTime? createdAt, @JsonKey(fromJson: instantOrNull)  DateTime? updatedAt, @JsonKey(fromJson: textOrNull)  String? outputLink, @JsonKey(fromJson: instantOrNull)  DateTime? submittedAt, @JsonKey(fromJson: intOrNull)  int? daysLate, @JsonKey(fromJson: textOrNull)  String? lateReason, @JsonKey(fromJson: textOrNull)  String? lateReasonStatus, @JsonKey(fromJson: isTrue)  bool lateReasonRequired, @JsonKey(fromJson: isTrue)  bool isVerified, @JsonKey(fromJson: textOrNull)  String? appraisalStatus, @JsonKey(fromJson: intOrNull)  int? pendingKarma, @JsonKey(fromJson: intOrNull)  int? karmaAwarded,  TaskAppraisalDto? appraisal)?  $default,) {final _that = this;
switch (_that) {
case _InternTaskDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.acceptanceCriteria,_that.hashtag,_that.category,_that.complexity,_that.status,_that.deadline,_that.team,_that.remark,_that.createdByName,_that.createdAt,_that.updatedAt,_that.outputLink,_that.submittedAt,_that.daysLate,_that.lateReason,_that.lateReasonStatus,_that.lateReasonRequired,_that.isVerified,_that.appraisalStatus,_that.pendingKarma,_that.karmaAwarded,_that.appraisal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InternTaskDto extends InternTaskDto {
  const _InternTaskDto({required this.id, @JsonKey(fromJson: textOrNull) this.title, @JsonKey(fromJson: textOrNull) this.description, @JsonKey(fromJson: textOrNull) this.acceptanceCriteria, @JsonKey(fromJson: textOrNull) this.hashtag, @JsonKey(fromJson: textOrNull) this.category, @JsonKey(fromJson: textOrNull) this.complexity, @JsonKey(fromJson: textOrNull) this.status, @JsonKey(fromJson: tryParseDay) this.deadline, this.team, @JsonKey(fromJson: textOrNull) this.remark, @JsonKey(fromJson: textOrNull) this.createdByName, @JsonKey(fromJson: instantOrNull) this.createdAt, @JsonKey(fromJson: instantOrNull) this.updatedAt, @JsonKey(fromJson: textOrNull) this.outputLink, @JsonKey(fromJson: instantOrNull) this.submittedAt, @JsonKey(fromJson: intOrNull) this.daysLate, @JsonKey(fromJson: textOrNull) this.lateReason, @JsonKey(fromJson: textOrNull) this.lateReasonStatus, @JsonKey(fromJson: isTrue) this.lateReasonRequired = false, @JsonKey(fromJson: isTrue) this.isVerified = false, @JsonKey(fromJson: textOrNull) this.appraisalStatus, @JsonKey(fromJson: intOrNull) this.pendingKarma, @JsonKey(fromJson: intOrNull) this.karmaAwarded, this.appraisal}): super._();
  factory _InternTaskDto.fromJson(Map<String, dynamic> json) => _$InternTaskDtoFromJson(json);

@override final  String id;
@override@JsonKey(fromJson: textOrNull) final  String? title;
@override@JsonKey(fromJson: textOrNull) final  String? description;
@override@JsonKey(fromJson: textOrNull) final  String? acceptanceCriteria;
@override@JsonKey(fromJson: textOrNull) final  String? hashtag;
@override@JsonKey(fromJson: textOrNull) final  String? category;
@override@JsonKey(fromJson: textOrNull) final  String? complexity;
@override@JsonKey(fromJson: textOrNull) final  String? status;
@override@JsonKey(fromJson: tryParseDay) final  DateTime? deadline;
@override final  InternTeamDto? team;
@override@JsonKey(fromJson: textOrNull) final  String? remark;
@override@JsonKey(fromJson: textOrNull) final  String? createdByName;
@override@JsonKey(fromJson: instantOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: instantOrNull) final  DateTime? updatedAt;
@override@JsonKey(fromJson: textOrNull) final  String? outputLink;
@override@JsonKey(fromJson: instantOrNull) final  DateTime? submittedAt;
@override@JsonKey(fromJson: intOrNull) final  int? daysLate;
@override@JsonKey(fromJson: textOrNull) final  String? lateReason;
/// ACCEPTED or NOT_ACCEPTED.
@override@JsonKey(fromJson: textOrNull) final  String? lateReasonStatus;
@override@JsonKey(fromJson: isTrue) final  bool lateReasonRequired;
@override@JsonKey(fromJson: isTrue) final  bool isVerified;
@override@JsonKey(fromJson: textOrNull) final  String? appraisalStatus;
@override@JsonKey(fromJson: intOrNull) final  int? pendingKarma;
@override@JsonKey(fromJson: intOrNull) final  int? karmaAwarded;
@override final  TaskAppraisalDto? appraisal;

/// Create a copy of InternTaskDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InternTaskDtoCopyWith<_InternTaskDto> get copyWith => __$InternTaskDtoCopyWithImpl<_InternTaskDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InternTaskDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InternTaskDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.acceptanceCriteria, acceptanceCriteria) || other.acceptanceCriteria == acceptanceCriteria)&&(identical(other.hashtag, hashtag) || other.hashtag == hashtag)&&(identical(other.category, category) || other.category == category)&&(identical(other.complexity, complexity) || other.complexity == complexity)&&(identical(other.status, status) || other.status == status)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&(identical(other.team, team) || other.team == team)&&(identical(other.remark, remark) || other.remark == remark)&&(identical(other.createdByName, createdByName) || other.createdByName == createdByName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.outputLink, outputLink) || other.outputLink == outputLink)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.daysLate, daysLate) || other.daysLate == daysLate)&&(identical(other.lateReason, lateReason) || other.lateReason == lateReason)&&(identical(other.lateReasonStatus, lateReasonStatus) || other.lateReasonStatus == lateReasonStatus)&&(identical(other.lateReasonRequired, lateReasonRequired) || other.lateReasonRequired == lateReasonRequired)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.appraisalStatus, appraisalStatus) || other.appraisalStatus == appraisalStatus)&&(identical(other.pendingKarma, pendingKarma) || other.pendingKarma == pendingKarma)&&(identical(other.karmaAwarded, karmaAwarded) || other.karmaAwarded == karmaAwarded)&&(identical(other.appraisal, appraisal) || other.appraisal == appraisal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,title,description,acceptanceCriteria,hashtag,category,complexity,status,deadline,team,remark,createdByName,createdAt,updatedAt,outputLink,submittedAt,daysLate,lateReason,lateReasonStatus,lateReasonRequired,isVerified,appraisalStatus,pendingKarma,karmaAwarded,appraisal]);
}

@override
String toString() {
    return 'InternTaskDto(id: $id, title: $title, description: $description, acceptanceCriteria: $acceptanceCriteria, hashtag: $hashtag, category: $category, complexity: $complexity, status: $status, deadline: $deadline, team: $team, remark: $remark, createdByName: $createdByName, createdAt: $createdAt, updatedAt: $updatedAt, outputLink: $outputLink, submittedAt: $submittedAt, daysLate: $daysLate, lateReason: $lateReason, lateReasonStatus: $lateReasonStatus, lateReasonRequired: $lateReasonRequired, isVerified: $isVerified, appraisalStatus: $appraisalStatus, pendingKarma: $pendingKarma, karmaAwarded: $karmaAwarded, appraisal: $appraisal)';
}


}

/// @nodoc
abstract mixin class _$InternTaskDtoCopyWith<$Res> implements $InternTaskDtoCopyWith<$Res> {
  factory _$InternTaskDtoCopyWith(_InternTaskDto value, $Res Function(_InternTaskDto) _then) = __$InternTaskDtoCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(fromJson: textOrNull) String? title,@JsonKey(fromJson: textOrNull) String? description,@JsonKey(fromJson: textOrNull) String? acceptanceCriteria,@JsonKey(fromJson: textOrNull) String? hashtag,@JsonKey(fromJson: textOrNull) String? category,@JsonKey(fromJson: textOrNull) String? complexity,@JsonKey(fromJson: textOrNull) String? status,@JsonKey(fromJson: tryParseDay) DateTime? deadline, InternTeamDto? team,@JsonKey(fromJson: textOrNull) String? remark,@JsonKey(fromJson: textOrNull) String? createdByName,@JsonKey(fromJson: instantOrNull) DateTime? createdAt,@JsonKey(fromJson: instantOrNull) DateTime? updatedAt,@JsonKey(fromJson: textOrNull) String? outputLink,@JsonKey(fromJson: instantOrNull) DateTime? submittedAt,@JsonKey(fromJson: intOrNull) int? daysLate,@JsonKey(fromJson: textOrNull) String? lateReason,@JsonKey(fromJson: textOrNull) String? lateReasonStatus,@JsonKey(fromJson: isTrue) bool lateReasonRequired,@JsonKey(fromJson: isTrue) bool isVerified,@JsonKey(fromJson: textOrNull) String? appraisalStatus,@JsonKey(fromJson: intOrNull) int? pendingKarma,@JsonKey(fromJson: intOrNull) int? karmaAwarded, TaskAppraisalDto? appraisal
});


@override $InternTeamDtoCopyWith<$Res>? get team;@override $TaskAppraisalDtoCopyWith<$Res>? get appraisal;

}
/// @nodoc
class __$InternTaskDtoCopyWithImpl<$Res>
    implements _$InternTaskDtoCopyWith<$Res> {
  __$InternTaskDtoCopyWithImpl(this._self, this._then);

  final _InternTaskDto _self;
  final $Res Function(_InternTaskDto) _then;

/// Create a copy of InternTaskDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = freezed,Object? description = freezed,Object? acceptanceCriteria = freezed,Object? hashtag = freezed,Object? category = freezed,Object? complexity = freezed,Object? status = freezed,Object? deadline = freezed,Object? team = freezed,Object? remark = freezed,Object? createdByName = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? outputLink = freezed,Object? submittedAt = freezed,Object? daysLate = freezed,Object? lateReason = freezed,Object? lateReasonStatus = freezed,Object? lateReasonRequired = null,Object? isVerified = null,Object? appraisalStatus = freezed,Object? pendingKarma = freezed,Object? karmaAwarded = freezed,Object? appraisal = freezed,}) {
  return _then(_InternTaskDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,acceptanceCriteria: freezed == acceptanceCriteria ? _self.acceptanceCriteria : acceptanceCriteria // ignore: cast_nullable_to_non_nullable
as String?,hashtag: freezed == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,complexity: freezed == complexity ? _self.complexity : complexity // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeamDto?,remark: freezed == remark ? _self.remark : remark // ignore: cast_nullable_to_non_nullable
as String?,createdByName: freezed == createdByName ? _self.createdByName : createdByName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,outputLink: freezed == outputLink ? _self.outputLink : outputLink // ignore: cast_nullable_to_non_nullable
as String?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,daysLate: freezed == daysLate ? _self.daysLate : daysLate // ignore: cast_nullable_to_non_nullable
as int?,lateReason: freezed == lateReason ? _self.lateReason : lateReason // ignore: cast_nullable_to_non_nullable
as String?,lateReasonStatus: freezed == lateReasonStatus ? _self.lateReasonStatus : lateReasonStatus // ignore: cast_nullable_to_non_nullable
as String?,lateReasonRequired: null == lateReasonRequired ? _self.lateReasonRequired : lateReasonRequired // ignore: cast_nullable_to_non_nullable
as bool,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,appraisalStatus: freezed == appraisalStatus ? _self.appraisalStatus : appraisalStatus // ignore: cast_nullable_to_non_nullable
as String?,pendingKarma: freezed == pendingKarma ? _self.pendingKarma : pendingKarma // ignore: cast_nullable_to_non_nullable
as int?,karmaAwarded: freezed == karmaAwarded ? _self.karmaAwarded : karmaAwarded // ignore: cast_nullable_to_non_nullable
as int?,appraisal: freezed == appraisal ? _self.appraisal : appraisal // ignore: cast_nullable_to_non_nullable
as TaskAppraisalDto?,
  ));
}

/// Create a copy of InternTaskDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InternTeamDtoCopyWith<$Res>? get team {
    if (_self.team == null) {
    return null;
  }

  return $InternTeamDtoCopyWith<$Res>(_self.team!, (value) {
    return _then(_self.copyWith(team: value));
  });
}/// Create a copy of InternTaskDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TaskAppraisalDtoCopyWith<$Res>? get appraisal {
    if (_self.appraisal == null) {
    return null;
  }

  return $TaskAppraisalDtoCopyWith<$Res>(_self.appraisal!, (value) {
    return _then(_self.copyWith(appraisal: value));
  });
}
}

// dart format on
