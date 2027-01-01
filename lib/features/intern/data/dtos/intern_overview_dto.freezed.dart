// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intern_overview_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InternOverviewDto {

 InternTeamDto? get team;@JsonKey(fromJson: textOrNull) String? get status;/// The day the person was first added to a team, not the day their
/// internship starts.
@JsonKey(fromJson: tryParseDay) DateTime? get joinDate;@JsonKey(fromJson: intOrNull) int? get totalInternKarma;/// Tasks whose status is COMPLETED, verified or not.
@JsonKey(fromJson: intOrNull) int? get completedTasks;
/// Create a copy of InternOverviewDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InternOverviewDtoCopyWith<InternOverviewDto> get copyWith => _$InternOverviewDtoCopyWithImpl<InternOverviewDto>(this as InternOverviewDto, _$identity);

  /// Serializes this InternOverviewDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InternOverviewDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InternOverviewDto&&(identical(other.team, _this.team) || other.team == _this.team)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.joinDate, _this.joinDate) || other.joinDate == _this.joinDate)&&(identical(other.totalInternKarma, _this.totalInternKarma) || other.totalInternKarma == _this.totalInternKarma)&&(identical(other.completedTasks, _this.completedTasks) || other.completedTasks == _this.completedTasks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InternOverviewDto;
  return Object.hash(runtimeType,_this.team,_this.status,_this.joinDate,_this.totalInternKarma,_this.completedTasks);
}

@override
String toString() {
  final _this = this as InternOverviewDto;
  return 'InternOverviewDto(team: ${_this.team}, status: ${_this.status}, joinDate: ${_this.joinDate}, totalInternKarma: ${_this.totalInternKarma}, completedTasks: ${_this.completedTasks})';
}


}

/// @nodoc
abstract mixin class $InternOverviewDtoCopyWith<$Res>  {
  factory $InternOverviewDtoCopyWith(InternOverviewDto value, $Res Function(InternOverviewDto) _then) = _$InternOverviewDtoCopyWithImpl;
@useResult
$Res call({
 InternTeamDto? team,@JsonKey(fromJson: textOrNull) String? status,@JsonKey(fromJson: tryParseDay) DateTime? joinDate,@JsonKey(fromJson: intOrNull) int? totalInternKarma,@JsonKey(fromJson: intOrNull) int? completedTasks
});


$InternTeamDtoCopyWith<$Res>? get team;

}
/// @nodoc
class _$InternOverviewDtoCopyWithImpl<$Res>
    implements $InternOverviewDtoCopyWith<$Res> {
  _$InternOverviewDtoCopyWithImpl(this._self, this._then);

  final InternOverviewDto _self;
  final $Res Function(InternOverviewDto) _then;

/// Create a copy of InternOverviewDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? team = freezed,Object? status = freezed,Object? joinDate = freezed,Object? totalInternKarma = freezed,Object? completedTasks = freezed,}) {
  return _then(InternOverviewDto(
team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeamDto?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,joinDate: freezed == joinDate ? _self.joinDate : joinDate // ignore: cast_nullable_to_non_nullable
as DateTime?,totalInternKarma: freezed == totalInternKarma ? _self.totalInternKarma : totalInternKarma // ignore: cast_nullable_to_non_nullable
as int?,completedTasks: freezed == completedTasks ? _self.completedTasks : completedTasks // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of InternOverviewDto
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


/// Adds pattern-matching-related methods to [InternOverviewDto].
extension InternOverviewDtoPatterns on InternOverviewDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InternOverviewDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InternOverviewDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InternOverviewDto value)  $default,){
final _that = this;
switch (_that) {
case _InternOverviewDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InternOverviewDto value)?  $default,){
final _that = this;
switch (_that) {
case _InternOverviewDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InternTeamDto? team, @JsonKey(fromJson: textOrNull)  String? status, @JsonKey(fromJson: tryParseDay)  DateTime? joinDate, @JsonKey(fromJson: intOrNull)  int? totalInternKarma, @JsonKey(fromJson: intOrNull)  int? completedTasks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InternOverviewDto() when $default != null:
return $default(_that.team,_that.status,_that.joinDate,_that.totalInternKarma,_that.completedTasks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InternTeamDto? team, @JsonKey(fromJson: textOrNull)  String? status, @JsonKey(fromJson: tryParseDay)  DateTime? joinDate, @JsonKey(fromJson: intOrNull)  int? totalInternKarma, @JsonKey(fromJson: intOrNull)  int? completedTasks)  $default,) {final _that = this;
switch (_that) {
case _InternOverviewDto():
return $default(_that.team,_that.status,_that.joinDate,_that.totalInternKarma,_that.completedTasks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InternTeamDto? team, @JsonKey(fromJson: textOrNull)  String? status, @JsonKey(fromJson: tryParseDay)  DateTime? joinDate, @JsonKey(fromJson: intOrNull)  int? totalInternKarma, @JsonKey(fromJson: intOrNull)  int? completedTasks)?  $default,) {final _that = this;
switch (_that) {
case _InternOverviewDto() when $default != null:
return $default(_that.team,_that.status,_that.joinDate,_that.totalInternKarma,_that.completedTasks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InternOverviewDto extends InternOverviewDto {
  const _InternOverviewDto({this.team, @JsonKey(fromJson: textOrNull) this.status, @JsonKey(fromJson: tryParseDay) this.joinDate, @JsonKey(fromJson: intOrNull) this.totalInternKarma, @JsonKey(fromJson: intOrNull) this.completedTasks}): super._();
  factory _InternOverviewDto.fromJson(Map<String, dynamic> json) => _$InternOverviewDtoFromJson(json);

@override final  InternTeamDto? team;
@override@JsonKey(fromJson: textOrNull) final  String? status;
/// The day the person was first added to a team, not the day their
/// internship starts.
@override@JsonKey(fromJson: tryParseDay) final  DateTime? joinDate;
@override@JsonKey(fromJson: intOrNull) final  int? totalInternKarma;
/// Tasks whose status is COMPLETED, verified or not.
@override@JsonKey(fromJson: intOrNull) final  int? completedTasks;

/// Create a copy of InternOverviewDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InternOverviewDtoCopyWith<_InternOverviewDto> get copyWith => __$InternOverviewDtoCopyWithImpl<_InternOverviewDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InternOverviewDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InternOverviewDto&&(identical(other.team, team) || other.team == team)&&(identical(other.status, status) || other.status == status)&&(identical(other.joinDate, joinDate) || other.joinDate == joinDate)&&(identical(other.totalInternKarma, totalInternKarma) || other.totalInternKarma == totalInternKarma)&&(identical(other.completedTasks, completedTasks) || other.completedTasks == completedTasks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,team,status,joinDate,totalInternKarma,completedTasks);
}

@override
String toString() {
    return 'InternOverviewDto(team: $team, status: $status, joinDate: $joinDate, totalInternKarma: $totalInternKarma, completedTasks: $completedTasks)';
}


}

/// @nodoc
abstract mixin class _$InternOverviewDtoCopyWith<$Res> implements $InternOverviewDtoCopyWith<$Res> {
  factory _$InternOverviewDtoCopyWith(_InternOverviewDto value, $Res Function(_InternOverviewDto) _then) = __$InternOverviewDtoCopyWithImpl;
@override @useResult
$Res call({
 InternTeamDto? team,@JsonKey(fromJson: textOrNull) String? status,@JsonKey(fromJson: tryParseDay) DateTime? joinDate,@JsonKey(fromJson: intOrNull) int? totalInternKarma,@JsonKey(fromJson: intOrNull) int? completedTasks
});


@override $InternTeamDtoCopyWith<$Res>? get team;

}
/// @nodoc
class __$InternOverviewDtoCopyWithImpl<$Res>
    implements _$InternOverviewDtoCopyWith<$Res> {
  __$InternOverviewDtoCopyWithImpl(this._self, this._then);

  final _InternOverviewDto _self;
  final $Res Function(_InternOverviewDto) _then;

/// Create a copy of InternOverviewDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? team = freezed,Object? status = freezed,Object? joinDate = freezed,Object? totalInternKarma = freezed,Object? completedTasks = freezed,}) {
  return _then(_InternOverviewDto(
team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as InternTeamDto?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,joinDate: freezed == joinDate ? _self.joinDate : joinDate // ignore: cast_nullable_to_non_nullable
as DateTime?,totalInternKarma: freezed == totalInternKarma ? _self.totalInternKarma : totalInternKarma // ignore: cast_nullable_to_non_nullable
as int?,completedTasks: freezed == completedTasks ? _self.completedTasks : completedTasks // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of InternOverviewDto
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
