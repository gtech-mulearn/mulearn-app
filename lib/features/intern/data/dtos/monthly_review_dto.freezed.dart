// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'monthly_review_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MonthlyReviewDto {

 String get id; int get year; int get month;@JsonKey(fromJson: textOrNull) String? get monthlyReview;/// A stored object, or null.
 ReviewAnswersDto? get taskRemarks;@JsonKey(fromJson: textOrNull) String? get blockers;@JsonKey(fromJson: textOrNull) String? get suggestions; String? get status;@JsonKey(fromJson: textOrNull) String? get reviewNote;@JsonKey(fromJson: personName) String? get reviewedBy;@JsonKey(fromJson: instantOrNull) DateTime? get reviewedAt; InternTeamDto? get team;@JsonKey(fromJson: intOrNull) int? get leaveDays;/// A stored list, or null.
@JsonKey(fromJson: objectsIn) List<Map<String, dynamic>> get tasksCompleted;@JsonKey(fromJson: instantOrNull) DateTime? get createdAt;@JsonKey(fromJson: instantOrNull) DateTime? get updatedAt;
/// Create a copy of MonthlyReviewDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlyReviewDtoCopyWith<MonthlyReviewDto> get copyWith => _$MonthlyReviewDtoCopyWithImpl<MonthlyReviewDto>(this as MonthlyReviewDto, _$identity);

  /// Serializes this MonthlyReviewDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MonthlyReviewDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlyReviewDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.monthlyReview, _this.monthlyReview) || other.monthlyReview == _this.monthlyReview)&&(identical(other.taskRemarks, _this.taskRemarks) || other.taskRemarks == _this.taskRemarks)&&(identical(other.blockers, _this.blockers) || other.blockers == _this.blockers)&&(identical(other.suggestions, _this.suggestions) || other.suggestions == _this.suggestions)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.reviewNote, _this.reviewNote) || other.reviewNote == _this.reviewNote)&&(identical(other.reviewedBy, _this.reviewedBy) || other.reviewedBy == _this.reviewedBy)&&(identical(other.reviewedAt, _this.reviewedAt) || other.reviewedAt == _this.reviewedAt)&&(identical(other.team, _this.team) || other.team == _this.team)&&(identical(other.leaveDays, _this.leaveDays) || other.leaveDays == _this.leaveDays)&&const DeepCollectionEquality().equals(other.tasksCompleted, _this.tasksCompleted)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MonthlyReviewDto;
  return Object.hash(runtimeType,_this.id,_this.year,_this.month,_this.monthlyReview,_this.taskRemarks,_this.blockers,_this.suggestions,_this.status,_this.reviewNote,_this.reviewedBy,_this.reviewedAt,_this.team,_this.leaveDays,const DeepCollectionEquality().hash(_this.tasksCompleted),_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as MonthlyReviewDto;
  return 'MonthlyReviewDto(id: ${_this.id}, year: ${_this.year}, month: ${_this.month}, monthlyReview: ${_this.monthlyReview}, taskRemarks: ${_this.taskRemarks}, blockers: ${_this.blockers}, suggestions: ${_this.suggestions}, status: ${_this.status}, reviewNote: ${_this.reviewNote}, reviewedBy: ${_this.reviewedBy}, reviewedAt: ${_this.reviewedAt}, team: ${_this.team}, leaveDays: ${_this.leaveDays}, tasksCompleted: ${_this.tasksCompleted}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $MonthlyReviewDtoCopyWith<$Res>  {
  factory $MonthlyReviewDtoCopyWith(MonthlyReviewDto value, $Res Function(MonthlyReviewDto) _then) = _$MonthlyReviewDtoCopyWithImpl;
@useResult
$Res call({
 String id, int year, int month,@JsonKey(fromJson: textOrNull) String? monthlyReview, ReviewAnswersDto? taskRemarks,@JsonKey(fromJson: textOrNull) String? blockers,@JsonKey(fromJson: textOrNull) String? suggestions, String? status,@JsonKey(fromJson: textOrNull) String? reviewNote,@JsonKey(fromJson: personName) String? reviewedBy,@JsonKey(fromJson: instantOrNull) DateTime? reviewedAt, InternTeamDto? team,@JsonKey(fromJson: intOrNull) int? leaveDays,@JsonKey(fromJson: objectsIn) List<Map<String, dynamic>> tasksCompleted,@JsonKey(fromJson: instantOrNull) DateTime? createdAt,@JsonKey(fromJson: instantOrNull) DateTime? updatedAt
});


$ReviewAnswersDtoCopyWith<$Res>? get taskRemarks;$InternTeamDtoCopyWith<$Res>? get team;

}
/// @nodoc
class _$MonthlyReviewDtoCopyWithImpl<$Res>
    implements $MonthlyReviewDtoCopyWith<$Res> {
  _$MonthlyReviewDtoCopyWithImpl(this._self, this._then);

  final MonthlyReviewDto _self;
  final $Res Function(MonthlyReviewDto) _then;

/// Create a copy of MonthlyReviewDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? year = null,Object? month = null,Object? monthlyReview = freezed,Object? taskRemarks = freezed,Object? blockers = freezed,Object? suggestions = freezed,Object? status = freezed,Object? reviewNote = freezed,Object? reviewedBy = freezed,Object? reviewedAt = freezed,Object? team = freezed,Object? leaveDays = freezed,Object? tasksCompleted = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(MonthlyReviewDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,monthlyReview: freezed == monthlyReview ? _self.monthlyReview : monthlyReview // ignore: cast_nullable_to_non_nullable
as String?,taskRemarks: freezed == taskRemarks ? _self.taskRemarks : taskRemarks // ignore: cast_nullable_to_non_nullable
as ReviewAnswersDto?,blockers: freezed == blockers ? _self.blockers : blockers // ignore: cast_nullable_to_non_nullable
as String?,suggestions: freezed == suggestions ? _self.suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,reviewedBy: freezed == reviewedBy ? _self.reviewedBy : reviewedBy // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeamDto?,leaveDays: freezed == leaveDays ? _self.leaveDays : leaveDays // ignore: cast_nullable_to_non_nullable
as int?,tasksCompleted: null == tasksCompleted ? _self.tasksCompleted : tasksCompleted // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of MonthlyReviewDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewAnswersDtoCopyWith<$Res>? get taskRemarks {
    if (_self.taskRemarks == null) {
    return null;
  }

  return $ReviewAnswersDtoCopyWith<$Res>(_self.taskRemarks!, (value) {
    return _then(_self.copyWith(taskRemarks: value));
  });
}/// Create a copy of MonthlyReviewDto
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
}
}


/// Adds pattern-matching-related methods to [MonthlyReviewDto].
extension MonthlyReviewDtoPatterns on MonthlyReviewDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthlyReviewDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthlyReviewDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthlyReviewDto value)  $default,){
final _that = this;
switch (_that) {
case _MonthlyReviewDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthlyReviewDto value)?  $default,){
final _that = this;
switch (_that) {
case _MonthlyReviewDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int year,  int month, @JsonKey(fromJson: textOrNull)  String? monthlyReview,  ReviewAnswersDto? taskRemarks, @JsonKey(fromJson: textOrNull)  String? blockers, @JsonKey(fromJson: textOrNull)  String? suggestions,  String? status, @JsonKey(fromJson: textOrNull)  String? reviewNote, @JsonKey(fromJson: personName)  String? reviewedBy, @JsonKey(fromJson: instantOrNull)  DateTime? reviewedAt,  InternTeamDto? team, @JsonKey(fromJson: intOrNull)  int? leaveDays, @JsonKey(fromJson: objectsIn)  List<Map<String, dynamic>> tasksCompleted, @JsonKey(fromJson: instantOrNull)  DateTime? createdAt, @JsonKey(fromJson: instantOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthlyReviewDto() when $default != null:
return $default(_that.id,_that.year,_that.month,_that.monthlyReview,_that.taskRemarks,_that.blockers,_that.suggestions,_that.status,_that.reviewNote,_that.reviewedBy,_that.reviewedAt,_that.team,_that.leaveDays,_that.tasksCompleted,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int year,  int month, @JsonKey(fromJson: textOrNull)  String? monthlyReview,  ReviewAnswersDto? taskRemarks, @JsonKey(fromJson: textOrNull)  String? blockers, @JsonKey(fromJson: textOrNull)  String? suggestions,  String? status, @JsonKey(fromJson: textOrNull)  String? reviewNote, @JsonKey(fromJson: personName)  String? reviewedBy, @JsonKey(fromJson: instantOrNull)  DateTime? reviewedAt,  InternTeamDto? team, @JsonKey(fromJson: intOrNull)  int? leaveDays, @JsonKey(fromJson: objectsIn)  List<Map<String, dynamic>> tasksCompleted, @JsonKey(fromJson: instantOrNull)  DateTime? createdAt, @JsonKey(fromJson: instantOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _MonthlyReviewDto():
return $default(_that.id,_that.year,_that.month,_that.monthlyReview,_that.taskRemarks,_that.blockers,_that.suggestions,_that.status,_that.reviewNote,_that.reviewedBy,_that.reviewedAt,_that.team,_that.leaveDays,_that.tasksCompleted,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int year,  int month, @JsonKey(fromJson: textOrNull)  String? monthlyReview,  ReviewAnswersDto? taskRemarks, @JsonKey(fromJson: textOrNull)  String? blockers, @JsonKey(fromJson: textOrNull)  String? suggestions,  String? status, @JsonKey(fromJson: textOrNull)  String? reviewNote, @JsonKey(fromJson: personName)  String? reviewedBy, @JsonKey(fromJson: instantOrNull)  DateTime? reviewedAt,  InternTeamDto? team, @JsonKey(fromJson: intOrNull)  int? leaveDays, @JsonKey(fromJson: objectsIn)  List<Map<String, dynamic>> tasksCompleted, @JsonKey(fromJson: instantOrNull)  DateTime? createdAt, @JsonKey(fromJson: instantOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _MonthlyReviewDto() when $default != null:
return $default(_that.id,_that.year,_that.month,_that.monthlyReview,_that.taskRemarks,_that.blockers,_that.suggestions,_that.status,_that.reviewNote,_that.reviewedBy,_that.reviewedAt,_that.team,_that.leaveDays,_that.tasksCompleted,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MonthlyReviewDto extends MonthlyReviewDto {
  const _MonthlyReviewDto({required this.id, required this.year, required this.month, @JsonKey(fromJson: textOrNull) this.monthlyReview, this.taskRemarks, @JsonKey(fromJson: textOrNull) this.blockers, @JsonKey(fromJson: textOrNull) this.suggestions, this.status, @JsonKey(fromJson: textOrNull) this.reviewNote, @JsonKey(fromJson: personName) this.reviewedBy, @JsonKey(fromJson: instantOrNull) this.reviewedAt, this.team, @JsonKey(fromJson: intOrNull) this.leaveDays, @JsonKey(fromJson: objectsIn)  List<Map<String, dynamic>> tasksCompleted = const <Map<String, dynamic>>[], @JsonKey(fromJson: instantOrNull) this.createdAt, @JsonKey(fromJson: instantOrNull) this.updatedAt}): _tasksCompleted = tasksCompleted,super._();
  factory _MonthlyReviewDto.fromJson(Map<String, dynamic> json) => _$MonthlyReviewDtoFromJson(json);

@override final  String id;
@override final  int year;
@override final  int month;
@override@JsonKey(fromJson: textOrNull) final  String? monthlyReview;
/// A stored object, or null.
@override final  ReviewAnswersDto? taskRemarks;
@override@JsonKey(fromJson: textOrNull) final  String? blockers;
@override@JsonKey(fromJson: textOrNull) final  String? suggestions;
@override final  String? status;
@override@JsonKey(fromJson: textOrNull) final  String? reviewNote;
@override@JsonKey(fromJson: personName) final  String? reviewedBy;
@override@JsonKey(fromJson: instantOrNull) final  DateTime? reviewedAt;
@override final  InternTeamDto? team;
@override@JsonKey(fromJson: intOrNull) final  int? leaveDays;
/// A stored list, or null.
 final  List<Map<String, dynamic>> _tasksCompleted;
/// A stored list, or null.
@override@JsonKey(fromJson: objectsIn) List<Map<String, dynamic>> get tasksCompleted {
  if (_tasksCompleted is EqualUnmodifiableListView) return _tasksCompleted;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasksCompleted);
}

@override@JsonKey(fromJson: instantOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: instantOrNull) final  DateTime? updatedAt;

/// Create a copy of MonthlyReviewDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthlyReviewDtoCopyWith<_MonthlyReviewDto> get copyWith => __$MonthlyReviewDtoCopyWithImpl<_MonthlyReviewDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MonthlyReviewDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthlyReviewDto&&(identical(other.id, id) || other.id == id)&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.monthlyReview, monthlyReview) || other.monthlyReview == monthlyReview)&&(identical(other.taskRemarks, taskRemarks) || other.taskRemarks == taskRemarks)&&(identical(other.blockers, blockers) || other.blockers == blockers)&&(identical(other.suggestions, suggestions) || other.suggestions == suggestions)&&(identical(other.status, status) || other.status == status)&&(identical(other.reviewNote, reviewNote) || other.reviewNote == reviewNote)&&(identical(other.reviewedBy, reviewedBy) || other.reviewedBy == reviewedBy)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&(identical(other.team, team) || other.team == team)&&(identical(other.leaveDays, leaveDays) || other.leaveDays == leaveDays)&&const DeepCollectionEquality().equals(other.tasksCompleted, _tasksCompleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,year,month,monthlyReview,taskRemarks,blockers,suggestions,status,reviewNote,reviewedBy,reviewedAt,team,leaveDays,const DeepCollectionEquality().hash(_tasksCompleted),createdAt,updatedAt);
}

@override
String toString() {
    return 'MonthlyReviewDto(id: $id, year: $year, month: $month, monthlyReview: $monthlyReview, taskRemarks: $taskRemarks, blockers: $blockers, suggestions: $suggestions, status: $status, reviewNote: $reviewNote, reviewedBy: $reviewedBy, reviewedAt: $reviewedAt, team: $team, leaveDays: $leaveDays, tasksCompleted: $tasksCompleted, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$MonthlyReviewDtoCopyWith<$Res> implements $MonthlyReviewDtoCopyWith<$Res> {
  factory _$MonthlyReviewDtoCopyWith(_MonthlyReviewDto value, $Res Function(_MonthlyReviewDto) _then) = __$MonthlyReviewDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, int year, int month,@JsonKey(fromJson: textOrNull) String? monthlyReview, ReviewAnswersDto? taskRemarks,@JsonKey(fromJson: textOrNull) String? blockers,@JsonKey(fromJson: textOrNull) String? suggestions, String? status,@JsonKey(fromJson: textOrNull) String? reviewNote,@JsonKey(fromJson: personName) String? reviewedBy,@JsonKey(fromJson: instantOrNull) DateTime? reviewedAt, InternTeamDto? team,@JsonKey(fromJson: intOrNull) int? leaveDays,@JsonKey(fromJson: objectsIn) List<Map<String, dynamic>> tasksCompleted,@JsonKey(fromJson: instantOrNull) DateTime? createdAt,@JsonKey(fromJson: instantOrNull) DateTime? updatedAt
});


@override $ReviewAnswersDtoCopyWith<$Res>? get taskRemarks;@override $InternTeamDtoCopyWith<$Res>? get team;

}
/// @nodoc
class __$MonthlyReviewDtoCopyWithImpl<$Res>
    implements _$MonthlyReviewDtoCopyWith<$Res> {
  __$MonthlyReviewDtoCopyWithImpl(this._self, this._then);

  final _MonthlyReviewDto _self;
  final $Res Function(_MonthlyReviewDto) _then;

/// Create a copy of MonthlyReviewDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? year = null,Object? month = null,Object? monthlyReview = freezed,Object? taskRemarks = freezed,Object? blockers = freezed,Object? suggestions = freezed,Object? status = freezed,Object? reviewNote = freezed,Object? reviewedBy = freezed,Object? reviewedAt = freezed,Object? team = freezed,Object? leaveDays = freezed,Object? tasksCompleted = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_MonthlyReviewDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,monthlyReview: freezed == monthlyReview ? _self.monthlyReview : monthlyReview // ignore: cast_nullable_to_non_nullable
as String?,taskRemarks: freezed == taskRemarks ? _self.taskRemarks : taskRemarks // ignore: cast_nullable_to_non_nullable
as ReviewAnswersDto?,blockers: freezed == blockers ? _self.blockers : blockers // ignore: cast_nullable_to_non_nullable
as String?,suggestions: freezed == suggestions ? _self.suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,reviewedBy: freezed == reviewedBy ? _self.reviewedBy : reviewedBy // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeamDto?,leaveDays: freezed == leaveDays ? _self.leaveDays : leaveDays // ignore: cast_nullable_to_non_nullable
as int?,tasksCompleted: null == tasksCompleted ? _self._tasksCompleted : tasksCompleted // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of MonthlyReviewDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewAnswersDtoCopyWith<$Res>? get taskRemarks {
    if (_self.taskRemarks == null) {
    return null;
  }

  return $ReviewAnswersDtoCopyWith<$Res>(_self.taskRemarks!, (value) {
    return _then(_self.copyWith(taskRemarks: value));
  });
}/// Create a copy of MonthlyReviewDto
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
}
}

// dart format on
