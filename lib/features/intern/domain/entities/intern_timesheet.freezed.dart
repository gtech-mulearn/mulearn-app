// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intern_timesheet.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InternTimesheet {

 String get id;/// The day it is about, in India.
 DateTime get day; double get hours; String get description;/// The tasks worked on, as they were that day.
 List<TimesheetTask> get tasks; String? get blockers; String? get endOfDayNote;/// Why it was changed last; null when it never was.
 String? get editReason;/// What the Lead wrote about it.
 String? get reviewNote; String? get reviewedByName; DateTime? get reviewedAt;/// The team it was logged in: also an earlier one. Null for one from
/// before there were teams.
 InternTeam? get team;/// Whether that is the team the intern is in now.
 bool get isCurrentTeam; DateTime? get createdAt;
/// Create a copy of InternTimesheet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InternTimesheetCopyWith<InternTimesheet> get copyWith => _$InternTimesheetCopyWithImpl<InternTimesheet>(this as InternTimesheet, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InternTimesheet;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InternTimesheet&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.day, _this.day) || other.day == _this.day)&&(identical(other.hours, _this.hours) || other.hours == _this.hours)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.tasks, _this.tasks)&&(identical(other.blockers, _this.blockers) || other.blockers == _this.blockers)&&(identical(other.endOfDayNote, _this.endOfDayNote) || other.endOfDayNote == _this.endOfDayNote)&&(identical(other.editReason, _this.editReason) || other.editReason == _this.editReason)&&(identical(other.reviewNote, _this.reviewNote) || other.reviewNote == _this.reviewNote)&&(identical(other.reviewedByName, _this.reviewedByName) || other.reviewedByName == _this.reviewedByName)&&(identical(other.reviewedAt, _this.reviewedAt) || other.reviewedAt == _this.reviewedAt)&&(identical(other.team, _this.team) || other.team == _this.team)&&(identical(other.isCurrentTeam, _this.isCurrentTeam) || other.isCurrentTeam == _this.isCurrentTeam)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as InternTimesheet;
  return Object.hash(runtimeType,_this.id,_this.day,_this.hours,_this.description,const DeepCollectionEquality().hash(_this.tasks),_this.blockers,_this.endOfDayNote,_this.editReason,_this.reviewNote,_this.reviewedByName,_this.reviewedAt,_this.team,_this.isCurrentTeam,_this.createdAt);
}

@override
String toString() {
  final _this = this as InternTimesheet;
  return 'InternTimesheet(id: ${_this.id}, day: ${_this.day}, hours: ${_this.hours}, description: ${_this.description}, tasks: ${_this.tasks}, blockers: ${_this.blockers}, endOfDayNote: ${_this.endOfDayNote}, editReason: ${_this.editReason}, reviewNote: ${_this.reviewNote}, reviewedByName: ${_this.reviewedByName}, reviewedAt: ${_this.reviewedAt}, team: ${_this.team}, isCurrentTeam: ${_this.isCurrentTeam}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $InternTimesheetCopyWith<$Res>  {
  factory $InternTimesheetCopyWith(InternTimesheet value, $Res Function(InternTimesheet) _then) = _$InternTimesheetCopyWithImpl;
@useResult
$Res call({
 String id, DateTime day, double hours, String description, List<TimesheetTask> tasks, String? blockers, String? endOfDayNote, String? editReason, String? reviewNote, String? reviewedByName, DateTime? reviewedAt, InternTeam? team, bool isCurrentTeam, DateTime? createdAt
});


$InternTeamCopyWith<$Res>? get team;

}
/// @nodoc
class _$InternTimesheetCopyWithImpl<$Res>
    implements $InternTimesheetCopyWith<$Res> {
  _$InternTimesheetCopyWithImpl(this._self, this._then);

  final InternTimesheet _self;
  final $Res Function(InternTimesheet) _then;

/// Create a copy of InternTimesheet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? day = null,Object? hours = null,Object? description = null,Object? tasks = null,Object? blockers = freezed,Object? endOfDayNote = freezed,Object? editReason = freezed,Object? reviewNote = freezed,Object? reviewedByName = freezed,Object? reviewedAt = freezed,Object? team = freezed,Object? isCurrentTeam = null,Object? createdAt = freezed,}) {
  return _then(InternTimesheet(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,hours: null == hours ? _self.hours : hours // ignore: cast_nullable_to_non_nullable
as double,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<TimesheetTask>,blockers: freezed == blockers ? _self.blockers : blockers // ignore: cast_nullable_to_non_nullable
as String?,endOfDayNote: freezed == endOfDayNote ? _self.endOfDayNote : endOfDayNote // ignore: cast_nullable_to_non_nullable
as String?,editReason: freezed == editReason ? _self.editReason : editReason // ignore: cast_nullable_to_non_nullable
as String?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,reviewedByName: freezed == reviewedByName ? _self.reviewedByName : reviewedByName // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeam?,isCurrentTeam: null == isCurrentTeam ? _self.isCurrentTeam : isCurrentTeam // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of InternTimesheet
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


/// Adds pattern-matching-related methods to [InternTimesheet].
extension InternTimesheetPatterns on InternTimesheet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InternTimesheet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InternTimesheet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InternTimesheet value)  $default,){
final _that = this;
switch (_that) {
case _InternTimesheet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InternTimesheet value)?  $default,){
final _that = this;
switch (_that) {
case _InternTimesheet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime day,  double hours,  String description,  List<TimesheetTask> tasks,  String? blockers,  String? endOfDayNote,  String? editReason,  String? reviewNote,  String? reviewedByName,  DateTime? reviewedAt,  InternTeam? team,  bool isCurrentTeam,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InternTimesheet() when $default != null:
return $default(_that.id,_that.day,_that.hours,_that.description,_that.tasks,_that.blockers,_that.endOfDayNote,_that.editReason,_that.reviewNote,_that.reviewedByName,_that.reviewedAt,_that.team,_that.isCurrentTeam,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime day,  double hours,  String description,  List<TimesheetTask> tasks,  String? blockers,  String? endOfDayNote,  String? editReason,  String? reviewNote,  String? reviewedByName,  DateTime? reviewedAt,  InternTeam? team,  bool isCurrentTeam,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _InternTimesheet():
return $default(_that.id,_that.day,_that.hours,_that.description,_that.tasks,_that.blockers,_that.endOfDayNote,_that.editReason,_that.reviewNote,_that.reviewedByName,_that.reviewedAt,_that.team,_that.isCurrentTeam,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime day,  double hours,  String description,  List<TimesheetTask> tasks,  String? blockers,  String? endOfDayNote,  String? editReason,  String? reviewNote,  String? reviewedByName,  DateTime? reviewedAt,  InternTeam? team,  bool isCurrentTeam,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _InternTimesheet() when $default != null:
return $default(_that.id,_that.day,_that.hours,_that.description,_that.tasks,_that.blockers,_that.endOfDayNote,_that.editReason,_that.reviewNote,_that.reviewedByName,_that.reviewedAt,_that.team,_that.isCurrentTeam,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _InternTimesheet extends InternTimesheet {
  const _InternTimesheet({required this.id, required this.day, required this.hours, required this.description,  List<TimesheetTask> tasks = const [], this.blockers, this.endOfDayNote, this.editReason, this.reviewNote, this.reviewedByName, this.reviewedAt, this.team, this.isCurrentTeam = true, this.createdAt}): _tasks = tasks,super._();
  

@override final  String id;
/// The day it is about, in India.
@override final  DateTime day;
@override final  double hours;
@override final  String description;
/// The tasks worked on, as they were that day.
 final  List<TimesheetTask> _tasks;
/// The tasks worked on, as they were that day.
@override@JsonKey() List<TimesheetTask> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}

@override final  String? blockers;
@override final  String? endOfDayNote;
/// Why it was changed last; null when it never was.
@override final  String? editReason;
/// What the Lead wrote about it.
@override final  String? reviewNote;
@override final  String? reviewedByName;
@override final  DateTime? reviewedAt;
/// The team it was logged in: also an earlier one. Null for one from
/// before there were teams.
@override final  InternTeam? team;
/// Whether that is the team the intern is in now.
@override@JsonKey() final  bool isCurrentTeam;
@override final  DateTime? createdAt;

/// Create a copy of InternTimesheet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InternTimesheetCopyWith<_InternTimesheet> get copyWith => __$InternTimesheetCopyWithImpl<_InternTimesheet>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InternTimesheet&&(identical(other.id, id) || other.id == id)&&(identical(other.day, day) || other.day == day)&&(identical(other.hours, hours) || other.hours == hours)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.tasks, _tasks)&&(identical(other.blockers, blockers) || other.blockers == blockers)&&(identical(other.endOfDayNote, endOfDayNote) || other.endOfDayNote == endOfDayNote)&&(identical(other.editReason, editReason) || other.editReason == editReason)&&(identical(other.reviewNote, reviewNote) || other.reviewNote == reviewNote)&&(identical(other.reviewedByName, reviewedByName) || other.reviewedByName == reviewedByName)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&(identical(other.team, team) || other.team == team)&&(identical(other.isCurrentTeam, isCurrentTeam) || other.isCurrentTeam == isCurrentTeam)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,day,hours,description,const DeepCollectionEquality().hash(_tasks),blockers,endOfDayNote,editReason,reviewNote,reviewedByName,reviewedAt,team,isCurrentTeam,createdAt);
}

@override
String toString() {
    return 'InternTimesheet(id: $id, day: $day, hours: $hours, description: $description, tasks: $tasks, blockers: $blockers, endOfDayNote: $endOfDayNote, editReason: $editReason, reviewNote: $reviewNote, reviewedByName: $reviewedByName, reviewedAt: $reviewedAt, team: $team, isCurrentTeam: $isCurrentTeam, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$InternTimesheetCopyWith<$Res> implements $InternTimesheetCopyWith<$Res> {
  factory _$InternTimesheetCopyWith(_InternTimesheet value, $Res Function(_InternTimesheet) _then) = __$InternTimesheetCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime day, double hours, String description, List<TimesheetTask> tasks, String? blockers, String? endOfDayNote, String? editReason, String? reviewNote, String? reviewedByName, DateTime? reviewedAt, InternTeam? team, bool isCurrentTeam, DateTime? createdAt
});


@override $InternTeamCopyWith<$Res>? get team;

}
/// @nodoc
class __$InternTimesheetCopyWithImpl<$Res>
    implements _$InternTimesheetCopyWith<$Res> {
  __$InternTimesheetCopyWithImpl(this._self, this._then);

  final _InternTimesheet _self;
  final $Res Function(_InternTimesheet) _then;

/// Create a copy of InternTimesheet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? day = null,Object? hours = null,Object? description = null,Object? tasks = null,Object? blockers = freezed,Object? endOfDayNote = freezed,Object? editReason = freezed,Object? reviewNote = freezed,Object? reviewedByName = freezed,Object? reviewedAt = freezed,Object? team = freezed,Object? isCurrentTeam = null,Object? createdAt = freezed,}) {
  return _then(_InternTimesheet(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,hours: null == hours ? _self.hours : hours // ignore: cast_nullable_to_non_nullable
as double,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<TimesheetTask>,blockers: freezed == blockers ? _self.blockers : blockers // ignore: cast_nullable_to_non_nullable
as String?,endOfDayNote: freezed == endOfDayNote ? _self.endOfDayNote : endOfDayNote // ignore: cast_nullable_to_non_nullable
as String?,editReason: freezed == editReason ? _self.editReason : editReason // ignore: cast_nullable_to_non_nullable
as String?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,reviewedByName: freezed == reviewedByName ? _self.reviewedByName : reviewedByName // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeam?,isCurrentTeam: null == isCurrentTeam ? _self.isCurrentTeam : isCurrentTeam // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of InternTimesheet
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
