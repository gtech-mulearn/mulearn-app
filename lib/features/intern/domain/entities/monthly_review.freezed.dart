// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'monthly_review.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MonthlyReview {

 String get id;/// The first day of the month it is about.
 DateTime get month; MonthRating? get rating; String? get learnings; String? get challenges; String? get nextMonthPlan;/// The month in the intern's own words. Null when they only gave the
/// three answers above.
 String? get ownWords; String? get blockers; String? get suggestions;/// Null for one the app doesn't know.
 ReviewStatus? get status;/// What whoever decided wrote about it.
 String? get reviewNote; String? get reviewedByName; DateTime? get reviewedAt;/// The team it was sent from. Null for one from before there were teams.
 InternTeam? get team;/// How many days of the month were approved leave.
 int get leaveDays;/// The tasks due that month that were done or handed in when it was last
/// saved.
 List<NamedTask> get tasks; DateTime? get createdAt;/// When it was changed or decided on last.
 DateTime? get updatedAt;
/// Create a copy of MonthlyReview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlyReviewCopyWith<MonthlyReview> get copyWith => _$MonthlyReviewCopyWithImpl<MonthlyReview>(this as MonthlyReview, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MonthlyReview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlyReview&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.learnings, _this.learnings) || other.learnings == _this.learnings)&&(identical(other.challenges, _this.challenges) || other.challenges == _this.challenges)&&(identical(other.nextMonthPlan, _this.nextMonthPlan) || other.nextMonthPlan == _this.nextMonthPlan)&&(identical(other.ownWords, _this.ownWords) || other.ownWords == _this.ownWords)&&(identical(other.blockers, _this.blockers) || other.blockers == _this.blockers)&&(identical(other.suggestions, _this.suggestions) || other.suggestions == _this.suggestions)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.reviewNote, _this.reviewNote) || other.reviewNote == _this.reviewNote)&&(identical(other.reviewedByName, _this.reviewedByName) || other.reviewedByName == _this.reviewedByName)&&(identical(other.reviewedAt, _this.reviewedAt) || other.reviewedAt == _this.reviewedAt)&&(identical(other.team, _this.team) || other.team == _this.team)&&(identical(other.leaveDays, _this.leaveDays) || other.leaveDays == _this.leaveDays)&&const DeepCollectionEquality().equals(other.tasks, _this.tasks)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as MonthlyReview;
  return Object.hash(runtimeType,_this.id,_this.month,_this.rating,_this.learnings,_this.challenges,_this.nextMonthPlan,_this.ownWords,_this.blockers,_this.suggestions,_this.status,_this.reviewNote,_this.reviewedByName,_this.reviewedAt,_this.team,_this.leaveDays,const DeepCollectionEquality().hash(_this.tasks),_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as MonthlyReview;
  return 'MonthlyReview(id: ${_this.id}, month: ${_this.month}, rating: ${_this.rating}, learnings: ${_this.learnings}, challenges: ${_this.challenges}, nextMonthPlan: ${_this.nextMonthPlan}, ownWords: ${_this.ownWords}, blockers: ${_this.blockers}, suggestions: ${_this.suggestions}, status: ${_this.status}, reviewNote: ${_this.reviewNote}, reviewedByName: ${_this.reviewedByName}, reviewedAt: ${_this.reviewedAt}, team: ${_this.team}, leaveDays: ${_this.leaveDays}, tasks: ${_this.tasks}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $MonthlyReviewCopyWith<$Res>  {
  factory $MonthlyReviewCopyWith(MonthlyReview value, $Res Function(MonthlyReview) _then) = _$MonthlyReviewCopyWithImpl;
@useResult
$Res call({
 String id, DateTime month, MonthRating? rating, String? learnings, String? challenges, String? nextMonthPlan, String? ownWords, String? blockers, String? suggestions, ReviewStatus? status, String? reviewNote, String? reviewedByName, DateTime? reviewedAt, InternTeam? team, int leaveDays, List<NamedTask> tasks, DateTime? createdAt, DateTime? updatedAt
});


$InternTeamCopyWith<$Res>? get team;

}
/// @nodoc
class _$MonthlyReviewCopyWithImpl<$Res>
    implements $MonthlyReviewCopyWith<$Res> {
  _$MonthlyReviewCopyWithImpl(this._self, this._then);

  final MonthlyReview _self;
  final $Res Function(MonthlyReview) _then;

/// Create a copy of MonthlyReview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? month = null,Object? rating = freezed,Object? learnings = freezed,Object? challenges = freezed,Object? nextMonthPlan = freezed,Object? ownWords = freezed,Object? blockers = freezed,Object? suggestions = freezed,Object? status = freezed,Object? reviewNote = freezed,Object? reviewedByName = freezed,Object? reviewedAt = freezed,Object? team = freezed,Object? leaveDays = null,Object? tasks = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(MonthlyReview(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as MonthRating?,learnings: freezed == learnings ? _self.learnings : learnings // ignore: cast_nullable_to_non_nullable
as String?,challenges: freezed == challenges ? _self.challenges : challenges // ignore: cast_nullable_to_non_nullable
as String?,nextMonthPlan: freezed == nextMonthPlan ? _self.nextMonthPlan : nextMonthPlan // ignore: cast_nullable_to_non_nullable
as String?,ownWords: freezed == ownWords ? _self.ownWords : ownWords // ignore: cast_nullable_to_non_nullable
as String?,blockers: freezed == blockers ? _self.blockers : blockers // ignore: cast_nullable_to_non_nullable
as String?,suggestions: freezed == suggestions ? _self.suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReviewStatus?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,reviewedByName: freezed == reviewedByName ? _self.reviewedByName : reviewedByName // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeam?,leaveDays: null == leaveDays ? _self.leaveDays : leaveDays // ignore: cast_nullable_to_non_nullable
as int,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<NamedTask>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of MonthlyReview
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
}
}


/// Adds pattern-matching-related methods to [MonthlyReview].
extension MonthlyReviewPatterns on MonthlyReview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthlyReview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthlyReview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthlyReview value)  $default,){
final _that = this;
switch (_that) {
case _MonthlyReview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthlyReview value)?  $default,){
final _that = this;
switch (_that) {
case _MonthlyReview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime month,  MonthRating? rating,  String? learnings,  String? challenges,  String? nextMonthPlan,  String? ownWords,  String? blockers,  String? suggestions,  ReviewStatus? status,  String? reviewNote,  String? reviewedByName,  DateTime? reviewedAt,  InternTeam? team,  int leaveDays,  List<NamedTask> tasks,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthlyReview() when $default != null:
return $default(_that.id,_that.month,_that.rating,_that.learnings,_that.challenges,_that.nextMonthPlan,_that.ownWords,_that.blockers,_that.suggestions,_that.status,_that.reviewNote,_that.reviewedByName,_that.reviewedAt,_that.team,_that.leaveDays,_that.tasks,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime month,  MonthRating? rating,  String? learnings,  String? challenges,  String? nextMonthPlan,  String? ownWords,  String? blockers,  String? suggestions,  ReviewStatus? status,  String? reviewNote,  String? reviewedByName,  DateTime? reviewedAt,  InternTeam? team,  int leaveDays,  List<NamedTask> tasks,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _MonthlyReview():
return $default(_that.id,_that.month,_that.rating,_that.learnings,_that.challenges,_that.nextMonthPlan,_that.ownWords,_that.blockers,_that.suggestions,_that.status,_that.reviewNote,_that.reviewedByName,_that.reviewedAt,_that.team,_that.leaveDays,_that.tasks,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime month,  MonthRating? rating,  String? learnings,  String? challenges,  String? nextMonthPlan,  String? ownWords,  String? blockers,  String? suggestions,  ReviewStatus? status,  String? reviewNote,  String? reviewedByName,  DateTime? reviewedAt,  InternTeam? team,  int leaveDays,  List<NamedTask> tasks,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _MonthlyReview() when $default != null:
return $default(_that.id,_that.month,_that.rating,_that.learnings,_that.challenges,_that.nextMonthPlan,_that.ownWords,_that.blockers,_that.suggestions,_that.status,_that.reviewNote,_that.reviewedByName,_that.reviewedAt,_that.team,_that.leaveDays,_that.tasks,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _MonthlyReview implements MonthlyReview {
  const _MonthlyReview({required this.id, required this.month, this.rating, this.learnings, this.challenges, this.nextMonthPlan, this.ownWords, this.blockers, this.suggestions, this.status, this.reviewNote, this.reviewedByName, this.reviewedAt, this.team, this.leaveDays = 0,  List<NamedTask> tasks = const [], this.createdAt, this.updatedAt}): _tasks = tasks;
  

@override final  String id;
/// The first day of the month it is about.
@override final  DateTime month;
@override final  MonthRating? rating;
@override final  String? learnings;
@override final  String? challenges;
@override final  String? nextMonthPlan;
/// The month in the intern's own words. Null when they only gave the
/// three answers above.
@override final  String? ownWords;
@override final  String? blockers;
@override final  String? suggestions;
/// Null for one the app doesn't know.
@override final  ReviewStatus? status;
/// What whoever decided wrote about it.
@override final  String? reviewNote;
@override final  String? reviewedByName;
@override final  DateTime? reviewedAt;
/// The team it was sent from. Null for one from before there were teams.
@override final  InternTeam? team;
/// How many days of the month were approved leave.
@override@JsonKey() final  int leaveDays;
/// The tasks due that month that were done or handed in when it was last
/// saved.
 final  List<NamedTask> _tasks;
/// The tasks due that month that were done or handed in when it was last
/// saved.
@override@JsonKey() List<NamedTask> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}

@override final  DateTime? createdAt;
/// When it was changed or decided on last.
@override final  DateTime? updatedAt;

/// Create a copy of MonthlyReview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthlyReviewCopyWith<_MonthlyReview> get copyWith => __$MonthlyReviewCopyWithImpl<_MonthlyReview>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthlyReview&&(identical(other.id, id) || other.id == id)&&(identical(other.month, month) || other.month == month)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.learnings, learnings) || other.learnings == learnings)&&(identical(other.challenges, challenges) || other.challenges == challenges)&&(identical(other.nextMonthPlan, nextMonthPlan) || other.nextMonthPlan == nextMonthPlan)&&(identical(other.ownWords, ownWords) || other.ownWords == ownWords)&&(identical(other.blockers, blockers) || other.blockers == blockers)&&(identical(other.suggestions, suggestions) || other.suggestions == suggestions)&&(identical(other.status, status) || other.status == status)&&(identical(other.reviewNote, reviewNote) || other.reviewNote == reviewNote)&&(identical(other.reviewedByName, reviewedByName) || other.reviewedByName == reviewedByName)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&(identical(other.team, team) || other.team == team)&&(identical(other.leaveDays, leaveDays) || other.leaveDays == leaveDays)&&const DeepCollectionEquality().equals(other.tasks, _tasks)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,month,rating,learnings,challenges,nextMonthPlan,ownWords,blockers,suggestions,status,reviewNote,reviewedByName,reviewedAt,team,leaveDays,const DeepCollectionEquality().hash(_tasks),createdAt,updatedAt);
}

@override
String toString() {
    return 'MonthlyReview(id: $id, month: $month, rating: $rating, learnings: $learnings, challenges: $challenges, nextMonthPlan: $nextMonthPlan, ownWords: $ownWords, blockers: $blockers, suggestions: $suggestions, status: $status, reviewNote: $reviewNote, reviewedByName: $reviewedByName, reviewedAt: $reviewedAt, team: $team, leaveDays: $leaveDays, tasks: $tasks, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$MonthlyReviewCopyWith<$Res> implements $MonthlyReviewCopyWith<$Res> {
  factory _$MonthlyReviewCopyWith(_MonthlyReview value, $Res Function(_MonthlyReview) _then) = __$MonthlyReviewCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime month, MonthRating? rating, String? learnings, String? challenges, String? nextMonthPlan, String? ownWords, String? blockers, String? suggestions, ReviewStatus? status, String? reviewNote, String? reviewedByName, DateTime? reviewedAt, InternTeam? team, int leaveDays, List<NamedTask> tasks, DateTime? createdAt, DateTime? updatedAt
});


@override $InternTeamCopyWith<$Res>? get team;

}
/// @nodoc
class __$MonthlyReviewCopyWithImpl<$Res>
    implements _$MonthlyReviewCopyWith<$Res> {
  __$MonthlyReviewCopyWithImpl(this._self, this._then);

  final _MonthlyReview _self;
  final $Res Function(_MonthlyReview) _then;

/// Create a copy of MonthlyReview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? month = null,Object? rating = freezed,Object? learnings = freezed,Object? challenges = freezed,Object? nextMonthPlan = freezed,Object? ownWords = freezed,Object? blockers = freezed,Object? suggestions = freezed,Object? status = freezed,Object? reviewNote = freezed,Object? reviewedByName = freezed,Object? reviewedAt = freezed,Object? team = freezed,Object? leaveDays = null,Object? tasks = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_MonthlyReview(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as MonthRating?,learnings: freezed == learnings ? _self.learnings : learnings // ignore: cast_nullable_to_non_nullable
as String?,challenges: freezed == challenges ? _self.challenges : challenges // ignore: cast_nullable_to_non_nullable
as String?,nextMonthPlan: freezed == nextMonthPlan ? _self.nextMonthPlan : nextMonthPlan // ignore: cast_nullable_to_non_nullable
as String?,ownWords: freezed == ownWords ? _self.ownWords : ownWords // ignore: cast_nullable_to_non_nullable
as String?,blockers: freezed == blockers ? _self.blockers : blockers // ignore: cast_nullable_to_non_nullable
as String?,suggestions: freezed == suggestions ? _self.suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReviewStatus?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,reviewedByName: freezed == reviewedByName ? _self.reviewedByName : reviewedByName // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeam?,leaveDays: null == leaveDays ? _self.leaveDays : leaveDays // ignore: cast_nullable_to_non_nullable
as int,tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<NamedTask>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of MonthlyReview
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
}
}

// dart format on
