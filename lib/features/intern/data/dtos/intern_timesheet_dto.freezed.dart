// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intern_timesheet_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InternTimesheetDto {

 String get id;@JsonKey(fromJson: tryParseDay) DateTime? get entryDate;@JsonKey(fromJson: doubleOrNull) double? get hours;@JsonKey(fromJson: textOrNull) String? get description;/// A stored list, or null.
@JsonKey(fromJson: objectsIn) List<Map<String, dynamic>> get task;@JsonKey(fromJson: textOrNull) String? get blockers;@JsonKey(fromJson: textOrNull) String? get endOfDayNote;@JsonKey(fromJson: textOrNull) String? get editReason;@JsonKey(fromJson: textOrNull) String? get reviewNote;@JsonKey(fromJson: personName) String? get reviewedBy;@JsonKey(fromJson: instantOrNull) DateTime? get reviewedAt; InternTeamDto? get team; bool? get isCurrentTeam;@JsonKey(fromJson: instantOrNull) DateTime? get createdAt;
/// Create a copy of InternTimesheetDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InternTimesheetDtoCopyWith<InternTimesheetDto> get copyWith => _$InternTimesheetDtoCopyWithImpl<InternTimesheetDto>(this as InternTimesheetDto, _$identity);

  /// Serializes this InternTimesheetDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InternTimesheetDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InternTimesheetDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.entryDate, _this.entryDate) || other.entryDate == _this.entryDate)&&(identical(other.hours, _this.hours) || other.hours == _this.hours)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.task, _this.task)&&(identical(other.blockers, _this.blockers) || other.blockers == _this.blockers)&&(identical(other.endOfDayNote, _this.endOfDayNote) || other.endOfDayNote == _this.endOfDayNote)&&(identical(other.editReason, _this.editReason) || other.editReason == _this.editReason)&&(identical(other.reviewNote, _this.reviewNote) || other.reviewNote == _this.reviewNote)&&(identical(other.reviewedBy, _this.reviewedBy) || other.reviewedBy == _this.reviewedBy)&&(identical(other.reviewedAt, _this.reviewedAt) || other.reviewedAt == _this.reviewedAt)&&(identical(other.team, _this.team) || other.team == _this.team)&&(identical(other.isCurrentTeam, _this.isCurrentTeam) || other.isCurrentTeam == _this.isCurrentTeam)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InternTimesheetDto;
  return Object.hash(runtimeType,_this.id,_this.entryDate,_this.hours,_this.description,const DeepCollectionEquality().hash(_this.task),_this.blockers,_this.endOfDayNote,_this.editReason,_this.reviewNote,_this.reviewedBy,_this.reviewedAt,_this.team,_this.isCurrentTeam,_this.createdAt);
}

@override
String toString() {
  final _this = this as InternTimesheetDto;
  return 'InternTimesheetDto(id: ${_this.id}, entryDate: ${_this.entryDate}, hours: ${_this.hours}, description: ${_this.description}, task: ${_this.task}, blockers: ${_this.blockers}, endOfDayNote: ${_this.endOfDayNote}, editReason: ${_this.editReason}, reviewNote: ${_this.reviewNote}, reviewedBy: ${_this.reviewedBy}, reviewedAt: ${_this.reviewedAt}, team: ${_this.team}, isCurrentTeam: ${_this.isCurrentTeam}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $InternTimesheetDtoCopyWith<$Res>  {
  factory $InternTimesheetDtoCopyWith(InternTimesheetDto value, $Res Function(InternTimesheetDto) _then) = _$InternTimesheetDtoCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(fromJson: tryParseDay) DateTime? entryDate,@JsonKey(fromJson: doubleOrNull) double? hours,@JsonKey(fromJson: textOrNull) String? description,@JsonKey(fromJson: objectsIn) List<Map<String, dynamic>> task,@JsonKey(fromJson: textOrNull) String? blockers,@JsonKey(fromJson: textOrNull) String? endOfDayNote,@JsonKey(fromJson: textOrNull) String? editReason,@JsonKey(fromJson: textOrNull) String? reviewNote,@JsonKey(fromJson: personName) String? reviewedBy,@JsonKey(fromJson: instantOrNull) DateTime? reviewedAt, InternTeamDto? team, bool? isCurrentTeam,@JsonKey(fromJson: instantOrNull) DateTime? createdAt
});


$InternTeamDtoCopyWith<$Res>? get team;

}
/// @nodoc
class _$InternTimesheetDtoCopyWithImpl<$Res>
    implements $InternTimesheetDtoCopyWith<$Res> {
  _$InternTimesheetDtoCopyWithImpl(this._self, this._then);

  final InternTimesheetDto _self;
  final $Res Function(InternTimesheetDto) _then;

/// Create a copy of InternTimesheetDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? entryDate = freezed,Object? hours = freezed,Object? description = freezed,Object? task = null,Object? blockers = freezed,Object? endOfDayNote = freezed,Object? editReason = freezed,Object? reviewNote = freezed,Object? reviewedBy = freezed,Object? reviewedAt = freezed,Object? team = freezed,Object? isCurrentTeam = freezed,Object? createdAt = freezed,}) {
  return _then(InternTimesheetDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,entryDate: freezed == entryDate ? _self.entryDate : entryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,hours: freezed == hours ? _self.hours : hours // ignore: cast_nullable_to_non_nullable
as double?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,task: null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,blockers: freezed == blockers ? _self.blockers : blockers // ignore: cast_nullable_to_non_nullable
as String?,endOfDayNote: freezed == endOfDayNote ? _self.endOfDayNote : endOfDayNote // ignore: cast_nullable_to_non_nullable
as String?,editReason: freezed == editReason ? _self.editReason : editReason // ignore: cast_nullable_to_non_nullable
as String?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,reviewedBy: freezed == reviewedBy ? _self.reviewedBy : reviewedBy // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeamDto?,isCurrentTeam: freezed == isCurrentTeam ? _self.isCurrentTeam : isCurrentTeam // ignore: cast_nullable_to_non_nullable
as bool?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of InternTimesheetDto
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


/// Adds pattern-matching-related methods to [InternTimesheetDto].
extension InternTimesheetDtoPatterns on InternTimesheetDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InternTimesheetDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InternTimesheetDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InternTimesheetDto value)  $default,){
final _that = this;
switch (_that) {
case _InternTimesheetDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InternTimesheetDto value)?  $default,){
final _that = this;
switch (_that) {
case _InternTimesheetDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: tryParseDay)  DateTime? entryDate, @JsonKey(fromJson: doubleOrNull)  double? hours, @JsonKey(fromJson: textOrNull)  String? description, @JsonKey(fromJson: objectsIn)  List<Map<String, dynamic>> task, @JsonKey(fromJson: textOrNull)  String? blockers, @JsonKey(fromJson: textOrNull)  String? endOfDayNote, @JsonKey(fromJson: textOrNull)  String? editReason, @JsonKey(fromJson: textOrNull)  String? reviewNote, @JsonKey(fromJson: personName)  String? reviewedBy, @JsonKey(fromJson: instantOrNull)  DateTime? reviewedAt,  InternTeamDto? team,  bool? isCurrentTeam, @JsonKey(fromJson: instantOrNull)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InternTimesheetDto() when $default != null:
return $default(_that.id,_that.entryDate,_that.hours,_that.description,_that.task,_that.blockers,_that.endOfDayNote,_that.editReason,_that.reviewNote,_that.reviewedBy,_that.reviewedAt,_that.team,_that.isCurrentTeam,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: tryParseDay)  DateTime? entryDate, @JsonKey(fromJson: doubleOrNull)  double? hours, @JsonKey(fromJson: textOrNull)  String? description, @JsonKey(fromJson: objectsIn)  List<Map<String, dynamic>> task, @JsonKey(fromJson: textOrNull)  String? blockers, @JsonKey(fromJson: textOrNull)  String? endOfDayNote, @JsonKey(fromJson: textOrNull)  String? editReason, @JsonKey(fromJson: textOrNull)  String? reviewNote, @JsonKey(fromJson: personName)  String? reviewedBy, @JsonKey(fromJson: instantOrNull)  DateTime? reviewedAt,  InternTeamDto? team,  bool? isCurrentTeam, @JsonKey(fromJson: instantOrNull)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _InternTimesheetDto():
return $default(_that.id,_that.entryDate,_that.hours,_that.description,_that.task,_that.blockers,_that.endOfDayNote,_that.editReason,_that.reviewNote,_that.reviewedBy,_that.reviewedAt,_that.team,_that.isCurrentTeam,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(fromJson: tryParseDay)  DateTime? entryDate, @JsonKey(fromJson: doubleOrNull)  double? hours, @JsonKey(fromJson: textOrNull)  String? description, @JsonKey(fromJson: objectsIn)  List<Map<String, dynamic>> task, @JsonKey(fromJson: textOrNull)  String? blockers, @JsonKey(fromJson: textOrNull)  String? endOfDayNote, @JsonKey(fromJson: textOrNull)  String? editReason, @JsonKey(fromJson: textOrNull)  String? reviewNote, @JsonKey(fromJson: personName)  String? reviewedBy, @JsonKey(fromJson: instantOrNull)  DateTime? reviewedAt,  InternTeamDto? team,  bool? isCurrentTeam, @JsonKey(fromJson: instantOrNull)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _InternTimesheetDto() when $default != null:
return $default(_that.id,_that.entryDate,_that.hours,_that.description,_that.task,_that.blockers,_that.endOfDayNote,_that.editReason,_that.reviewNote,_that.reviewedBy,_that.reviewedAt,_that.team,_that.isCurrentTeam,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InternTimesheetDto extends InternTimesheetDto {
  const _InternTimesheetDto({required this.id, @JsonKey(fromJson: tryParseDay) this.entryDate, @JsonKey(fromJson: doubleOrNull) this.hours, @JsonKey(fromJson: textOrNull) this.description, @JsonKey(fromJson: objectsIn)  List<Map<String, dynamic>> task = const <Map<String, dynamic>>[], @JsonKey(fromJson: textOrNull) this.blockers, @JsonKey(fromJson: textOrNull) this.endOfDayNote, @JsonKey(fromJson: textOrNull) this.editReason, @JsonKey(fromJson: textOrNull) this.reviewNote, @JsonKey(fromJson: personName) this.reviewedBy, @JsonKey(fromJson: instantOrNull) this.reviewedAt, this.team, this.isCurrentTeam, @JsonKey(fromJson: instantOrNull) this.createdAt}): _task = task,super._();
  factory _InternTimesheetDto.fromJson(Map<String, dynamic> json) => _$InternTimesheetDtoFromJson(json);

@override final  String id;
@override@JsonKey(fromJson: tryParseDay) final  DateTime? entryDate;
@override@JsonKey(fromJson: doubleOrNull) final  double? hours;
@override@JsonKey(fromJson: textOrNull) final  String? description;
/// A stored list, or null.
 final  List<Map<String, dynamic>> _task;
/// A stored list, or null.
@override@JsonKey(fromJson: objectsIn) List<Map<String, dynamic>> get task {
  if (_task is EqualUnmodifiableListView) return _task;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_task);
}

@override@JsonKey(fromJson: textOrNull) final  String? blockers;
@override@JsonKey(fromJson: textOrNull) final  String? endOfDayNote;
@override@JsonKey(fromJson: textOrNull) final  String? editReason;
@override@JsonKey(fromJson: textOrNull) final  String? reviewNote;
@override@JsonKey(fromJson: personName) final  String? reviewedBy;
@override@JsonKey(fromJson: instantOrNull) final  DateTime? reviewedAt;
@override final  InternTeamDto? team;
@override final  bool? isCurrentTeam;
@override@JsonKey(fromJson: instantOrNull) final  DateTime? createdAt;

/// Create a copy of InternTimesheetDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InternTimesheetDtoCopyWith<_InternTimesheetDto> get copyWith => __$InternTimesheetDtoCopyWithImpl<_InternTimesheetDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InternTimesheetDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InternTimesheetDto&&(identical(other.id, id) || other.id == id)&&(identical(other.entryDate, entryDate) || other.entryDate == entryDate)&&(identical(other.hours, hours) || other.hours == hours)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.task, _task)&&(identical(other.blockers, blockers) || other.blockers == blockers)&&(identical(other.endOfDayNote, endOfDayNote) || other.endOfDayNote == endOfDayNote)&&(identical(other.editReason, editReason) || other.editReason == editReason)&&(identical(other.reviewNote, reviewNote) || other.reviewNote == reviewNote)&&(identical(other.reviewedBy, reviewedBy) || other.reviewedBy == reviewedBy)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&(identical(other.team, team) || other.team == team)&&(identical(other.isCurrentTeam, isCurrentTeam) || other.isCurrentTeam == isCurrentTeam)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,entryDate,hours,description,const DeepCollectionEquality().hash(_task),blockers,endOfDayNote,editReason,reviewNote,reviewedBy,reviewedAt,team,isCurrentTeam,createdAt);
}

@override
String toString() {
    return 'InternTimesheetDto(id: $id, entryDate: $entryDate, hours: $hours, description: $description, task: $task, blockers: $blockers, endOfDayNote: $endOfDayNote, editReason: $editReason, reviewNote: $reviewNote, reviewedBy: $reviewedBy, reviewedAt: $reviewedAt, team: $team, isCurrentTeam: $isCurrentTeam, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$InternTimesheetDtoCopyWith<$Res> implements $InternTimesheetDtoCopyWith<$Res> {
  factory _$InternTimesheetDtoCopyWith(_InternTimesheetDto value, $Res Function(_InternTimesheetDto) _then) = __$InternTimesheetDtoCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(fromJson: tryParseDay) DateTime? entryDate,@JsonKey(fromJson: doubleOrNull) double? hours,@JsonKey(fromJson: textOrNull) String? description,@JsonKey(fromJson: objectsIn) List<Map<String, dynamic>> task,@JsonKey(fromJson: textOrNull) String? blockers,@JsonKey(fromJson: textOrNull) String? endOfDayNote,@JsonKey(fromJson: textOrNull) String? editReason,@JsonKey(fromJson: textOrNull) String? reviewNote,@JsonKey(fromJson: personName) String? reviewedBy,@JsonKey(fromJson: instantOrNull) DateTime? reviewedAt, InternTeamDto? team, bool? isCurrentTeam,@JsonKey(fromJson: instantOrNull) DateTime? createdAt
});


@override $InternTeamDtoCopyWith<$Res>? get team;

}
/// @nodoc
class __$InternTimesheetDtoCopyWithImpl<$Res>
    implements _$InternTimesheetDtoCopyWith<$Res> {
  __$InternTimesheetDtoCopyWithImpl(this._self, this._then);

  final _InternTimesheetDto _self;
  final $Res Function(_InternTimesheetDto) _then;

/// Create a copy of InternTimesheetDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? entryDate = freezed,Object? hours = freezed,Object? description = freezed,Object? task = null,Object? blockers = freezed,Object? endOfDayNote = freezed,Object? editReason = freezed,Object? reviewNote = freezed,Object? reviewedBy = freezed,Object? reviewedAt = freezed,Object? team = freezed,Object? isCurrentTeam = freezed,Object? createdAt = freezed,}) {
  return _then(_InternTimesheetDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,entryDate: freezed == entryDate ? _self.entryDate : entryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,hours: freezed == hours ? _self.hours : hours // ignore: cast_nullable_to_non_nullable
as double?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,task: null == task ? _self._task : task // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,blockers: freezed == blockers ? _self.blockers : blockers // ignore: cast_nullable_to_non_nullable
as String?,endOfDayNote: freezed == endOfDayNote ? _self.endOfDayNote : endOfDayNote // ignore: cast_nullable_to_non_nullable
as String?,editReason: freezed == editReason ? _self.editReason : editReason // ignore: cast_nullable_to_non_nullable
as String?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,reviewedBy: freezed == reviewedBy ? _self.reviewedBy : reviewedBy // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeamDto?,isCurrentTeam: freezed == isCurrentTeam ? _self.isCurrentTeam : isCurrentTeam // ignore: cast_nullable_to_non_nullable
as bool?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of InternTimesheetDto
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
