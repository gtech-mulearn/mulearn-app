// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intern_task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InternTask {

 String get id; String get title; String? get description;/// What the task has to do to count as done.
 String? get acceptanceCriteria; String? get hashtag; String? get category;/// Null for one the app doesn't know, like [status] and
/// [appraisalStatus].
 TaskComplexity? get complexity; InternTaskStatus? get status;/// The last day to submit it in time, in India.
 DateTime? get deadline;/// The team it belongs to: also an earlier one. Null for a task from
/// before there were teams.
 InternTeam? get team;/// What the Lead wrote about it, when they sent it back for example.
 String? get remark; String? get createdByName; DateTime? get createdAt;/// When anything about it changed last.
 DateTime? get updatedAt;/// The link to the work.
 String? get outputLink;/// When it was submitted first. It stays when the Lead sends it back.
 DateTime? get submittedAt;/// How late [submittedAt] was, without days of approved leave.
 int get daysLate; String? get lateReason;/// The Lead's answer to [lateReason]; null while there is none.
 bool? get lateReasonAccepted;/// Submitting it today needs a reason for the delay.
 bool get lateReasonRequired;/// By the Lead. Nothing about it can be changed after that.
 bool get isVerified; AppraisalStatus? get appraisalStatus;/// What it brings if the Appraiser agrees with the Lead; null when
/// nothing waits for that.
 int? get pendingKarma; int get karmaAwarded; TaskAppraisal? get appraisal;
/// Create a copy of InternTask
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InternTaskCopyWith<InternTask> get copyWith => _$InternTaskCopyWithImpl<InternTask>(this as InternTask, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InternTask;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InternTask&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.acceptanceCriteria, _this.acceptanceCriteria) || other.acceptanceCriteria == _this.acceptanceCriteria)&&(identical(other.hashtag, _this.hashtag) || other.hashtag == _this.hashtag)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.complexity, _this.complexity) || other.complexity == _this.complexity)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.deadline, _this.deadline) || other.deadline == _this.deadline)&&(identical(other.team, _this.team) || other.team == _this.team)&&(identical(other.remark, _this.remark) || other.remark == _this.remark)&&(identical(other.createdByName, _this.createdByName) || other.createdByName == _this.createdByName)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.outputLink, _this.outputLink) || other.outputLink == _this.outputLink)&&(identical(other.submittedAt, _this.submittedAt) || other.submittedAt == _this.submittedAt)&&(identical(other.daysLate, _this.daysLate) || other.daysLate == _this.daysLate)&&(identical(other.lateReason, _this.lateReason) || other.lateReason == _this.lateReason)&&(identical(other.lateReasonAccepted, _this.lateReasonAccepted) || other.lateReasonAccepted == _this.lateReasonAccepted)&&(identical(other.lateReasonRequired, _this.lateReasonRequired) || other.lateReasonRequired == _this.lateReasonRequired)&&(identical(other.isVerified, _this.isVerified) || other.isVerified == _this.isVerified)&&(identical(other.appraisalStatus, _this.appraisalStatus) || other.appraisalStatus == _this.appraisalStatus)&&(identical(other.pendingKarma, _this.pendingKarma) || other.pendingKarma == _this.pendingKarma)&&(identical(other.karmaAwarded, _this.karmaAwarded) || other.karmaAwarded == _this.karmaAwarded)&&(identical(other.appraisal, _this.appraisal) || other.appraisal == _this.appraisal));
}


@override
int get hashCode {
  final _this = this as InternTask;
  return Object.hashAll([runtimeType,_this.id,_this.title,_this.description,_this.acceptanceCriteria,_this.hashtag,_this.category,_this.complexity,_this.status,_this.deadline,_this.team,_this.remark,_this.createdByName,_this.createdAt,_this.updatedAt,_this.outputLink,_this.submittedAt,_this.daysLate,_this.lateReason,_this.lateReasonAccepted,_this.lateReasonRequired,_this.isVerified,_this.appraisalStatus,_this.pendingKarma,_this.karmaAwarded,_this.appraisal]);
}

@override
String toString() {
  final _this = this as InternTask;
  return 'InternTask(id: ${_this.id}, title: ${_this.title}, description: ${_this.description}, acceptanceCriteria: ${_this.acceptanceCriteria}, hashtag: ${_this.hashtag}, category: ${_this.category}, complexity: ${_this.complexity}, status: ${_this.status}, deadline: ${_this.deadline}, team: ${_this.team}, remark: ${_this.remark}, createdByName: ${_this.createdByName}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, outputLink: ${_this.outputLink}, submittedAt: ${_this.submittedAt}, daysLate: ${_this.daysLate}, lateReason: ${_this.lateReason}, lateReasonAccepted: ${_this.lateReasonAccepted}, lateReasonRequired: ${_this.lateReasonRequired}, isVerified: ${_this.isVerified}, appraisalStatus: ${_this.appraisalStatus}, pendingKarma: ${_this.pendingKarma}, karmaAwarded: ${_this.karmaAwarded}, appraisal: ${_this.appraisal})';
}


}

/// @nodoc
abstract mixin class $InternTaskCopyWith<$Res>  {
  factory $InternTaskCopyWith(InternTask value, $Res Function(InternTask) _then) = _$InternTaskCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? description, String? acceptanceCriteria, String? hashtag, String? category, TaskComplexity? complexity, InternTaskStatus? status, DateTime? deadline, InternTeam? team, String? remark, String? createdByName, DateTime? createdAt, DateTime? updatedAt, String? outputLink, DateTime? submittedAt, int daysLate, String? lateReason, bool? lateReasonAccepted, bool lateReasonRequired, bool isVerified, AppraisalStatus? appraisalStatus, int? pendingKarma, int karmaAwarded, TaskAppraisal? appraisal
});


$InternTeamCopyWith<$Res>? get team;$TaskAppraisalCopyWith<$Res>? get appraisal;

}
/// @nodoc
class _$InternTaskCopyWithImpl<$Res>
    implements $InternTaskCopyWith<$Res> {
  _$InternTaskCopyWithImpl(this._self, this._then);

  final InternTask _self;
  final $Res Function(InternTask) _then;

/// Create a copy of InternTask
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? acceptanceCriteria = freezed,Object? hashtag = freezed,Object? category = freezed,Object? complexity = freezed,Object? status = freezed,Object? deadline = freezed,Object? team = freezed,Object? remark = freezed,Object? createdByName = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? outputLink = freezed,Object? submittedAt = freezed,Object? daysLate = null,Object? lateReason = freezed,Object? lateReasonAccepted = freezed,Object? lateReasonRequired = null,Object? isVerified = null,Object? appraisalStatus = freezed,Object? pendingKarma = freezed,Object? karmaAwarded = null,Object? appraisal = freezed,}) {
  return _then(InternTask(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,acceptanceCriteria: freezed == acceptanceCriteria ? _self.acceptanceCriteria : acceptanceCriteria // ignore: cast_nullable_to_non_nullable
as String?,hashtag: freezed == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,complexity: freezed == complexity ? _self.complexity : complexity // ignore: cast_nullable_to_non_nullable
as TaskComplexity?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InternTaskStatus?,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeam?,remark: freezed == remark ? _self.remark : remark // ignore: cast_nullable_to_non_nullable
as String?,createdByName: freezed == createdByName ? _self.createdByName : createdByName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,outputLink: freezed == outputLink ? _self.outputLink : outputLink // ignore: cast_nullable_to_non_nullable
as String?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,daysLate: null == daysLate ? _self.daysLate : daysLate // ignore: cast_nullable_to_non_nullable
as int,lateReason: freezed == lateReason ? _self.lateReason : lateReason // ignore: cast_nullable_to_non_nullable
as String?,lateReasonAccepted: freezed == lateReasonAccepted ? _self.lateReasonAccepted : lateReasonAccepted // ignore: cast_nullable_to_non_nullable
as bool?,lateReasonRequired: null == lateReasonRequired ? _self.lateReasonRequired : lateReasonRequired // ignore: cast_nullable_to_non_nullable
as bool,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,appraisalStatus: freezed == appraisalStatus ? _self.appraisalStatus : appraisalStatus // ignore: cast_nullable_to_non_nullable
as AppraisalStatus?,pendingKarma: freezed == pendingKarma ? _self.pendingKarma : pendingKarma // ignore: cast_nullable_to_non_nullable
as int?,karmaAwarded: null == karmaAwarded ? _self.karmaAwarded : karmaAwarded // ignore: cast_nullable_to_non_nullable
as int,appraisal: freezed == appraisal ? _self.appraisal : appraisal // ignore: cast_nullable_to_non_nullable
as TaskAppraisal?,
  ));
}
/// Create a copy of InternTask
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InternTeamCopyWith<$Res>? get team {
    if (_self.team == null) {
    return null;
  }

  return $InternTeamCopyWith<$Res>(_self.team!, (value) {
    return _then(_self.copyWith(team: value));
  });
}/// Create a copy of InternTask
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TaskAppraisalCopyWith<$Res>? get appraisal {
    if (_self.appraisal == null) {
    return null;
  }

  return $TaskAppraisalCopyWith<$Res>(_self.appraisal!, (value) {
    return _then(_self.copyWith(appraisal: value));
  });
}
}


/// Adds pattern-matching-related methods to [InternTask].
extension InternTaskPatterns on InternTask {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InternTask value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InternTask() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InternTask value)  $default,){
final _that = this;
switch (_that) {
case _InternTask():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InternTask value)?  $default,){
final _that = this;
switch (_that) {
case _InternTask() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? description,  String? acceptanceCriteria,  String? hashtag,  String? category,  TaskComplexity? complexity,  InternTaskStatus? status,  DateTime? deadline,  InternTeam? team,  String? remark,  String? createdByName,  DateTime? createdAt,  DateTime? updatedAt,  String? outputLink,  DateTime? submittedAt,  int daysLate,  String? lateReason,  bool? lateReasonAccepted,  bool lateReasonRequired,  bool isVerified,  AppraisalStatus? appraisalStatus,  int? pendingKarma,  int karmaAwarded,  TaskAppraisal? appraisal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InternTask() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.acceptanceCriteria,_that.hashtag,_that.category,_that.complexity,_that.status,_that.deadline,_that.team,_that.remark,_that.createdByName,_that.createdAt,_that.updatedAt,_that.outputLink,_that.submittedAt,_that.daysLate,_that.lateReason,_that.lateReasonAccepted,_that.lateReasonRequired,_that.isVerified,_that.appraisalStatus,_that.pendingKarma,_that.karmaAwarded,_that.appraisal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? description,  String? acceptanceCriteria,  String? hashtag,  String? category,  TaskComplexity? complexity,  InternTaskStatus? status,  DateTime? deadline,  InternTeam? team,  String? remark,  String? createdByName,  DateTime? createdAt,  DateTime? updatedAt,  String? outputLink,  DateTime? submittedAt,  int daysLate,  String? lateReason,  bool? lateReasonAccepted,  bool lateReasonRequired,  bool isVerified,  AppraisalStatus? appraisalStatus,  int? pendingKarma,  int karmaAwarded,  TaskAppraisal? appraisal)  $default,) {final _that = this;
switch (_that) {
case _InternTask():
return $default(_that.id,_that.title,_that.description,_that.acceptanceCriteria,_that.hashtag,_that.category,_that.complexity,_that.status,_that.deadline,_that.team,_that.remark,_that.createdByName,_that.createdAt,_that.updatedAt,_that.outputLink,_that.submittedAt,_that.daysLate,_that.lateReason,_that.lateReasonAccepted,_that.lateReasonRequired,_that.isVerified,_that.appraisalStatus,_that.pendingKarma,_that.karmaAwarded,_that.appraisal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? description,  String? acceptanceCriteria,  String? hashtag,  String? category,  TaskComplexity? complexity,  InternTaskStatus? status,  DateTime? deadline,  InternTeam? team,  String? remark,  String? createdByName,  DateTime? createdAt,  DateTime? updatedAt,  String? outputLink,  DateTime? submittedAt,  int daysLate,  String? lateReason,  bool? lateReasonAccepted,  bool lateReasonRequired,  bool isVerified,  AppraisalStatus? appraisalStatus,  int? pendingKarma,  int karmaAwarded,  TaskAppraisal? appraisal)?  $default,) {final _that = this;
switch (_that) {
case _InternTask() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.acceptanceCriteria,_that.hashtag,_that.category,_that.complexity,_that.status,_that.deadline,_that.team,_that.remark,_that.createdByName,_that.createdAt,_that.updatedAt,_that.outputLink,_that.submittedAt,_that.daysLate,_that.lateReason,_that.lateReasonAccepted,_that.lateReasonRequired,_that.isVerified,_that.appraisalStatus,_that.pendingKarma,_that.karmaAwarded,_that.appraisal);case _:
  return null;

}
}

}

/// @nodoc


class _InternTask extends InternTask {
  const _InternTask({required this.id, required this.title, this.description, this.acceptanceCriteria, this.hashtag, this.category, this.complexity, this.status, this.deadline, this.team, this.remark, this.createdByName, this.createdAt, this.updatedAt, this.outputLink, this.submittedAt, this.daysLate = 0, this.lateReason, this.lateReasonAccepted, this.lateReasonRequired = false, this.isVerified = false, this.appraisalStatus, this.pendingKarma, this.karmaAwarded = 0, this.appraisal}): super._();
  

@override final  String id;
@override final  String title;
@override final  String? description;
/// What the task has to do to count as done.
@override final  String? acceptanceCriteria;
@override final  String? hashtag;
@override final  String? category;
/// Null for one the app doesn't know, like [status] and
/// [appraisalStatus].
@override final  TaskComplexity? complexity;
@override final  InternTaskStatus? status;
/// The last day to submit it in time, in India.
@override final  DateTime? deadline;
/// The team it belongs to: also an earlier one. Null for a task from
/// before there were teams.
@override final  InternTeam? team;
/// What the Lead wrote about it, when they sent it back for example.
@override final  String? remark;
@override final  String? createdByName;
@override final  DateTime? createdAt;
/// When anything about it changed last.
@override final  DateTime? updatedAt;
/// The link to the work.
@override final  String? outputLink;
/// When it was submitted first. It stays when the Lead sends it back.
@override final  DateTime? submittedAt;
/// How late [submittedAt] was, without days of approved leave.
@override@JsonKey() final  int daysLate;
@override final  String? lateReason;
/// The Lead's answer to [lateReason]; null while there is none.
@override final  bool? lateReasonAccepted;
/// Submitting it today needs a reason for the delay.
@override@JsonKey() final  bool lateReasonRequired;
/// By the Lead. Nothing about it can be changed after that.
@override@JsonKey() final  bool isVerified;
@override final  AppraisalStatus? appraisalStatus;
/// What it brings if the Appraiser agrees with the Lead; null when
/// nothing waits for that.
@override final  int? pendingKarma;
@override@JsonKey() final  int karmaAwarded;
@override final  TaskAppraisal? appraisal;

/// Create a copy of InternTask
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InternTaskCopyWith<_InternTask> get copyWith => __$InternTaskCopyWithImpl<_InternTask>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InternTask&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.acceptanceCriteria, acceptanceCriteria) || other.acceptanceCriteria == acceptanceCriteria)&&(identical(other.hashtag, hashtag) || other.hashtag == hashtag)&&(identical(other.category, category) || other.category == category)&&(identical(other.complexity, complexity) || other.complexity == complexity)&&(identical(other.status, status) || other.status == status)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&(identical(other.team, team) || other.team == team)&&(identical(other.remark, remark) || other.remark == remark)&&(identical(other.createdByName, createdByName) || other.createdByName == createdByName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.outputLink, outputLink) || other.outputLink == outputLink)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.daysLate, daysLate) || other.daysLate == daysLate)&&(identical(other.lateReason, lateReason) || other.lateReason == lateReason)&&(identical(other.lateReasonAccepted, lateReasonAccepted) || other.lateReasonAccepted == lateReasonAccepted)&&(identical(other.lateReasonRequired, lateReasonRequired) || other.lateReasonRequired == lateReasonRequired)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.appraisalStatus, appraisalStatus) || other.appraisalStatus == appraisalStatus)&&(identical(other.pendingKarma, pendingKarma) || other.pendingKarma == pendingKarma)&&(identical(other.karmaAwarded, karmaAwarded) || other.karmaAwarded == karmaAwarded)&&(identical(other.appraisal, appraisal) || other.appraisal == appraisal));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,id,title,description,acceptanceCriteria,hashtag,category,complexity,status,deadline,team,remark,createdByName,createdAt,updatedAt,outputLink,submittedAt,daysLate,lateReason,lateReasonAccepted,lateReasonRequired,isVerified,appraisalStatus,pendingKarma,karmaAwarded,appraisal]);
}

@override
String toString() {
    return 'InternTask(id: $id, title: $title, description: $description, acceptanceCriteria: $acceptanceCriteria, hashtag: $hashtag, category: $category, complexity: $complexity, status: $status, deadline: $deadline, team: $team, remark: $remark, createdByName: $createdByName, createdAt: $createdAt, updatedAt: $updatedAt, outputLink: $outputLink, submittedAt: $submittedAt, daysLate: $daysLate, lateReason: $lateReason, lateReasonAccepted: $lateReasonAccepted, lateReasonRequired: $lateReasonRequired, isVerified: $isVerified, appraisalStatus: $appraisalStatus, pendingKarma: $pendingKarma, karmaAwarded: $karmaAwarded, appraisal: $appraisal)';
}


}

/// @nodoc
abstract mixin class _$InternTaskCopyWith<$Res> implements $InternTaskCopyWith<$Res> {
  factory _$InternTaskCopyWith(_InternTask value, $Res Function(_InternTask) _then) = __$InternTaskCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? description, String? acceptanceCriteria, String? hashtag, String? category, TaskComplexity? complexity, InternTaskStatus? status, DateTime? deadline, InternTeam? team, String? remark, String? createdByName, DateTime? createdAt, DateTime? updatedAt, String? outputLink, DateTime? submittedAt, int daysLate, String? lateReason, bool? lateReasonAccepted, bool lateReasonRequired, bool isVerified, AppraisalStatus? appraisalStatus, int? pendingKarma, int karmaAwarded, TaskAppraisal? appraisal
});


@override $InternTeamCopyWith<$Res>? get team;@override $TaskAppraisalCopyWith<$Res>? get appraisal;

}
/// @nodoc
class __$InternTaskCopyWithImpl<$Res>
    implements _$InternTaskCopyWith<$Res> {
  __$InternTaskCopyWithImpl(this._self, this._then);

  final _InternTask _self;
  final $Res Function(_InternTask) _then;

/// Create a copy of InternTask
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? acceptanceCriteria = freezed,Object? hashtag = freezed,Object? category = freezed,Object? complexity = freezed,Object? status = freezed,Object? deadline = freezed,Object? team = freezed,Object? remark = freezed,Object? createdByName = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? outputLink = freezed,Object? submittedAt = freezed,Object? daysLate = null,Object? lateReason = freezed,Object? lateReasonAccepted = freezed,Object? lateReasonRequired = null,Object? isVerified = null,Object? appraisalStatus = freezed,Object? pendingKarma = freezed,Object? karmaAwarded = null,Object? appraisal = freezed,}) {
  return _then(_InternTask(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,acceptanceCriteria: freezed == acceptanceCriteria ? _self.acceptanceCriteria : acceptanceCriteria // ignore: cast_nullable_to_non_nullable
as String?,hashtag: freezed == hashtag ? _self.hashtag : hashtag // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,complexity: freezed == complexity ? _self.complexity : complexity // ignore: cast_nullable_to_non_nullable
as TaskComplexity?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InternTaskStatus?,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeam?,remark: freezed == remark ? _self.remark : remark // ignore: cast_nullable_to_non_nullable
as String?,createdByName: freezed == createdByName ? _self.createdByName : createdByName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,outputLink: freezed == outputLink ? _self.outputLink : outputLink // ignore: cast_nullable_to_non_nullable
as String?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,daysLate: null == daysLate ? _self.daysLate : daysLate // ignore: cast_nullable_to_non_nullable
as int,lateReason: freezed == lateReason ? _self.lateReason : lateReason // ignore: cast_nullable_to_non_nullable
as String?,lateReasonAccepted: freezed == lateReasonAccepted ? _self.lateReasonAccepted : lateReasonAccepted // ignore: cast_nullable_to_non_nullable
as bool?,lateReasonRequired: null == lateReasonRequired ? _self.lateReasonRequired : lateReasonRequired // ignore: cast_nullable_to_non_nullable
as bool,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,appraisalStatus: freezed == appraisalStatus ? _self.appraisalStatus : appraisalStatus // ignore: cast_nullable_to_non_nullable
as AppraisalStatus?,pendingKarma: freezed == pendingKarma ? _self.pendingKarma : pendingKarma // ignore: cast_nullable_to_non_nullable
as int?,karmaAwarded: null == karmaAwarded ? _self.karmaAwarded : karmaAwarded // ignore: cast_nullable_to_non_nullable
as int,appraisal: freezed == appraisal ? _self.appraisal : appraisal // ignore: cast_nullable_to_non_nullable
as TaskAppraisal?,
  ));
}

/// Create a copy of InternTask
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InternTeamCopyWith<$Res>? get team {
    if (_self.team == null) {
    return null;
  }

  return $InternTeamCopyWith<$Res>(_self.team!, (value) {
    return _then(_self.copyWith(team: value));
  });
}/// Create a copy of InternTask
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TaskAppraisalCopyWith<$Res>? get appraisal {
    if (_self.appraisal == null) {
    return null;
  }

  return $TaskAppraisalCopyWith<$Res>(_self.appraisal!, (value) {
    return _then(_self.copyWith(appraisal: value));
  });
}
}

// dart format on
