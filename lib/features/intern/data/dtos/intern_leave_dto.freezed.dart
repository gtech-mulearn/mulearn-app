// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intern_leave_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InternLeaveDto {

 String get id; String? get leaveType;@JsonKey(fromJson: tryParseDay) DateTime? get startDate;@JsonKey(fromJson: tryParseDay) DateTime? get endDate;@JsonKey(fromJson: textOrNull) String? get reason; String? get status;@JsonKey(fromJson: textOrNull) String? get reviewNote;@JsonKey(fromJson: personName) String? get reviewedBy;@JsonKey(fromJson: instantOrNull) DateTime? get reviewedAt; InternTeamDto? get team;@JsonKey(fromJson: instantOrNull) DateTime? get createdAt;
/// Create a copy of InternLeaveDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InternLeaveDtoCopyWith<InternLeaveDto> get copyWith => _$InternLeaveDtoCopyWithImpl<InternLeaveDto>(this as InternLeaveDto, _$identity);

  /// Serializes this InternLeaveDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InternLeaveDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InternLeaveDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.leaveType, _this.leaveType) || other.leaveType == _this.leaveType)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.reviewNote, _this.reviewNote) || other.reviewNote == _this.reviewNote)&&(identical(other.reviewedBy, _this.reviewedBy) || other.reviewedBy == _this.reviewedBy)&&(identical(other.reviewedAt, _this.reviewedAt) || other.reviewedAt == _this.reviewedAt)&&(identical(other.team, _this.team) || other.team == _this.team)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InternLeaveDto;
  return Object.hash(runtimeType,_this.id,_this.leaveType,_this.startDate,_this.endDate,_this.reason,_this.status,_this.reviewNote,_this.reviewedBy,_this.reviewedAt,_this.team,_this.createdAt);
}

@override
String toString() {
  final _this = this as InternLeaveDto;
  return 'InternLeaveDto(id: ${_this.id}, leaveType: ${_this.leaveType}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, reason: ${_this.reason}, status: ${_this.status}, reviewNote: ${_this.reviewNote}, reviewedBy: ${_this.reviewedBy}, reviewedAt: ${_this.reviewedAt}, team: ${_this.team}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $InternLeaveDtoCopyWith<$Res>  {
  factory $InternLeaveDtoCopyWith(InternLeaveDto value, $Res Function(InternLeaveDto) _then) = _$InternLeaveDtoCopyWithImpl;
@useResult
$Res call({
 String id, String? leaveType,@JsonKey(fromJson: tryParseDay) DateTime? startDate,@JsonKey(fromJson: tryParseDay) DateTime? endDate,@JsonKey(fromJson: textOrNull) String? reason, String? status,@JsonKey(fromJson: textOrNull) String? reviewNote,@JsonKey(fromJson: personName) String? reviewedBy,@JsonKey(fromJson: instantOrNull) DateTime? reviewedAt, InternTeamDto? team,@JsonKey(fromJson: instantOrNull) DateTime? createdAt
});


$InternTeamDtoCopyWith<$Res>? get team;

}
/// @nodoc
class _$InternLeaveDtoCopyWithImpl<$Res>
    implements $InternLeaveDtoCopyWith<$Res> {
  _$InternLeaveDtoCopyWithImpl(this._self, this._then);

  final InternLeaveDto _self;
  final $Res Function(InternLeaveDto) _then;

/// Create a copy of InternLeaveDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? leaveType = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? reason = freezed,Object? status = freezed,Object? reviewNote = freezed,Object? reviewedBy = freezed,Object? reviewedAt = freezed,Object? team = freezed,Object? createdAt = freezed,}) {
  return _then(InternLeaveDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,leaveType: freezed == leaveType ? _self.leaveType : leaveType // ignore: cast_nullable_to_non_nullable
as String?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,reviewedBy: freezed == reviewedBy ? _self.reviewedBy : reviewedBy // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeamDto?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of InternLeaveDto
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


/// Adds pattern-matching-related methods to [InternLeaveDto].
extension InternLeaveDtoPatterns on InternLeaveDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InternLeaveDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InternLeaveDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InternLeaveDto value)  $default,){
final _that = this;
switch (_that) {
case _InternLeaveDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InternLeaveDto value)?  $default,){
final _that = this;
switch (_that) {
case _InternLeaveDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? leaveType, @JsonKey(fromJson: tryParseDay)  DateTime? startDate, @JsonKey(fromJson: tryParseDay)  DateTime? endDate, @JsonKey(fromJson: textOrNull)  String? reason,  String? status, @JsonKey(fromJson: textOrNull)  String? reviewNote, @JsonKey(fromJson: personName)  String? reviewedBy, @JsonKey(fromJson: instantOrNull)  DateTime? reviewedAt,  InternTeamDto? team, @JsonKey(fromJson: instantOrNull)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InternLeaveDto() when $default != null:
return $default(_that.id,_that.leaveType,_that.startDate,_that.endDate,_that.reason,_that.status,_that.reviewNote,_that.reviewedBy,_that.reviewedAt,_that.team,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? leaveType, @JsonKey(fromJson: tryParseDay)  DateTime? startDate, @JsonKey(fromJson: tryParseDay)  DateTime? endDate, @JsonKey(fromJson: textOrNull)  String? reason,  String? status, @JsonKey(fromJson: textOrNull)  String? reviewNote, @JsonKey(fromJson: personName)  String? reviewedBy, @JsonKey(fromJson: instantOrNull)  DateTime? reviewedAt,  InternTeamDto? team, @JsonKey(fromJson: instantOrNull)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _InternLeaveDto():
return $default(_that.id,_that.leaveType,_that.startDate,_that.endDate,_that.reason,_that.status,_that.reviewNote,_that.reviewedBy,_that.reviewedAt,_that.team,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? leaveType, @JsonKey(fromJson: tryParseDay)  DateTime? startDate, @JsonKey(fromJson: tryParseDay)  DateTime? endDate, @JsonKey(fromJson: textOrNull)  String? reason,  String? status, @JsonKey(fromJson: textOrNull)  String? reviewNote, @JsonKey(fromJson: personName)  String? reviewedBy, @JsonKey(fromJson: instantOrNull)  DateTime? reviewedAt,  InternTeamDto? team, @JsonKey(fromJson: instantOrNull)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _InternLeaveDto() when $default != null:
return $default(_that.id,_that.leaveType,_that.startDate,_that.endDate,_that.reason,_that.status,_that.reviewNote,_that.reviewedBy,_that.reviewedAt,_that.team,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InternLeaveDto extends InternLeaveDto {
  const _InternLeaveDto({required this.id, this.leaveType, @JsonKey(fromJson: tryParseDay) this.startDate, @JsonKey(fromJson: tryParseDay) this.endDate, @JsonKey(fromJson: textOrNull) this.reason, this.status, @JsonKey(fromJson: textOrNull) this.reviewNote, @JsonKey(fromJson: personName) this.reviewedBy, @JsonKey(fromJson: instantOrNull) this.reviewedAt, this.team, @JsonKey(fromJson: instantOrNull) this.createdAt}): super._();
  factory _InternLeaveDto.fromJson(Map<String, dynamic> json) => _$InternLeaveDtoFromJson(json);

@override final  String id;
@override final  String? leaveType;
@override@JsonKey(fromJson: tryParseDay) final  DateTime? startDate;
@override@JsonKey(fromJson: tryParseDay) final  DateTime? endDate;
@override@JsonKey(fromJson: textOrNull) final  String? reason;
@override final  String? status;
@override@JsonKey(fromJson: textOrNull) final  String? reviewNote;
@override@JsonKey(fromJson: personName) final  String? reviewedBy;
@override@JsonKey(fromJson: instantOrNull) final  DateTime? reviewedAt;
@override final  InternTeamDto? team;
@override@JsonKey(fromJson: instantOrNull) final  DateTime? createdAt;

/// Create a copy of InternLeaveDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InternLeaveDtoCopyWith<_InternLeaveDto> get copyWith => __$InternLeaveDtoCopyWithImpl<_InternLeaveDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InternLeaveDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InternLeaveDto&&(identical(other.id, id) || other.id == id)&&(identical(other.leaveType, leaveType) || other.leaveType == leaveType)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.status, status) || other.status == status)&&(identical(other.reviewNote, reviewNote) || other.reviewNote == reviewNote)&&(identical(other.reviewedBy, reviewedBy) || other.reviewedBy == reviewedBy)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&(identical(other.team, team) || other.team == team)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,leaveType,startDate,endDate,reason,status,reviewNote,reviewedBy,reviewedAt,team,createdAt);
}

@override
String toString() {
    return 'InternLeaveDto(id: $id, leaveType: $leaveType, startDate: $startDate, endDate: $endDate, reason: $reason, status: $status, reviewNote: $reviewNote, reviewedBy: $reviewedBy, reviewedAt: $reviewedAt, team: $team, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$InternLeaveDtoCopyWith<$Res> implements $InternLeaveDtoCopyWith<$Res> {
  factory _$InternLeaveDtoCopyWith(_InternLeaveDto value, $Res Function(_InternLeaveDto) _then) = __$InternLeaveDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String? leaveType,@JsonKey(fromJson: tryParseDay) DateTime? startDate,@JsonKey(fromJson: tryParseDay) DateTime? endDate,@JsonKey(fromJson: textOrNull) String? reason, String? status,@JsonKey(fromJson: textOrNull) String? reviewNote,@JsonKey(fromJson: personName) String? reviewedBy,@JsonKey(fromJson: instantOrNull) DateTime? reviewedAt, InternTeamDto? team,@JsonKey(fromJson: instantOrNull) DateTime? createdAt
});


@override $InternTeamDtoCopyWith<$Res>? get team;

}
/// @nodoc
class __$InternLeaveDtoCopyWithImpl<$Res>
    implements _$InternLeaveDtoCopyWith<$Res> {
  __$InternLeaveDtoCopyWithImpl(this._self, this._then);

  final _InternLeaveDto _self;
  final $Res Function(_InternLeaveDto) _then;

/// Create a copy of InternLeaveDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? leaveType = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? reason = freezed,Object? status = freezed,Object? reviewNote = freezed,Object? reviewedBy = freezed,Object? reviewedAt = freezed,Object? team = freezed,Object? createdAt = freezed,}) {
  return _then(_InternLeaveDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,leaveType: freezed == leaveType ? _self.leaveType : leaveType // ignore: cast_nullable_to_non_nullable
as String?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,reviewedBy: freezed == reviewedBy ? _self.reviewedBy : reviewedBy // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeamDto?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of InternLeaveDto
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
