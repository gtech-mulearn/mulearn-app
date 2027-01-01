// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intern_leave.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InternLeave {

 String get id;/// Both days, in India, are part of it.
 DateTime get firstDay; DateTime get lastDay; String get reason;/// Null for one the app doesn't know. The backend once had others:
/// working from home was one.
 LeaveType? get type; LeaveStatus? get status;/// What whoever decided wrote about it.
 String? get reviewNote; String? get reviewedByName; DateTime? get reviewedAt;/// The team whose Lead decides, or did: a request that still waits moves
/// along to a new team. Null for leave from before there were teams.
 InternTeam? get team; DateTime? get createdAt;
/// Create a copy of InternLeave
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InternLeaveCopyWith<InternLeave> get copyWith => _$InternLeaveCopyWithImpl<InternLeave>(this as InternLeave, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InternLeave;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InternLeave&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.firstDay, _this.firstDay) || other.firstDay == _this.firstDay)&&(identical(other.lastDay, _this.lastDay) || other.lastDay == _this.lastDay)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.reviewNote, _this.reviewNote) || other.reviewNote == _this.reviewNote)&&(identical(other.reviewedByName, _this.reviewedByName) || other.reviewedByName == _this.reviewedByName)&&(identical(other.reviewedAt, _this.reviewedAt) || other.reviewedAt == _this.reviewedAt)&&(identical(other.team, _this.team) || other.team == _this.team)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as InternLeave;
  return Object.hash(runtimeType,_this.id,_this.firstDay,_this.lastDay,_this.reason,_this.type,_this.status,_this.reviewNote,_this.reviewedByName,_this.reviewedAt,_this.team,_this.createdAt);
}

@override
String toString() {
  final _this = this as InternLeave;
  return 'InternLeave(id: ${_this.id}, firstDay: ${_this.firstDay}, lastDay: ${_this.lastDay}, reason: ${_this.reason}, type: ${_this.type}, status: ${_this.status}, reviewNote: ${_this.reviewNote}, reviewedByName: ${_this.reviewedByName}, reviewedAt: ${_this.reviewedAt}, team: ${_this.team}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $InternLeaveCopyWith<$Res>  {
  factory $InternLeaveCopyWith(InternLeave value, $Res Function(InternLeave) _then) = _$InternLeaveCopyWithImpl;
@useResult
$Res call({
 String id, DateTime firstDay, DateTime lastDay, String reason, LeaveType? type, LeaveStatus? status, String? reviewNote, String? reviewedByName, DateTime? reviewedAt, InternTeam? team, DateTime? createdAt
});


$InternTeamCopyWith<$Res>? get team;

}
/// @nodoc
class _$InternLeaveCopyWithImpl<$Res>
    implements $InternLeaveCopyWith<$Res> {
  _$InternLeaveCopyWithImpl(this._self, this._then);

  final InternLeave _self;
  final $Res Function(InternLeave) _then;

/// Create a copy of InternLeave
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? firstDay = null,Object? lastDay = null,Object? reason = null,Object? type = freezed,Object? status = freezed,Object? reviewNote = freezed,Object? reviewedByName = freezed,Object? reviewedAt = freezed,Object? team = freezed,Object? createdAt = freezed,}) {
  return _then(InternLeave(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,firstDay: null == firstDay ? _self.firstDay : firstDay // ignore: cast_nullable_to_non_nullable
as DateTime,lastDay: null == lastDay ? _self.lastDay : lastDay // ignore: cast_nullable_to_non_nullable
as DateTime,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as LeaveType?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LeaveStatus?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,reviewedByName: freezed == reviewedByName ? _self.reviewedByName : reviewedByName // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeam?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of InternLeave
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


/// Adds pattern-matching-related methods to [InternLeave].
extension InternLeavePatterns on InternLeave {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InternLeave value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InternLeave() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InternLeave value)  $default,){
final _that = this;
switch (_that) {
case _InternLeave():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InternLeave value)?  $default,){
final _that = this;
switch (_that) {
case _InternLeave() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime firstDay,  DateTime lastDay,  String reason,  LeaveType? type,  LeaveStatus? status,  String? reviewNote,  String? reviewedByName,  DateTime? reviewedAt,  InternTeam? team,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InternLeave() when $default != null:
return $default(_that.id,_that.firstDay,_that.lastDay,_that.reason,_that.type,_that.status,_that.reviewNote,_that.reviewedByName,_that.reviewedAt,_that.team,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime firstDay,  DateTime lastDay,  String reason,  LeaveType? type,  LeaveStatus? status,  String? reviewNote,  String? reviewedByName,  DateTime? reviewedAt,  InternTeam? team,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _InternLeave():
return $default(_that.id,_that.firstDay,_that.lastDay,_that.reason,_that.type,_that.status,_that.reviewNote,_that.reviewedByName,_that.reviewedAt,_that.team,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime firstDay,  DateTime lastDay,  String reason,  LeaveType? type,  LeaveStatus? status,  String? reviewNote,  String? reviewedByName,  DateTime? reviewedAt,  InternTeam? team,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _InternLeave() when $default != null:
return $default(_that.id,_that.firstDay,_that.lastDay,_that.reason,_that.type,_that.status,_that.reviewNote,_that.reviewedByName,_that.reviewedAt,_that.team,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _InternLeave extends InternLeave {
  const _InternLeave({required this.id, required this.firstDay, required this.lastDay, this.reason = '', this.type, this.status, this.reviewNote, this.reviewedByName, this.reviewedAt, this.team, this.createdAt}): super._();
  

@override final  String id;
/// Both days, in India, are part of it.
@override final  DateTime firstDay;
@override final  DateTime lastDay;
@override@JsonKey() final  String reason;
/// Null for one the app doesn't know. The backend once had others:
/// working from home was one.
@override final  LeaveType? type;
@override final  LeaveStatus? status;
/// What whoever decided wrote about it.
@override final  String? reviewNote;
@override final  String? reviewedByName;
@override final  DateTime? reviewedAt;
/// The team whose Lead decides, or did: a request that still waits moves
/// along to a new team. Null for leave from before there were teams.
@override final  InternTeam? team;
@override final  DateTime? createdAt;

/// Create a copy of InternLeave
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InternLeaveCopyWith<_InternLeave> get copyWith => __$InternLeaveCopyWithImpl<_InternLeave>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InternLeave&&(identical(other.id, id) || other.id == id)&&(identical(other.firstDay, firstDay) || other.firstDay == firstDay)&&(identical(other.lastDay, lastDay) || other.lastDay == lastDay)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.type, type) || other.type == type)&&(identical(other.status, status) || other.status == status)&&(identical(other.reviewNote, reviewNote) || other.reviewNote == reviewNote)&&(identical(other.reviewedByName, reviewedByName) || other.reviewedByName == reviewedByName)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&(identical(other.team, team) || other.team == team)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,firstDay,lastDay,reason,type,status,reviewNote,reviewedByName,reviewedAt,team,createdAt);
}

@override
String toString() {
    return 'InternLeave(id: $id, firstDay: $firstDay, lastDay: $lastDay, reason: $reason, type: $type, status: $status, reviewNote: $reviewNote, reviewedByName: $reviewedByName, reviewedAt: $reviewedAt, team: $team, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$InternLeaveCopyWith<$Res> implements $InternLeaveCopyWith<$Res> {
  factory _$InternLeaveCopyWith(_InternLeave value, $Res Function(_InternLeave) _then) = __$InternLeaveCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime firstDay, DateTime lastDay, String reason, LeaveType? type, LeaveStatus? status, String? reviewNote, String? reviewedByName, DateTime? reviewedAt, InternTeam? team, DateTime? createdAt
});


@override $InternTeamCopyWith<$Res>? get team;

}
/// @nodoc
class __$InternLeaveCopyWithImpl<$Res>
    implements _$InternLeaveCopyWith<$Res> {
  __$InternLeaveCopyWithImpl(this._self, this._then);

  final _InternLeave _self;
  final $Res Function(_InternLeave) _then;

/// Create a copy of InternLeave
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? firstDay = null,Object? lastDay = null,Object? reason = null,Object? type = freezed,Object? status = freezed,Object? reviewNote = freezed,Object? reviewedByName = freezed,Object? reviewedAt = freezed,Object? team = freezed,Object? createdAt = freezed,}) {
  return _then(_InternLeave(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,firstDay: null == firstDay ? _self.firstDay : firstDay // ignore: cast_nullable_to_non_nullable
as DateTime,lastDay: null == lastDay ? _self.lastDay : lastDay // ignore: cast_nullable_to_non_nullable
as DateTime,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as LeaveType?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LeaveStatus?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,reviewedByName: freezed == reviewedByName ? _self.reviewedByName : reviewedByName // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeam?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of InternLeave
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
